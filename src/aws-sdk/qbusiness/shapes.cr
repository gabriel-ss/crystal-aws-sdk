require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::QBusiness
  # Contains details about the OpenAPI schema for a custom plugin. For more
  # information, see [custom plugin OpenAPI
  # schemas](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/custom-plugin.html#plugins-api-schema).
  # You can either include the schema directly in the payload field or you can
  # upload it to an S3 bucket and specify the S3 bucket location in the `s3`
  # field.
  module APISchema
    module Readers
      define_variant_readers(
        {as_payload, Variants::Payload, ::String},
        {as_s3, Variants::S3, AWS::QBusiness::S3},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The JSON or YAML-formatted payload defining the OpenAPI schema for a
      # custom plugin.
      class Payload
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_payload, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains details about the S3 object containing the OpenAPI schema for
      # a custom plugin. The schema could be in either JSON or YAML format.
      class S3
        getter value : AWS::QBusiness::S3

        def initialize(@value : AWS::QBusiness::S3)
        end

        include Readers
        override_variant_reader(as_s3, AWS::QBusiness::S3)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::S3.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Payload | Variants::S3 | Unknown

    define_variant_factories(
      {payload, Payload, ::String},
      {s3, S3, AWS::QBusiness::S3},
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
                 when "payload" then Variants::Payload.new(pull)
                 when "s3"      then Variants::S3.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "APISchema",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "APISchema",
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
              in Variants::Payload then "payload"
              in Variants::S3      then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::APISchema::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::APISchema.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::APISchema.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::APISchema.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::APISchema.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::APISchemaType, APISchemaType,
    {OpenApiV3, "OPEN_API_V3", ""},
  )

  # Used to configure access permissions for a document.
  class AccessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of `AccessControlList` objects.
    member access_controls : ::Array(AWS::QBusiness::AccessControl), "accessControls", required: true

    # Describes the member relation within the `AccessControlList` object.
    member member_relation : (AWS::QBusiness::MemberRelation | ::String), "memberRelation", converter: AWS::QBusiness::Converters::MemberRelation

    define_shape_methods
  end

  # A list of principals. Each principal can be either a `USER` or a `GROUP`
  # and can be designated document access permissions of either `ALLOW` or
  # `DENY`.
  class AccessControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains a list of principals, where a principal can be either a
    # `USER` or a `GROUP`. Each principal can be have the following type of
    # document access: `ALLOW` or `DENY`.
    member principals : ::Array(AWS::QBusiness::Principal::Type), "principals", converter: AWS::QBusiness::Principal::JSONArrayConverter, required: true

    # Describes the member relation within a principal list.
    member member_relation : (AWS::QBusiness::MemberRelation | ::String), "memberRelation", converter: AWS::QBusiness::Converters::MemberRelation

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have access to perform this action. Make sure you have the
  # required permission policies and user accounts and try again.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Specifies an allowed action and its associated filter configuration.
  class ActionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Q Business action that is allowed.
    member action : ::String, "action", required: true

    # The filter configuration for the action, if any.
    member filter_configuration : AWS::QBusiness::ActionFilterConfiguration, "filterConfiguration"

    define_shape_methods
  end

  # Performs an Amazon Q Business plugin action during a non-streaming chat
  # conversation.
  class ActionExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the plugin the action is attached to.
    member plugin_id : ::String, "pluginId", required: true

    # **Required.**
    # A mapping of field names to the field values in input that an end user
    # provides to Amazon Q Business requests to perform their plugin action.
    member payload : ::Hash(::String, AWS::QBusiness::ActionExecutionPayloadField), "payload", required: true

    # **Required.**
    # A string used to retain information about the hierarchical contexts
    # within an action execution event payload.
    member payload_field_name_separator : ::String, "payloadFieldNameSeparator", required: true

    define_shape_methods
  end

  # A request from an end user signalling an intent to perform an Amazon Q
  # Business plugin action during a streaming chat.
  class ActionExecutionEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the plugin for which the action is being requested.
    member plugin_id : ::String, "pluginId", required: true

    # **Required.**
    # A mapping of field names to the field values in input that an end user
    # provides to Amazon Q Business requests to perform their plugin action.
    member payload : ::Hash(::String, AWS::QBusiness::ActionExecutionPayloadField), "payload", required: true

    # **Required.**
    # A string used to retain information about the hierarchical contexts
    # within a action execution event payload.
    member payload_field_name_separator : ::String, "payloadFieldNameSeparator", required: true

    define_shape_methods
  end

  # A user input field in an plugin action execution payload.
  class ActionExecutionPayloadField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The content of a user input field in an plugin action execution
    # payload.
    member value : ::AWS::Document, "value", required: true

    define_shape_methods
  end

  # Specifies filters to apply to an allowed action.
  class ActionFilterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member document_attribute_filter : AWS::QBusiness::AttributeFilter, "documentAttributeFilter", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ActionPayloadFieldType, ActionPayloadFieldType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
    {Array, "ARRAY", ""},
    {Boolean, "BOOLEAN", ""},
  )

  # An output event that Amazon Q Business returns to an user who wants to
  # perform a plugin action during a non-streaming chat conversation. It
  # contains information about the selected action with a list of possible
  # user input fields, some pre-populated by Amazon Q Business.
  class ActionReview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the plugin associated with the action review.
    member plugin_id : ::String, "pluginId"

    # The type of plugin.
    member plugin_type : (AWS::QBusiness::PluginType | ::String), "pluginType", converter: AWS::QBusiness::Converters::PluginType

    # Field values that an end user needs to provide to Amazon Q Business
    # for Amazon Q Business to perform the requested plugin action.
    member payload : ::Hash(::String, AWS::QBusiness::ActionReviewPayloadField), "payload"

    # A string used to retain information about the hierarchical contexts
    # within an action review payload.
    member payload_field_name_separator : ::String, "payloadFieldNameSeparator"

    define_shape_methods
  end

  # An output event that Amazon Q Business returns to an user who wants to
  # perform a plugin action during a streaming chat conversation. It
  # contains information about the selected action with a list of possible
  # user input fields, some pre-populated by Amazon Q Business.
  class ActionReviewEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the conversation with which the action review event
    # is associated.
    member conversation_id : ::String, "conversationId"

    # The identifier of the conversation with which the plugin action is
    # associated.
    member user_message_id : ::String, "userMessageId"

    # The identifier of an Amazon Q Business AI generated associated with
    # the action review event.
    member system_message_id : ::String, "systemMessageId"

    # The identifier of the plugin associated with the action review event.
    member plugin_id : ::String, "pluginId"

    # The type of plugin.
    member plugin_type : (AWS::QBusiness::PluginType | ::String), "pluginType", converter: AWS::QBusiness::Converters::PluginType

    # Field values that an end user needs to provide to Amazon Q Business
    # for Amazon Q Business to perform the requested plugin action.
    member payload : ::Hash(::String, AWS::QBusiness::ActionReviewPayloadField), "payload"

    # A string used to retain information about the hierarchical contexts
    # within an action review event payload.
    member payload_field_name_separator : ::String, "payloadFieldNameSeparator"

    define_shape_methods
  end

  # A user input field in an plugin action review payload.
  class ActionReviewPayloadField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field.
    member display_name : ::String, "displayName"

    # The display order of fields in a payload.
    member display_order : ::Int32, "displayOrder"

    # The field level description of each action review input field. This
    # could be an explanation of the field. In the Amazon Q Business web
    # experience, these descriptions could be used to display as tool tips
    # to help users understand the field.
    member display_description : ::String, "displayDescription"

    # The type of field.
    member type_ : (AWS::QBusiness::ActionPayloadFieldType | ::String), "type", converter: AWS::QBusiness::Converters::ActionPayloadFieldType

    # The field value.
    member value : ::AWS::Document, "value"

    # Information about the field values that an end user can use to provide
    # to Amazon Q Business for Amazon Q Business to perform the requested
    # plugin action.
    member allowed_values : ::Array(AWS::QBusiness::ActionReviewPayloadFieldAllowedValue), "allowedValues"

    # The expected data format for the action review input field value. For
    # example, in PTO request, `from` and `to` would be of `datetime`
    # allowed format.
    member allowed_format : ::String, "allowedFormat"

    # Use to create a custom form with array fields (fields with nested
    # objects inside an array).
    member array_item_json_schema : ::AWS::Document, "arrayItemJsonSchema"

    # Information about whether the field is required.
    member required : ::Bool, "required"

    define_shape_methods
  end

  # Information about the field values that an end user can use to provide
  # to Amazon Q Business for Amazon Q Business to perform the requested
  # plugin action.
  class ActionReviewPayloadFieldAllowedValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The field value.
    member value : ::AWS::Document, "value"

    # The name of the field.
    member display_value : ::AWS::Document, "displayValue"

    define_shape_methods
  end

  # Summary information for an Amazon Q Business plugin action.
  class ActionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of an Amazon Q Business plugin action.
    member action_identifier : ::String, "actionIdentifier"

    # The display name assigned by Amazon Q Business to a plugin action. You
    # can't modify this value.
    member display_name : ::String, "displayName"

    # An Amazon Q Business suggested prompt and end user can use to invoke a
    # plugin action. This value can be modified and sent as input to
    # initiate an action. For example:
    #
    # - Create a Jira task
    # - Create a chat assistant task to find the root cause of a specific
    #   incident
    member instruction_example : ::String, "instructionExample"

    # The description of an Amazon Q Business plugin action.
    member description : ::String, "description"

    define_shape_methods
  end

  # Summary information for an Amazon Q Business application.
  class Application
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Q Business application.
    member display_name : ::String, "displayName"

    # The identifier for the Amazon Q Business application.
    member application_id : ::String, "applicationId"

    # The Unix timestamp when the Amazon Q Business application was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the Amazon Q Business application was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the Amazon Q Business application. The application is
    # ready to use when the status is `ACTIVE`.
    member status : (AWS::QBusiness::ApplicationStatus | ::String), "status", converter: AWS::QBusiness::Converters::ApplicationStatus

    # The authentication type being used by a Amazon Q Business application.
    member identity_type : (AWS::QBusiness::IdentityType | ::String), "identityType", converter: AWS::QBusiness::Converters::IdentityType

    # The Amazon Quick Suite configuration for an Amazon Q Business
    # application that uses Quick Suite as the identity provider.
    member quick_sight_configuration : AWS::QBusiness::QuickSightConfiguration, "quickSightConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ApplicationStatus, ApplicationStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
  )

  # Configuration information about the file upload during chat feature for
  # your application.
  class AppliedAttachmentsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about whether file upload during chat functionality is
    # activated for your application.
    member attachments_control_mode : (AWS::QBusiness::AttachmentsControlMode | ::String), "attachmentsControlMode", converter: AWS::QBusiness::Converters::AttachmentsControlMode

    define_shape_methods
  end

  # The creator mode specific admin controls configured for an Amazon Q
  # Business application. Determines whether an end user can generate
  # LLM-only responses when they use the web experience.
  #
  # For more information, see [Admin controls and
  # guardrails](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/guardrails.html)
  # and [Conversation
  # settings](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/using-web-experience.html#chat-source-scope).
  class AppliedCreatorModeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about whether creator mode is enabled or disabled for an
    # Amazon Q Business application.
    member creator_mode_control : (AWS::QBusiness::CreatorModeControl | ::String), "creatorModeControl", converter: AWS::QBusiness::Converters::CreatorModeControl, required: true

    define_shape_methods
  end

  # The chat orchestration specific admin controls configured for an Amazon
  # Q Business application. Determines whether Amazon Q Business
  # automatically routes chat requests across configured plugins and data
  # sources in your Amazon Q Business application.
  #
  # For more information, see [Chat orchestration
  # settings](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/guardrails-global-controls.html#guardrails-global-orchestration).
  class AppliedOrchestrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about whether chat orchestration is enabled or disabled
    # for an Amazon Q Business application.
    member control : (AWS::QBusiness::OrchestrationControl | ::String), "control", converter: AWS::QBusiness::Converters::OrchestrationControl, required: true

    define_shape_methods
  end

  class AssociatePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # A unique identifier for the policy statement.
    member statement_id : ::String, "statementId", required: true

    # **Required.**
    # The list of Amazon Q Business actions that the ISV is allowed to
    # perform.
    member actions : ::Array(::String), "actions", required: true

    # The conditions that restrict when the permission is effective. These
    # conditions can be used to limit the permission based on specific
    # attributes of the request.
    member conditions : ::Array(AWS::QBusiness::PermissionCondition), "conditions"

    # **Required.**
    # The Amazon Resource Name of the IAM role for the ISV that is being
    # granted permission.
    member principal : ::String, "principal", required: true

    define_shape_methods
  end

  class AssociatePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON representation of the added permission statement.
    member statement : ::String, "statement"

    define_shape_methods
  end

  # Represents a group associated with a given user in the access control
  # system.
  class AssociatedGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the group associated with the user. This is used to
    # identify the group in access control decisions.
    member name : ::String, "name"

    # The type of the associated group. This indicates the scope of the
    # group's applicability.
    member type_ : (AWS::QBusiness::MembershipType | ::String), "type", converter: AWS::QBusiness::Converters::MembershipType

    define_shape_methods
  end

  # Represents an associated user in the access control system.
  class AssociatedUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the associated user. This is used to identify
    # the user in access control decisions.
    member id : ::String, "id"

    # The type of the associated user. This indicates the scope of the
    # user's association.
    member type_ : (AWS::QBusiness::MembershipType | ::String), "type", converter: AWS::QBusiness::Converters::MembershipType

    define_shape_methods
  end

  # An attachment in an Amazon Q Business conversation.
  class Attachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business attachment.
    member attachment_id : ::String, "attachmentId"

    # The identifier of the Amazon Q Business conversation the attachment is
    # associated with.
    member conversation_id : ::String, "conversationId"

    # Filename of the Amazon Q Business attachment.
    member name : ::String, "name"

    # A CopyFromSource containing a reference to the original source of the
    # Amazon Q Business attachment.
    member copy_from : AWS::QBusiness::CopyFromSource::Type, "copyFrom", converter: AWS::QBusiness::CopyFromSource

    # Filetype of the Amazon Q Business attachment.
    member file_type : ::String, "fileType"

    # Size in bytes of the Amazon Q Business attachment.
    member file_size : ::Int32, "fileSize"

    # MD5 checksum of the Amazon Q Business attachment contents.
    member md5chksum : ::String, "md5chksum"

    # The Unix timestamp when the Amazon Q Business attachment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # AttachmentStatus of the Amazon Q Business attachment.
    member status : (AWS::QBusiness::AttachmentStatus | ::String), "status", converter: AWS::QBusiness::Converters::AttachmentStatus

    # ErrorDetail providing information about a Amazon Q Business attachment
    # error.
    member error : AWS::QBusiness::ErrorDetail, "error"

    define_shape_methods
  end

  # This is either a file directly uploaded into a web experience chat or a
  # reference to an existing attachment that is part of a web experience
  # chat.
  class AttachmentInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The contents of the attachment.
    member data : ::Bytes, "data", converter: AWS::JSON::Base64Converter

    # The filename of the attachment.
    member name : ::String, "name"

    # A reference to an existing attachment.
    member copy_from : AWS::QBusiness::CopyFromSource::Type, "copyFrom", converter: AWS::QBusiness::CopyFromSource

    define_shape_methods
  end

  # A file input event activated by a end user request to upload files into
  # their web experience chat.
  class AttachmentInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member attachment : AWS::QBusiness::AttachmentInput, "attachment"

    define_shape_methods
  end

  # The details of a file uploaded during chat.
  class AttachmentOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a file uploaded during chat.
    member name : ::String, "name"

    # The status of a file uploaded during chat.
    member status : (AWS::QBusiness::AttachmentStatus | ::String), "status", converter: AWS::QBusiness::Converters::AttachmentStatus

    # An error associated with a file uploaded during chat.
    member error : AWS::QBusiness::ErrorDetail, "error"

    # The unique identifier of the Amazon Q Business attachment.
    member attachment_id : ::String, "attachmentId"

    # The unique identifier of the Amazon Q Business conversation.
    member conversation_id : ::String, "conversationId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::AttachmentStatus, AttachmentStatus,
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
  )

  # Configuration information for the file upload during chat feature.
  class AttachmentsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Status information about whether file upload functionality is
    # activated or deactivated for your end user.
    member attachments_control_mode : (AWS::QBusiness::AttachmentsControlMode | ::String), "attachmentsControlMode", converter: AWS::QBusiness::Converters::AttachmentsControlMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::AttachmentsControlMode, AttachmentsControlMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Enables filtering of responses based on document attributes or metadata
  # fields.
  class AttributeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Performs a logical `AND` operation on all supplied filters.
    member and_all_filters : ::Array(AWS::QBusiness::AttributeFilter), "andAllFilters"

    # Performs a logical `OR` operation on all supplied filters.
    member or_all_filters : ::Array(AWS::QBusiness::AttributeFilter), "orAllFilters"

    # Performs a logical `NOT` operation on all supplied filters.
    member not_filter : AWS::QBusiness::AttributeFilter, "notFilter"

    # Performs an equals operation on two document attributes or metadata
    # fields. Supported for the following [document attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue`, `longValue`, `stringListValue` and `stringValue`.
    member equals_to : AWS::QBusiness::DocumentAttribute, "equalsTo"

    # Returns `true` when a document contains all the specified document
    # attributes or metadata fields. Supported for the following [document
    # attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `stringListValue`.
    member contains_all : AWS::QBusiness::DocumentAttribute, "containsAll"

    # Returns `true` when a document contains any of the specified document
    # attributes or metadata fields. Supported for the following [document
    # attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `stringListValue`.
    member contains_any : AWS::QBusiness::DocumentAttribute, "containsAny"

    # Performs a greater than operation on two document attributes or
    # metadata fields. Supported for the following [document attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue` and `longValue`.
    member greater_than : AWS::QBusiness::DocumentAttribute, "greaterThan"

    # Performs a greater or equals than operation on two document attributes
    # or metadata fields. Supported for the following [document attribute
    # value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue` and `longValue`.
    member greater_than_or_equals : AWS::QBusiness::DocumentAttribute, "greaterThanOrEquals"

    # Performs a less than operation on two document attributes or metadata
    # fields. Supported for the following [document attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue` and `longValue`.
    member less_than : AWS::QBusiness::DocumentAttribute, "lessThan"

    # Performs a less than or equals operation on two document attributes or
    # metadata fields.Supported for the following [document attribute value
    # type](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue` and `longValue`.
    member less_than_or_equals : AWS::QBusiness::DocumentAttribute, "lessThanOrEquals"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::AttributeType, AttributeType,
    {String, "STRING", ""},
    {StringList, "STRING_LIST", ""},
    {Number, "NUMBER", ""},
    {Date, "DATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::AttributeValueOperator, AttributeValueOperator,
    {Delete, "DELETE", ""},
  )

  # Configuration settings for audio content extraction and processing.
  class AudioExtractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of audio extraction (ENABLED or DISABLED) for processing
    # audio content from files.
    member audio_extraction_status : (AWS::QBusiness::AudioExtractionStatus | ::String), "audioExtractionStatus", converter: AWS::QBusiness::Converters::AudioExtractionStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::AudioExtractionStatus, AudioExtractionStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::AudioExtractionType, AudioExtractionType,
    {Transcript, "TRANSCRIPT", ""},
    {Summary, "SUMMARY", ""},
  )

  # Details about an audio source, including its identifier, format, and
  # time information.
  class AudioSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for the audio media file.
    member media_id : ::String, "mediaId"

    # The MIME type of the audio file (e.g., audio/mp3, audio/wav).
    member media_mime_type : ::String, "mediaMimeType"

    # The starting timestamp in milliseconds for the relevant audio segment.
    member start_time_milliseconds : ::Int64, "startTimeMilliseconds"

    # The ending timestamp in milliseconds for the relevant audio segment.
    member end_time_milliseconds : ::Int64, "endTimeMilliseconds"

    # The type of audio extraction performed on the content.
    member audio_extraction_type : (AWS::QBusiness::AudioExtractionType | ::String), "audioExtractionType", converter: AWS::QBusiness::Converters::AudioExtractionType

    define_shape_methods
  end

  # A request made by Amazon Q Business to a third paty authentication
  # server to authenticate a custom plugin user.
  class AuthChallengeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL sent by Amazon Q Business to the third party authentication
    # server to authenticate a custom plugin user through an OAuth protocol.
    member authorization_url : ::String, "authorizationUrl", required: true

    define_shape_methods
  end

  # An authentication verification event activated by an end user request to
  # use a custom plugin.
  class AuthChallengeRequestEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL sent by Amazon Q Business to a third party authentication
    # server in response to an authentication verification event activated
    # by an end user request to use a custom plugin.
    member authorization_url : ::String, "authorizationUrl", required: true

    define_shape_methods
  end

  # Contains details of the authentication information received from a third
  # party authentication server in response to an authentication challenge.
  class AuthChallengeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mapping of key-value pairs in an authentication challenge
    # response.
    member response_map : ::Hash(::String, ::String), "responseMap", required: true

    define_shape_methods
  end

  # An authentication verification event response by a third party
  # authentication server to Amazon Q Business.
  class AuthChallengeResponseEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mapping of key-value pairs in an authentication challenge
    # response.
    member response_map : ::Hash(::String, ::String), "responseMap", required: true

    define_shape_methods
  end

  # Subscription configuration information for an Amazon Q Business
  # application using IAM identity federation for user management.
  class AutoSubscriptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describes whether automatic subscriptions are enabled for an Amazon Q
    # Business application using IAM identity federation for user
    # management.
    member auto_subscribe : (AWS::QBusiness::AutoSubscriptionStatus | ::String), "autoSubscribe", converter: AWS::QBusiness::Converters::AutoSubscriptionStatus, required: true

    # Describes the default subscription type assigned to an Amazon Q
    # Business application using IAM identity federation for user
    # management. If the value for `autoSubscribe` is set to `ENABLED` you
    # must select a value for this field.
    member default_subscription_type : (AWS::QBusiness::SubscriptionType | ::String), "defaultSubscriptionType", converter: AWS::QBusiness::Converters::SubscriptionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::AutoSubscriptionStatus, AutoSubscriptionStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about the basic authentication credentials used to configure
  # a plugin.
  class BasicAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Secrets Manager secret that stores the basic
    # authentication credentials used for plugin configuration..
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The ARN of an IAM role used by Amazon Q Business to access the basic
    # authentication credentials stored in a Secrets Manager secret.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  class BatchDeleteDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business index that contains the
    # documents to delete.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # Documents deleted from the Amazon Q Business index.
    member documents : ::Array(AWS::QBusiness::DeleteDocument), "documents", required: true

    # The identifier of the data source sync during which the documents were
    # deleted.
    member data_source_sync_id : ::String, "dataSourceSyncId"

    define_shape_methods
  end

  class BatchDeleteDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of documents that couldn't be removed from the Amazon Q
    # Business index. Each entry contains an error message that indicates
    # why the document couldn't be removed from the index.
    member failed_documents : ::Array(AWS::QBusiness::FailedDocument), "failedDocuments"

    define_shape_methods
  end

  class BatchPutDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business index to add the documents to.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # One or more documents to add to the index.
    #
    # **Important:**
    #
    # Ensure that the name of your document doesn't contain any confidential
    # information. Amazon Q Business returns document names in chat
    # responses and citations when relevant.
    member documents : ::Array(AWS::QBusiness::Document), "documents", required: true

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access your S3 bucket.
    member role_arn : ::String, "roleArn"

    # The identifier of the data source sync during which the documents were
    # added.
    member data_source_sync_id : ::String, "dataSourceSyncId"

    define_shape_methods
  end

  class BatchPutDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of documents that were not added to the Amazon Q Business index
    # because the document failed a validation check. Each document contains
    # an error message that indicates why the document couldn't be added to
    # the index.
    member failed_documents : ::Array(AWS::QBusiness::FailedDocument), "failedDocuments"

    define_shape_methods
  end

  # Provides information about the phrases blocked from chat by your chat
  # control configuration.
  class BlockedPhrasesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of phrases blocked from a Amazon Q Business web experience
    # chat.
    #
    # **Note:**
    #
    # Each phrase can contain a maximum of 36 characters. The list can
    # contain a maximum of 20 phrases.
    member blocked_phrases : ::Array(::String), "blockedPhrases"

    # The configured custom message displayed to an end user informing them
    # that they've used a blocked phrase during chat.
    member system_message_override : ::String, "systemMessageOverride"

    define_shape_methods
  end

  # Updates a blocked phrases configuration in your Amazon Q Business
  # application.
  class BlockedPhrasesConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Creates or updates a blocked phrases configuration in your Amazon Q
    # Business application.
    member blocked_phrases_to_create_or_update : ::Array(::String), "blockedPhrasesToCreateOrUpdate"

    # Deletes a blocked phrases configuration in your Amazon Q Business
    # application.
    member blocked_phrases_to_delete : ::Array(::String), "blockedPhrasesToDelete"

    # The configured custom message displayed to your end user when they use
    # blocked phrase during chat.
    member system_message_override : ::String, "systemMessageOverride"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::BrowserExtension, BrowserExtension,
    {Firefox, "FIREFOX", ""},
    {Chrome, "CHROME", ""},
  )

  # The container for browser extension configuration for an Amazon Q
  # Business web experience.
  class BrowserExtensionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the browser extensions allowed for your Amazon Q web
    # experience.
    #
    # - `CHROME` — Enables the extension for Chromium-based browsers
    #   (Google Chrome, Microsoft Edge, Opera, etc.).
    # - `FIREFOX` — Enables the extension for Mozilla Firefox.
    # - `CHROME` and `FIREFOX` — Enable the extension for Chromium-based
    #   browsers and Mozilla Firefox.
    member enabled_browser_extensions : ::Array((AWS::QBusiness::BrowserExtension | ::String)), "enabledBrowserExtensions", converter: ::JSON::ArrayConverter(AWS::QBusiness::Converters::BrowserExtension), required: true

    define_shape_methods
  end

  class CancelSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application for which the
    # subscription is being cancelled.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business subscription being cancelled.
    member subscription_id : ::String, "subscriptionId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriptionId"}

    define_shape_methods
  end

  class CancelSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Q Business subscription
    # being cancelled.
    member subscription_arn : ::String, "subscriptionArn"

    # The type of your current Amazon Q Business subscription.
    member current_subscription : AWS::QBusiness::SubscriptionDetails, "currentSubscription"

    # The type of the Amazon Q Business subscription for the next month.
    member next_subscription : AWS::QBusiness::SubscriptionDetails, "nextSubscription"

    define_shape_methods
  end

  class ChatRequest
    include ::JSON::Serializable

    # **Required.**
    # The identifier of the Amazon Q Business application linked to a
    # streaming Amazon Q Business conversation.
    @[::JSON::Field(key: "applicationId", ignore_serialize: true)]
    @application_id : ::String? = nil
    define_field_accessors(application_id, ::String)

    # The identifier of the user attached to the chat input.
    @[::JSON::Field(key: "userId", ignore_serialize: true)]
    @user_id : ::String? = nil
    define_field_accessors(user_id, ::String)

    # The group names that a user associated with the chat input belongs to.
    @[::JSON::Field(key: "userGroups", ignore_serialize: true)]
    @user_groups : ::Array(::String)? = nil
    define_field_accessors(user_groups, ::Array(::String))

    # The identifier of the Amazon Q Business conversation.
    @[::JSON::Field(key: "conversationId", ignore_serialize: true)]
    @conversation_id : ::String? = nil
    define_field_accessors(conversation_id, ::String)

    # The identifier used to associate a user message with a AI generated
    # response.
    @[::JSON::Field(key: "parentMessageId", ignore_serialize: true)]
    @parent_message_id : ::String? = nil
    define_field_accessors(parent_message_id, ::String)

    # A token that you provide to identify the chat input.
    @[::JSON::Field(key: "clientToken", ignore_serialize: true)]
    @client_token : ::String? = nil
    define_field_accessors(client_token, ::String)

    # The streaming input for the `Chat` API.
    @[::JSON::Field(key: "inputStream", ignore: true)]
    @input_stream : ::AWS::Core::EventStream::EventStream(AWS::QBusiness::ChatInputStream::Type)? = nil
    define_field_accessors(input_stream, ::AWS::Core::EventStream::EventStream(AWS::QBusiness::ChatInputStream::Type))

    def initialize(
      @application_id : ::String? = nil,
      @user_id : ::String? = nil,
      @user_groups : ::Array(::String)? = nil,
      @conversation_id : ::String? = nil,
      @parent_message_id : ::String? = nil,
      @client_token : ::String? = nil,
      @input_stream : ::AWS::Core::EventStream::EventStream(AWS::QBusiness::ChatInputStream::Type)? = nil,
    )
    end

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def make_headers
      HTTP::Headers.new
    end

    def make_params
      params = URI::Params.new
      __user_id = @user_id
      params.add("userId", AWS::Core::HttpField.to_query(__user_id)) unless __user_id.nil?
      __user_groups = @user_groups
      __user_groups.try &.each do |__elem|
        params.add("userGroups", AWS::Core::HttpField.to_query(__elem))
      end
      __conversation_id = @conversation_id
      params.add("conversationId", AWS::Core::HttpField.to_query(__conversation_id)) unless __conversation_id.nil?
      __parent_message_id = @parent_message_id
      params.add("parentMessageId", AWS::Core::HttpField.to_query(__parent_message_id)) unless __parent_message_id.nil?
      __client_token = @client_token
      params.add("clientToken", AWS::Core::HttpField.to_query(__client_token)) unless __client_token.nil?
      params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("ChatRequest", "application_id") if @application_id.nil?
      @input_stream.try do |__v0|
        __v0.try do |__u1|
          case __u1
          when AWS::QBusiness::ChatInputStream::Variants::ConfigurationEvent
            __u1.value.validate!
          when AWS::QBusiness::ChatInputStream::Variants::TextEvent
            __u1.value.validate!
          when AWS::QBusiness::ChatInputStream::Variants::AttachmentEvent
            __u1.value.validate!
          when AWS::QBusiness::ChatInputStream::Variants::ActionExecutionEvent
            __u1.value.validate!
          when AWS::QBusiness::ChatInputStream::Variants::EndOfInputEvent
            __u1.value.validate!
          when AWS::QBusiness::ChatInputStream::Variants::AuthChallengeResponseEvent
            __u1.value.validate!
          end
        end
      end
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.input_stream = (payload_body = response.body) && !payload_body.empty? ? AWS::QBusiness::ChatInputStream.from_json(payload_body) : nil
      result
    end
  end

  # The streaming input for the `Chat` API.
  module ChatInputStream
    module Readers
      define_variant_readers(
        {as_configuration_event, Variants::ConfigurationEvent, AWS::QBusiness::ConfigurationEvent},
        {as_text_event, Variants::TextEvent, AWS::QBusiness::TextInputEvent},
        {as_attachment_event, Variants::AttachmentEvent, AWS::QBusiness::AttachmentInputEvent},
        {as_action_execution_event, Variants::ActionExecutionEvent, AWS::QBusiness::ActionExecutionEvent},
        {as_end_of_input_event, Variants::EndOfInputEvent, AWS::QBusiness::EndOfInputEvent},
        {as_auth_challenge_response_event, Variants::AuthChallengeResponseEvent, AWS::QBusiness::AuthChallengeResponseEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A configuration event activated by an end user request to select a
      # specific chat mode.
      class ConfigurationEvent
        getter value : AWS::QBusiness::ConfigurationEvent

        def initialize(@value : AWS::QBusiness::ConfigurationEvent)
        end

        include Readers
        override_variant_reader(as_configuration_event, AWS::QBusiness::ConfigurationEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::ConfigurationEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about the payload of the `ChatInputStream` event
      # containing the end user message input.
      class TextEvent
        getter value : AWS::QBusiness::TextInputEvent

        def initialize(@value : AWS::QBusiness::TextInputEvent)
        end

        include Readers
        override_variant_reader(as_text_event, AWS::QBusiness::TextInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::TextInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A request by an end user to upload a file during chat.
      class AttachmentEvent
        getter value : AWS::QBusiness::AttachmentInputEvent

        def initialize(@value : AWS::QBusiness::AttachmentInputEvent)
        end

        include Readers
        override_variant_reader(as_attachment_event, AWS::QBusiness::AttachmentInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::AttachmentInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A request from an end user to perform an Amazon Q Business plugin
      # action.
      class ActionExecutionEvent
        getter value : AWS::QBusiness::ActionExecutionEvent

        def initialize(@value : AWS::QBusiness::ActionExecutionEvent)
        end

        include Readers
        override_variant_reader(as_action_execution_event, AWS::QBusiness::ActionExecutionEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::ActionExecutionEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The end of the streaming input for the `Chat` API.
      class EndOfInputEvent
        getter value : AWS::QBusiness::EndOfInputEvent

        def initialize(@value : AWS::QBusiness::EndOfInputEvent)
        end

        include Readers
        override_variant_reader(as_end_of_input_event, AWS::QBusiness::EndOfInputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::EndOfInputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An authentication verification event response by a third party
      # authentication server to Amazon Q Business.
      class AuthChallengeResponseEvent
        getter value : AWS::QBusiness::AuthChallengeResponseEvent

        def initialize(@value : AWS::QBusiness::AuthChallengeResponseEvent)
        end

        include Readers
        override_variant_reader(as_auth_challenge_response_event, AWS::QBusiness::AuthChallengeResponseEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::AuthChallengeResponseEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ConfigurationEvent | Variants::TextEvent | Variants::AttachmentEvent | Variants::ActionExecutionEvent | Variants::EndOfInputEvent | Variants::AuthChallengeResponseEvent | Unknown

    define_variant_factories(
      {configuration_event, ConfigurationEvent, AWS::QBusiness::ConfigurationEvent},
      {text_event, TextEvent, AWS::QBusiness::TextInputEvent},
      {attachment_event, AttachmentEvent, AWS::QBusiness::AttachmentInputEvent},
      {action_execution_event, ActionExecutionEvent, AWS::QBusiness::ActionExecutionEvent},
      {end_of_input_event, EndOfInputEvent, AWS::QBusiness::EndOfInputEvent},
      {auth_challenge_response_event, AuthChallengeResponseEvent, AWS::QBusiness::AuthChallengeResponseEvent},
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
                 when "configurationEvent"         then Variants::ConfigurationEvent.new(pull)
                 when "textEvent"                  then Variants::TextEvent.new(pull)
                 when "attachmentEvent"            then Variants::AttachmentEvent.new(pull)
                 when "actionExecutionEvent"       then Variants::ActionExecutionEvent.new(pull)
                 when "endOfInputEvent"            then Variants::EndOfInputEvent.new(pull)
                 when "authChallengeResponseEvent" then Variants::AuthChallengeResponseEvent.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChatInputStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChatInputStream",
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
              in Variants::ConfigurationEvent         then "configurationEvent"
              in Variants::TextEvent                  then "textEvent"
              in Variants::AttachmentEvent            then "attachmentEvent"
              in Variants::ActionExecutionEvent       then "actionExecutionEvent"
              in Variants::EndOfInputEvent            then "endOfInputEvent"
              in Variants::AuthChallengeResponseEvent then "authChallengeResponseEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::ChatInputStream::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::ChatInputStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::ChatInputStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::ChatInputStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::ChatInputStream.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ChatMode, ChatMode,
    {RetrievalMode, "RETRIEVAL_MODE", ""},
    {CreatorMode, "CREATOR_MODE", ""},
    {PluginMode, "PLUGIN_MODE", ""},
  )

  # Configuration information for Amazon Q Business conversation modes.
  #
  # For more information, see [Admin controls and
  # guardrails](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/guardrails.html)
  # and [Conversation
  # settings](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/using-web-experience.html#chat-source-scope).
  module ChatModeConfiguration
    module Readers
      define_variant_readers(
        {as_plugin_configuration, Variants::PluginConfiguration, AWS::QBusiness::PluginConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration information required to invoke chat in `PLUGIN_MODE`.
      class PluginConfiguration
        getter value : AWS::QBusiness::PluginConfiguration

        def initialize(@value : AWS::QBusiness::PluginConfiguration)
        end

        include Readers
        override_variant_reader(as_plugin_configuration, AWS::QBusiness::PluginConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::PluginConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PluginConfiguration | Unknown

    define_variant_factories(
      {plugin_configuration, PluginConfiguration, AWS::QBusiness::PluginConfiguration},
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
                 when "pluginConfiguration" then Variants::PluginConfiguration.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChatModeConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChatModeConfiguration",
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
              in Variants::PluginConfiguration then "pluginConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::ChatModeConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::ChatModeConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::ChatModeConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::ChatModeConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::ChatModeConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class ChatResponse
    include ::JSON::Serializable

    # The streaming output for the `Chat` API.
    @[::JSON::Field(key: "outputStream", ignore: true)]
    @output_stream : ::AWS::Core::EventStream::EventStream(AWS::QBusiness::ChatOutputStream::Type)? = nil
    define_field_accessors(output_stream, ::AWS::Core::EventStream::EventStream(AWS::QBusiness::ChatOutputStream::Type))

    def initialize(
      @output_stream : ::AWS::Core::EventStream::EventStream(AWS::QBusiness::ChatOutputStream::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::QBusiness::ChatOutputStream::Type)) : self
      result = new
      result.output_stream = event_stream
      result
    end
  end

  # The streaming output for the `Chat` API.
  module ChatOutputStream
    module Readers
      define_variant_readers(
        {as_text_event, Variants::TextEvent, AWS::QBusiness::TextOutputEvent},
        {as_metadata_event, Variants::MetadataEvent, AWS::QBusiness::MetadataEvent},
        {as_action_review_event, Variants::ActionReviewEvent, AWS::QBusiness::ActionReviewEvent},
        {as_failed_attachment_event, Variants::FailedAttachmentEvent, AWS::QBusiness::FailedAttachmentEvent},
        {as_auth_challenge_request_event, Variants::AuthChallengeRequestEvent, AWS::QBusiness::AuthChallengeRequestEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about the payload of the `ChatOutputStream` event
      # containing the AI-generated message output.
      class TextEvent
        getter value : AWS::QBusiness::TextOutputEvent

        def initialize(@value : AWS::QBusiness::TextOutputEvent)
        end

        include Readers
        override_variant_reader(as_text_event, AWS::QBusiness::TextOutputEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::TextOutputEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A metadata event for a AI-generated text output message in a Amazon Q
      # Business conversation.
      class MetadataEvent
        getter value : AWS::QBusiness::MetadataEvent

        def initialize(@value : AWS::QBusiness::MetadataEvent)
        end

        include Readers
        override_variant_reader(as_metadata_event, AWS::QBusiness::MetadataEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::MetadataEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A request from Amazon Q Business to the end user for information
      # Amazon Q Business needs to successfully complete a requested plugin
      # action.
      class ActionReviewEvent
        getter value : AWS::QBusiness::ActionReviewEvent

        def initialize(@value : AWS::QBusiness::ActionReviewEvent)
        end

        include Readers
        override_variant_reader(as_action_review_event, AWS::QBusiness::ActionReviewEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::ActionReviewEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A failed file upload event during a web experience chat.
      class FailedAttachmentEvent
        getter value : AWS::QBusiness::FailedAttachmentEvent

        def initialize(@value : AWS::QBusiness::FailedAttachmentEvent)
        end

        include Readers
        override_variant_reader(as_failed_attachment_event, AWS::QBusiness::FailedAttachmentEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::FailedAttachmentEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An authentication verification event activated by an end user request
      # to use a custom plugin.
      class AuthChallengeRequestEvent
        getter value : AWS::QBusiness::AuthChallengeRequestEvent

        def initialize(@value : AWS::QBusiness::AuthChallengeRequestEvent)
        end

        include Readers
        override_variant_reader(as_auth_challenge_request_event, AWS::QBusiness::AuthChallengeRequestEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::AuthChallengeRequestEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextEvent | Variants::MetadataEvent | Variants::ActionReviewEvent | Variants::FailedAttachmentEvent | Variants::AuthChallengeRequestEvent | Unknown

    define_variant_factories(
      {text_event, TextEvent, AWS::QBusiness::TextOutputEvent},
      {metadata_event, MetadataEvent, AWS::QBusiness::MetadataEvent},
      {action_review_event, ActionReviewEvent, AWS::QBusiness::ActionReviewEvent},
      {failed_attachment_event, FailedAttachmentEvent, AWS::QBusiness::FailedAttachmentEvent},
      {auth_challenge_request_event, AuthChallengeRequestEvent, AWS::QBusiness::AuthChallengeRequestEvent},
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
                 when "textEvent"                 then Variants::TextEvent.new(pull)
                 when "metadataEvent"             then Variants::MetadataEvent.new(pull)
                 when "actionReviewEvent"         then Variants::ActionReviewEvent.new(pull)
                 when "failedAttachmentEvent"     then Variants::FailedAttachmentEvent.new(pull)
                 when "authChallengeRequestEvent" then Variants::AuthChallengeRequestEvent.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ChatOutputStream",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ChatOutputStream",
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
              in Variants::TextEvent                 then "textEvent"
              in Variants::MetadataEvent             then "metadataEvent"
              in Variants::ActionReviewEvent         then "actionReviewEvent"
              in Variants::FailedAttachmentEvent     then "failedAttachmentEvent"
              in Variants::AuthChallengeRequestEvent then "authChallengeRequestEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::ChatOutputStream::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::ChatOutputStream.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::ChatOutputStream.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::ChatOutputStream.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::ChatOutputStream.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration details that define how Amazon Q Business generates and
  # formats responses to user queries in chat interactions. This
  # configuration allows administrators to customize response
  # characteristics to meet specific organizational needs and communication
  # standards.
  class ChatResponseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for your chat response configuration settings,
    # used to reference and manage the configuration within the Amazon Q
    # Business service.
    member chat_response_configuration_id : ::String, "chatResponseConfigurationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the chat response configuration,
    # which uniquely identifies the resource across all Amazon Web Services
    # services and accounts.
    member chat_response_configuration_arn : ::String, "chatResponseConfigurationArn", required: true

    # **Required.**
    # A human-readable name for the chat response configuration, making it
    # easier to identify and manage multiple configurations within an
    # organization.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The current status of the chat response configuration, indicating
    # whether it is active, pending, or in another state that affects its
    # availability for use in chat interactions.
    member status : (AWS::QBusiness::ChatResponseConfigurationStatus | ::String), "status", converter: AWS::QBusiness::Converters::ChatResponseConfigurationStatus, required: true

    # A summary of the response configuration settings, providing a concise
    # overview of the key parameters that define how responses are generated
    # and formatted.
    member response_configuration_summary : ::String, "responseConfigurationSummary"

    # The timestamp indicating when the chat response configuration was
    # initially created, useful for tracking the lifecycle of configuration
    # resources.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp indicating when the chat response configuration was last
    # modified, helping administrators track changes and maintain version
    # awareness.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Detailed information about a chat response configuration, including
  # comprehensive settings and parameters that define how Amazon Q Business
  # generates and formats responses.
  class ChatResponseConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of specific response configuration settings that
    # collectively define how responses are generated, formatted, and
    # presented to users in chat interactions.
    member response_configurations : ::Hash((AWS::QBusiness::ResponseConfigurationType | ::String), AWS::QBusiness::ResponseConfiguration), "responseConfigurations", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::QBusiness::ResponseConfigurationType, AWS::JSON::IdentityConverter(AWS::QBusiness::ResponseConfiguration))

    # A summary of the response configuration details, providing a concise
    # overview of the key parameters and settings that define the response
    # generation behavior.
    member response_configuration_summary : ::String, "responseConfigurationSummary"

    # The current status of the chat response configuration, indicating
    # whether it is active, pending, or in another state that affects its
    # availability for use.
    member status : (AWS::QBusiness::ChatResponseConfigurationStatus | ::String), "status", converter: AWS::QBusiness::Converters::ChatResponseConfigurationStatus

    member error : AWS::QBusiness::ErrorDetail, "error"

    # The timestamp indicating when the detailed chat response configuration
    # was last modified, helping administrators track changes and maintain
    # version awareness.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ChatResponseConfigurationStatus, ChatResponseConfigurationStatus,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Failed, "FAILED", ""},
    {Active, "ACTIVE", ""},
  )

  class ChatSyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application linked to the
    # Amazon Q Business conversation.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The identifier of the user attached to the chat input.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # The group names that a user associated with the chat input belongs to.
    member user_groups : ::Array(::String), "userGroups", ignore_serialize: true, http: {location: :query, wire: "userGroups", list: true}

    # A end user message in a conversation.
    member user_message : ::String, "userMessage"

    # A list of files uploaded directly during chat. You can upload a
    # maximum of 5 files of upto 10 MB each.
    member attachments : ::Array(AWS::QBusiness::AttachmentInput), "attachments"

    # A request from an end user to perform an Amazon Q Business plugin
    # action.
    member action_execution : AWS::QBusiness::ActionExecution, "actionExecution"

    # An authentication verification event response by a third party
    # authentication server to Amazon Q Business.
    member auth_challenge_response : AWS::QBusiness::AuthChallengeResponse, "authChallengeResponse"

    # The identifier of the Amazon Q Business conversation.
    member conversation_id : ::String, "conversationId"

    # The identifier of the previous system message in a conversation.
    member parent_message_id : ::String, "parentMessageId"

    # Enables filtering of Amazon Q Business web experience responses based
    # on document attributes or metadata fields.
    member attribute_filter : AWS::QBusiness::AttributeFilter, "attributeFilter"

    # The `chatMode` parameter determines the chat modes available to Amazon
    # Q Business users:
    #
    # - `RETRIEVAL_MODE` - If you choose this mode, Amazon Q generates
    #   responses solely from the data sources connected and indexed by the
    #   application. If an answer is not found in the data sources or there
    #   are no data sources available, Amazon Q will respond with a "*No
    #   Answer Found*" message, unless LLM knowledge has been enabled. In
    #   that case, Amazon Q will generate a response from the LLM knowledge
    # - `CREATOR_MODE` - By selecting this mode, you can choose to generate
    #   responses only from the LLM knowledge. You can also attach files and
    #   have Amazon Q generate a response based on the data in those files.
    #   If the attached files do not contain an answer for the query, Amazon
    #   Q will automatically fall back to generating a response from the LLM
    #   knowledge.
    # - `PLUGIN_MODE` - By selecting this mode, users can choose to use
    #   plugins in chat to get their responses.
    #
    # **Note:**
    #
    # If none of the modes are selected, Amazon Q will only respond using
    # the information from the attached files.
    #
    # For more information, see [Admin controls and
    # guardrails](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/guardrails.html),
    # [Plugins](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/plugins.html),
    # and [Response
    # sources](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/using-web-experience.html#chat-source-scope).
    member chat_mode : (AWS::QBusiness::ChatMode | ::String), "chatMode", converter: AWS::QBusiness::Converters::ChatMode

    # The chat mode configuration for an Amazon Q Business application.
    member chat_mode_configuration : AWS::QBusiness::ChatModeConfiguration::Type, "chatModeConfiguration", converter: AWS::QBusiness::ChatModeConfiguration

    # A token that you provide to identify a chat request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ChatSyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business conversation.
    member conversation_id : ::String, "conversationId"

    # An AI-generated message in a conversation.
    member system_message : ::String, "systemMessage"

    # The identifier of an Amazon Q Business AI generated message within the
    # conversation.
    member system_message_id : ::String, "systemMessageId"

    # The identifier of an Amazon Q Business end user text input message
    # within the conversation.
    member user_message_id : ::String, "userMessageId"

    # A request from Amazon Q Business to the end user for information
    # Amazon Q Business needs to successfully complete a requested plugin
    # action.
    member action_review : AWS::QBusiness::ActionReview, "actionReview"

    # An authentication verification event activated by an end user request
    # to use a custom plugin.
    member auth_challenge_request : AWS::QBusiness::AuthChallengeRequest, "authChallengeRequest"

    # The source documents used to generate the conversation response.
    member source_attributions : ::Array(AWS::QBusiness::SourceAttribution?), "sourceAttributions"

    # A list of files which failed to upload during chat.
    member failed_attachments : ::Array(AWS::QBusiness::AttachmentOutput), "failedAttachments"

    define_shape_methods
  end

  class CheckDocumentAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the application. This is required to identify
    # the specific Amazon Q Business application context for the document
    # access check.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the index. Used to locate the correct index
    # within the application where the document is stored.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # The unique identifier of the user. Used to check the access
    # permissions for this specific user against the document's ACL.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # **Required.**
    # The unique identifier of the document. Specifies which document's
    # access permissions are being checked.
    member document_id : ::String, "documentId", ignore_serialize: true, required: true, http: {location: :label, wire: "documentId"}

    # The unique identifier of the data source. Identifies the specific data
    # source from which the document originates. Should not be used when a
    # document is uploaded directly with BatchPutDocument, as no
    # dataSourceId is available or necessary.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, http: {location: :query, wire: "dataSourceId"}

    define_shape_methods
  end

  class CheckDocumentAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of groups the user is part of for the specified data source.
    # Each group has a name and type.
    member user_groups : ::Array(AWS::QBusiness::AssociatedGroup), "userGroups"

    # An array of aliases associated with the user. This includes both
    # global and local aliases, each with a name and type.
    member user_aliases : ::Array(AWS::QBusiness::AssociatedUser), "userAliases"

    # A boolean value indicating whether the specified user has access to
    # the document, either direct access or transitive access via groups and
    # aliases attached to the document.
    member has_access : ::Bool, "hasAccess"

    # The Access Control List (ACL) associated with the document. Includes
    # allowlist and denylist conditions that determine user access.
    member document_acl : AWS::QBusiness::DocumentAcl, "documentAcl"

    define_shape_methods
  end

  # A configuration event activated by an end user request to select a
  # specific chat mode.
  class ConfigurationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The chat modes available to an Amazon Q Business end user.
    #
    # - `RETRIEVAL_MODE` - The default chat mode for an Amazon Q Business
    #   application. When this mode is enabled, Amazon Q Business generates
    #   responses only from data sources connected to an Amazon Q Business
    #   application.
    # - `CREATOR_MODE` - By selecting this mode, users can choose to
    #   generate responses only from the LLM knowledge, without consulting
    #   connected data sources, for a chat request.
    # - `PLUGIN_MODE` - By selecting this mode, users can choose to use
    #   plugins in chat.
    #
    # For more information, see [Admin controls and
    # guardrails](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/guardrails.html),
    # [Plugins](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/plugins.html),
    # and [Conversation
    # settings](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/using-web-experience.html#chat-source-scope).
    member chat_mode : (AWS::QBusiness::ChatMode | ::String), "chatMode", converter: AWS::QBusiness::Converters::ChatMode

    member chat_mode_configuration : AWS::QBusiness::ChatModeConfiguration::Type, "chatModeConfiguration", converter: AWS::QBusiness::ChatModeConfiguration

    member attribute_filter : AWS::QBusiness::AttributeFilter, "attributeFilter"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message describing a `ConflictException`.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # You are trying to perform an action that conflicts with the current
  # status of your resource. Fix any inconsistencies with your resources and
  # try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # A rule for configuring how Amazon Q Business responds when it encounters
  # a a blocked topic. You can configure a custom message to inform your end
  # users that they have asked about a restricted topic and suggest any next
  # steps they should take.
  class ContentBlockerRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configured custom message displayed to an end user informing them
    # that they've used a blocked phrase during chat.
    member system_message_override : ::String, "systemMessageOverride"

    define_shape_methods
  end

  # Rules for retrieving content from data sources connected to a Amazon Q
  # Business application for a specific topic control configuration.
  class ContentRetrievalRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies data sources in a Amazon Q Business application to use for
    # content generation.
    member eligible_data_sources : ::Array(AWS::QBusiness::EligibleDataSource), "eligibleDataSources"

    define_shape_methods
  end

  # Specifies the source of content to search in.
  module ContentSource
    module Readers
      define_variant_readers(
        {as_retriever, Variants::Retriever, AWS::QBusiness::RetrieverContentSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The retriever to use as the content source.
      class Retriever
        getter value : AWS::QBusiness::RetrieverContentSource

        def initialize(@value : AWS::QBusiness::RetrieverContentSource)
        end

        include Readers
        override_variant_reader(as_retriever, AWS::QBusiness::RetrieverContentSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::RetrieverContentSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Retriever | Unknown

    define_variant_factories(
      {retriever, Retriever, AWS::QBusiness::RetrieverContentSource},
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
                 when "retriever" then Variants::Retriever.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContentSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContentSource",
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
              in Variants::Retriever then "retriever"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::ContentSource::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::ContentSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::ContentSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::ContentSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::ContentSource.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ContentType, ContentType,
    {Pdf, "PDF", ""},
    {Html, "HTML", ""},
    {MsWord, "MS_WORD", ""},
    {PlainText, "PLAIN_TEXT", ""},
    {Ppt, "PPT", ""},
    {Rtf, "RTF", ""},
    {Xml, "XML", ""},
    {Xslt, "XSLT", ""},
    {MsExcel, "MS_EXCEL", ""},
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
    {Md, "MD", ""},
  )

  # A conversation in an Amazon Q Business application.
  class Conversation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business conversation.
    member conversation_id : ::String, "conversationId"

    # The title of the conversation.
    member title : ::String, "title"

    # The start time of the conversation.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The source reference for an existing attachment in an existing
  # conversation.
  class ConversationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business conversation.
    member conversation_id : ::String, "conversationId", required: true

    # **Required.**
    # The unique identifier of the Amazon Q Business attachment.
    member attachment_id : ::String, "attachmentId", required: true

    define_shape_methods
  end

  # The source reference for an existing attachment.
  module CopyFromSource
    module Readers
      define_variant_readers(
        {as_conversation, Variants::Conversation, AWS::QBusiness::ConversationSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A reference to an attachment in an existing conversation.
      class Conversation
        getter value : AWS::QBusiness::ConversationSource

        def initialize(@value : AWS::QBusiness::ConversationSource)
        end

        include Readers
        override_variant_reader(as_conversation, AWS::QBusiness::ConversationSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::ConversationSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Conversation | Unknown

    define_variant_factories(
      {conversation, Conversation, AWS::QBusiness::ConversationSource},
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
                 when "conversation" then Variants::Conversation.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CopyFromSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CopyFromSource",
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
              in Variants::Conversation then "conversation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::CopyFromSource::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::CopyFromSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::CopyFromSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::CopyFromSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::CopyFromSource.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateAnonymousWebExperienceUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application environment
    # attached to the web experience.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the web experience.
    member web_experience_id : ::String, "webExperienceId", ignore_serialize: true, required: true, http: {location: :label, wire: "webExperienceId"}

    # The duration of the session associated with the unique URL for the web
    # experience.
    member session_duration_in_minutes : ::Int32, "sessionDurationInMinutes"

    define_shape_methods
  end

  class CreateAnonymousWebExperienceUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique URL for accessing the web experience.
    #
    # **Important:**
    #
    # This URL can only be used once and must be used within 5 minutes after
    # it's generated.
    member anonymous_url : ::String, "anonymousUrl"

    define_shape_methods
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the Amazon Q Business application.
    member display_name : ::String, "displayName", required: true

    # The Amazon Resource Name (ARN) of an IAM role with permissions to
    # access your Amazon CloudWatch logs and metrics. If this property is
    # not specified, Amazon Q Business will create a [service linked role
    # (SLR)](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/using-service-linked-roles.html#slr-permissions)
    # and use it as the application's role.
    member role_arn : ::String, "roleArn"

    # The authentication type being used by a Amazon Q Business application.
    member identity_type : (AWS::QBusiness::IdentityType | ::String), "identityType", converter: AWS::QBusiness::Converters::IdentityType

    # The Amazon Resource Name (ARN) of an identity provider being used by
    # an Amazon Q Business application.
    member iam_identity_provider_arn : ::String, "iamIdentityProviderArn"

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance you
    # are either creating for—or connecting to—your Amazon Q Business
    # application.
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn"

    # The OIDC client ID for a Amazon Q Business application.
    member client_ids_for_oidc : ::Array(::String), "clientIdsForOIDC"

    # A description for the Amazon Q Business application.
    member description : ::String, "description"

    # The identifier of the KMS key that is used to encrypt your data.
    # Amazon Q Business doesn't support asymmetric keys.
    member encryption_configuration : AWS::QBusiness::EncryptionConfiguration, "encryptionConfiguration"

    # A list of key-value pairs that identify or categorize your Amazon Q
    # Business application. You can also use tags to help control access to
    # the application. Tag keys and values can consist of Unicode letters,
    # digits, white space, and any of the following symbols: _ . : / = + -
    # @.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    # A token that you provide to identify the request to create your Amazon
    # Q Business application.
    member client_token : ::String, "clientToken"

    # An option to allow end users to upload files directly during chat.
    member attachments_configuration : AWS::QBusiness::AttachmentsConfiguration, "attachmentsConfiguration"

    # An option to allow end users to create and use Amazon Q Apps in the
    # web experience.
    member q_apps_configuration : AWS::QBusiness::QAppsConfiguration, "qAppsConfiguration"

    # Configuration information about chat response personalization. For
    # more information, see [Personalizing chat
    # responses](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/personalizing-chat-responses.html)
    member personalization_configuration : AWS::QBusiness::PersonalizationConfiguration, "personalizationConfiguration"

    # The Amazon Quick Suite configuration for an Amazon Q Business
    # application that uses Quick Suite for authentication. This
    # configuration is required if your application uses Quick Suite as the
    # identity provider. For more information, see [Creating an Amazon Quick
    # Suite integrated
    # application](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/create-quicksight-integrated-application.html).
    member quick_sight_configuration : AWS::QBusiness::QuickSightConfiguration, "quickSightConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display_name="
      @display_name.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", identity_type="
      @identity_type.inspect(io)
      io << ", iam_identity_provider_arn="
      @iam_identity_provider_arn.inspect(io)
      io << ", identity_center_instance_arn="
      @identity_center_instance_arn.inspect(io)
      io << ", client_ids_for_oidc="
      @client_ids_for_oidc.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", encryption_configuration="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", attachments_configuration="
      @attachments_configuration.inspect(io)
      io << ", q_apps_configuration="
      @q_apps_configuration.inspect(io)
      io << ", personalization_configuration="
      @personalization_configuration.inspect(io)
      io << ", quick_sight_configuration="
      @quick_sight_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId"

    # The Amazon Resource Name (ARN) of the Amazon Q Business application.
    member application_arn : ::String, "applicationArn"

    define_shape_methods
  end

  class CreateChatResponseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application for which
    # to create the new chat response configuration.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # A human-readable name for the new chat response configuration, making
    # it easier to identify and manage among multiple configurations.
    member display_name : ::String, "displayName", required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request. This helps prevent the same configuration from being created
    # multiple times if retries occur.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A collection of response configuration settings that define how Amazon
    # Q Business will generate and format responses to user queries in chat
    # interactions.
    member response_configurations : ::Hash((AWS::QBusiness::ResponseConfigurationType | ::String), AWS::QBusiness::ResponseConfiguration), "responseConfigurations", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::QBusiness::ResponseConfigurationType, AWS::JSON::IdentityConverter(AWS::QBusiness::ResponseConfiguration)), required: true

    # A list of key-value pairs to apply as tags to the new chat response
    # configuration, enabling categorization and management of resources
    # across Amazon Web Services services.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateChatResponseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier assigned to a newly created chat response
    # configuration, used for subsequent operations on this resource.
    member chat_response_configuration_id : ::String, "chatResponseConfigurationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created chat response
    # configuration, which uniquely identifies the resource across all
    # Amazon Web Services services.
    member chat_response_configuration_arn : ::String, "chatResponseConfigurationArn", required: true

    define_shape_methods
  end

  class CreateDataAccessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role for the ISV that will
    # be accessing the data.
    member principal : ::String, "principal", required: true

    # **Required.**
    # A list of action configurations specifying the allowed actions and any
    # associated filters.
    member action_configurations : ::Array(AWS::QBusiness::ActionConfiguration), "actionConfigurations", required: true

    # A unique, case-sensitive identifier you provide to ensure idempotency
    # of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # A friendly name for the data accessor.
    member display_name : ::String, "displayName", required: true

    # The authentication configuration details for the data accessor. This
    # specifies how the ISV will authenticate when accessing data through
    # this data accessor.
    member authentication_detail : AWS::QBusiness::DataAccessorAuthenticationDetail, "authenticationDetail"

    # The tags to associate with the data accessor.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", principal="
      @principal.inspect(io)
      io << ", action_configurations="
      @action_configurations.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", authentication_detail="
      @authentication_detail.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateDataAccessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created data accessor.
    member data_accessor_id : ::String, "dataAccessorId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center application
    # created for this data accessor.
    member idc_application_arn : ::String, "idcApplicationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the created data accessor.
    member data_accessor_arn : ::String, "dataAccessorArn", required: true

    define_shape_methods
  end

  class CreateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application the data source
    # will be attached to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index that you want to use with the data source
    # connector.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # A name for the data source connector.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # Configuration information to connect your data source repository to
    # Amazon Q Business. Use this parameter to provide a JSON schema with
    # configuration information specific to your data source connector.
    #
    # Each data source has a JSON schema provided by Amazon Q Business that
    # you must use. For example, the Amazon S3 and Web Crawler connectors
    # require the following JSON schemas:
    #
    # - [Amazon S3 JSON
    #   schema](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/s3-api.html)
    # - [Web Crawler JSON
    #   schema](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/web-crawler-api.html)
    #
    # You can find configuration templates for your specific data source
    # using the following steps:
    #
    # - Navigate to the [Supported
    #   connectors](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/connectors-list.html)
    #   page in the Amazon Q Business User Guide, and select the data source
    #   of your choice.
    # - Then, from your specific data source connector page, select **Using
    #   the API**. You will find the JSON schema for your data source,
    #   including parameter descriptions, in this section.
    member configuration : ::AWS::Document, "configuration", required: true

    # Configuration information for an Amazon VPC (Virtual Private Cloud) to
    # connect to your data source. For more information, see [Using Amazon
    # VPC with Amazon Q Business
    # connectors](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/connector-vpc.html).
    member vpc_configuration : AWS::QBusiness::DataSourceVpcConfiguration, "vpcConfiguration"

    # A description for the data source connector.
    member description : ::String, "description"

    # A list of key-value pairs that identify or categorize the data source
    # connector. You can also use tags to help control access to the data
    # source connector. Tag keys and values can consist of Unicode letters,
    # digits, white space, and any of the following symbols: _ . : / = + -
    # @.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    # Sets the frequency for Amazon Q Business to check the documents in
    # your data source repository and update your index. If you don't set a
    # schedule, Amazon Q Business won't periodically update the index.
    #
    # Specify a `cron-` format schedule string or an empty string to
    # indicate that the index is updated on demand. You can't specify the
    # `Schedule` parameter when the `Type` parameter is set to `CUSTOM`. If
    # you do, you receive a `ValidationException` exception.
    member sync_schedule : ::String, "syncSchedule"

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access the data source and required resources. This field is required
    # for all connector types except custom connectors, where it is
    # optional.
    member role_arn : ::String, "roleArn"

    # A token you provide to identify a request to create a data source
    # connector. Multiple calls to the `CreateDataSource` API with the same
    # client token will create only one data source connector.
    member client_token : ::String, "clientToken"

    member document_enrichment_configuration : AWS::QBusiness::DocumentEnrichmentConfiguration, "documentEnrichmentConfiguration"

    # The configuration for extracting information from media in documents
    # during ingestion.
    member media_extraction_configuration : AWS::QBusiness::MediaExtractionConfiguration, "mediaExtractionConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the data source connector.
    member data_source_id : ::String, "dataSourceId"

    # The Amazon Resource Name (ARN) of a data source in an Amazon Q
    # Business application.
    member data_source_arn : ::String, "dataSourceArn"

    define_shape_methods
  end

  class CreateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application using the index.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # A name for the Amazon Q Business index.
    member display_name : ::String, "displayName", required: true

    # A description for the Amazon Q Business index.
    member description : ::String, "description"

    # The index type that's suitable for your needs. For more information on
    # what's included in each type of index, see [Amazon Q Business
    # tiers](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/tiers.html#index-tiers).
    member type_ : (AWS::QBusiness::IndexType | ::String), "type", converter: AWS::QBusiness::Converters::IndexType

    # A list of key-value pairs that identify or categorize the index. You
    # can also use tags to help control access to the index. Tag keys and
    # values can consist of Unicode letters, digits, white space, and any of
    # the following symbols: _ . : / = + - @.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    # The capacity units you want to provision for your index. You can add
    # and remove capacity to fit your usage needs.
    member capacity_configuration : AWS::QBusiness::IndexCapacityConfiguration, "capacityConfiguration"

    # A token that you provide to identify the request to create an index.
    # Multiple calls to the `CreateIndex` API with the same client token
    # will create only one index.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the Amazon Q Business index.
    member index_id : ::String, "indexId"

    # The Amazon Resource Name (ARN) of an Amazon Q Business index.
    member index_arn : ::String, "indexArn"

    define_shape_methods
  end

  class CreatePluginRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application that will contain the plugin.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # A the name for your plugin.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The type of plugin you want to create.
    member type_ : (AWS::QBusiness::PluginType | ::String), "type", converter: AWS::QBusiness::Converters::PluginType, required: true

    # **Required.**
    member auth_configuration : AWS::QBusiness::PluginAuthConfiguration::Type, "authConfiguration", converter: AWS::QBusiness::PluginAuthConfiguration, required: true

    # The source URL used for plugin configuration.
    member server_url : ::String, "serverUrl"

    # Contains configuration for a custom plugin.
    member custom_plugin_configuration : AWS::QBusiness::CustomPluginConfiguration, "customPluginConfiguration"

    # A list of key-value pairs that identify or categorize the data source
    # connector. You can also use tags to help control access to the data
    # source connector. Tag keys and values can consist of Unicode letters,
    # digits, white space, and any of the following symbols: _ . : / = + -
    # @.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    # A token that you provide to identify the request to create your Amazon
    # Q Business plugin.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", auth_configuration="
      @auth_configuration.inspect(io)
      io << ", server_url="
      @server_url.inspect(io)
      io << ", custom_plugin_configuration="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreatePluginResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the plugin created.
    member plugin_id : ::String, "pluginId"

    # The Amazon Resource Name (ARN) of a plugin.
    member plugin_arn : ::String, "pluginArn"

    # The current status of a plugin. A plugin is modified asynchronously.
    member build_status : (AWS::QBusiness::PluginBuildStatus | ::String), "buildStatus", converter: AWS::QBusiness::Converters::PluginBuildStatus

    define_shape_methods
  end

  class CreateRetrieverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of your Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The type of retriever you are using.
    member type_ : (AWS::QBusiness::RetrieverType | ::String), "type", converter: AWS::QBusiness::Converters::RetrieverType, required: true

    # **Required.**
    # The name of your retriever.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    member configuration : AWS::QBusiness::RetrieverConfiguration::Type, "configuration", converter: AWS::QBusiness::RetrieverConfiguration, required: true

    # The ARN of an IAM role used by Amazon Q Business to access the basic
    # authentication credentials stored in a Secrets Manager secret.
    member role_arn : ::String, "roleArn"

    # A token that you provide to identify the request to create your Amazon
    # Q Business application retriever.
    member client_token : ::String, "clientToken"

    # A list of key-value pairs that identify or categorize the retriever.
    # You can also use tags to help control access to the retriever. Tag
    # keys and values can consist of Unicode letters, digits, white space,
    # and any of the following symbols: _ . : / = + - @.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRetrieverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the retriever you are using.
    member retriever_id : ::String, "retrieverId"

    # The Amazon Resource Name (ARN) of an IAM role associated with a
    # retriever.
    member retriever_arn : ::String, "retrieverArn"

    define_shape_methods
  end

  class CreateSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application the subscription
    # should be added to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The IAM Identity Center `UserId` or `GroupId` of a user or group in
    # the IAM Identity Center instance connected to the Amazon Q Business
    # application.
    member principal : AWS::QBusiness::SubscriptionPrincipal::Type, "principal", converter: AWS::QBusiness::SubscriptionPrincipal, required: true

    # **Required.**
    # The type of Amazon Q Business subscription you want to create.
    member type_ : (AWS::QBusiness::SubscriptionType | ::String), "type", converter: AWS::QBusiness::Converters::SubscriptionType, required: true

    # A token that you provide to identify the request to create a
    # subscription for your Amazon Q Business application.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business subscription created.
    member subscription_id : ::String, "subscriptionId"

    # The Amazon Resource Name (ARN) of the Amazon Q Business subscription
    # created.
    member subscription_arn : ::String, "subscriptionArn"

    # The type of your current Amazon Q Business subscription.
    member current_subscription : AWS::QBusiness::SubscriptionDetails, "currentSubscription"

    # The type of the Amazon Q Business subscription for the next month.
    member next_subscription : AWS::QBusiness::SubscriptionDetails, "nextSubscription"

    define_shape_methods
  end

  class CreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application for which the user mapping will be
    # created.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The user emails attached to a user mapping.
    member user_id : ::String, "userId", required: true

    # The list of user aliases in the mapping.
    member user_aliases : ::Array(AWS::QBusiness::UserAlias), "userAliases"

    # A token that you provide to identify the request to create your Amazon
    # Q Business user mapping.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateWebExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business web experience.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The title for your Amazon Q Business web experience.
    member title : ::String, "title"

    # A subtitle to personalize your Amazon Q Business web experience.
    member subtitle : ::String, "subtitle"

    # The customized welcome message for end users of an Amazon Q Business
    # web experience.
    member welcome_message : ::String, "welcomeMessage"

    # Determines whether sample prompts are enabled in the web experience
    # for an end user.
    member sample_prompts_control_mode : (AWS::QBusiness::WebExperienceSamplePromptsControlMode | ::String), "samplePromptsControlMode", converter: AWS::QBusiness::Converters::WebExperienceSamplePromptsControlMode

    # Sets the website domain origins that are allowed to embed the Amazon Q
    # Business web experience. The *domain origin* refers to the base URL
    # for accessing a website including the protocol (`http/https`), the
    # domain name, and the port number (if specified).
    #
    # **Note:**
    #
    # You must only submit a *base URL* and not a full path. For example,
    # `https://docs.aws.amazon.com`.
    member origins : ::Array(::String), "origins"

    # The Amazon Resource Name (ARN) of the service role attached to your
    # web experience.
    #
    # **Note:**
    #
    # The `roleArn` parameter is required when your Amazon Q Business
    # application is created with IAM Identity Center. It is not required
    # for SAML-based applications.
    member role_arn : ::String, "roleArn"

    # A list of key-value pairs that identify or categorize your Amazon Q
    # Business web experience. You can also use tags to help control access
    # to the web experience. Tag keys and values can consist of Unicode
    # letters, digits, white space, and any of the following symbols: _ . :
    # / = + - @.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    # A token you provide to identify a request to create an Amazon Q
    # Business web experience.
    member client_token : ::String, "clientToken"

    # Information about the identity provider (IdP) used to authenticate end
    # users of an Amazon Q Business web experience.
    member identity_provider_configuration : AWS::QBusiness::IdentityProviderConfiguration::Type, "identityProviderConfiguration", converter: AWS::QBusiness::IdentityProviderConfiguration

    # The browser extension configuration for an Amazon Q Business web
    # experience.
    #
    # **Note:**
    #
    # For Amazon Q Business application using external OIDC-compliant
    # identity providers (IdPs). The IdP administrator must add the browser
    # extension sign-in redirect URLs to the IdP application. For more
    # information, see [Configure external OIDC identity provider for your
    # browser
    # extensions.](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/browser-extensions.html).
    member browser_extension_configuration : AWS::QBusiness::BrowserExtensionConfiguration, "browserExtensionConfiguration"

    # Sets the custom logo, favicon, font, and color used in the Amazon Q
    # web experience.
    member customization_configuration : AWS::QBusiness::CustomizationConfiguration, "customizationConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWebExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business web experience.
    member web_experience_id : ::String, "webExperienceId"

    # The Amazon Resource Name (ARN) of an Amazon Q Business web experience.
    member web_experience_arn : ::String, "webExperienceArn"

    define_shape_methods
  end

  # Configuration information required to invoke chat in `CREATOR_MODE`.
  #
  # For more information, see [Admin controls and
  # guardrails](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/guardrails.html)
  # and [Conversation
  # settings](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/using-web-experience.html#chat-source-scope).
  class CreatorModeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Status information about whether `CREATOR_MODE` has been enabled or
    # disabled. The default status is `DISABLED`.
    member creator_mode_control : (AWS::QBusiness::CreatorModeControl | ::String), "creatorModeControl", converter: AWS::QBusiness::Converters::CreatorModeControl, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::CreatorModeControl, CreatorModeControl,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Configuration information required to create a custom plugin.
  class CustomPluginConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A description for your custom plugin configuration.
    member description : ::String, "description", required: true

    # **Required.**
    # The type of OpenAPI schema to use.
    member api_schema_type : (AWS::QBusiness::APISchemaType | ::String), "apiSchemaType", converter: AWS::QBusiness::Converters::APISchemaType, required: true

    # Contains either details about the S3 object containing the OpenAPI
    # schema for the action group or the JSON or YAML-formatted payload
    # defining the schema.
    member api_schema : AWS::QBusiness::APISchema::Type, "apiSchema", converter: AWS::QBusiness::APISchema

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      @description.inspect(io)
      io << ", api_schema_type="
      @api_schema_type.inspect(io)
      io << ", api_schema="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the configuration information to customize the logo, font, and
  # color of an Amazon Q Business web experience with individual files for
  # each property or a CSS file for them all.
  class CustomizationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Provides the URL where the custom CSS file is hosted for an Amazon Q
    # web experience.
    member custom_css_url : ::String, "customCSSUrl"

    # Provides the URL where the custom logo file is hosted for an Amazon Q
    # web experience.
    member logo_url : ::String, "logoUrl"

    # Provides the URL where the custom font file is hosted for an Amazon Q
    # web experience.
    member font_url : ::String, "fontUrl"

    # Provides the URL where the custom favicon file is hosted for an Amazon
    # Q web experience.
    member favicon_url : ::String, "faviconUrl"

    define_shape_methods
  end

  # Provides summary information about a data accessor.
  class DataAccessor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The friendly name of the data accessor.
    member display_name : ::String, "displayName"

    # The unique identifier of the data accessor.
    member data_accessor_id : ::String, "dataAccessorId"

    # The Amazon Resource Name (ARN) of the data accessor.
    member data_accessor_arn : ::String, "dataAccessorArn"

    # The Amazon Resource Name (ARN) of the associated IAM Identity Center
    # application.
    member idc_application_arn : ::String, "idcApplicationArn"

    # The Amazon Resource Name (ARN) of the IAM role for the ISV associated
    # with this data accessor.
    member principal : ::String, "principal"

    # The authentication configuration details for the data accessor. This
    # specifies how the ISV authenticates when accessing data through this
    # data accessor.
    member authentication_detail : AWS::QBusiness::DataAccessorAuthenticationDetail, "authenticationDetail"

    # The timestamp when the data accessor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the data accessor was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display_name="
      io << "[REDACTED]"
      io << ", data_accessor_id="
      @data_accessor_id.inspect(io)
      io << ", data_accessor_arn="
      @data_accessor_arn.inspect(io)
      io << ", idc_application_arn="
      @idc_application_arn.inspect(io)
      io << ", principal="
      @principal.inspect(io)
      io << ", authentication_detail="
      @authentication_detail.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # A union type that contains the specific authentication configuration based
  # on the authentication type selected.
  module DataAccessorAuthenticationConfiguration
    module Readers
      define_variant_readers(
        {as_idc_trusted_token_issuer_configuration, Variants::IdcTrustedTokenIssuerConfiguration, AWS::QBusiness::DataAccessorIdcTrustedTokenIssuerConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for IAM Identity Center Trusted Token Issuer (TTI)
      # authentication used when the authentication type is `AWS_IAM_IDC_TTI`.
      class IdcTrustedTokenIssuerConfiguration
        getter value : AWS::QBusiness::DataAccessorIdcTrustedTokenIssuerConfiguration

        def initialize(@value : AWS::QBusiness::DataAccessorIdcTrustedTokenIssuerConfiguration)
        end

        include Readers
        override_variant_reader(as_idc_trusted_token_issuer_configuration, AWS::QBusiness::DataAccessorIdcTrustedTokenIssuerConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::DataAccessorIdcTrustedTokenIssuerConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IdcTrustedTokenIssuerConfiguration | Unknown

    define_variant_factories(
      {idc_trusted_token_issuer_configuration, IdcTrustedTokenIssuerConfiguration, AWS::QBusiness::DataAccessorIdcTrustedTokenIssuerConfiguration},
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
                 when "idcTrustedTokenIssuerConfiguration" then Variants::IdcTrustedTokenIssuerConfiguration.new(pull)
                 else                                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataAccessorAuthenticationConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataAccessorAuthenticationConfiguration",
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
              in Variants::IdcTrustedTokenIssuerConfiguration then "idcTrustedTokenIssuerConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::DataAccessorAuthenticationConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::DataAccessorAuthenticationConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::DataAccessorAuthenticationConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::DataAccessorAuthenticationConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::DataAccessorAuthenticationConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the authentication configuration details for a data accessor.
  # This structure defines how the ISV authenticates when accessing data
  # through the data accessor.
  class DataAccessorAuthenticationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of authentication to use for the data accessor. This
    # determines how the ISV authenticates when accessing data. You can use
    # one of two authentication types:
    #
    # - `AWS_IAM_IDC_TTI` - Authentication using IAM Identity Center Trusted
    #   Token Issuer (TTI). This authentication type allows the ISV to use a
    #   trusted token issuer to generate tokens for accessing the data.
    # - `AWS_IAM_IDC_AUTH_CODE` - Authentication using IAM Identity Center
    #   authorization code flow. This authentication type uses the standard
    #   OAuth 2.0 authorization code flow for authentication.
    member authentication_type : (AWS::QBusiness::DataAccessorAuthenticationType | ::String), "authenticationType", converter: AWS::QBusiness::Converters::DataAccessorAuthenticationType, required: true

    # The specific authentication configuration based on the authentication
    # type.
    member authentication_configuration : AWS::QBusiness::DataAccessorAuthenticationConfiguration::Type, "authenticationConfiguration", converter: AWS::QBusiness::DataAccessorAuthenticationConfiguration

    # A list of external identifiers associated with this authentication
    # configuration. These are used to correlate the data accessor with
    # external systems.
    member external_ids : ::Array(::String), "externalIds"

    define_shape_methods
  end

  # The type of authentication mechanism used by the data accessor.
  ::AWS::Core.define_aws_enum(::AWS::QBusiness::DataAccessorAuthenticationType, DataAccessorAuthenticationType,
    {AwsIamIdcTti, "AWS_IAM_IDC_TTI", ""},
    {AwsIamIdcAuthCode, "AWS_IAM_IDC_AUTH_CODE", ""},
  )

  # Configuration details for IAM Identity Center Trusted Token Issuer (TTI)
  # authentication.
  class DataAccessorIdcTrustedTokenIssuerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center Trusted
    # Token Issuer that will be used for authentication.
    member idc_trusted_token_issuer_arn : ::String, "idcTrustedTokenIssuerArn", required: true

    define_shape_methods
  end

  # A data source in an Amazon Q Business application.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Q Business data source.
    member display_name : ::String, "displayName"

    # The identifier of the Amazon Q Business data source.
    member data_source_id : ::String, "dataSourceId"

    # The type of the Amazon Q Business data source.
    member type_ : ::String, "type"

    # The Unix timestamp when the Amazon Q Business data source was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the Amazon Q Business data source was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the Amazon Q Business data source.
    member status : (AWS::QBusiness::DataSourceStatus | ::String), "status", converter: AWS::QBusiness::Converters::DataSourceStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::DataSourceStatus, DataSourceStatus,
    {PendingCreation, "PENDING_CREATION", ""},
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
  )

  # Provides information about an Amazon Q Business data source connector
  # synchronization job.
  class DataSourceSyncJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of a data source synchronization job.
    member execution_id : ::String, "executionId"

    # The Unix time stamp when the data source synchronization job started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the synchronization job completed.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the synchronization job. When the `Status` field is set
    # to `SUCCEEDED`, the synchronization job is done. If the status code is
    # `FAILED`, the `ErrorCode` and `ErrorMessage` fields give you the
    # reason for the failure.
    member status : (AWS::QBusiness::DataSourceSyncJobStatus | ::String), "status", converter: AWS::QBusiness::Converters::DataSourceSyncJobStatus

    # If the `Status` field is set to `FAILED`, the `ErrorCode` field
    # indicates the reason the synchronization failed.
    member error : AWS::QBusiness::ErrorDetail, "error"

    # If the reason that the synchronization failed is due to an error with
    # the underlying data source, this field contains a code that identifies
    # the error.
    member data_source_error_code : ::String, "dataSourceErrorCode"

    # Maps a batch delete document request to a specific data source sync
    # job. This is optional and should only be supplied when documents are
    # deleted by a data source connector.
    member metrics : AWS::QBusiness::DataSourceSyncJobMetrics, "metrics"

    define_shape_methods
  end

  # Maps a batch delete document request to a specific Amazon Q Business
  # data source connector sync job.
  class DataSourceSyncJobMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current count of documents added from the data source during the
    # data source sync.
    member documents_added : ::String, "documentsAdded"

    # The current count of documents modified in the data source during the
    # data source sync.
    member documents_modified : ::String, "documentsModified"

    # The current count of documents deleted from the data source during the
    # data source sync.
    member documents_deleted : ::String, "documentsDeleted"

    # The current count of documents that failed to sync from the data
    # source during the data source sync.
    member documents_failed : ::String, "documentsFailed"

    # The current count of documents crawled by the ongoing sync job in the
    # data source.
    member documents_scanned : ::String, "documentsScanned"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::DataSourceSyncJobStatus, DataSourceSyncJobStatus,
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Syncing, "SYNCING", ""},
    {Incomplete, "INCOMPLETE", ""},
    {Stopping, "STOPPING", ""},
    {Aborted, "ABORTED", ""},
    {SyncingIndexing, "SYNCING_INDEXING", ""},
  )

  # Provides configuration information needed to connect to an Amazon VPC
  # (Virtual Private Cloud).
  class DataSourceVpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of identifiers for subnets within your Amazon VPC. The subnets
    # should be able to connect to each other in the VPC, and they should
    # have outgoing access to the Internet through a NAT device.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # A list of identifiers of security groups within your Amazon VPC. The
    # security groups should enable Amazon Q Business to connect to the data
    # source.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    define_shape_methods
  end

  # Provides information on boosting `DATE` type document attributes.
  #
  # For more information on how boosting document attributes work in Amazon
  # Q Business, see [Boosting using document
  # attributes](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/metadata-boosting.html).
  class DateAttributeBoostingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the priority tier ranking of boosting applied to document
    # attributes. For version 2, this parameter indicates the relative
    # ranking between boosted fields (ONE being highest priority, TWO being
    # second highest, etc.) and determines the order in which attributes
    # influence document ranking in search results. For version 1, this
    # parameter specifies the boosting intensity. For version 2, boosting
    # intensity (VERY HIGH, HIGH, MEDIUM, LOW, NONE) are not supported. Note
    # that in version 2, you are not allowed to boost on only one field and
    # make this value TWO.
    member boosting_level : (AWS::QBusiness::DocumentAttributeBoostingLevel | ::String), "boostingLevel", converter: AWS::QBusiness::Converters::DocumentAttributeBoostingLevel, required: true

    # Specifies the duration, in seconds, of a boost applies to a `DATE`
    # type document attribute.
    member boosting_duration_in_seconds : ::Int64, "boostingDurationInSeconds"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Q Business application
    # environment.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the conversation.
    member conversation_id : ::String, "conversationId", ignore_serialize: true, required: true, http: {location: :label, wire: "conversationId"}

    # **Required.**
    # The unique identifier for the attachment.
    member attachment_id : ::String, "attachmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "attachmentId"}

    # The unique identifier of the user involved in the conversation.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    define_shape_methods
  end

  class DeleteAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteChatControlsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application the chat controls have been
    # configured for.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class DeleteChatControlsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteChatResponseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of theAmazon Q Business application from which
    # to delete the chat response configuration.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the chat response configuration to delete
    # from the specified application.
    member chat_response_configuration_id : ::String, "chatResponseConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "chatResponseConfigurationId"}

    define_shape_methods
  end

  class DeleteChatResponseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteConversationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business web experience conversation
    # being deleted.
    member conversation_id : ::String, "conversationId", ignore_serialize: true, required: true, http: {location: :label, wire: "conversationId"}

    # **Required.**
    # The identifier of the Amazon Q Business application associated with
    # the conversation.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The identifier of the user who is deleting the conversation.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    define_shape_methods
  end

  class DeleteConversationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataAccessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the data accessor to delete.
    member data_accessor_id : ::String, "dataAccessorId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataAccessorId"}

    define_shape_methods
  end

  class DeleteDataAccessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application used with the data
    # source connector.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index used with the data source connector.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # The identifier of the data source connector that you want to delete.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    define_shape_methods
  end

  class DeleteDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A document deleted from an Amazon Q Business data source connector.
  class DeleteDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the deleted document.
    member document_id : ::String, "documentId", required: true

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application in which the group mapping belongs.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index you want to delete the group from.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # The name of the group you want to delete.
    member group_name : ::String, "groupName", ignore_serialize: true, required: true, http: {location: :label, wire: "groupName"}

    # The identifier of the data source linked to the group
    #
    # A group can be tied to multiple data sources. You can delete a group
    # from accessing documents in a certain data source. For example, the
    # groups "Research", "Engineering", and "Sales and Marketing" are all
    # tied to the company's documents stored in the data sources Confluence
    # and Salesforce. You want to delete "Research" and "Engineering" groups
    # from Salesforce, so that these groups cannot access customer-related
    # documents stored in Salesforce. Only "Sales and Marketing" should
    # access documents in the Salesforce data source.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, http: {location: :query, wire: "dataSourceId"}

    define_shape_methods
  end

  class DeleteGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application the Amazon Q
    # Business index is linked to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business index.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    define_shape_methods
  end

  class DeleteIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePluginRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier the application attached to the Amazon Q Business
    # plugin.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the plugin being deleted.
    member plugin_id : ::String, "pluginId", ignore_serialize: true, required: true, http: {location: :label, wire: "pluginId"}

    define_shape_methods
  end

  class DeletePluginResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRetrieverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application using the
    # retriever.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the retriever being deleted.
    member retriever_id : ::String, "retrieverId", ignore_serialize: true, required: true, http: {location: :label, wire: "retrieverId"}

    define_shape_methods
  end

  class DeleteRetrieverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application from which the user is being
    # deleted.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The user email being deleted.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    define_shape_methods
  end

  class DeleteUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWebExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application linked to the
    # Amazon Q Business web experience.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business web experience being deleted.
    member web_experience_id : ::String, "webExperienceId", ignore_serialize: true, required: true, http: {location: :label, wire: "webExperienceId"}

    define_shape_methods
  end

  class DeleteWebExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociatePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The statement ID of the permission to remove.
    member statement_id : ::String, "statementId", ignore_serialize: true, required: true, http: {location: :label, wire: "statementId"}

    define_shape_methods
  end

  class DisassociatePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A document in an Amazon Q Business application.
  class Document
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the document.
    member id : ::String, "id", required: true

    # Custom attributes to apply to the document for refining Amazon Q
    # Business web experience responses.
    member attributes : ::Array(AWS::QBusiness::DocumentAttribute), "attributes"

    # The contents of the document.
    member content : AWS::QBusiness::DocumentContent::Type, "content", converter: AWS::QBusiness::DocumentContent

    # The file type of the document in the Blob field.
    #
    # If you want to index snippets or subsets of HTML documents instead of
    # the entirety of the HTML documents, you add the `HTML` start and
    # closing tags (`content`) around the content.
    member content_type : (AWS::QBusiness::ContentType | ::String), "contentType", converter: AWS::QBusiness::Converters::ContentType

    # The title of the document.
    member title : ::String, "title"

    # Configuration information for access permission to a document.
    member access_configuration : AWS::QBusiness::AccessConfiguration, "accessConfiguration"

    # The configuration information for altering document metadata and
    # content during the document ingestion process.
    member document_enrichment_configuration : AWS::QBusiness::DocumentEnrichmentConfiguration, "documentEnrichmentConfiguration"

    # The configuration for extracting information from media in the
    # document.
    member media_extraction_configuration : AWS::QBusiness::MediaExtractionConfiguration, "mediaExtractionConfiguration"

    define_shape_methods
  end

  # Represents the Access Control List (ACL) for a document, containing both
  # allowlist and denylist conditions.
  class DocumentAcl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The allowlist conditions for the document. Users or groups matching
    # these conditions are granted access to the document.
    member allowlist : AWS::QBusiness::DocumentAclMembership, "allowlist"

    # The denylist conditions for the document. Users or groups matching
    # these conditions are denied access to the document, overriding
    # allowlist permissions.
    member deny_list : AWS::QBusiness::DocumentAclMembership, "denyList"

    define_shape_methods
  end

  # Represents a condition in the document's ACL, specifying access rules
  # for users and groups.
  class DocumentAclCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical relation between members in the condition, determining how
    # multiple user or group conditions are combined.
    member member_relation : (AWS::QBusiness::MemberRelation | ::String), "memberRelation", converter: AWS::QBusiness::Converters::MemberRelation

    # An array of user identifiers that this condition applies to. Users
    # listed here are subject to the access rule defined by this condition.
    member users : ::Array(AWS::QBusiness::DocumentAclUser), "users"

    # An array of group identifiers that this condition applies to. Groups
    # listed here are subject to the access rule defined by this condition.
    member groups : ::Array(AWS::QBusiness::DocumentAclGroup), "groups"

    define_shape_methods
  end

  # Represents a group in the document's ACL, used to define access
  # permissions for multiple users collectively.
  class DocumentAclGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the group in the document's ACL. This is used to identify
    # the group when applying access rules.
    member name : ::String, "name"

    # The type of the group. This indicates the scope of the group's
    # applicability in access control.
    member type_ : (AWS::QBusiness::MembershipType | ::String), "type", converter: AWS::QBusiness::Converters::MembershipType

    define_shape_methods
  end

  # Represents membership rules in the document's ACL, defining how users or
  # groups are associated with access permissions.
  class DocumentAclMembership
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logical relation between members in the membership rule,
    # determining how multiple conditions are combined.
    member member_relation : (AWS::QBusiness::MemberRelation | ::String), "memberRelation", converter: AWS::QBusiness::Converters::MemberRelation

    # An array of conditions that define the membership rules. Each
    # condition specifies criteria for users or groups to be included in
    # this membership.
    member conditions : ::Array(AWS::QBusiness::DocumentAclCondition), "conditions"

    define_shape_methods
  end

  # Represents a user in the document's ACL, used to define access
  # permissions for individual users.
  class DocumentAclUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the user in the document's ACL. This is used
    # to identify the user when applying access rules.
    member id : ::String, "id"

    # The type of the user. This indicates the scope of the user's
    # applicability in access control.
    member type_ : (AWS::QBusiness::MembershipType | ::String), "type", converter: AWS::QBusiness::Converters::MembershipType

    define_shape_methods
  end

  # A document attribute or metadata field.
  class DocumentAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the attribute.
    member name : ::String, "name", required: true

    # **Required.**
    # The value of the attribute.
    member value : AWS::QBusiness::DocumentAttributeValue::Type, "value", converter: AWS::QBusiness::DocumentAttributeValue, required: true

    define_shape_methods
  end

  # Provides information on boosting supported Amazon Q Business document
  # attribute types. When an end user chat query matches document attributes
  # that have been boosted, Amazon Q Business prioritizes generating responses
  # from content that matches the boosted document attributes.
  #
  # In version 2, boosting uses numeric values (ONE, TWO) to indicate priority
  # tiers that establish clear hierarchical relationships between boosted
  # attributes. This allows for more precise control over how different
  # attributes influence search results.
  #
  # **Note:**
  #
  # For `STRING` and `STRING_LIST` type document attributes to be used for
  # boosting on the console and the API, they must be enabled for search using
  # the
  # [DocumentAttributeConfiguration](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeConfiguration.html)
  # object of the
  # [UpdateIndex](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_UpdateIndex.html)
  # API. If you haven't enabled searching on these attributes, you can't boost
  # attributes of these data types on either the console or the API.
  #
  # For more information on how boosting document attributes work in Amazon Q
  # Business, see [Boosting using document
  # attributes](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/metadata-boosting.html).
  module DocumentAttributeBoostingConfiguration
    module Readers
      define_variant_readers(
        {as_number_configuration, Variants::NumberConfiguration, AWS::QBusiness::NumberAttributeBoostingConfiguration},
        {as_string_configuration, Variants::StringConfiguration, AWS::QBusiness::StringAttributeBoostingConfiguration},
        {as_date_configuration, Variants::DateConfiguration, AWS::QBusiness::DateAttributeBoostingConfiguration},
        {as_string_list_configuration, Variants::StringListConfiguration, AWS::QBusiness::StringListAttributeBoostingConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Provides information on boosting `NUMBER` type document attributes.
      #
      # `NUMBER` attributes are not supported when using
      # `NativeIndexConfiguration` version 2, which focuses on `DATE`
      # attributes for recency and `STRING` attributes for source
      # prioritization.
      class NumberConfiguration
        getter value : AWS::QBusiness::NumberAttributeBoostingConfiguration

        def initialize(@value : AWS::QBusiness::NumberAttributeBoostingConfiguration)
        end

        include Readers
        override_variant_reader(as_number_configuration, AWS::QBusiness::NumberAttributeBoostingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::NumberAttributeBoostingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information on boosting `STRING` type document attributes.
      #
      # Version 2 assigns priority tiers to `STRING` attributes, establishing
      # clear hierarchical relationships with other boosted attributes.
      class StringConfiguration
        getter value : AWS::QBusiness::StringAttributeBoostingConfiguration

        def initialize(@value : AWS::QBusiness::StringAttributeBoostingConfiguration)
        end

        include Readers
        override_variant_reader(as_string_configuration, AWS::QBusiness::StringAttributeBoostingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::StringAttributeBoostingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information on boosting `DATE` type document attributes.
      #
      # Version 2 assigns priority tiers to `DATE` attributes, establishing
      # clear hierarchical relationships with other boosted attributes.
      class DateConfiguration
        getter value : AWS::QBusiness::DateAttributeBoostingConfiguration

        def initialize(@value : AWS::QBusiness::DateAttributeBoostingConfiguration)
        end

        include Readers
        override_variant_reader(as_date_configuration, AWS::QBusiness::DateAttributeBoostingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::DateAttributeBoostingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information on boosting `STRING_LIST` type document
      # attributes.
      #
      # `STRING_LIST` attributes are not supported when using
      # `NativeIndexConfiguration` version 2, which focuses on `DATE`
      # attributes for recency and `STRING` attributes for source
      # prioritization.
      class StringListConfiguration
        getter value : AWS::QBusiness::StringListAttributeBoostingConfiguration

        def initialize(@value : AWS::QBusiness::StringListAttributeBoostingConfiguration)
        end

        include Readers
        override_variant_reader(as_string_list_configuration, AWS::QBusiness::StringListAttributeBoostingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::StringListAttributeBoostingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::NumberConfiguration | Variants::StringConfiguration | Variants::DateConfiguration | Variants::StringListConfiguration | Unknown

    define_variant_factories(
      {number_configuration, NumberConfiguration, AWS::QBusiness::NumberAttributeBoostingConfiguration},
      {string_configuration, StringConfiguration, AWS::QBusiness::StringAttributeBoostingConfiguration},
      {date_configuration, DateConfiguration, AWS::QBusiness::DateAttributeBoostingConfiguration},
      {string_list_configuration, StringListConfiguration, AWS::QBusiness::StringListAttributeBoostingConfiguration},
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
                 when "numberConfiguration"     then Variants::NumberConfiguration.new(pull)
                 when "stringConfiguration"     then Variants::StringConfiguration.new(pull)
                 when "dateConfiguration"       then Variants::DateConfiguration.new(pull)
                 when "stringListConfiguration" then Variants::StringListConfiguration.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DocumentAttributeBoostingConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DocumentAttributeBoostingConfiguration",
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
              in Variants::NumberConfiguration     then "numberConfiguration"
              in Variants::StringConfiguration     then "stringConfiguration"
              in Variants::DateConfiguration       then "dateConfiguration"
              in Variants::StringListConfiguration then "stringListConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::DocumentAttributeBoostingConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::DocumentAttributeBoostingConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::DocumentAttributeBoostingConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::DocumentAttributeBoostingConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::DocumentAttributeBoostingConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::DocumentAttributeBoostingLevel, DocumentAttributeBoostingLevel,
    {None, "NONE", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {VeryHigh, "VERY_HIGH", ""},
    {One, "ONE", ""},
    {Two, "TWO", ""},
  )

  # The condition used for the target document attribute or metadata field
  # when ingesting documents into Amazon Q Business. You use this with
  # [`DocumentAttributeTarget`](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeTarget.html)
  # to apply the condition.
  #
  # For example, you can create the 'Department' target field and have it
  # prefill department names associated with the documents based on
  # information in the 'Source_URI' field. Set the condition that if the
  # 'Source_URI' field contains 'financial' in its URI value, then prefill
  # the target field 'Department' with the target value 'Finance' for the
  # document.
  #
  # Amazon Q Business can't create a target field if it has not already been
  # created as an index field. After you create your index field, you can
  # create a document metadata field using `DocumentAttributeTarget`. Amazon
  # Q Business then will map your newly created metadata field to your index
  # field.
  class DocumentAttributeCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the document attribute used for the condition.
    #
    # For example, 'Source_URI' could be an identifier for the attribute or
    # metadata field that contains source URIs associated with the
    # documents.
    #
    # Amazon Q Business currently doesn't support `_document_body` as an
    # attribute key used for the condition.
    member key : ::String, "key", required: true

    # **Required.**
    # The identifier of the document attribute used for the condition.
    #
    # For example, 'Source_URI' could be an identifier for the attribute or
    # metadata field that contains source URIs associated with the
    # documents.
    #
    # Amazon Q Business currently does not support `_document_body` as an
    # attribute key used for the condition.
    member operator : (AWS::QBusiness::DocumentEnrichmentConditionOperator | ::String), "operator", converter: AWS::QBusiness::Converters::DocumentEnrichmentConditionOperator, required: true

    member value : AWS::QBusiness::DocumentAttributeValue::Type, "value", converter: AWS::QBusiness::DocumentAttributeValue

    define_shape_methods
  end

  # Configuration information for document attributes. Document attributes
  # are metadata or fields associated with your documents. For example, the
  # company department name associated with each document.
  #
  # For more information, see [Understanding document
  # attributes](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/doc-attributes.html).
  class DocumentAttributeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the document attribute.
    member name : ::String, "name"

    # The type of document attribute.
    member type_ : (AWS::QBusiness::AttributeType | ::String), "type", converter: AWS::QBusiness::Converters::AttributeType

    # Information about whether the document attribute can be used by an end
    # user to search for information on their web experience.
    member search : (AWS::QBusiness::Status | ::String), "search", converter: AWS::QBusiness::Converters::Status

    define_shape_methods
  end

  # The target document attribute or metadata field you want to alter when
  # ingesting documents into Amazon Q Business.
  #
  # For example, you can delete all customer identification numbers
  # associated with the documents, stored in the document metadata field
  # called 'Customer_ID' by setting the target key as 'Customer_ID' and the
  # deletion flag to `TRUE`. This removes all customer ID values in the
  # field 'Customer_ID'. This would scrub personally identifiable
  # information from each document's metadata.
  #
  # Amazon Q Business can't create a target field if it has not already been
  # created as an index field. After you create your index field, you can
  # create a document metadata field using
  # [`DocumentAttributeTarget`](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeTarget.html).
  # Amazon Q Business will then map your newly created document attribute to
  # your index field.
  #
  # You can also use this with
  # [`DocumentAttributeCondition`](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeCondition.html).
  class DocumentAttributeTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the target document attribute or metadata field. For
    # example, 'Department' could be an identifier for the target attribute
    # or metadata field that includes the department names associated with
    # the documents.
    member key : ::String, "key", required: true

    member value : AWS::QBusiness::DocumentAttributeValue::Type, "value", converter: AWS::QBusiness::DocumentAttributeValue

    # `TRUE` to delete the existing target value for your specified target
    # attribute key. You cannot create a target value and set this to
    # `TRUE`.
    member attribute_value_operator : (AWS::QBusiness::AttributeValueOperator | ::String), "attributeValueOperator", converter: AWS::QBusiness::Converters::AttributeValueOperator

    define_shape_methods
  end

  # The value of a document attribute. You can only provide one value for a
  # document attribute.
  module DocumentAttributeValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_string_list_value, Variants::StringListValue, ::Array(::String)},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_date_value, Variants::DateValue, ::Time},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string.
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

      # A list of strings.
      class StringListValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list_value, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A long integer value.
      class LongValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_value, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A date expressed as an ISO 8601 string.
      #
      # It's important for the time zone to be included in the ISO 8601
      # date-time format. For example, 2012-03-25T12:30:10+01:00 is the ISO
      # 8601 date-time format for March 25th 2012 at 12:30PM (plus 10 seconds)
      # in Central European Time.
      class DateValue
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_date_value, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::EpochSecondsConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EpochSecondsConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::StringListValue | Variants::LongValue | Variants::DateValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {string_list_value, StringListValue, ::Array(::String)},
      {long_value, LongValue, ::Int64},
      {date_value, DateValue, ::Time},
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
                 when "stringValue"     then Variants::StringValue.new(pull)
                 when "stringListValue" then Variants::StringListValue.new(pull)
                 when "longValue"       then Variants::LongValue.new(pull)
                 when "dateValue"       then Variants::DateValue.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DocumentAttributeValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DocumentAttributeValue",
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
              in Variants::StringValue     then "stringValue"
              in Variants::StringListValue then "stringListValue"
              in Variants::LongValue       then "longValue"
              in Variants::DateValue       then "dateValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::DocumentAttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::DocumentAttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::DocumentAttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::DocumentAttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::DocumentAttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The contents of a document.
  #
  # **Note:**
  #
  # Documents have size limitations. The maximum file size for a document is
  # 50 MB. The maximum amount of text that can be extracted from a single
  # document is 5 MB. For more information, see [Supported document formats in
  # Amazon Q
  # Business](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/doc-types.html).
  module DocumentContent
    module Readers
      define_variant_readers(
        {as_blob, Variants::Blob, ::Bytes},
        {as_s3, Variants::S3, AWS::QBusiness::S3},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The contents of the document. Documents passed to the `blob` parameter
      # must be base64 encoded. Your code might not need to encode the
      # document file bytes if you're using an Amazon Web Services SDK to call
      # Amazon Q Business APIs. If you are calling the Amazon Q Business
      # endpoint directly using REST, you must base64 encode the contents
      # before sending.
      class Blob
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_blob, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # The path to the document in an Amazon S3 bucket.
      class S3
        getter value : AWS::QBusiness::S3

        def initialize(@value : AWS::QBusiness::S3)
        end

        include Readers
        override_variant_reader(as_s3, AWS::QBusiness::S3)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::S3.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Blob | Variants::S3 | Unknown

    define_variant_factories(
      {blob, Blob, ::Bytes},
      {s3, S3, AWS::QBusiness::S3},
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
                 when "blob" then Variants::Blob.new(pull)
                 when "s3"   then Variants::S3.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DocumentContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DocumentContent",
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
              in Variants::Blob then "blob"
              in Variants::S3   then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::DocumentContent::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::DocumentContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::DocumentContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::DocumentContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::DocumentContent.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::DocumentContentOperator, DocumentContentOperator,
    {Delete, "DELETE", ""},
  )

  # The details of a document within an Amazon Q Business index.
  class DocumentDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document.
    member document_id : ::String, "documentId"

    # The current status of the document.
    member status : (AWS::QBusiness::DocumentStatus | ::String), "status", converter: AWS::QBusiness::Converters::DocumentStatus

    # An error message associated with the document.
    member error : AWS::QBusiness::ErrorDetail, "error"

    # The timestamp for when the document was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp for when the document was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::DocumentEnrichmentConditionOperator, DocumentEnrichmentConditionOperator,
    {GreaterThan, "GREATER_THAN", ""},
    {GreaterThanOrEquals, "GREATER_THAN_OR_EQUALS", ""},
    {LessThan, "LESS_THAN", ""},
    {LessThanOrEquals, "LESS_THAN_OR_EQUALS", ""},
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {Contains, "CONTAINS", ""},
    {NotContains, "NOT_CONTAINS", ""},
    {Exists, "EXISTS", ""},
    {NotExists, "NOT_EXISTS", ""},
    {BeginsWith, "BEGINS_WITH", ""},
  )

  # Provides the configuration information for altering document metadata
  # and content during the document ingestion process.
  #
  # For more information, see [Custom document
  # enrichment](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/custom-document-enrichment.html).
  class DocumentEnrichmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration information to alter document attributes or metadata
    # fields and content when ingesting documents into Amazon Q Business.
    member inline_configurations : ::Array(AWS::QBusiness::InlineDocumentEnrichmentConfiguration), "inlineConfigurations"

    member pre_extraction_hook_configuration : AWS::QBusiness::HookConfiguration, "preExtractionHookConfiguration"

    member post_extraction_hook_configuration : AWS::QBusiness::HookConfiguration, "postExtractionHookConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::DocumentStatus, DocumentStatus,
    {Received, "RECEIVED", ""},
    {Processing, "PROCESSING", ""},
    {Indexed, "INDEXED", ""},
    {Updated, "UPDATED", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {DocumentFailedToIndex, "DOCUMENT_FAILED_TO_INDEX", ""},
  )

  # The identifier of the data source Amazon Q Business will generate
  # responses from.
  class EligibleDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the index the data source is attached to.
    member index_id : ::String, "indexId"

    # The identifier of the data source.
    member data_source_id : ::String, "dataSourceId"

    define_shape_methods
  end

  # Provides the identifier of the KMS key used to encrypt data indexed by
  # Amazon Q Business. Amazon Q Business doesn't support asymmetric keys.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the KMS key. Amazon Q Business doesn't support
    # asymmetric keys.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kms_key_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The end of the streaming input for the `Chat` API.
  class EndOfInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ErrorCode, ErrorCode,
    {InternalError, "InternalError", ""},
    {InvalidRequest, "InvalidRequest", ""},
    {ResourceInactive, "ResourceInactive", ""},
    {ResourceNotFound, "ResourceNotFound", ""},
  )

  # Provides information about a Amazon Q Business request error.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message explaining the Amazon Q Business request error.
    member error_message : ::String, "errorMessage"

    # The code associated with the Amazon Q Business request error.
    member error_code : (AWS::QBusiness::ErrorCode | ::String), "errorCode", converter: AWS::QBusiness::Converters::ErrorCode

    define_shape_methods
  end

  struct ExternalResourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An external resource that you configured with your application is
  # returning errors and preventing this operation from succeeding. Fix
  # those errors and try again.
  class ExternalResourceException < ServiceError
    json_error ExternalResourceExceptionPayload, message: message, message_key: "message"
  end

  # A failed file upload during web experience chat.
  class FailedAttachmentEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the conversation associated with the failed file
    # upload.
    member conversation_id : ::String, "conversationId"

    # The identifier of the end user chat message associated with the file
    # upload.
    member user_message_id : ::String, "userMessageId"

    # The identifier of the AI-generated message associated with the file
    # upload.
    member system_message_id : ::String, "systemMessageId"

    member attachment : AWS::QBusiness::AttachmentOutput, "attachment"

    define_shape_methods
  end

  # A list of documents that could not be removed from an Amazon Q Business
  # index. Each entry contains an error message that indicates why the
  # document couldn't be removed from the index.
  class FailedDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the document that couldn't be removed from the
    # Amazon Q Business index.
    member id : ::String, "id"

    # An explanation for why the document couldn't be removed from the
    # index.
    member error : AWS::QBusiness::ErrorDetail, "error"

    # The identifier of the Amazon Q Business data source connector that
    # contains the failed document.
    member data_source_id : ::String, "dataSourceId"

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Q Business application.
    member display_name : ::String, "displayName"

    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId"

    # The Amazon Resource Name (ARN) of the Amazon Q Business application.
    member application_arn : ::String, "applicationArn"

    # The authentication type being used by a Amazon Q Business application.
    member identity_type : (AWS::QBusiness::IdentityType | ::String), "identityType", converter: AWS::QBusiness::Converters::IdentityType

    # The Amazon Resource Name (ARN) of an identity provider being used by
    # an Amazon Q Business application.
    member iam_identity_provider_arn : ::String, "iamIdentityProviderArn"

    # The Amazon Resource Name (ARN) of the AWS IAM Identity Center instance
    # attached to your Amazon Q Business application.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn"

    # The Amazon Resource Name (ARN) of the IAM with permissions to access
    # your CloudWatch logs and metrics.
    member role_arn : ::String, "roleArn"

    # The status of the Amazon Q Business application.
    member status : (AWS::QBusiness::ApplicationStatus | ::String), "status", converter: AWS::QBusiness::Converters::ApplicationStatus

    # A description for the Amazon Q Business application.
    member description : ::String, "description"

    # The identifier of the Amazon Web Services KMS key that is used to
    # encrypt your data. Amazon Q Business doesn't support asymmetric keys.
    member encryption_configuration : AWS::QBusiness::EncryptionConfiguration, "encryptionConfiguration"

    # The Unix timestamp when the Amazon Q Business application was last
    # updated.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the Amazon Q Business application was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # If the `Status` field is set to `ERROR`, the `ErrorMessage` field
    # contains a description of the error that caused the synchronization to
    # fail.
    member error : AWS::QBusiness::ErrorDetail, "error"

    # Settings for whether end users can upload files directly during chat.
    member attachments_configuration : AWS::QBusiness::AppliedAttachmentsConfiguration, "attachmentsConfiguration"

    # Settings for whether end users can create and use Amazon Q Apps in the
    # web experience.
    member q_apps_configuration : AWS::QBusiness::QAppsConfiguration, "qAppsConfiguration"

    # Configuration information about chat response personalization. For
    # more information, see [Personalizing chat
    # responses](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/personalizing-chat-responses.html).
    member personalization_configuration : AWS::QBusiness::PersonalizationConfiguration, "personalizationConfiguration"

    # Settings for auto-subscription behavior for this application. This is
    # only applicable to SAML and OIDC applications.
    member auto_subscription_configuration : AWS::QBusiness::AutoSubscriptionConfiguration, "autoSubscriptionConfiguration"

    # The OIDC client ID for a Amazon Q Business application.
    member client_ids_for_oidc : ::Array(::String), "clientIdsForOIDC"

    # The Amazon Quick Suite authentication configuration for the Amazon Q
    # Business application.
    member quick_sight_configuration : AWS::QBusiness::QuickSightConfiguration, "quickSightConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display_name="
      @display_name.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", application_arn="
      @application_arn.inspect(io)
      io << ", identity_type="
      @identity_type.inspect(io)
      io << ", iam_identity_provider_arn="
      @iam_identity_provider_arn.inspect(io)
      io << ", identity_center_application_arn="
      @identity_center_application_arn.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", encryption_configuration="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", error="
      @error.inspect(io)
      io << ", attachments_configuration="
      @attachments_configuration.inspect(io)
      io << ", q_apps_configuration="
      @q_apps_configuration.inspect(io)
      io << ", personalization_configuration="
      @personalization_configuration.inspect(io)
      io << ", auto_subscription_configuration="
      @auto_subscription_configuration.inspect(io)
      io << ", client_ids_for_oidc="
      @client_ids_for_oidc.inspect(io)
      io << ", quick_sight_configuration="
      @quick_sight_configuration.inspect(io)
      io << ">"
    end
  end

  class GetChatControlsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application for which the chat controls are
    # configured.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The maximum number of configured chat controls to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of Amazon Q Business chat controls configured.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetChatControlsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response scope configured for a Amazon Q Business application.
    # This determines whether your application uses its retrieval augmented
    # generation (RAG) system to generate answers only from your enterprise
    # data, or also uses the large language models (LLM) knowledge to
    # respons to end user questions in chat.
    member response_scope : (AWS::QBusiness::ResponseScope | ::String), "responseScope", converter: AWS::QBusiness::Converters::ResponseScope

    # The chat response orchestration settings for your application.
    #
    # **Note:**
    #
    # Chat orchestration is optimized to work for English language content.
    # For more details on language support in Amazon Q Business, see
    # [Supported
    # languages](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/supported-languages.html).
    member orchestration_configuration : AWS::QBusiness::AppliedOrchestrationConfiguration, "orchestrationConfiguration"

    # The phrases blocked from chat by your chat control configuration.
    member blocked_phrases : AWS::QBusiness::BlockedPhrasesConfiguration, "blockedPhrases"

    # The topic specific controls configured for a Amazon Q Business
    # application.
    member topic_configurations : ::Array(AWS::QBusiness::TopicConfiguration), "topicConfigurations"

    # The configuration details for `CREATOR_MODE`.
    member creator_mode_configuration : AWS::QBusiness::AppliedCreatorModeConfiguration, "creatorModeConfiguration"

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of Amazon Q Business chat controls configured.
    member next_token : ::String, "nextToken"

    # The hallucination reduction settings for your application.
    member hallucination_reduction_configuration : AWS::QBusiness::HallucinationReductionConfiguration, "hallucinationReductionConfiguration"

    define_shape_methods
  end

  class GetChatResponseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application containing
    # the chat response configuration to retrieve.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the chat response configuration to retrieve
    # from the specified application.
    member chat_response_configuration_id : ::String, "chatResponseConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "chatResponseConfigurationId"}

    define_shape_methods
  end

  class GetChatResponseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the retrieved chat response configuration.
    member chat_response_configuration_id : ::String, "chatResponseConfigurationId"

    # The Amazon Resource Name (ARN) of the retrieved chat response
    # configuration, which uniquely identifies the resource across all
    # Amazon Web Services services.
    member chat_response_configuration_arn : ::String, "chatResponseConfigurationArn"

    # The human-readable name of the retrieved chat response configuration,
    # making it easier to identify among multiple configurations.
    member display_name : ::String, "displayName"

    # The timestamp indicating when the chat response configuration was
    # initially created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The currently active configuration settings that are being used to
    # generate responses in the Amazon Q Business application.
    member in_use_configuration : AWS::QBusiness::ChatResponseConfigurationDetail, "inUseConfiguration"

    # Information about the most recent update to the configuration,
    # including timestamp and modification details.
    member last_update_configuration : AWS::QBusiness::ChatResponseConfigurationDetail, "lastUpdateConfiguration"

    define_shape_methods
  end

  class GetDataAccessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the data accessor to retrieve.
    member data_accessor_id : ::String, "dataAccessorId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataAccessorId"}

    define_shape_methods
  end

  class GetDataAccessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The friendly name of the data accessor.
    member display_name : ::String, "displayName"

    # The unique identifier of the data accessor.
    member data_accessor_id : ::String, "dataAccessorId"

    # The Amazon Resource Name (ARN) of the data accessor.
    member data_accessor_arn : ::String, "dataAccessorArn"

    # The unique identifier of the Amazon Q Business application associated
    # with this data accessor.
    member application_id : ::String, "applicationId"

    # The Amazon Resource Name (ARN) of the IAM Identity Center application
    # associated with this data accessor.
    member idc_application_arn : ::String, "idcApplicationArn"

    # The Amazon Resource Name (ARN) of the IAM role for the ISV associated
    # with this data accessor.
    member principal : ::String, "principal"

    # The list of action configurations specifying the allowed actions and
    # any associated filters.
    member action_configurations : ::Array(AWS::QBusiness::ActionConfiguration), "actionConfigurations"

    # The authentication configuration details for the data accessor. This
    # specifies how the ISV authenticates when accessing data through this
    # data accessor.
    member authentication_detail : AWS::QBusiness::DataAccessorAuthenticationDetail, "authenticationDetail"

    # The timestamp when the data accessor was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the data accessor was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display_name="
      io << "[REDACTED]"
      io << ", data_accessor_id="
      @data_accessor_id.inspect(io)
      io << ", data_accessor_arn="
      @data_accessor_arn.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", idc_application_arn="
      @idc_application_arn.inspect(io)
      io << ", principal="
      @principal.inspect(io)
      io << ", action_configurations="
      @action_configurations.inspect(io)
      io << ", authentication_detail="
      @authentication_detail.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identfier of the index used with the data source connector.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # The identifier of the data source connector.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    define_shape_methods
  end

  class GetDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId"

    # The identifier of the index linked to the data source connector.
    member index_id : ::String, "indexId"

    # The identifier of the data source connector.
    member data_source_id : ::String, "dataSourceId"

    # The Amazon Resource Name (ARN) of the data source.
    member data_source_arn : ::String, "dataSourceArn"

    # The name for the data source connector.
    member display_name : ::String, "displayName"

    # The type of the data source connector. For example, `S3`.
    member type_ : ::String, "type"

    # The details of how the data source connector is configured.
    member configuration : ::AWS::Document, "configuration"

    # Configuration information for an Amazon VPC (Virtual Private Cloud) to
    # connect to your data source.
    member vpc_configuration : AWS::QBusiness::DataSourceVpcConfiguration, "vpcConfiguration"

    # The Unix timestamp when the data source connector was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the data source connector was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The description for the data source connector.
    member description : ::String, "description"

    # The current status of the data source connector. When the `Status`
    # field value is `FAILED`, the `ErrorMessage` field contains a
    # description of the error that caused the data source connector to
    # fail.
    member status : (AWS::QBusiness::DataSourceStatus | ::String), "status", converter: AWS::QBusiness::Converters::DataSourceStatus

    # The schedule for Amazon Q Business to update the index.
    member sync_schedule : ::String, "syncSchedule"

    # The Amazon Resource Name (ARN) of the role with permission to access
    # the data source and required resources.
    member role_arn : ::String, "roleArn"

    # When the `Status` field value is `FAILED`, the `ErrorMessage` field
    # contains a description of the error that caused the data source
    # connector to fail.
    member error : AWS::QBusiness::ErrorDetail, "error"

    member document_enrichment_configuration : AWS::QBusiness::DocumentEnrichmentConfiguration, "documentEnrichmentConfiguration"

    # The configuration for extracting information from media in documents
    # for the data source.
    member media_extraction_configuration : AWS::QBusiness::MediaExtractionConfiguration, "mediaExtractionConfiguration"

    define_shape_methods
  end

  class GetDocumentContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application containing
    # the document. This ensures the request is scoped to the correct
    # application environment and its associated security policies.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index where documents are indexed.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # The identifier of the data source from which the document was
    # ingested. This field is not present if the document is ingested by
    # directly calling the BatchPutDocument API. If the document is from a
    # file-upload data source, the datasource will be
    # "uploaded-docs-file-stat-datasourceid".
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, http: {location: :query, wire: "dataSourceId"}

    # **Required.**
    # The unique identifier of the document that is indexed via
    # BatchPutDocument API or file-upload or connector sync. It is also
    # found in chat or chatSync response.
    member document_id : ::String, "documentId", ignore_serialize: true, required: true, http: {location: :label, wire: "documentId"}

    # Document outputFormat. Defaults to RAW if not selected.
    member output_format : (AWS::QBusiness::OutputFormat | ::String), "outputFormat", converter: AWS::QBusiness::Converters::OutputFormat, ignore_serialize: true, http: {location: :query, wire: "outputFormat"}

    define_shape_methods
  end

  class GetDocumentContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A pre-signed URL that provides temporary access to download the
    # document content directly from Amazon Q Business. The URL expires
    # after 5 minutes for security purposes. This URL is generated only
    # after successful ACL validation.
    member presigned_url : ::String, "presignedUrl", required: true

    # **Required.**
    # The MIME type of the document content. When outputFormat is RAW, this
    # corresponds to the original document's MIME type (e.g.,
    # application/pdf, text/plain,
    # application/vnd.openxmlformats-officedocument.wordprocessingml.document).
    # When outputFormat is EXTRACTED, the MIME type is always
    # application/json.
    member mime_type : ::String, "mimeType", required: true

    define_shape_methods
  end

  class GetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application id the group is attached to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index the group is attached to.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # The name of the group.
    member group_name : ::String, "groupName", ignore_serialize: true, required: true, http: {location: :label, wire: "groupName"}

    # The identifier of the data source the group is attached to.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, http: {location: :query, wire: "dataSourceId"}

    define_shape_methods
  end

  class GetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the group.
    member status : AWS::QBusiness::GroupStatusDetail, "status"

    # The status history of the group.
    member status_history : ::Array(AWS::QBusiness::GroupStatusDetail), "statusHistory"

    define_shape_methods
  end

  class GetIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application connected to the
    # index.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business index you want information on.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    define_shape_methods
  end

  class GetIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business application associated with
    # the index.
    member application_id : ::String, "applicationId"

    # The identifier of the Amazon Q Business index.
    member index_id : ::String, "indexId"

    # The name of the Amazon Q Business index.
    member display_name : ::String, "displayName"

    # The Amazon Resource Name (ARN) of the Amazon Q Business index.
    member index_arn : ::String, "indexArn"

    # The current status of the index. When the value is `ACTIVE`, the index
    # is ready for use. If the `Status` field value is `FAILED`, the
    # `ErrorMessage` field contains a message that explains why.
    member status : (AWS::QBusiness::IndexStatus | ::String), "status", converter: AWS::QBusiness::Converters::IndexStatus

    # The type of index attached to your Amazon Q Business application.
    member type_ : (AWS::QBusiness::IndexType | ::String), "type", converter: AWS::QBusiness::Converters::IndexType

    # The description for the Amazon Q Business index.
    member description : ::String, "description"

    # The Unix timestamp when the Amazon Q Business index was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the Amazon Q Business index was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The storage capacity units chosen for your Amazon Q Business index.
    member capacity_configuration : AWS::QBusiness::IndexCapacityConfiguration, "capacityConfiguration"

    # Configuration information for document attributes or metadata.
    # Document metadata are fields associated with your documents. For
    # example, the company department name associated with each document.
    # For more information, see [Understanding document
    # attributes](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/doc-attributes-types.html#doc-attributes).
    member document_attribute_configurations : ::Array(AWS::QBusiness::DocumentAttributeConfiguration), "documentAttributeConfigurations"

    # When the `Status` field value is `FAILED`, the `ErrorMessage` field
    # contains a message that explains why.
    member error : AWS::QBusiness::ErrorDetail, "error"

    # Provides information about the number of documents indexed.
    member index_statistics : AWS::QBusiness::IndexStatistics, "indexStatistics"

    define_shape_methods
  end

  class GetMediaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business which contains the media
    # object.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business conversation.
    member conversation_id : ::String, "conversationId", ignore_serialize: true, required: true, http: {location: :label, wire: "conversationId"}

    # **Required.**
    # The identifier of the Amazon Q Business message.
    member message_id : ::String, "messageId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageId"}

    # **Required.**
    # The identifier of the media object. You can find this in the
    # `sourceAttributions` returned by the `Chat`, `ChatSync`, and
    # `ListMessages` API responses.
    member media_id : ::String, "mediaId", ignore_serialize: true, required: true, http: {location: :label, wire: "mediaId"}

    define_shape_methods
  end

  class GetMediaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The base64-encoded bytes of the media object.
    member media_bytes : ::Bytes, "mediaBytes", converter: AWS::JSON::Base64Converter

    # The MIME type of the media object (image/png).
    member media_mime_type : ::String, "mediaMimeType"

    define_shape_methods
  end

  class GetPluginRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application which contains the plugin.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the plugin.
    member plugin_id : ::String, "pluginId", ignore_serialize: true, required: true, http: {location: :label, wire: "pluginId"}

    define_shape_methods
  end

  class GetPluginResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the application which contains the plugin.
    member application_id : ::String, "applicationId"

    # The identifier of the plugin.
    member plugin_id : ::String, "pluginId"

    # The name of the plugin.
    member display_name : ::String, "displayName"

    # The type of the plugin.
    member type_ : (AWS::QBusiness::PluginType | ::String), "type", converter: AWS::QBusiness::Converters::PluginType

    # The source URL used for plugin configuration.
    member server_url : ::String, "serverUrl"

    member auth_configuration : AWS::QBusiness::PluginAuthConfiguration::Type, "authConfiguration", converter: AWS::QBusiness::PluginAuthConfiguration

    # Configuration information required to create a custom plugin.
    member custom_plugin_configuration : AWS::QBusiness::CustomPluginConfiguration, "customPluginConfiguration"

    # The current status of a plugin. A plugin is modified asynchronously.
    member build_status : (AWS::QBusiness::PluginBuildStatus | ::String), "buildStatus", converter: AWS::QBusiness::Converters::PluginBuildStatus

    # The Amazon Resource Name (ARN) of the role with permission to access
    # resources needed to create the plugin.
    member plugin_arn : ::String, "pluginArn"

    # The current state of the plugin.
    member state : (AWS::QBusiness::PluginState | ::String), "state", converter: AWS::QBusiness::Converters::PluginState

    # The timestamp for when the plugin was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp for when the plugin was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", plugin_id="
      @plugin_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", server_url="
      @server_url.inspect(io)
      io << ", auth_configuration="
      @auth_configuration.inspect(io)
      io << ", custom_plugin_configuration="
      io << "[REDACTED]"
      io << ", build_status="
      @build_status.inspect(io)
      io << ", plugin_arn="
      @plugin_arn.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    define_shape_methods
  end

  class GetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON representation of the permission policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetRetrieverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application using the
    # retriever.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the retriever.
    member retriever_id : ::String, "retrieverId", ignore_serialize: true, required: true, http: {location: :label, wire: "retrieverId"}

    define_shape_methods
  end

  class GetRetrieverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business application using the
    # retriever.
    member application_id : ::String, "applicationId"

    # The identifier of the retriever.
    member retriever_id : ::String, "retrieverId"

    # The Amazon Resource Name (ARN) of the IAM role associated with the
    # retriever.
    member retriever_arn : ::String, "retrieverArn"

    # The type of the retriever.
    member type_ : (AWS::QBusiness::RetrieverType | ::String), "type", converter: AWS::QBusiness::Converters::RetrieverType

    # The status of the retriever.
    member status : (AWS::QBusiness::RetrieverStatus | ::String), "status", converter: AWS::QBusiness::Converters::RetrieverStatus

    # The name of the retriever.
    member display_name : ::String, "displayName"

    member configuration : AWS::QBusiness::RetrieverConfiguration::Type, "configuration", converter: AWS::QBusiness::RetrieverConfiguration

    # The Amazon Resource Name (ARN) of the role with the permission to
    # access the retriever and required resources.
    member role_arn : ::String, "roleArn"

    # The Unix timestamp when the retriever was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the retriever was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application connected to the user.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The user email address attached to the user.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    define_shape_methods
  end

  class GetUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of user aliases attached to a user.
    member user_aliases : ::Array(AWS::QBusiness::UserAlias), "userAliases"

    define_shape_methods
  end

  class GetWebExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application linked to the web
    # experience.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business web experience.
    member web_experience_id : ::String, "webExperienceId", ignore_serialize: true, required: true, http: {location: :label, wire: "webExperienceId"}

    define_shape_methods
  end

  class GetWebExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business application linked to the web
    # experience.
    member application_id : ::String, "applicationId"

    # The identifier of the Amazon Q Business web experience.
    member web_experience_id : ::String, "webExperienceId"

    # The Amazon Resource Name (ARN) of the role with the permission to
    # access the Amazon Q Business web experience and required resources.
    member web_experience_arn : ::String, "webExperienceArn"

    # The endpoint of your Amazon Q Business web experience.
    member default_endpoint : ::String, "defaultEndpoint"

    # The current status of the Amazon Q Business web experience. When the
    # `Status` field value is `FAILED`, the `ErrorMessage` field contains a
    # description of the error that caused the data source connector to
    # fail.
    member status : (AWS::QBusiness::WebExperienceStatus | ::String), "status", converter: AWS::QBusiness::Converters::WebExperienceStatus

    # The Unix timestamp when the Amazon Q Business web experience was last
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the Amazon Q Business web experience was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The title for your Amazon Q Business web experience.
    member title : ::String, "title"

    # The subtitle for your Amazon Q Business web experience.
    member subtitle : ::String, "subtitle"

    # The customized welcome message for end users of an Amazon Q Business
    # web experience.
    member welcome_message : ::String, "welcomeMessage"

    # Determines whether sample prompts are enabled in the web experience
    # for an end user.
    member sample_prompts_control_mode : (AWS::QBusiness::WebExperienceSamplePromptsControlMode | ::String), "samplePromptsControlMode", converter: AWS::QBusiness::Converters::WebExperienceSamplePromptsControlMode

    # Gets the website domain origins that are allowed to embed the Amazon Q
    # Business web experience. The *domain origin* refers to the base URL
    # for accessing a website including the protocol (`http/https`), the
    # domain name, and the port number (if specified).
    member origins : ::Array(::String), "origins"

    # The Amazon Resource Name (ARN) of the service role attached to your
    # web experience.
    member role_arn : ::String, "roleArn"

    # Information about the identity provider (IdP) used to authenticate end
    # users of an Amazon Q Business web experience.
    member identity_provider_configuration : AWS::QBusiness::IdentityProviderConfiguration::Type, "identityProviderConfiguration", converter: AWS::QBusiness::IdentityProviderConfiguration

    # **Deprecated.** Property associated with legacy SAML IdP flow.
    # Deprecated in favor of using AWS IAM Identity Center for user
    # management.
    #
    # The authentication configuration information for your Amazon Q
    # Business web experience.
    member authentication_configuration : AWS::QBusiness::WebExperienceAuthConfiguration::Type, "authenticationConfiguration", converter: AWS::QBusiness::WebExperienceAuthConfiguration

    # When the `Status` field value is `FAILED`, the `ErrorMessage` field
    # contains a description of the error that caused the data source
    # connector to fail.
    member error : AWS::QBusiness::ErrorDetail, "error"

    # The browser extension configuration for an Amazon Q Business web
    # experience.
    member browser_extension_configuration : AWS::QBusiness::BrowserExtensionConfiguration, "browserExtensionConfiguration"

    # Gets the custom logo, favicon, font, and color used in the Amazon Q
    # web experience.
    member customization_configuration : AWS::QBusiness::CustomizationConfiguration, "customizationConfiguration"

    define_shape_methods
  end

  # A list of users or sub groups that belong to a group. This is for
  # generating Amazon Q Business chat results only from document a user has
  # access to.
  class GroupMembers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of sub groups that belong to a group. For example, the sub
    # groups "Research", "Engineering", and "Sales and Marketing" all belong
    # to the group "Company".
    member member_groups : ::Array(AWS::QBusiness::MemberGroup), "memberGroups"

    # A list of users that belong to a group. For example, a list of interns
    # all belong to the "Interns" group.
    member member_users : ::Array(AWS::QBusiness::MemberUser), "memberUsers"

    member s3_path_for_group_members : AWS::QBusiness::S3, "s3PathForGroupMembers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::GroupStatus, GroupStatus,
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Processing, "PROCESSING", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # Provides the details of a group's status.
  class GroupStatusDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of a group.
    member status : (AWS::QBusiness::GroupStatus | ::String), "status", converter: AWS::QBusiness::Converters::GroupStatus

    # The Unix timestamp when the Amazon Q Business application was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The details of an error associated a group status.
    member error_detail : AWS::QBusiness::ErrorDetail, "errorDetail"

    define_shape_methods
  end

  # Summary information for groups.
  class GroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the group the summary information is for.
    member group_name : ::String, "groupName"

    define_shape_methods
  end

  # Configuration information required to setup hallucination reduction. For
  # more information, see [hallucination
  # reduction](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/hallucination-reduction.html).
  #
  # **Note:**
  #
  # The hallucination reduction feature won't work if chat orchestration
  # controls are enabled for your application.
  class HallucinationReductionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Controls whether hallucination reduction has been enabled or disabled
    # for your application. The default status is `DISABLED`.
    member hallucination_reduction_control : (AWS::QBusiness::HallucinationReductionControl | ::String), "hallucinationReductionControl", converter: AWS::QBusiness::Converters::HallucinationReductionControl

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::HallucinationReductionControl, HallucinationReductionControl,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Provides the configuration information for invoking a Lambda function in
  # Lambda to alter document metadata and content when ingesting documents
  # into Amazon Q Business.
  #
  # You can configure your Lambda function using the
  # `PreExtractionHookConfiguration` parameter if you want to apply advanced
  # alterations on the original or raw documents.
  #
  # If you want to apply advanced alterations on the Amazon Q Business
  # structured documents, you must configure your Lambda function using
  # `PostExtractionHookConfiguration`.
  #
  # You can only invoke one Lambda function. However, this function can
  # invoke other functions it requires.
  #
  # For more information, see [Custom document
  # enrichment](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/custom-document-enrichment.html).
  class HookConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The condition used for when a Lambda function should be invoked.
    #
    # For example, you can specify a condition that if there are empty
    # date-time values, then Amazon Q Business should invoke a function that
    # inserts the current date-time.
    member invocation_condition : AWS::QBusiness::DocumentAttributeCondition, "invocationCondition"

    # The Amazon Resource Name (ARN) of the Lambda function during
    # ingestion. For more information, see [Using Lambda functions for
    # Amazon Q Business document
    # enrichment](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/cde-lambda-operations.html).
    member lambda_arn : ::String, "lambdaArn"

    # Stores the original, raw documents or the structured, parsed documents
    # before and after altering them. For more information, see [Data
    # contracts for Lambda
    # functions](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/cde-lambda-operations.html#cde-lambda-operations-data-contracts).
    member s3_bucket_name : ::String, "s3BucketName"

    # The Amazon Resource Name (ARN) of a role with permission to run
    # `PreExtractionHookConfiguration` and `PostExtractionHookConfiguration`
    # for altering document metadata and content during the document
    # ingestion process.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # Information about the IAM Identity Center Application used to configure
  # authentication for a plugin.
  class IdcAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM Identity Center Application
    # used to configure authentication.
    member idc_application_arn : ::String, "idcApplicationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role with permissions to
    # perform actions on Amazon Web Services services on your behalf.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Provides information about the identity provider (IdP) used to
  # authenticate end users of an Amazon Q Business web experience.
  module IdentityProviderConfiguration
    module Readers
      define_variant_readers(
        {as_saml_configuration, Variants::SamlConfiguration, AWS::QBusiness::SamlProviderConfiguration},
        {as_open_id_connect_configuration, Variants::OpenIDConnectConfiguration, AWS::QBusiness::OpenIDConnectProviderConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class SamlConfiguration
        getter value : AWS::QBusiness::SamlProviderConfiguration

        def initialize(@value : AWS::QBusiness::SamlProviderConfiguration)
        end

        include Readers
        override_variant_reader(as_saml_configuration, AWS::QBusiness::SamlProviderConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::SamlProviderConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class OpenIDConnectConfiguration
        getter value : AWS::QBusiness::OpenIDConnectProviderConfiguration

        def initialize(@value : AWS::QBusiness::OpenIDConnectProviderConfiguration)
        end

        include Readers
        override_variant_reader(as_open_id_connect_configuration, AWS::QBusiness::OpenIDConnectProviderConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::OpenIDConnectProviderConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SamlConfiguration | Variants::OpenIDConnectConfiguration | Unknown

    define_variant_factories(
      {saml_configuration, SamlConfiguration, AWS::QBusiness::SamlProviderConfiguration},
      {open_id_connect_configuration, OpenIDConnectConfiguration, AWS::QBusiness::OpenIDConnectProviderConfiguration},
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
                 when "samlConfiguration"          then Variants::SamlConfiguration.new(pull)
                 when "openIDConnectConfiguration" then Variants::OpenIDConnectConfiguration.new(pull)
                 else                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentityProviderConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentityProviderConfiguration",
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
              in Variants::SamlConfiguration          then "samlConfiguration"
              in Variants::OpenIDConnectConfiguration then "openIDConnectConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::IdentityProviderConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::IdentityProviderConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::IdentityProviderConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::IdentityProviderConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::IdentityProviderConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::IdentityType, IdentityType,
    {AwsIamIdpSaml, "AWS_IAM_IDP_SAML", ""},
    {AwsIamIdpOidc, "AWS_IAM_IDP_OIDC", ""},
    {AwsIamIdc, "AWS_IAM_IDC", ""},
    {AwsQuicksightIdp, "AWS_QUICKSIGHT_IDP", ""},
    {Anonymous, "ANONYMOUS", ""},
  )

  # The configuration for extracting semantic meaning from images in
  # documents. For more information, see [Extracting semantic meaning from
  # images and
  # visuals](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/extracting-meaning-from-images.html).
  class ImageExtractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify whether to extract semantic meaning from images and visuals
    # from documents.
    member image_extraction_status : (AWS::QBusiness::ImageExtractionStatus | ::String), "imageExtractionStatus", converter: AWS::QBusiness::Converters::ImageExtractionStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ImageExtractionStatus, ImageExtractionStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Details about an image source, including its identifier and format.
  class ImageSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for the image file.
    member media_id : ::String, "mediaId"

    # The MIME type of the image file.
    member media_mime_type : ::String, "mediaMimeType"

    define_shape_methods
  end

  # Summary information for your Amazon Q Business index.
  class Index
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the index.
    member display_name : ::String, "displayName"

    # The identifier for the index.
    member index_id : ::String, "indexId"

    # The Unix timestamp when the index was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when the index was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the index. When the status is `ACTIVE`, the
    # index is ready.
    member status : (AWS::QBusiness::IndexStatus | ::String), "status", converter: AWS::QBusiness::Converters::IndexStatus

    define_shape_methods
  end

  # Provides information about index capacity configuration.
  class IndexCapacityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of storage units configured for an Amazon Q Business index.
    member units : ::Int32, "units"

    define_shape_methods
  end

  # Provides information about the number of documents in an index.
  class IndexStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of documents indexed.
    member text_document_statistics : AWS::QBusiness::TextDocumentStatistics, "textDocumentStatistics"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::IndexStatus, IndexStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::IndexType, IndexType,
    {Enterprise, "ENTERPRISE", ""},
    {Starter, "STARTER", ""},
  )

  # Provides the configuration information for applying basic logic to alter
  # document metadata and content when ingesting documents into Amazon Q
  # Business.
  #
  # To apply advanced logic, to go beyond what you can do with basic logic,
  # see
  # [`HookConfiguration`](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_HookConfiguration.html).
  #
  # For more information, see [Custom document
  # enrichment](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/custom-document-enrichment.html).
  class InlineDocumentEnrichmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member condition : AWS::QBusiness::DocumentAttributeCondition, "condition"

    member target : AWS::QBusiness::DocumentAttributeTarget, "target"

    # `TRUE` to delete content if the condition used for the target
    # attribute is met.
    member document_content_operator : (AWS::QBusiness::DocumentContentOperator | ::String), "documentContentOperator", converter: AWS::QBusiness::Converters::DocumentContentOperator

    define_shape_methods
  end

  # A set of instructions that define how Amazon Q Business should generate
  # and format responses to user queries. This collection includes
  # parameters for controlling response characteristics such as length,
  # audience targeting, perspective, style, identity, tone, and custom
  # instructions.
  class InstructionCollection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the desired length of responses generated by Amazon Q
    # Business. This parameter allows administrators to control whether
    # responses are concise and brief or more detailed and comprehensive.
    member response_length : ::String, "responseLength"

    # Defines the intended audience for the responses, allowing Amazon Q
    # Business to tailor its language, terminology, and explanations
    # appropriately. This could range from technical experts to general
    # users with varying levels of domain knowledge.
    member target_audience : ::String, "targetAudience"

    # Determines the point of view or perspective from which Amazon Q
    # Business generates responses, such as first-person, second-person, or
    # third-person perspective, affecting how information is presented to
    # users.
    member perspective : ::String, "perspective"

    # Specifies the formatting and structural style of responses, such as
    # bullet points, paragraphs, step-by-step instructions, or other
    # organizational formats that enhance readability and comprehension.
    member output_style : ::String, "outputStyle"

    # Defines the persona or identity that Amazon Q Business should adopt
    # when responding to users, allowing for customization of the
    # assistant's character, role, or representation within an organization.
    member identity : ::String, "identity"

    # Controls the emotional tone and communication style of responses, such
    # as formal, casual, technical, friendly, or professional, to align with
    # organizational communication standards and user expectations.
    member tone : ::String, "tone"

    # Allows administrators to provide specific, custom instructions that
    # guide how Amazon Q Business should respond in particular scenarios or
    # to certain types of queries, enabling fine-grained control over
    # response generation.
    member custom_instructions : ::String, "customInstructions"

    # Provides sample responses or templates that Amazon Q Business can
    # reference when generating responses, helping to establish consistent
    # patterns and formats for different types of user queries.
    member examples : ::String, "examples"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An issue occurred with the internal server used for your Amazon Q
  # Business service. Wait some minutes and try again, or contact
  # [Support](http://aws.amazon.com/contact-us/) for help.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Stores an Amazon Kendra index as a retriever.
  class KendraIndexConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Kendra index.
    member index_id : ::String, "indexId", required: true

    define_shape_methods
  end

  struct LicenseNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permissions to perform the action because your license is
  # inactive. Ask your admin to activate your license and try again after
  # your licence is active.
  class LicenseNotFoundException < ServiceError
    json_error LicenseNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of Amazon Q Business applications.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of Amazon Q Business applications to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Q Business returns this token.
    # You can use this token in a subsequent request to retrieve the next
    # set of applications.
    member next_token : ::String, "nextToken"

    # An array of summary information on the configuration of one or more
    # Amazon Q Business applications.
    member applications : ::Array(AWS::QBusiness::Application), "applications"

    define_shape_methods
  end

  class ListAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The unique identifier of the Amazon Q Business web experience
    # conversation.
    member conversation_id : ::String, "conversationId", ignore_serialize: true, http: {location: :query, wire: "conversationId"}

    # The unique identifier of the user involved in the Amazon Q Business
    # web experience conversation.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # If the number of attachments returned exceeds `maxResults`, Amazon Q
    # Business returns a next token as a pagination token to retrieve the
    # next set of attachments.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of attachements to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of information on one or more attachments.
    member attachments : ::Array(AWS::QBusiness::Attachment), "attachments"

    # If the response is truncated, Amazon Q Business returns this token,
    # which you can use in a later request to list the next set of
    # attachments.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChatResponseConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application for which
    # to list available chat response configurations.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The maximum number of chat response configurations to return in a
    # single response. This parameter helps control pagination of results
    # when many configurations exist.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token used to retrieve the next set of results when the
    # number of configurations exceeds the specified `maxResults` value.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListChatResponseConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of chat response configuration summaries, each containing key
    # information about an available configuration in the specified
    # application.
    member chat_response_configurations : ::Array(AWS::QBusiness::ChatResponseConfiguration), "chatResponseConfigurations"

    # A pagination token that can be used in a subsequent request to
    # retrieve additional chat response configurations if the results were
    # truncated due to the `maxResults` parameter.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConversationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The identifier of the user involved in the Amazon Q Business web
    # experience conversation.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of Amazon Q Business conversations.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of Amazon Q Business conversations to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListConversationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Q Business returns this token,
    # which you can use in a later request to list the next set of messages.
    member next_token : ::String, "nextToken"

    # An array of summary information on the configuration of one or more
    # Amazon Q Business web experiences.
    member conversations : ::Array(AWS::QBusiness::Conversation), "conversations"

    define_shape_methods
  end

  class ListDataAccessorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The token for the next set of results. (You received this token from a
    # previous call.)
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDataAccessorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of data accessors.
    member data_accessors : ::Array(AWS::QBusiness::DataAccessor), "dataAccessors"

    # The token to use to retrieve the next set of results, if there are
    # any.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_accessors="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDataSourceSyncJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the data source connector.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # The identifier of the Amazon Q Business application connected to the
    # data source.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index used with the Amazon Q Business data
    # source connector.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # If the `maxResults` response was incpmplete because there is more data
    # to retriever, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of responses.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of synchronization jobs to return in the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The start time of the data source connector sync.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTime"}

    # The end time of the data source connector sync.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTime"}

    # Only returns synchronization jobs with the `Status` field equal to the
    # specified status.
    member status_filter : (AWS::QBusiness::DataSourceSyncJobStatus | ::String), "statusFilter", converter: AWS::QBusiness::Converters::DataSourceSyncJobStatus, ignore_serialize: true, http: {location: :query, wire: "syncStatus"}

    define_shape_methods
  end

  class ListDataSourceSyncJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A history of synchronization jobs for the data source connector.
    member history : ::Array(AWS::QBusiness::DataSourceSyncJob), "history"

    # If the response is truncated, Amazon Q Business returns this token.
    # You can use this token in any subsequent request to retrieve the next
    # set of jobs.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application linked to the data
    # source connectors.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index used with one or more data source
    # connectors.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of Amazon Q Business data source connectors.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of data source connectors to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDataSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information for one or more data source connector.
    member data_sources : ::Array(AWS::QBusiness::DataSource), "dataSources"

    # If the response is truncated, Amazon Q Business returns this token.
    # You can use this token in a subsequent request to retrieve the next
    # set of data source connectors.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDocumentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application id the documents are attached to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index the documents are attached to.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # The identifier of the data sources the documents are attached to.
    member data_source_ids : ::Array(::String), "dataSourceIds", ignore_serialize: true, http: {location: :query, wire: "dataSourceIds", list: true}

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of documents.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of documents to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDocumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of document details.
    member document_detail_list : ::Array(AWS::QBusiness::DocumentDetails), "documentDetailList"

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of documents.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application for getting a list of groups mapped
    # to users.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index for getting a list of groups mapped to
    # users.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # The timestamp identifier used for the latest `PUT` or `DELETE` action
    # for mapping users to their groups.
    member updated_earlier_than : ::Time, "updatedEarlierThan", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "updatedEarlierThan"}

    # The identifier of the data source for getting a list of groups mapped
    # to users.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, http: {location: :query, wire: "dataSourceId"}

    # If the previous response was incomplete (because there is more data to
    # retrieve), Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of groups that are mapped to users.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of returned groups that are mapped to users.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Q Business returns this token
    # that you can use in the subsequent request to retrieve the next set of
    # groups that are mapped to users.
    member next_token : ::String, "nextToken"

    # Summary information for list of groups that are mapped to users.
    member items : ::Array(AWS::QBusiness::GroupSummary), "items"

    define_shape_methods
  end

  class ListIndicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application connected to the
    # index.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # If the maxResults response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of Amazon Q Business indices.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of indices to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIndicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Q Business returns this token
    # that you can use in the subsequent request to retrieve the next set of
    # indexes.
    member next_token : ::String, "nextToken"

    # An array of information on the items in one or more indexes.
    member indices : ::Array(AWS::QBusiness::Index), "indices"

    define_shape_methods
  end

  class ListMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business web experience conversation.
    member conversation_id : ::String, "conversationId", ignore_serialize: true, required: true, http: {location: :label, wire: "conversationId"}

    # **Required.**
    # The identifier for the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The identifier of the user involved in the Amazon Q Business web
    # experience conversation.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # If the number of messages returned exceeds `maxResults`, Amazon Q
    # Business returns a next token as a pagination token to retrieve the
    # next set of messages.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of messages to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of information on one or more messages.
    member messages : ::Array(AWS::QBusiness::Message), "messages"

    # If the response is truncated, Amazon Q Business returns this token,
    # which you can use in a later request to list the next set of messages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPluginActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application the plugin is
    # attached to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business plugin.
    member plugin_id : ::String, "pluginId", ignore_serialize: true, required: true, http: {location: :label, wire: "pluginId"}

    # If the number of plugin actions returned exceeds `maxResults`, Amazon
    # Q Business returns a next token as a pagination token to retrieve the
    # next set of plugin actions.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of plugin actions to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPluginActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Q Business returns this token,
    # which you can use in a later request to list the next set of plugin
    # actions.
    member next_token : ::String, "nextToken"

    # An array of information on one or more plugin actions.
    member items : ::Array(AWS::QBusiness::ActionSummary), "items"

    define_shape_methods
  end

  class ListPluginTypeActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the plugin.
    member plugin_type : (AWS::QBusiness::PluginType | ::String), "pluginType", converter: AWS::QBusiness::Converters::PluginType, ignore_serialize: true, required: true, http: {location: :label, wire: "pluginType"}

    # If the number of plugins returned exceeds `maxResults`, Amazon Q
    # Business returns a next token as a pagination token to retrieve the
    # next set of plugins.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of plugins to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPluginTypeActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Q Business returns this token,
    # which you can use in a later request to list the next set of plugins.
    member next_token : ::String, "nextToken"

    # An array of information on one or more plugins.
    member items : ::Array(AWS::QBusiness::ActionSummary), "items"

    define_shape_methods
  end

  class ListPluginTypeMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the metadata returned exceeds `maxResults`, Amazon Q Business
    # returns a next token as a pagination token to retrieve the next set of
    # metadata.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of plugin metadata items to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPluginTypeMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Q Business returns this token,
    # which you can use in a later request to list the next set of plugin
    # metadata.
    member next_token : ::String, "nextToken"

    # An array of information on plugin metadata.
    member items : ::Array(AWS::QBusiness::PluginTypeMetadataSummary), "items"

    define_shape_methods
  end

  class ListPluginsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application the plugin is attached to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of plugins.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of documents to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPluginsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of plugins.
    member next_token : ::String, "nextToken"

    # Information about a configured plugin.
    member plugins : ::Array(AWS::QBusiness::Plugin), "plugins"

    define_shape_methods
  end

  class ListRetrieversRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application using the
    # retriever.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # If the number of retrievers returned exceeds `maxResults`, Amazon Q
    # Business returns a next token as a pagination token to retrieve the
    # next set of retrievers.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of retrievers returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRetrieversResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information for one or more retrievers.
    member retrievers : ::Array(AWS::QBusiness::Retriever), "retrievers"

    # If the response is truncated, Amazon Q Business returns this token,
    # which you can use in a later request to list the next set of
    # retrievers.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application linked to the
    # subscription.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of Amazon Q Business subscriptions.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of Amazon Q Business subscriptions to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the response is truncated, Amazon Q Business returns this token.
    # You can use this token in a subsequent request to retrieve the next
    # set of subscriptions.
    member next_token : ::String, "nextToken"

    # An array of summary information on the subscriptions configured for an
    # Amazon Q Business application.
    member subscriptions : ::Array(AWS::QBusiness::Subscription), "subscriptions"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q Business application or
    # data source to get a list of tags for.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags associated with the Amazon Q Business application or
    # data source.
    member tags : ::Array(AWS::QBusiness::Tag), "tags"

    define_shape_methods
  end

  class ListWebExperiencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application linked to the
    # listed web experiences.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # If the `maxResults` response was incomplete because there is more data
    # to retrieve, Amazon Q Business returns a pagination token in the
    # response. You can use this pagination token to retrieve the next set
    # of Amazon Q Business conversations.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of Amazon Q Business Web Experiences to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWebExperiencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summary information for one or more Amazon Q Business
    # experiences.
    member web_experiences : ::Array(AWS::QBusiness::WebExperience), "webExperiences"

    # If the response is truncated, Amazon Q Business returns this token,
    # which you can use in a later request to list the next set of messages.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The configuration for extracting information from media in documents.
  class MediaExtractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration for extracting semantic meaning from images in
    # documents. For more information, see [Extracting semantic meaning from
    # images and
    # visuals](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/extracting-meaning-from-images.html).
    member image_extraction_configuration : AWS::QBusiness::ImageExtractionConfiguration, "imageExtractionConfiguration"

    # Configuration settings for extracting and processing audio content
    # from media files.
    member audio_extraction_configuration : AWS::QBusiness::AudioExtractionConfiguration, "audioExtractionConfiguration"

    # Configuration settings for extracting and processing video content
    # from media files.
    member video_extraction_configuration : AWS::QBusiness::VideoExtractionConfiguration, "videoExtractionConfiguration"

    define_shape_methods
  end

  struct MediaTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested media object is too large to be returned.
  class MediaTooLargeException < ServiceError
    json_error MediaTooLargeExceptionPayload, message: message, message_key: "message"
  end

  # The sub groups that belong to a group.
  class MemberGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the sub group.
    member group_name : ::String, "groupName", required: true

    # The type of the sub group.
    member type_ : (AWS::QBusiness::MembershipType | ::String), "type", converter: AWS::QBusiness::Converters::MembershipType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::MemberRelation, MemberRelation,
    {And, "AND", ""},
    {Or, "OR", ""},
  )

  # The users that belong to a group.
  class MemberUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the user you want to map to a group.
    member user_id : ::String, "userId", required: true

    # The type of the user.
    member type_ : (AWS::QBusiness::MembershipType | ::String), "type", converter: AWS::QBusiness::Converters::MembershipType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::MembershipType, MembershipType,
    {Index, "INDEX", ""},
    {Datasource, "DATASOURCE", ""},
  )

  # A message in an Amazon Q Business web experience.
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business web experience message.
    member message_id : ::String, "messageId"

    # The content of the Amazon Q Business web experience message.
    member body : ::String, "body"

    # The timestamp of the first Amazon Q Business web experience message.
    member time : ::Time, "time", converter: AWS::JSON::EpochSecondsConverter

    # The type of Amazon Q Business message, whether `HUMAN` or `AI`
    # generated.
    member type_ : (AWS::QBusiness::MessageType | ::String), "type", converter: AWS::QBusiness::Converters::MessageType

    # A file directly uploaded into an Amazon Q Business web experience
    # chat.
    member attachments : ::Array(AWS::QBusiness::AttachmentOutput), "attachments"

    # The source documents used to generate Amazon Q Business web experience
    # message.
    member source_attribution : ::Array(AWS::QBusiness::SourceAttribution?), "sourceAttribution"

    member action_review : AWS::QBusiness::ActionReview, "actionReview"

    member action_execution : AWS::QBusiness::ActionExecution, "actionExecution"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::MessageType, MessageType,
    {User, "USER", ""},
    {System, "SYSTEM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::MessageUsefulness, MessageUsefulness,
    {Useful, "USEFUL", ""},
    {NotUseful, "NOT_USEFUL", ""},
  )

  # End user feedback on an AI-generated web experience chat message
  # usefulness.
  class MessageUsefulnessFeedback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The usefulness value assigned by an end user to a message.
    member usefulness : (AWS::QBusiness::MessageUsefulness | ::String), "usefulness", converter: AWS::QBusiness::Converters::MessageUsefulness, required: true

    # **Required.**
    # The timestamp for when the feedback was submitted.
    member submitted_at : ::Time, "submittedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for a usefulness rating.
    member reason : (AWS::QBusiness::MessageUsefulnessReason | ::String), "reason", converter: AWS::QBusiness::Converters::MessageUsefulnessReason

    # A comment given by an end user on the usefulness of an AI-generated
    # chat message.
    member comment : ::String, "comment"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::MessageUsefulnessReason, MessageUsefulnessReason,
    {NotFactuallyCorrect, "NOT_FACTUALLY_CORRECT", ""},
    {HarmfulOrUnsafe, "HARMFUL_OR_UNSAFE", ""},
    {IncorrectOrMissingSources, "INCORRECT_OR_MISSING_SOURCES", ""},
    {NotHelpful, "NOT_HELPFUL", ""},
    {FactuallyCorrect, "FACTUALLY_CORRECT", ""},
    {Complete, "COMPLETE", ""},
    {RelevantSources, "RELEVANT_SOURCES", ""},
    {Helpful, "HELPFUL", ""},
    {NotBasedOnDocuments, "NOT_BASED_ON_DOCUMENTS", ""},
    {NotComplete, "NOT_COMPLETE", ""},
    {NotConcise, "NOT_CONCISE", ""},
    {Other, "OTHER", ""},
  )

  # A metadata event for a AI-generated text output message in a Amazon Q
  # Business conversation, containing associated metadata generated.
  class MetadataEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the conversation with which the generated metadata
    # is associated.
    member conversation_id : ::String, "conversationId"

    # The identifier of an Amazon Q Business end user text input message
    # within the conversation.
    member user_message_id : ::String, "userMessageId"

    # The identifier of an Amazon Q Business AI generated message within the
    # conversation.
    member system_message_id : ::String, "systemMessageId"

    # The source documents used to generate the conversation response.
    member source_attributions : ::Array(AWS::QBusiness::SourceAttribution?), "sourceAttributions"

    # The final text output message generated by the system.
    member final_text_message : ::String, "finalTextMessage"

    define_shape_methods
  end

  # Configuration information for an Amazon Q Business index.
  class NativeIndexConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the Amazon Q Business index.
    member index_id : ::String, "indexId", required: true

    # A read-only field that specifies the version of the
    # `NativeIndexConfiguration`.
    #
    # Amazon Q Business introduces enhanced document retrieval capabilities
    # in version 2 of `NativeIndexConfiguration`, focusing on streamlined
    # metadata boosting that prioritizes recency and source relevance to
    # deliver more accurate responses to your queries. Version 2 has the
    # following differences from version 1:
    #
    # - Version 2 supports a single Date field (created_at OR
    #   last_updated_at) for recency boosting
    # - Version 2 supports a single String field with an ordered list of up
    #   to 5 values
    # - Version 2 introduces number-based boost levels (ONE, TWO) alongside
    #   the text-based levels
    # - Version 2 allows specifying prioritization between Date and String
    #   fields
    # - Version 2 maintains backward compatibility with existing
    #   configurations
    member version : ::Int64, "version"

    # Overrides the default boosts applied by Amazon Q Business to supported
    # document attribute data types.
    member boosting_override : ::Hash(::String, AWS::QBusiness::DocumentAttributeBoostingConfiguration::Type), "boostingOverride", converter: AWS::QBusiness::DocumentAttributeBoostingConfiguration::JSONHashValueConverter

    define_shape_methods
  end

  # Information about invoking a custom plugin without any authentication or
  # authorization requirement.
  class NoAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Provides information on boosting `NUMBER` type document attributes.
  #
  # In the current boosting implementation, boosting focuses primarily on
  # `DATE` attributes for recency and `STRING` attributes for source
  # prioritization. `NUMBER` attributes can serve as additional boosting
  # factors when needed, but are not supported when using
  # `NativeIndexConfiguration` version 2.
  #
  # For more information on how boosting document attributes work in Amazon
  # Q Business, see [Boosting using document
  # attributes](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/metadata-boosting.html).
  class NumberAttributeBoostingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the priority of boosted document attributes in relation to
    # other boosted attributes. This parameter determines how strongly the
    # attribute influences document ranking in search results. `NUMBER`
    # attributes can serve as additional boosting factors when needed, but
    # are not supported when using `NativeIndexConfiguration` version 2.
    member boosting_level : (AWS::QBusiness::DocumentAttributeBoostingLevel | ::String), "boostingLevel", converter: AWS::QBusiness::Converters::DocumentAttributeBoostingLevel, required: true

    # Specifies whether higher or lower numeric values should be prioritized
    # when boosting. Valid values are ASCENDING (higher numbers are more
    # important) and DESCENDING (lower numbers are more important).
    member boosting_type : (AWS::QBusiness::NumberAttributeBoostingType | ::String), "boostingType", converter: AWS::QBusiness::Converters::NumberAttributeBoostingType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::NumberAttributeBoostingType, NumberAttributeBoostingType,
    {PrioritizeLargerValues, "PRIORITIZE_LARGER_VALUES", ""},
    {PrioritizeSmallerValues, "PRIORITIZE_SMALLER_VALUES", ""},
  )

  # Information about the OAuth 2.0 authentication credential/token used to
  # configure a plugin.
  class OAuth2ClientCredentialConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Secrets Manager secret that stores the OAuth 2.0
    # credentials/token used for plugin configuration.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The ARN of an IAM role used by Amazon Q Business to access the OAuth
    # 2.0 authentication credentials stored in a Secrets Manager secret.
    member role_arn : ::String, "roleArn", required: true

    # The redirect URL required by the OAuth 2.0 protocol for Amazon Q
    # Business to authenticate a plugin user through a third party
    # authentication server.
    member authorization_url : ::String, "authorizationUrl"

    # The URL required by the OAuth 2.0 protocol to exchange an end user
    # authorization code for an access token.
    member token_url : ::String, "tokenUrl"

    define_shape_methods
  end

  # Information about the OIDC-compliant identity provider (IdP) used to
  # authenticate end users of an Amazon Q Business web experience.
  class OpenIDConnectProviderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of a Secrets Manager secret containing
    # the OIDC client secret.
    member secrets_arn : ::String, "secretsArn", required: true

    # **Required.**
    # An IAM role with permissions to access KMS to decrypt the Secrets
    # Manager secret containing your OIDC client secret.
    member secrets_role : ::String, "secretsRole", required: true

    define_shape_methods
  end

  # Configuration information required to enable chat orchestration for your
  # Amazon Q Business application.
  #
  # **Note:**
  #
  # Chat orchestration is optimized to work for English language content.
  # For more details on language support in Amazon Q Business, see
  # [Supported
  # languages](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/supported-languages.html).
  class OrchestrationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Status information about whether chat orchestration is activated or
    # deactivated for your Amazon Q Business application.
    member control : (AWS::QBusiness::OrchestrationControl | ::String), "control", converter: AWS::QBusiness::Converters::OrchestrationControl, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::OrchestrationControl, OrchestrationControl,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::OutputFormat, OutputFormat,
    {Raw, "RAW", ""},
    {Extracted, "EXTRACTED", ""},
  )

  # Defines a condition that restricts when a permission is effective.
  # Conditions allow you to control access based on specific attributes of
  # the request.
  class PermissionCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to use for the condition evaluation. This determines how
    # the condition values are compared.
    member condition_operator : (AWS::QBusiness::PermissionConditionOperator | ::String), "conditionOperator", converter: AWS::QBusiness::Converters::PermissionConditionOperator, required: true

    # **Required.**
    # The key for the condition. This identifies the attribute that the
    # condition applies to.
    member condition_key : ::String, "conditionKey", required: true

    # **Required.**
    # The values to compare against using the specified condition operator.
    member condition_values : ::Array(::String), "conditionValues", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::PermissionConditionOperator, PermissionConditionOperator,
    {StringEquals, "StringEquals", ""},
  )

  # Configuration information about chat response personalization. For more
  # information, see [Personalizing chat
  # responses](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/personalizing-chat-responses.html).
  class PersonalizationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An option to allow Amazon Q Business to customize chat responses using
    # user specific metadata—specifically, location and job
    # information—in your IAM Identity Center instance.
    member personalization_control_mode : (AWS::QBusiness::PersonalizationControlMode | ::String), "personalizationControlMode", converter: AWS::QBusiness::Converters::PersonalizationControlMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::PersonalizationControlMode, PersonalizationControlMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about an Amazon Q Business plugin and its configuration.
  class Plugin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the plugin.
    member plugin_id : ::String, "pluginId"

    # The name of the plugin.
    member display_name : ::String, "displayName"

    # The type of the plugin.
    member type_ : (AWS::QBusiness::PluginType | ::String), "type", converter: AWS::QBusiness::Converters::PluginType

    # The plugin server URL used for configuration.
    member server_url : ::String, "serverUrl"

    # The current status of the plugin.
    member state : (AWS::QBusiness::PluginState | ::String), "state", converter: AWS::QBusiness::Converters::PluginState

    # The status of the plugin.
    member build_status : (AWS::QBusiness::PluginBuildStatus | ::String), "buildStatus", converter: AWS::QBusiness::Converters::PluginBuildStatus

    # The timestamp for when the plugin was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp for when the plugin was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Authentication configuration information for an Amazon Q Business plugin.
  module PluginAuthConfiguration
    module Readers
      define_variant_readers(
        {as_basic_auth_configuration, Variants::BasicAuthConfiguration, AWS::QBusiness::BasicAuthConfiguration},
        {as_o_auth2_client_credential_configuration, Variants::OAuth2ClientCredentialConfiguration, AWS::QBusiness::OAuth2ClientCredentialConfiguration},
        {as_no_auth_configuration, Variants::NoAuthConfiguration, AWS::QBusiness::NoAuthConfiguration},
        {as_idc_auth_configuration, Variants::IdcAuthConfiguration, AWS::QBusiness::IdcAuthConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about the basic authentication credentials used to
      # configure a plugin.
      class BasicAuthConfiguration
        getter value : AWS::QBusiness::BasicAuthConfiguration

        def initialize(@value : AWS::QBusiness::BasicAuthConfiguration)
        end

        include Readers
        override_variant_reader(as_basic_auth_configuration, AWS::QBusiness::BasicAuthConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::BasicAuthConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about the OAuth 2.0 authentication credential/token used
      # to configure a plugin.
      class OAuth2ClientCredentialConfiguration
        getter value : AWS::QBusiness::OAuth2ClientCredentialConfiguration

        def initialize(@value : AWS::QBusiness::OAuth2ClientCredentialConfiguration)
        end

        include Readers
        override_variant_reader(as_o_auth2_client_credential_configuration, AWS::QBusiness::OAuth2ClientCredentialConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::OAuth2ClientCredentialConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about invoking a custom plugin without any authentication.
      class NoAuthConfiguration
        getter value : AWS::QBusiness::NoAuthConfiguration

        def initialize(@value : AWS::QBusiness::NoAuthConfiguration)
        end

        include Readers
        override_variant_reader(as_no_auth_configuration, AWS::QBusiness::NoAuthConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::NoAuthConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about the IAM Identity Center Application used to
      # configure authentication for a plugin.
      class IdcAuthConfiguration
        getter value : AWS::QBusiness::IdcAuthConfiguration

        def initialize(@value : AWS::QBusiness::IdcAuthConfiguration)
        end

        include Readers
        override_variant_reader(as_idc_auth_configuration, AWS::QBusiness::IdcAuthConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::IdcAuthConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::BasicAuthConfiguration | Variants::OAuth2ClientCredentialConfiguration | Variants::NoAuthConfiguration | Variants::IdcAuthConfiguration | Unknown

    define_variant_factories(
      {basic_auth_configuration, BasicAuthConfiguration, AWS::QBusiness::BasicAuthConfiguration},
      {o_auth2_client_credential_configuration, OAuth2ClientCredentialConfiguration, AWS::QBusiness::OAuth2ClientCredentialConfiguration},
      {no_auth_configuration, NoAuthConfiguration, AWS::QBusiness::NoAuthConfiguration},
      {idc_auth_configuration, IdcAuthConfiguration, AWS::QBusiness::IdcAuthConfiguration},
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
                 when "basicAuthConfiguration"              then Variants::BasicAuthConfiguration.new(pull)
                 when "oAuth2ClientCredentialConfiguration" then Variants::OAuth2ClientCredentialConfiguration.new(pull)
                 when "noAuthConfiguration"                 then Variants::NoAuthConfiguration.new(pull)
                 when "idcAuthConfiguration"                then Variants::IdcAuthConfiguration.new(pull)
                 else                                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PluginAuthConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PluginAuthConfiguration",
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
              in Variants::BasicAuthConfiguration              then "basicAuthConfiguration"
              in Variants::OAuth2ClientCredentialConfiguration then "oAuth2ClientCredentialConfiguration"
              in Variants::NoAuthConfiguration                 then "noAuthConfiguration"
              in Variants::IdcAuthConfiguration                then "idcAuthConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::PluginAuthConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::PluginAuthConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::PluginAuthConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::PluginAuthConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::PluginAuthConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::PluginBuildStatus, PluginBuildStatus,
    {Ready, "READY", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Configuration information required to invoke chat in `PLUGIN_MODE`.
  #
  # For more information, see [Admin controls and
  # guardrails](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/guardrails.html),
  # [Plugins](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/plugins.html),
  # and [Conversation
  # settings](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/using-web-experience.html#chat-source-scope).
  class PluginConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the plugin you want to use.
    member plugin_id : ::String, "pluginId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::PluginState, PluginState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::PluginType, PluginType,
    {ServiceNow, "SERVICE_NOW", ""},
    {Salesforce, "SALESFORCE", ""},
    {Jira, "JIRA", ""},
    {Zendesk, "ZENDESK", ""},
    {Custom, "CUSTOM", ""},
    {Quicksight, "QUICKSIGHT", ""},
    {ServicenowNowPlatform, "SERVICENOW_NOW_PLATFORM", ""},
    {JiraCloud, "JIRA_CLOUD", ""},
    {SalesforceCrm, "SALESFORCE_CRM", ""},
    {ZendeskSuite, "ZENDESK_SUITE", ""},
    {AtlassianConfluence, "ATLASSIAN_CONFLUENCE", ""},
    {GoogleCalendar, "GOOGLE_CALENDAR", ""},
    {MicrosoftTeams, "MICROSOFT_TEAMS", ""},
    {MicrosoftExchange, "MICROSOFT_EXCHANGE", ""},
    {PagerdutyAdvance, "PAGERDUTY_ADVANCE", ""},
    {Smartsheet, "SMARTSHEET", ""},
    {Asana, "ASANA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::PluginTypeCategory, PluginTypeCategory,
    {Crm, "Customer relationship management (CRM)", ""},
    {ProjectManagement, "Project management", ""},
    {Communication, "Communication", ""},
    {Productivity, "Productivity", ""},
    {TicketingManagement, "Ticketing and incident management", ""},
  )

  # Summary metadata information for a Amazon Q Business plugin.
  class PluginTypeMetadataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the plugin.
    member type_ : (AWS::QBusiness::PluginType | ::String), "type", converter: AWS::QBusiness::Converters::PluginType

    # The category of the plugin type.
    member category : (AWS::QBusiness::PluginTypeCategory | ::String), "category", converter: AWS::QBusiness::Converters::PluginTypeCategory

    # The description assigned by Amazon Q Business to a plugin. You can't
    # modify this value.
    member description : ::String, "description"

    define_shape_methods
  end

  # Provides user and group information used for filtering documents to use
  # for generating Amazon Q Business conversation responses.
  module Principal
    module Readers
      define_variant_readers(
        {as_user, Variants::User, AWS::QBusiness::PrincipalUser},
        {as_group, Variants::Group, AWS::QBusiness::PrincipalGroup},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The user associated with the principal.
      class User
        getter value : AWS::QBusiness::PrincipalUser

        def initialize(@value : AWS::QBusiness::PrincipalUser)
        end

        include Readers
        override_variant_reader(as_user, AWS::QBusiness::PrincipalUser)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::PrincipalUser.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The group associated with the principal.
      class Group
        getter value : AWS::QBusiness::PrincipalGroup

        def initialize(@value : AWS::QBusiness::PrincipalGroup)
        end

        include Readers
        override_variant_reader(as_group, AWS::QBusiness::PrincipalGroup)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::PrincipalGroup.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::User | Variants::Group | Unknown

    define_variant_factories(
      {user, User, AWS::QBusiness::PrincipalUser},
      {group, Group, AWS::QBusiness::PrincipalGroup},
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
                 when "user"  then Variants::User.new(pull)
                 when "group" then Variants::Group.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Principal",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Principal",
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
              in Variants::User  then "user"
              in Variants::Group then "group"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::Principal::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::Principal.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::Principal.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::Principal.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::Principal.to_json(__v, json) } }
        end
      end
    end
  end

  # Provides information about a group associated with the principal.
  class PrincipalGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Provides information about whether to allow or deny access to the
    # principal.
    member access : (AWS::QBusiness::ReadAccessType | ::String), "access", converter: AWS::QBusiness::Converters::ReadAccessType, required: true

    # The name of the group.
    member name : ::String, "name"

    # The type of group.
    member membership_type : (AWS::QBusiness::MembershipType | ::String), "membershipType", converter: AWS::QBusiness::Converters::MembershipType

    define_shape_methods
  end

  # Provides information about a user associated with a principal.
  class PrincipalUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Provides information about whether to allow or deny access to the
    # principal.
    member access : (AWS::QBusiness::ReadAccessType | ::String), "access", converter: AWS::QBusiness::Converters::ReadAccessType, required: true

    # The identifier of the user.
    member id : ::String, "id"

    # The type of group.
    member membership_type : (AWS::QBusiness::MembershipType | ::String), "membershipType", converter: AWS::QBusiness::Converters::MembershipType

    define_shape_methods
  end

  class PutFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application associated with the feedback.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The identifier of the user giving the feedback.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # **Required.**
    # The identifier of the conversation the feedback is attached to.
    member conversation_id : ::String, "conversationId", ignore_serialize: true, required: true, http: {location: :label, wire: "conversationId"}

    # **Required.**
    # The identifier of the chat message that the feedback was given for.
    member message_id : ::String, "messageId", ignore_serialize: true, required: true, http: {location: :label, wire: "messageId"}

    # The timestamp for when the feedback was recorded.
    member message_copied_at : ::Time, "messageCopiedAt", converter: AWS::JSON::EpochSecondsConverter

    # The feedback usefulness value given by the user to the chat message.
    member message_usefulness : AWS::QBusiness::MessageUsefulnessFeedback, "messageUsefulness"

    define_shape_methods
  end

  class PutGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application in which the user and group mapping
    # belongs.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index in which you want to map users to their
    # groups.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # The list that contains your users or sub groups that belong the same
    # group. For example, the group "Company" includes the user "CEO" and
    # the sub groups "Research", "Engineering", and "Sales and Marketing".
    member group_name : ::String, "groupName", required: true

    # The identifier of the data source for which you want to map users to
    # their groups. This is useful if a group is tied to multiple data
    # sources, but you only want the group to access documents of a certain
    # data source. For example, the groups "Research", "Engineering", and
    # "Sales and Marketing" are all tied to the company's documents stored
    # in the data sources Confluence and Salesforce. However, "Sales and
    # Marketing" team only needs access to customer-related documents stored
    # in Salesforce.
    member data_source_id : ::String, "dataSourceId"

    # **Required.**
    # The type of the group.
    member type_ : (AWS::QBusiness::MembershipType | ::String), "type", converter: AWS::QBusiness::Converters::MembershipType, required: true

    # **Required.**
    member group_members : AWS::QBusiness::GroupMembers, "groupMembers", required: true

    # The Amazon Resource Name (ARN) of an IAM role that has access to the
    # S3 file that contains your list of users that belong to a group.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class PutGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Configuration information about Amazon Q Apps.
  class QAppsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Status information about whether end users can create and use Amazon Q
    # Apps in the web experience.
    member q_apps_control_mode : (AWS::QBusiness::QAppsControlMode | ::String), "qAppsControlMode", converter: AWS::QBusiness::Converters::QAppsControlMode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::QAppsControlMode, QAppsControlMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The Amazon Quick Suite configuration for an Amazon Q Business
  # application that uses Quick Suite as the identity provider. For more
  # information, see [Creating an Amazon Quick Suite integrated
  # application](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/create-quicksight-integrated-application.html).
  class QuickSightConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Quick Suite namespace that is used as the identity
    # provider. For more information about Quick Suite namespaces, see
    # [Namespace
    # operations](https://docs.aws.amazon.com/quicksight/latest/developerguide/namespace-operations.html).
    member client_namespace : ::String, "clientNamespace", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ReadAccessType, ReadAccessType,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # Represents a piece of content that is relevant to a search query.
  class RelevantContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The actual content of the relevant item.
    member content : ::String, "content"

    # The unique identifier of the document containing the relevant content.
    member document_id : ::String, "documentId"

    # The title of the document containing the relevant content.
    member document_title : ::String, "documentTitle"

    # The URI of the document containing the relevant content.
    member document_uri : ::String, "documentUri"

    # Additional attributes of the document containing the relevant content.
    member document_attributes : ::Array(AWS::QBusiness::DocumentAttribute), "documentAttributes"

    # Attributes related to the relevance score of the content.
    member score_attributes : AWS::QBusiness::ScoreAttributes, "scoreAttributes"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message describing a `ResourceNotFoundException`.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The application or plugin resource you want to use doesn’t exist. Make
  # sure you have provided the correct resource and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Configuration settings to define how Amazon Q Business generates and
  # formats responses to user queries. This includes customization options
  # for response style, tone, length, and other characteristics.
  class ResponseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A collection of instructions that guide how Amazon Q Business
    # generates responses, including parameters for response length, target
    # audience, perspective, output style, identity, tone, and custom
    # instructions.
    member instruction_collection : AWS::QBusiness::InstructionCollection, "instructionCollection"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ResponseConfigurationType, ResponseConfigurationType,
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ResponseScope, ResponseScope,
    {EnterpriseContentOnly, "ENTERPRISE_CONTENT_ONLY", ""},
    {ExtendedKnowledgeEnabled, "EXTENDED_KNOWLEDGE_ENABLED", ""},
  )

  # Summary information for the retriever used for your Amazon Q Business
  # application.
  class Retriever
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business application using the
    # retriever.
    member application_id : ::String, "applicationId"

    # The identifier of the retriever used by your Amazon Q Business
    # application.
    member retriever_id : ::String, "retrieverId"

    # The type of your retriever.
    member type_ : (AWS::QBusiness::RetrieverType | ::String), "type", converter: AWS::QBusiness::Converters::RetrieverType

    # The status of your retriever.
    member status : (AWS::QBusiness::RetrieverStatus | ::String), "status", converter: AWS::QBusiness::Converters::RetrieverStatus

    # The name of your retriever.
    member display_name : ::String, "displayName"

    define_shape_methods
  end

  # Provides information on how the retriever used for your Amazon Q Business
  # application is configured.
  module RetrieverConfiguration
    module Readers
      define_variant_readers(
        {as_native_index_configuration, Variants::NativeIndexConfiguration, AWS::QBusiness::NativeIndexConfiguration},
        {as_kendra_index_configuration, Variants::KendraIndexConfiguration, AWS::QBusiness::KendraIndexConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Provides information on how a Amazon Q Business index used as a
      # retriever for your Amazon Q Business application is configured.
      class NativeIndexConfiguration
        getter value : AWS::QBusiness::NativeIndexConfiguration

        def initialize(@value : AWS::QBusiness::NativeIndexConfiguration)
        end

        include Readers
        override_variant_reader(as_native_index_configuration, AWS::QBusiness::NativeIndexConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::NativeIndexConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides information on how the Amazon Kendra index used as a
      # retriever for your Amazon Q Business application is configured.
      class KendraIndexConfiguration
        getter value : AWS::QBusiness::KendraIndexConfiguration

        def initialize(@value : AWS::QBusiness::KendraIndexConfiguration)
        end

        include Readers
        override_variant_reader(as_kendra_index_configuration, AWS::QBusiness::KendraIndexConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::KendraIndexConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::NativeIndexConfiguration | Variants::KendraIndexConfiguration | Unknown

    define_variant_factories(
      {native_index_configuration, NativeIndexConfiguration, AWS::QBusiness::NativeIndexConfiguration},
      {kendra_index_configuration, KendraIndexConfiguration, AWS::QBusiness::KendraIndexConfiguration},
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
                 when "nativeIndexConfiguration" then Variants::NativeIndexConfiguration.new(pull)
                 when "kendraIndexConfiguration" then Variants::KendraIndexConfiguration.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RetrieverConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RetrieverConfiguration",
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
              in Variants::NativeIndexConfiguration then "nativeIndexConfiguration"
              in Variants::KendraIndexConfiguration then "kendraIndexConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::RetrieverConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::RetrieverConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::RetrieverConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::RetrieverConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::RetrieverConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies a retriever as the content source for a search.
  class RetrieverContentSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the retriever to use as the content source.
    member retriever_id : ::String, "retrieverId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::RetrieverStatus, RetrieverStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::RetrieverType, RetrieverType,
    {NativeIndex, "NATIVE_INDEX", ""},
    {KendraIndex, "KENDRA_INDEX", ""},
  )

  # Guardrail rules for an Amazon Q Business application. Amazon Q Business
  # supports only one rule at a time.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of rule.
    member rule_type : (AWS::QBusiness::RuleType | ::String), "ruleType", converter: AWS::QBusiness::Converters::RuleType, required: true

    # Users and groups to be included in a rule.
    member included_users_and_groups : AWS::QBusiness::UsersAndGroups, "includedUsersAndGroups"

    # Users and groups to be excluded from a rule.
    member excluded_users_and_groups : AWS::QBusiness::UsersAndGroups, "excludedUsersAndGroups"

    # The configuration information for a rule.
    member rule_configuration : AWS::QBusiness::RuleConfiguration::Type, "ruleConfiguration", converter: AWS::QBusiness::RuleConfiguration

    define_shape_methods
  end

  # Provides configuration information about a rule.
  module RuleConfiguration
    module Readers
      define_variant_readers(
        {as_content_blocker_rule, Variants::ContentBlockerRule, AWS::QBusiness::ContentBlockerRule},
        {as_content_retrieval_rule, Variants::ContentRetrievalRule, AWS::QBusiness::ContentRetrievalRule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A rule for configuring how Amazon Q Business responds when it
      # encounters a a blocked topic.
      class ContentBlockerRule
        getter value : AWS::QBusiness::ContentBlockerRule

        def initialize(@value : AWS::QBusiness::ContentBlockerRule)
        end

        include Readers
        override_variant_reader(as_content_blocker_rule, AWS::QBusiness::ContentBlockerRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::ContentBlockerRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class ContentRetrievalRule
        getter value : AWS::QBusiness::ContentRetrievalRule

        def initialize(@value : AWS::QBusiness::ContentRetrievalRule)
        end

        include Readers
        override_variant_reader(as_content_retrieval_rule, AWS::QBusiness::ContentRetrievalRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::ContentRetrievalRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ContentBlockerRule | Variants::ContentRetrievalRule | Unknown

    define_variant_factories(
      {content_blocker_rule, ContentBlockerRule, AWS::QBusiness::ContentBlockerRule},
      {content_retrieval_rule, ContentRetrievalRule, AWS::QBusiness::ContentRetrievalRule},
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
                 when "contentBlockerRule"   then Variants::ContentBlockerRule.new(pull)
                 when "contentRetrievalRule" then Variants::ContentRetrievalRule.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RuleConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RuleConfiguration",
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
              in Variants::ContentBlockerRule   then "contentBlockerRule"
              in Variants::ContentRetrievalRule then "contentRetrievalRule"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::RuleConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::RuleConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::RuleConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::RuleConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::RuleConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::RuleType, RuleType,
    {ContentBlockerRule, "CONTENT_BLOCKER_RULE", ""},
    {ContentRetrievalRule, "CONTENT_RETRIEVAL_RULE", ""},
  )

  # Information required for Amazon Q Business to find a specific file in an
  # Amazon S3 bucket.
  class S3
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the S3 bucket that contains the file.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The name of the file.
    member key : ::String, "key", required: true

    define_shape_methods
  end

  # Provides the SAML 2.0 compliant identity provider (IdP) configuration
  # information Amazon Q Business needs to deploy a Amazon Q Business web
  # experience.
  class SamlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata XML that your IdP generated.
    member metadata_xml : ::String, "metadataXML", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role assumed by users when
    # they authenticate into their Amazon Q Business web experience,
    # containing the relevant Amazon Q Business permissions for conversing
    # with Amazon Q Business.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The user attribute name in your IdP that maps to the user email.
    member user_id_attribute : ::String, "userIdAttribute", required: true

    # The group attribute name in your IdP that maps to user groups.
    member user_group_attribute : ::String, "userGroupAttribute"

    define_shape_methods
  end

  # Information about the SAML 2.0-compliant identity provider (IdP) used to
  # authenticate end users of an Amazon Q Business web experience.
  class SamlProviderConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL where Amazon Q Business end users will be redirected for
    # authentication.
    member authentication_url : ::String, "authenticationUrl", required: true

    define_shape_methods
  end

  # Provides information about the relevance score of content.
  class ScoreAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The confidence level of the relevance score.
    member score_confidence : (AWS::QBusiness::ScoreConfidence | ::String), "scoreConfidence", converter: AWS::QBusiness::Converters::ScoreConfidence

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ScoreConfidence, ScoreConfidence,
    {VeryHigh, "VERY_HIGH", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {NotAvailable, "NOT_AVAILABLE", ""},
  )

  class SearchRelevantContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application to search.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The text to search for.
    member query_text : ::String, "queryText", required: true

    # **Required.**
    # The source of content to search in.
    member content_source : AWS::QBusiness::ContentSource::Type, "contentSource", converter: AWS::QBusiness::ContentSource, required: true

    member attribute_filter : AWS::QBusiness::AttributeFilter, "attributeFilter"

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results. (You received this token from a
    # previous call.)
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchRelevantContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of relevant content items found.
    member relevant_content : ::Array(AWS::QBusiness::RelevantContent), "relevantContent"

    # The token to use to retrieve the next set of results, if there are
    # any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message describing a `ServiceQuotaExceededException`.
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # You have exceeded the set limits for your Amazon Q Business service.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Contains the relevant text excerpt from a source that was used to
  # generate a citation text segment in an Amazon Q Business chat response.
  class SnippetExcerpt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The relevant text excerpt from a source that was used to generate a
    # citation text segment in an Amazon Q chat response.
    member text : ::String, "text"

    define_shape_methods
  end

  # The documents used to generate an Amazon Q Business web experience
  # response.
  class SourceAttribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the document which is the source for the Amazon Q
    # Business generated response.
    member title : ::String, "title"

    # The content extract from the document on which the generated response
    # is based.
    member snippet : ::String, "snippet"

    # The URL of the document which is the source for the Amazon Q Business
    # generated response.
    member url : ::String, "url"

    # The number attached to a citation in an Amazon Q Business generated
    # response.
    member citation_number : ::Int32, "citationNumber"

    # The Unix timestamp when the Amazon Q Business application was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A text extract from a source document that is used for source
    # attribution.
    member text_message_segments : ::Array(AWS::QBusiness::TextSegment), "textMessageSegments"

    # The unique identifier of the source document used in the citation,
    # obtained from the Amazon Q Business index during chat response
    # generation. This ID is used as input to the `GetDocumentContent` API
    # to retrieve the actual document content for user verification.
    member document_id : ::String, "documentId"

    # The identifier of the index containing the source document's metadata
    # and access control information. This links the citation back to the
    # specific Amazon Q Business index where the document's searchable
    # content and permissions are stored.
    member index_id : ::String, "indexId"

    # The identifier of the data source from which the document was
    # ingested. This field is not present if the document is ingested by
    # directly calling the BatchPutDocument API (similar to
    # checkDocumentAccess). If the document is from a file-upload data
    # source, the datasource will be "uploaded-docs-file-stat-datasourceid".
    member datasource_id : ::String, "datasourceId"

    define_shape_methods
  end

  # Container for details about different types of media sources (image,
  # audio, or video).
  module SourceDetails
    module Readers
      define_variant_readers(
        {as_image_source_details, Variants::ImageSourceDetails, AWS::QBusiness::ImageSourceDetails},
        {as_audio_source_details, Variants::AudioSourceDetails, AWS::QBusiness::AudioSourceDetails},
        {as_video_source_details, Variants::VideoSourceDetails, AWS::QBusiness::VideoSourceDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Details specific to image content within the source.
      class ImageSourceDetails
        getter value : AWS::QBusiness::ImageSourceDetails

        def initialize(@value : AWS::QBusiness::ImageSourceDetails)
        end

        include Readers
        override_variant_reader(as_image_source_details, AWS::QBusiness::ImageSourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::ImageSourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details specific to audio content within the source.
      class AudioSourceDetails
        getter value : AWS::QBusiness::AudioSourceDetails

        def initialize(@value : AWS::QBusiness::AudioSourceDetails)
        end

        include Readers
        override_variant_reader(as_audio_source_details, AWS::QBusiness::AudioSourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::AudioSourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details specific to video content within the source.
      class VideoSourceDetails
        getter value : AWS::QBusiness::VideoSourceDetails

        def initialize(@value : AWS::QBusiness::VideoSourceDetails)
        end

        include Readers
        override_variant_reader(as_video_source_details, AWS::QBusiness::VideoSourceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::VideoSourceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ImageSourceDetails | Variants::AudioSourceDetails | Variants::VideoSourceDetails | Unknown

    define_variant_factories(
      {image_source_details, ImageSourceDetails, AWS::QBusiness::ImageSourceDetails},
      {audio_source_details, AudioSourceDetails, AWS::QBusiness::AudioSourceDetails},
      {video_source_details, VideoSourceDetails, AWS::QBusiness::VideoSourceDetails},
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
                 when "imageSourceDetails" then Variants::ImageSourceDetails.new(pull)
                 when "audioSourceDetails" then Variants::AudioSourceDetails.new(pull)
                 when "videoSourceDetails" then Variants::VideoSourceDetails.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SourceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SourceDetails",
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
              in Variants::ImageSourceDetails then "imageSourceDetails"
              in Variants::AudioSourceDetails then "audioSourceDetails"
              in Variants::VideoSourceDetails then "videoSourceDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::SourceDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::SourceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::SourceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::SourceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::SourceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  class StartDataSourceSyncJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the data source connector.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # The identifier of Amazon Q Business application the data source is
    # connected to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index used with the data source connector.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    define_shape_methods
  end

  class StartDataSourceSyncJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for a particular synchronization job.
    member execution_id : ::String, "executionId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::Status, Status,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class StopDataSourceSyncJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the data source connector.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # **Required.**
    # The identifier of the Amazon Q Business application that the data
    # source is connected to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index used with the Amazon Q Business data
    # source connector.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    define_shape_methods
  end

  class StopDataSourceSyncJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides information on boosting `STRING` type document attributes.
  #
  # **Note:**
  #
  # For `STRING` and `STRING_LIST` type document attributes to be used for
  # boosting on the console and the API, they must be enabled for search
  # using the
  # [DocumentAttributeConfiguration](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeConfiguration.html)
  # object of the
  # [UpdateIndex](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_UpdateIndex.html)
  # API. If you haven't enabled searching on these attributes, you can't
  # boost attributes of these data types on either the console or the API.
  #
  # For more information on how boosting document attributes work in Amazon
  # Q Business, see [Boosting using document
  # attributes](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/metadata-boosting.html).
  class StringAttributeBoostingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the priority tier ranking of boosting applied to document
    # attributes. For version 2, this parameter indicates the relative
    # ranking between boosted fields (ONE being highest priority, TWO being
    # second highest, etc.) and determines the order in which attributes
    # influence document ranking in search results. For version 1, this
    # parameter specifies the boosting intensity. For version 2, boosting
    # intensity (VERY HIGH, HIGH, MEDIUM, LOW, NONE) are not supported. Note
    # that in version 2, you are not allowed to boost on only one field and
    # make this value TWO.
    member boosting_level : (AWS::QBusiness::DocumentAttributeBoostingLevel | ::String), "boostingLevel", converter: AWS::QBusiness::Converters::DocumentAttributeBoostingLevel, required: true

    # Specifies specific values of a `STRING` type document attribute being
    # boosted. When using `NativeIndexConfiguration` version 2, you can
    # specify up to five values in order of priority.
    member attribute_value_boosting : ::Hash(::String, (AWS::QBusiness::StringAttributeValueBoostingLevel | ::String)), "attributeValueBoosting", converter: ::JSON::HashValueConverter(AWS::QBusiness::Converters::StringAttributeValueBoostingLevel)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::StringAttributeValueBoostingLevel, StringAttributeValueBoostingLevel,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
    {VeryHigh, "VERY_HIGH", ""},
    {One, "ONE", ""},
    {Two, "TWO", ""},
    {Three, "THREE", ""},
    {Four, "FOUR", ""},
    {Five, "FIVE", ""},
  )

  # Provides information on boosting `STRING_LIST` type document attributes.
  #
  # In the current boosting implementation, boosting focuses primarily on
  # `DATE` attributes for recency and `STRING` attributes for source
  # prioritization. `STRING_LIST` attributes can serve as additional
  # boosting factors when needed, but are not supported when using
  # `NativeIndexConfiguration` version 2.
  #
  # **Note:**
  #
  # For `STRING` and `STRING_LIST` type document attributes to be used for
  # boosting on the console and the API, they must be enabled for search
  # using the
  # [DocumentAttributeConfiguration](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeConfiguration.html)
  # object of the
  # [UpdateIndex](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_UpdateIndex.html)
  # API. If you haven't enabled searching on these attributes, you can't
  # boost attributes of these data types on either the console or the API.
  #
  # For more information on how boosting document attributes work in Amazon
  # Q Business, see [Boosting using document
  # attributes](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/metadata-boosting.html).
  class StringListAttributeBoostingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the priority of boosted document attributes in relation to
    # other boosted attributes. This parameter determines how strongly the
    # attribute influences document ranking in search results. `STRING_LIST`
    # attributes can serve as additional boosting factors when needed, but
    # are not supported when using `NativeIndexConfiguration` version 2.
    member boosting_level : (AWS::QBusiness::DocumentAttributeBoostingLevel | ::String), "boostingLevel", converter: AWS::QBusiness::Converters::DocumentAttributeBoostingLevel, required: true

    define_shape_methods
  end

  # Information about an Amazon Q Business subscription.
  #
  # Subscriptions are used to provide access for an IAM Identity Center user
  # or a group to an Amazon Q Business application.
  #
  # Amazon Q Business offers two subscription tiers: `Q_LITE` and
  # `Q_BUSINESS`. Subscription tier determines feature access for the user.
  # For more information on subscriptions and pricing tiers, see [Amazon Q
  # Business pricing](https://aws.amazon.com/q/business/pricing/).
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the Amazon Q Business subscription to be updated.
    member subscription_id : ::String, "subscriptionId"

    # The Amazon Resource Name (ARN) of the Amazon Q Business subscription
    # that was updated.
    member subscription_arn : ::String, "subscriptionArn"

    # The IAM Identity Center `UserId` or `GroupId` of a user or group in
    # the IAM Identity Center instance connected to the Amazon Q Business
    # application.
    member principal : AWS::QBusiness::SubscriptionPrincipal::Type, "principal", converter: AWS::QBusiness::SubscriptionPrincipal

    # The type of your current Amazon Q Business subscription.
    member current_subscription : AWS::QBusiness::SubscriptionDetails, "currentSubscription"

    # The type of the Amazon Q Business subscription for the next month.
    member next_subscription : AWS::QBusiness::SubscriptionDetails, "nextSubscription"

    define_shape_methods
  end

  # The details of an Amazon Q Business subscription.
  class SubscriptionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of an Amazon Q Business subscription.
    member type_ : (AWS::QBusiness::SubscriptionType | ::String), "type", converter: AWS::QBusiness::Converters::SubscriptionType

    define_shape_methods
  end

  # A user or group in the IAM Identity Center instance connected to the
  # Amazon Q Business application.
  module SubscriptionPrincipal
    module Readers
      define_variant_readers(
        {as_user, Variants::User, ::String},
        {as_group, Variants::Group, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifier of a user in the IAM Identity Center instance connected
      # to the Amazon Q Business application.
      class User
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_user, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The identifier of a group in the IAM Identity Center instance
      # connected to the Amazon Q Business application.
      class Group
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_group, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::User | Variants::Group | Unknown

    define_variant_factories(
      {user, User, ::String},
      {group, Group, ::String},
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
                 when "user"  then Variants::User.new(pull)
                 when "group" then Variants::Group.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SubscriptionPrincipal",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SubscriptionPrincipal",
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
              in Variants::User  then "user"
              in Variants::Group then "group"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::SubscriptionPrincipal::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::SubscriptionPrincipal.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::SubscriptionPrincipal.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::SubscriptionPrincipal.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::SubscriptionPrincipal.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::SubscriptionType, SubscriptionType,
    {QLite, "Q_LITE", ""},
    {QBusiness, "Q_BUSINESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::SystemMessageType, SystemMessageType,
    {Response, "RESPONSE", ""},
    {GroundedResponse, "GROUNDED_RESPONSE", ""},
  )

  # A list of key/value pairs that identify an index, FAQ, or data source.
  # Tag keys and values can consist of Unicode letters, digits, white space,
  # and any of the following symbols: _ . : / = + - @.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key for the tag. Keys are not case sensitive and must be unique
    # for the Amazon Q Business application or data source.
    member key : ::String, "key", required: true

    # **Required.**
    # The value associated with the tag. The value may be an empty string
    # but it can't be null.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q Business application or
    # data source to tag.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    # **Required.**
    # A list of tag keys to add to the Amazon Q Business application or data
    # source. If a tag already exists, the existing value is replaced with
    # the new value.
    member tags : ::Array(AWS::QBusiness::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Provides information about text documents in an index.
  class TextDocumentStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total size, in bytes, of the indexed documents.
    member indexed_text_bytes : ::Int64, "indexedTextBytes"

    # The number of text documents indexed.
    member indexed_text_document_count : ::Int32, "indexedTextDocumentCount"

    define_shape_methods
  end

  # An input event for a end user message in an Amazon Q Business web
  # experience.
  class TextInputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A user message in a text message input event.
    member user_message : ::String, "userMessage", required: true

    define_shape_methods
  end

  # An output event for an AI-generated response in an Amazon Q Business web
  # experience.
  class TextOutputEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of AI-generated message in a `TextOutputEvent`. Amazon Q
    # Business currently supports two types of messages:
    #
    # - `RESPONSE` - The Amazon Q Business system response.
    # - `GROUNDED_RESPONSE` - The corrected, hallucination-reduced, response
    #   returned by Amazon Q Business. Available only if hallucination
    #   reduction is supported and configured for the application and
    #   detected in the end user chat query by Amazon Q Business.
    member system_message_type : (AWS::QBusiness::SystemMessageType | ::String), "systemMessageType", converter: AWS::QBusiness::Converters::SystemMessageType

    # The identifier of the conversation with which the text output event is
    # associated.
    member conversation_id : ::String, "conversationId"

    # The identifier of an end user message in a `TextOutputEvent`.
    member user_message_id : ::String, "userMessageId"

    # The identifier of an AI-generated message in a `TextOutputEvent`.
    member system_message_id : ::String, "systemMessageId"

    # An AI-generated message in a `TextOutputEvent`.
    member system_message : ::String, "systemMessage"

    define_shape_methods
  end

  # Provides information about a text extract in a chat response that can be
  # attributed to a source document.
  class TextSegment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The zero-based location in the response string where the source
    # attribution starts.
    member begin_offset : ::Int32, "beginOffset"

    # The zero-based location in the response string where the source
    # attribution ends.
    member end_offset : ::Int32, "endOffset"

    # The relevant text excerpt from a source that was used to generate a
    # citation text segment in an Amazon Q Business chat response.
    member snippet_excerpt : AWS::QBusiness::SnippetExcerpt, "snippetExcerpt"

    # **Deprecated since 2025-02-28.** Deprecated in favor of using mediaId
    # within the respective sourceDetails field.
    #
    # The identifier of the media object associated with the text segment in
    # the source attribution.
    member media_id : ::String, "mediaId"

    # **Deprecated since 2025-02-28.** Deprecated in favor of using
    # mediaMimeType within the respective sourceDetails field.
    #
    # The MIME type (image/png) of the media object associated with the text
    # segment in the source attribution.
    member media_mime_type : ::String, "mediaMimeType"

    # Source information for a segment of extracted text, including its
    # media type.
    member source_details : AWS::QBusiness::SourceDetails::Type, "sourceDetails", converter: AWS::QBusiness::SourceDetails

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to throttling. Reduce the number of requests
  # and try again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # The topic specific controls configured for an Amazon Q Business
  # application.
  class TopicConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for your topic control configuration.
    member name : ::String, "name", required: true

    # **Required.**
    # Rules defined for a topic configuration.
    member rules : ::Array(AWS::QBusiness::Rule), "rules", required: true

    # A description for your topic control configuration. Use this to
    # outline how the large language model (LLM) should use this topic
    # control configuration.
    member description : ::String, "description"

    # A list of example phrases that you expect the end user to use in
    # relation to the topic.
    member example_chat_messages : ::Array(::String), "exampleChatMessages"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q Business application,
    # or data source to remove the tag from.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    # **Required.**
    # A list of tag keys to remove from the Amazon Q Business application or
    # data source. If a tag key does not exist on the resource, it is
    # ignored.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance you
    # are either creating for—or connecting to—your Amazon Q Business
    # application.
    member identity_center_instance_arn : ::String, "identityCenterInstanceArn"

    # A name for the Amazon Q Business application.
    member display_name : ::String, "displayName"

    # A description for the Amazon Q Business application.
    member description : ::String, "description"

    # An Amazon Web Services Identity and Access Management (IAM) role that
    # gives Amazon Q Business permission to access Amazon CloudWatch logs
    # and metrics.
    member role_arn : ::String, "roleArn"

    # An option to allow end users to upload files directly during chat.
    member attachments_configuration : AWS::QBusiness::AttachmentsConfiguration, "attachmentsConfiguration"

    # An option to allow end users to create and use Amazon Q Apps in the
    # web experience.
    member q_apps_configuration : AWS::QBusiness::QAppsConfiguration, "qAppsConfiguration"

    # Configuration information about chat response personalization. For
    # more information, see [Personalizing chat
    # responses](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/personalizing-chat-responses.html).
    member personalization_configuration : AWS::QBusiness::PersonalizationConfiguration, "personalizationConfiguration"

    # An option to enable updating the default subscription type assigned to
    # an Amazon Q Business application using IAM identity federation for
    # user management.
    member auto_subscription_configuration : AWS::QBusiness::AutoSubscriptionConfiguration, "autoSubscriptionConfiguration"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateChatControlsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application for which the chat controls are
    # configured.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # A token that you provide to identify the request to update a Amazon Q
    # Business application chat configuration.
    member client_token : ::String, "clientToken"

    # The response scope configured for your application. This determines
    # whether your application uses its retrieval augmented generation (RAG)
    # system to generate answers only from your enterprise data, or also
    # uses the large language models (LLM) knowledge to respons to end user
    # questions in chat.
    member response_scope : (AWS::QBusiness::ResponseScope | ::String), "responseScope", converter: AWS::QBusiness::Converters::ResponseScope

    # The chat response orchestration settings for your application.
    member orchestration_configuration : AWS::QBusiness::OrchestrationConfiguration, "orchestrationConfiguration"

    # The phrases blocked from chat by your chat control configuration.
    member blocked_phrases_configuration_update : AWS::QBusiness::BlockedPhrasesConfigurationUpdate, "blockedPhrasesConfigurationUpdate"

    # The configured topic specific chat controls you want to update.
    member topic_configurations_to_create_or_update : ::Array(AWS::QBusiness::TopicConfiguration), "topicConfigurationsToCreateOrUpdate"

    # The configured topic specific chat controls you want to delete.
    member topic_configurations_to_delete : ::Array(AWS::QBusiness::TopicConfiguration), "topicConfigurationsToDelete"

    # The configuration details for `CREATOR_MODE`.
    member creator_mode_configuration : AWS::QBusiness::CreatorModeConfiguration, "creatorModeConfiguration"

    # The hallucination reduction settings for your application.
    member hallucination_reduction_configuration : AWS::QBusiness::HallucinationReductionConfiguration, "hallucinationReductionConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateChatControlsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateChatResponseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application containing
    # the chat response configuration to update.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the chat response configuration to update
    # within the specified application.
    member chat_response_configuration_id : ::String, "chatResponseConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "chatResponseConfigurationId"}

    # The new human-readable name to assign to the chat response
    # configuration, making it easier to identify among multiple
    # configurations.
    member display_name : ::String, "displayName"

    # **Required.**
    # The updated collection of response configuration settings that define
    # how Amazon Q Business generates and formats responses to user queries.
    member response_configurations : ::Hash((AWS::QBusiness::ResponseConfigurationType | ::String), AWS::QBusiness::ResponseConfiguration), "responseConfigurations", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::QBusiness::ResponseConfigurationType, AWS::JSON::IdentityConverter(AWS::QBusiness::ResponseConfiguration)), required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request. This helps prevent the same update from being processed
    # multiple times if retries occur.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateChatResponseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataAccessorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The unique identifier of the data accessor to update.
    member data_accessor_id : ::String, "dataAccessorId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataAccessorId"}

    # **Required.**
    # The updated list of action configurations specifying the allowed
    # actions and any associated filters.
    member action_configurations : ::Array(AWS::QBusiness::ActionConfiguration), "actionConfigurations", required: true

    # The updated authentication configuration details for the data
    # accessor. This specifies how the ISV will authenticate when accessing
    # data through this data accessor.
    member authentication_detail : AWS::QBusiness::DataAccessorAuthenticationDetail, "authenticationDetail"

    # The updated friendly name for the data accessor.
    member display_name : ::String, "displayName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", data_accessor_id="
      @data_accessor_id.inspect(io)
      io << ", action_configurations="
      @action_configurations.inspect(io)
      io << ", authentication_detail="
      @authentication_detail.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateDataAccessorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application the data source is
    # attached to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the index attached to the data source connector.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # **Required.**
    # The identifier of the data source connector.
    member data_source_id : ::String, "dataSourceId", ignore_serialize: true, required: true, http: {location: :label, wire: "dataSourceId"}

    # A name of the data source connector.
    member display_name : ::String, "displayName"

    member configuration : ::AWS::Document, "configuration"

    member vpc_configuration : AWS::QBusiness::DataSourceVpcConfiguration, "vpcConfiguration"

    # The description of the data source connector.
    member description : ::String, "description"

    # The chosen update frequency for your data source.
    member sync_schedule : ::String, "syncSchedule"

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access the data source and required resources.
    member role_arn : ::String, "roleArn"

    member document_enrichment_configuration : AWS::QBusiness::DocumentEnrichmentConfiguration, "documentEnrichmentConfiguration"

    # The configuration for extracting information from media in documents
    # for your data source.
    member media_extraction_configuration : AWS::QBusiness::MediaExtractionConfiguration, "mediaExtractionConfiguration"

    define_shape_methods
  end

  class UpdateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application connected to the
    # index.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business index.
    member index_id : ::String, "indexId", ignore_serialize: true, required: true, http: {location: :label, wire: "indexId"}

    # The name of the Amazon Q Business index.
    member display_name : ::String, "displayName"

    # The description of the Amazon Q Business index.
    member description : ::String, "description"

    # The storage capacity units you want to provision for your Amazon Q
    # Business index. You can add and remove capacity to fit your usage
    # needs.
    member capacity_configuration : AWS::QBusiness::IndexCapacityConfiguration, "capacityConfiguration"

    # Configuration information for document metadata or fields. Document
    # metadata are fields or attributes associated with your documents. For
    # example, the company department name associated with each document.
    # For more information, see [Understanding document
    # attributes](https://docs.aws.amazon.com/amazonq/latest/business-use-dg/doc-attributes-types.html#doc-attributes).
    member document_attribute_configurations : ::Array(AWS::QBusiness::DocumentAttributeConfiguration), "documentAttributeConfigurations"

    define_shape_methods
  end

  class UpdateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePluginRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application the plugin is attached to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the plugin.
    member plugin_id : ::String, "pluginId", ignore_serialize: true, required: true, http: {location: :label, wire: "pluginId"}

    # The name of the plugin.
    member display_name : ::String, "displayName"

    # The status of the plugin.
    member state : (AWS::QBusiness::PluginState | ::String), "state", converter: AWS::QBusiness::Converters::PluginState

    # The source URL used for plugin configuration.
    member server_url : ::String, "serverUrl"

    # The configuration for a custom plugin.
    member custom_plugin_configuration : AWS::QBusiness::CustomPluginConfiguration, "customPluginConfiguration"

    # The authentication configuration the plugin is using.
    member auth_configuration : AWS::QBusiness::PluginAuthConfiguration::Type, "authConfiguration", converter: AWS::QBusiness::PluginAuthConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", plugin_id="
      @plugin_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", state="
      @state.inspect(io)
      io << ", server_url="
      @server_url.inspect(io)
      io << ", custom_plugin_configuration="
      io << "[REDACTED]"
      io << ", auth_configuration="
      @auth_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdatePluginResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRetrieverRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of your Amazon Q Business application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of your retriever.
    member retriever_id : ::String, "retrieverId", ignore_serialize: true, required: true, http: {location: :label, wire: "retrieverId"}

    member configuration : AWS::QBusiness::RetrieverConfiguration::Type, "configuration", converter: AWS::QBusiness::RetrieverConfiguration

    # The name of your retriever.
    member display_name : ::String, "displayName"

    # The Amazon Resource Name (ARN) of an IAM role with permission to
    # access the retriever and required resources.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class UpdateRetrieverResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application where the
    # subscription update should take effect.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business subscription to be updated.
    member subscription_id : ::String, "subscriptionId", ignore_serialize: true, required: true, http: {location: :label, wire: "subscriptionId"}

    # **Required.**
    # The type of the Amazon Q Business subscription to be updated.
    member type_ : (AWS::QBusiness::SubscriptionType | ::String), "type", converter: AWS::QBusiness::Converters::SubscriptionType, required: true

    define_shape_methods
  end

  class UpdateSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Q Business subscription
    # that was updated.
    member subscription_arn : ::String, "subscriptionArn"

    # The type of your current Amazon Q Business subscription.
    member current_subscription : AWS::QBusiness::SubscriptionDetails, "currentSubscription"

    # The type of the Amazon Q Business subscription for the next month.
    member next_subscription : AWS::QBusiness::SubscriptionDetails, "nextSubscription"

    define_shape_methods
  end

  class UpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the application the user is attached to.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The email id attached to the user.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # The user aliases attached to the user id that are to be updated.
    member user_aliases_to_update : ::Array(AWS::QBusiness::UserAlias), "userAliasesToUpdate"

    # The user aliases attached to the user id that are to be deleted.
    member user_aliases_to_delete : ::Array(AWS::QBusiness::UserAlias), "userAliasesToDelete"

    define_shape_methods
  end

  class UpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user aliases that have been to be added to a user id.
    member user_aliases_added : ::Array(AWS::QBusiness::UserAlias), "userAliasesAdded"

    # The user aliases attached to a user id that have been updated.
    member user_aliases_updated : ::Array(AWS::QBusiness::UserAlias), "userAliasesUpdated"

    # The user aliases that have been deleted from a user id.
    member user_aliases_deleted : ::Array(AWS::QBusiness::UserAlias), "userAliasesDeleted"

    define_shape_methods
  end

  class UpdateWebExperienceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Q Business application attached to the
    # web experience.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The identifier of the Amazon Q Business web experience.
    member web_experience_id : ::String, "webExperienceId", ignore_serialize: true, required: true, http: {location: :label, wire: "webExperienceId"}

    # The Amazon Resource Name (ARN) of the role with permission to access
    # the Amazon Q Business web experience and required resources.
    member role_arn : ::String, "roleArn"

    # **Deprecated.** Property associated with legacy SAML IdP flow.
    # Deprecated in favor of using AWS IAM Identity Center for user
    # management.
    #
    # The authentication configuration of the Amazon Q Business web
    # experience.
    member authentication_configuration : AWS::QBusiness::WebExperienceAuthConfiguration::Type, "authenticationConfiguration", converter: AWS::QBusiness::WebExperienceAuthConfiguration

    # The title of the Amazon Q Business web experience.
    member title : ::String, "title"

    # The subtitle of the Amazon Q Business web experience.
    member subtitle : ::String, "subtitle"

    # A customized welcome message for an end user in an Amazon Q Business
    # web experience.
    member welcome_message : ::String, "welcomeMessage"

    # Determines whether sample prompts are enabled in the web experience
    # for an end user.
    member sample_prompts_control_mode : (AWS::QBusiness::WebExperienceSamplePromptsControlMode | ::String), "samplePromptsControlMode", converter: AWS::QBusiness::Converters::WebExperienceSamplePromptsControlMode

    # Information about the identity provider (IdP) used to authenticate end
    # users of an Amazon Q Business web experience.
    member identity_provider_configuration : AWS::QBusiness::IdentityProviderConfiguration::Type, "identityProviderConfiguration", converter: AWS::QBusiness::IdentityProviderConfiguration

    # Updates the website domain origins that are allowed to embed the
    # Amazon Q Business web experience. The *domain origin* refers to the
    # *base URL* for accessing a website including the protocol
    # (`http/https`), the domain name, and the port number (if specified).
    #
    # **Note:**
    #
    # - Any values except `null` submitted as part of this update will
    #   replace all previous values.
    # - You must only submit a *base URL* and not a full path. For example,
    #   `https://docs.aws.amazon.com`.
    member origins : ::Array(::String), "origins"

    # The browser extension configuration for an Amazon Q Business web
    # experience.
    #
    # **Note:**
    #
    # For Amazon Q Business application using external OIDC-compliant
    # identity providers (IdPs). The IdP administrator must add the browser
    # extension sign-in redirect URLs to the IdP application. For more
    # information, see [Configure external OIDC identity provider for your
    # browser
    # extensions.](https://docs.aws.amazon.com/amazonq/latest/qbusiness-ug/browser-extensions.html).
    member browser_extension_configuration : AWS::QBusiness::BrowserExtensionConfiguration, "browserExtensionConfiguration"

    # Updates the custom logo, favicon, font, and color used in the Amazon Q
    # web experience.
    member customization_configuration : AWS::QBusiness::CustomizationConfiguration, "customizationConfiguration"

    define_shape_methods
  end

  class UpdateWebExperienceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Aliases attached to a user id within an Amazon Q Business application.
  class UserAlias
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the user id associated with the user aliases.
    member user_id : ::String, "userId", required: true

    # The identifier of the index that the user aliases are associated with.
    member index_id : ::String, "indexId"

    # The identifier of the data source that the user aliases are associated
    # with.
    member data_source_id : ::String, "dataSourceId"

    define_shape_methods
  end

  # Provides information about users and group names associated with a topic
  # control rule.
  class UsersAndGroups
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The user ids associated with a topic control rule.
    member user_ids : ::Array(::String), "userIds"

    # The user group names associated with a topic control rule.
    member user_groups : ::Array(::String), "userGroups"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message describing the `ValidationException`.
    member message : ::String, "message"

    # **Required.**
    # The reason for the `ValidationException`.
    member reason : (AWS::QBusiness::ValidationExceptionReason | ::String), "reason", converter: AWS::QBusiness::Converters::ValidationExceptionReason

    # The input field(s) that failed validation.
    member fields : ::Array(AWS::QBusiness::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # The input doesn't meet the constraints set by the Amazon Q Business
  # service. Provide the correct input and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The input failed to meet the constraints specified by Amazon Q Business
  # in a specified field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name where the invalid entry was detected.
    member name : ::String, "name", required: true

    # **Required.**
    # A message about the validation exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::ValidationExceptionReason, ValidationExceptionReason,
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
  )

  # Configuration settings for video content extraction and processing.
  class VideoExtractionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of video extraction (ENABLED or DISABLED) for processing
    # video content from files.
    member video_extraction_status : (AWS::QBusiness::VideoExtractionStatus | ::String), "videoExtractionStatus", converter: AWS::QBusiness::Converters::VideoExtractionStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::VideoExtractionStatus, VideoExtractionStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::VideoExtractionType, VideoExtractionType,
    {Transcript, "TRANSCRIPT", ""},
    {Summary, "SUMMARY", ""},
  )

  # Details about a video source, including its identifier, format, and time
  # information.
  class VideoSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier for the video media file.
    member media_id : ::String, "mediaId"

    # The MIME type of the video file (e.g., video/mp4, video/avi).
    member media_mime_type : ::String, "mediaMimeType"

    # The starting timestamp in milliseconds for the relevant video segment.
    member start_time_milliseconds : ::Int64, "startTimeMilliseconds"

    # The ending timestamp in milliseconds for the relevant video segment.
    member end_time_milliseconds : ::Int64, "endTimeMilliseconds"

    # The type of video extraction performed on the content.
    member video_extraction_type : (AWS::QBusiness::VideoExtractionType | ::String), "videoExtractionType", converter: AWS::QBusiness::Converters::VideoExtractionType

    define_shape_methods
  end

  # Provides information for an Amazon Q Business web experience.
  class WebExperience
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of your Amazon Q Business web experience.
    member web_experience_id : ::String, "webExperienceId"

    # The Unix timestamp when the Amazon Q Business application was last
    # updated.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Unix timestamp when your Amazon Q Business web experience was
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The endpoint URLs for your Amazon Q Business web experience. The URLs
    # are unique and fully hosted by Amazon Web Services.
    member default_endpoint : ::String, "defaultEndpoint"

    # The status of your Amazon Q Business web experience.
    member status : (AWS::QBusiness::WebExperienceStatus | ::String), "status", converter: AWS::QBusiness::Converters::WebExperienceStatus

    define_shape_methods
  end

  # Provides the authorization configuration information needed to deploy a
  # Amazon Q Business web experience to end users.
  module WebExperienceAuthConfiguration
    module Readers
      define_variant_readers(
        {as_saml_configuration, Variants::SamlConfiguration, AWS::QBusiness::SamlConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class SamlConfiguration
        getter value : AWS::QBusiness::SamlConfiguration

        def initialize(@value : AWS::QBusiness::SamlConfiguration)
        end

        include Readers
        override_variant_reader(as_saml_configuration, AWS::QBusiness::SamlConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QBusiness::SamlConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SamlConfiguration | Unknown

    define_variant_factories(
      {saml_configuration, SamlConfiguration, AWS::QBusiness::SamlConfiguration},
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
                 when "samlConfiguration" then Variants::SamlConfiguration.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WebExperienceAuthConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WebExperienceAuthConfiguration",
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
              in Variants::SamlConfiguration then "samlConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QBusiness::WebExperienceAuthConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::QBusiness::WebExperienceAuthConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QBusiness::WebExperienceAuthConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QBusiness::WebExperienceAuthConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QBusiness::WebExperienceAuthConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::WebExperienceSamplePromptsControlMode, WebExperienceSamplePromptsControlMode,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QBusiness::WebExperienceStatus, WebExperienceStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Failed, "FAILED", ""},
    {PendingAuthConfig, "PENDING_AUTH_CONFIG", ""},
  )
end
