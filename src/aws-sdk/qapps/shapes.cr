require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::QApps
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The client is not authorized to perform the requested operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::Action, Action,
    {Read, "read", ""},
    {Write, "write", ""},
  )

  # The definition of the Q App, specifying the cards and flow.
  class AppDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the app definition schema or specification.
    member app_definition_version : ::String, "appDefinitionVersion", required: true

    # **Required.**
    # The cards that make up the Q App, such as text input, file upload, or
    # query cards.
    member cards : ::Array(AWS::QApps::Card::Type), "cards", converter: AWS::QApps::Card::JSONArrayConverter, required: true

    # A flag indicating whether the Q App's definition can be edited by the
    # user.
    member can_edit : ::Bool, "canEdit"

    define_shape_methods
  end

  # The input for defining an Q App.
  class AppDefinitionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The cards that make up the Q App definition.
    member cards : ::Array(AWS::QApps::CardInput::Type), "cards", converter: AWS::QApps::CardInput::JSONArrayConverter, required: true

    # The initial prompt displayed when the Q App is started.
    member initial_prompt : ::String, "initialPrompt"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::AppRequiredCapability, AppRequiredCapability,
    {FileUpload, "FileUpload", ""},
    {CreatorMode, "CreatorMode", ""},
    {RetrievalMode, "RetrievalMode", ""},
    {PluginMode, "PluginMode", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QApps::AppStatus, AppStatus,
    {Published, "PUBLISHED", ""},
    {Draft, "DRAFT", ""},
    {Deleted, "DELETED", ""},
  )

  class AssociateLibraryItemReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the Amazon Q Business application
    # environment instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the library item to associate the review
    # with.
    member library_item_id : ::String, "libraryItemId", required: true

    define_shape_methods
  end

  class AssociateQAppWithUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The ID of the Amazon Q App to associate with the user.
    member app_id : ::String, "appId", required: true

    define_shape_methods
  end

  # The filter criteria used on responses based on document attributes or
  # metadata fields.
  class AttributeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Performs a logical `AND` operation on all supplied filters.
    member and_all_filters : ::Array(AWS::QApps::AttributeFilter), "andAllFilters"

    # Performs a logical `OR` operation on all supplied filters.
    member or_all_filters : ::Array(AWS::QApps::AttributeFilter), "orAllFilters"

    # Performs a logical `NOT` operation on all supplied filters.
    member not_filter : AWS::QApps::AttributeFilter, "notFilter"

    # Performs an *equals* operation on two document attributes or metadata
    # fields. Supported for the following [document attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue`, `longValue`, `stringListValue` and `stringValue`.
    member equals_to : AWS::QApps::DocumentAttribute, "equalsTo"

    # Returns `true` when a document contains all the specified document
    # attributes or metadata fields. Supported for the following [document
    # attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `stringListValue`.
    member contains_all : AWS::QApps::DocumentAttribute, "containsAll"

    # Returns `true` when a document contains any of the specified document
    # attributes or metadata fields. Supported for the following [document
    # attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `stringListValue`.
    member contains_any : AWS::QApps::DocumentAttribute, "containsAny"

    # Performs a *greater than* operation on two document attributes or
    # metadata fields. Supported for the following [document attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue` and `longValue`.
    member greater_than : AWS::QApps::DocumentAttribute, "greaterThan"

    # Performs a *greater than or equals* operation on two document
    # attributes or metadata fields. Supported for the following [document
    # attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue` and `longValue`.
    member greater_than_or_equals : AWS::QApps::DocumentAttribute, "greaterThanOrEquals"

    # Performs a *less than* operation on two document attributes or
    # metadata fields. Supported for the following [document attribute value
    # types](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue` and `longValue`.
    member less_than : AWS::QApps::DocumentAttribute, "lessThan"

    # Performs a *less than or equals* operation on two document attributes
    # or metadata fields.Supported for the following [document attribute
    # value
    # type](https://docs.aws.amazon.com/amazonq/latest/api-reference/API_DocumentAttributeValue.html):
    # `dateValue` and `longValue`.
    member less_than_or_equals : AWS::QApps::DocumentAttribute, "lessThanOrEquals"

    define_shape_methods
  end

  class BatchCreateCategoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The list of category objects to be created
    member categories : ::Array(AWS::QApps::BatchCreateCategoryInputCategory), "categories", required: true

    define_shape_methods
  end

  # The category object to be created.
  class BatchCreateCategoryInputCategory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the category.
    member title : ::String, "title", required: true

    # The unique identifier to be associated with a category. If you don't
    # include a value, the category is automatically assigned a unique
    # identifier.
    member id : ::String, "id"

    # The color to be associated with a category. The color must be a
    # hexadecimal value of either 3 or 6 digits.
    member color : ::String, "color"

    define_shape_methods
  end

  class BatchDeleteCategoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The list of IDs of the categories to be deleted.
    member categories : ::Array(::String), "categories", required: true

    define_shape_methods
  end

  class BatchUpdateCategoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The list of categories to be updated with their new values.
    member categories : ::Array(AWS::QApps::CategoryInput), "categories", required: true

    define_shape_methods
  end

  # A card representing a component or step in an Amazon Q App's flow.
  module Card
    module Readers
      define_variant_readers(
        {as_text_input, Variants::TextInput, AWS::QApps::TextInputCard},
        {as_q_query, Variants::QQuery, AWS::QApps::QQueryCard},
        {as_q_plugin, Variants::QPlugin, AWS::QApps::QPluginCard},
        {as_file_upload, Variants::FileUpload, AWS::QApps::FileUploadCard},
        {as_form_input, Variants::FormInput, AWS::QApps::FormInputCard},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A container for the properties of the text input card.
      class TextInput
        getter value : AWS::QApps::TextInputCard

        def initialize(@value : AWS::QApps::TextInputCard)
        end

        include Readers
        override_variant_reader(as_text_input, AWS::QApps::TextInputCard)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::TextInputCard.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container for the properties of the query card.
      class QQuery
        getter value : AWS::QApps::QQueryCard

        def initialize(@value : AWS::QApps::QQueryCard)
        end

        include Readers
        override_variant_reader(as_q_query, AWS::QApps::QQueryCard)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::QQueryCard.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container for the properties of the plugin card.
      class QPlugin
        getter value : AWS::QApps::QPluginCard

        def initialize(@value : AWS::QApps::QPluginCard)
        end

        include Readers
        override_variant_reader(as_q_plugin, AWS::QApps::QPluginCard)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::QPluginCard.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container for the properties of the file upload card.
      class FileUpload
        getter value : AWS::QApps::FileUploadCard

        def initialize(@value : AWS::QApps::FileUploadCard)
        end

        include Readers
        override_variant_reader(as_file_upload, AWS::QApps::FileUploadCard)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::FileUploadCard.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container for the properties of the form input card.
      class FormInput
        getter value : AWS::QApps::FormInputCard

        def initialize(@value : AWS::QApps::FormInputCard)
        end

        include Readers
        override_variant_reader(as_form_input, AWS::QApps::FormInputCard)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::FormInputCard.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextInput | Variants::QQuery | Variants::QPlugin | Variants::FileUpload | Variants::FormInput | Unknown

    define_variant_factories(
      {text_input, TextInput, AWS::QApps::TextInputCard},
      {q_query, QQuery, AWS::QApps::QQueryCard},
      {q_plugin, QPlugin, AWS::QApps::QPluginCard},
      {file_upload, FileUpload, AWS::QApps::FileUploadCard},
      {form_input, FormInput, AWS::QApps::FormInputCard},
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
                 when "textInput"  then Variants::TextInput.new(pull)
                 when "qQuery"     then Variants::QQuery.new(pull)
                 when "qPlugin"    then Variants::QPlugin.new(pull)
                 when "fileUpload" then Variants::FileUpload.new(pull)
                 when "formInput"  then Variants::FormInput.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Card",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Card",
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
              in Variants::TextInput  then "textInput"
              in Variants::QQuery     then "qQuery"
              in Variants::QPlugin    then "qPlugin"
              in Variants::FileUpload then "fileUpload"
              in Variants::FormInput  then "formInput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QApps::Card::Unknown"))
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
        pull.read_array { arr << ::AWS::QApps::Card.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QApps::Card.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QApps::Card.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QApps::Card.to_json(__v, json) } }
        end
      end
    end
  end

  # The properties defining an input card in an Amazon Q App.
  module CardInput
    module Readers
      define_variant_readers(
        {as_text_input, Variants::TextInput, AWS::QApps::TextInputCardInput},
        {as_q_query, Variants::QQuery, AWS::QApps::QQueryCardInput},
        {as_q_plugin, Variants::QPlugin, AWS::QApps::QPluginCardInput},
        {as_file_upload, Variants::FileUpload, AWS::QApps::FileUploadCardInput},
        {as_form_input, Variants::FormInput, AWS::QApps::FormInputCardInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A container for the properties of the text input card.
      class TextInput
        getter value : AWS::QApps::TextInputCardInput

        def initialize(@value : AWS::QApps::TextInputCardInput)
        end

        include Readers
        override_variant_reader(as_text_input, AWS::QApps::TextInputCardInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::TextInputCardInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container for the properties of the query input card.
      class QQuery
        getter value : AWS::QApps::QQueryCardInput

        def initialize(@value : AWS::QApps::QQueryCardInput)
        end

        include Readers
        override_variant_reader(as_q_query, AWS::QApps::QQueryCardInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::QQueryCardInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container for the properties of the plugin input card.
      class QPlugin
        getter value : AWS::QApps::QPluginCardInput

        def initialize(@value : AWS::QApps::QPluginCardInput)
        end

        include Readers
        override_variant_reader(as_q_plugin, AWS::QApps::QPluginCardInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::QPluginCardInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container for the properties of the file upload input card.
      class FileUpload
        getter value : AWS::QApps::FileUploadCardInput

        def initialize(@value : AWS::QApps::FileUploadCardInput)
        end

        include Readers
        override_variant_reader(as_file_upload, AWS::QApps::FileUploadCardInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::FileUploadCardInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A container for the properties of the form input card.
      class FormInput
        getter value : AWS::QApps::FormInputCardInput

        def initialize(@value : AWS::QApps::FormInputCardInput)
        end

        include Readers
        override_variant_reader(as_form_input, AWS::QApps::FormInputCardInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::QApps::FormInputCardInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextInput | Variants::QQuery | Variants::QPlugin | Variants::FileUpload | Variants::FormInput | Unknown

    define_variant_factories(
      {text_input, TextInput, AWS::QApps::TextInputCardInput},
      {q_query, QQuery, AWS::QApps::QQueryCardInput},
      {q_plugin, QPlugin, AWS::QApps::QPluginCardInput},
      {file_upload, FileUpload, AWS::QApps::FileUploadCardInput},
      {form_input, FormInput, AWS::QApps::FormInputCardInput},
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
                 when "textInput"  then Variants::TextInput.new(pull)
                 when "qQuery"     then Variants::QQuery.new(pull)
                 when "qPlugin"    then Variants::QPlugin.new(pull)
                 when "fileUpload" then Variants::FileUpload.new(pull)
                 when "formInput"  then Variants::FormInput.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CardInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CardInput",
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
              in Variants::TextInput  then "textInput"
              in Variants::QQuery     then "qQuery"
              in Variants::QPlugin    then "qPlugin"
              in Variants::FileUpload then "fileUpload"
              in Variants::FormInput  then "formInput"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QApps::CardInput::Unknown"))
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
        pull.read_array { arr << ::AWS::QApps::CardInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QApps::CardInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QApps::CardInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QApps::CardInput.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::CardOutputSource, CardOutputSource,
    {ApprovedSources, "approved-sources", ""},
    {Llm, "llm", ""},
  )

  # The current status and value of a card in an active Amazon Q App
  # session.
  class CardStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current state of the card.
    member current_state : (AWS::QApps::ExecutionStatus | ::String), "currentState", converter: AWS::QApps::Converters::ExecutionStatus, required: true

    # **Required.**
    # The current value or result associated with the card.
    member current_value : ::String, "currentValue", required: true

    # A list of previous submissions, if the card is a form card.
    member submissions : ::Array(AWS::QApps::Submission), "submissions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::CardType, CardType,
    {TextInput, "text-input", ""},
    {QQuery, "q-query", ""},
    {FileUpload, "file-upload", ""},
    {QPlugin, "q-plugin", ""},
    {FormInput, "form-input", ""},
  )

  # The value or result associated with a card in a Amazon Q App session.
  class CardValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the card.
    member card_id : ::String, "cardId", required: true

    # **Required.**
    # The value or result associated with the card.
    member value : ::String, "value", required: true

    # The structure that describes how the current form card value is
    # mutated. Only applies for form cards when multiple responses are
    # allowed.
    member submission_mutation : AWS::QApps::SubmissionMutation, "submissionMutation"

    define_shape_methods
  end

  # A category used to classify and filter library items for Amazon Q Apps.
  class Category
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the category.
    member id : ::String, "id", required: true

    # **Required.**
    # The title or name of the category.
    member title : ::String, "title", required: true

    # The color of the category
    member color : ::String, "color"

    # The number of published Amazon Q Apps associated with a category
    member app_count : ::Int32, "appCount"

    define_shape_methods
  end

  # A label that web experience users associate with a library item. Web
  # experience users use Categories to tag and filter library items.
  class CategoryInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the category.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the category.
    member title : ::String, "title", required: true

    # The color of the category, represented as a hexadecimal value of
    # either 3 or 6 digits.
    member color : ::String, "color"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique identifier of the resource
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested operation could not be completed due to a conflict with
  # the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ContentTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique identifier of the resource
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested operation could not be completed because the content
  # exceeds the maximum allowed size.
  class ContentTooLargeException < ServiceError
    json_error ContentTooLargeExceptionPayload, message: message, message_key: "message"
  end

  # A message in a conversation, used as input for generating an Amazon Q
  # App definition.
  class ConversationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text content of the conversation message.
    member body : ::String, "body", required: true

    # **Required.**
    # The type of the conversation message.
    member type_ : (AWS::QApps::Sender | ::String), "type", converter: AWS::QApps::Converters::Sender, required: true

    define_shape_methods
  end

  class CreateLibraryItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Amazon Q App to publish to the library.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The version of the Amazon Q App to publish to the library.
    member app_version : ::Int32, "appVersion", required: true

    # **Required.**
    # The categories to associate with the library item for easier
    # discovery.
    member categories : ::Array(::String), "categories", required: true

    define_shape_methods
  end

  class CreateLibraryItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the new library item.
    member library_item_id : ::String, "libraryItemId", required: true

    # **Required.**
    # The status of the new library item, such as "Published".
    member status : ::String, "status", required: true

    # **Required.**
    # The date and time the library item was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who created the library item.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The number of ratings the library item has received from users.
    member rating_count : ::Int32, "ratingCount", required: true

    # The date and time the library item was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user who last updated the library item.
    member updated_by : ::String, "updatedBy"

    # Indicates whether the library item has been verified.
    member is_verified : ::Bool, "isVerified"

    define_shape_methods
  end

  class CreatePresignedUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the card the file is associated with.
    member card_id : ::String, "cardId", required: true

    # **Required.**
    # The unique identifier of the Q App the file is associated with.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The Base64-encoded SHA-256 digest of the contents of the file to be
    # uploaded.
    member file_contents_sha256 : ::String, "fileContentsSha256", required: true

    # **Required.**
    # The name of the file to be uploaded.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # Whether the file is associated with a Q App definition or a specific Q
    # App session.
    member scope : (AWS::QApps::DocumentScope | ::String), "scope", converter: AWS::QApps::Converters::DocumentScope, required: true

    # The unique identifier of the Q App session the file is associated
    # with, if applicable.
    member session_id : ::String, "sessionId"

    define_shape_methods
  end

  class CreatePresignedUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier assigned to the file to be uploaded.
    member file_id : ::String, "fileId", required: true

    # **Required.**
    # The URL for a presigned S3 POST operation used to upload a file.
    member presigned_url : ::String, "presignedUrl", required: true

    # **Required.**
    # The form fields to include in the presigned S3 POST operation used to
    # upload a file.
    member presigned_url_fields : ::Hash(::String, ::String), "presignedUrlFields", required: true

    # **Required.**
    # The date and time that the presigned URL will expire in ISO 8601
    # format.
    member presigned_url_expiration : ::Time, "presignedUrlExpiration", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class CreateQAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The title of the new Q App.
    member title : ::String, "title", required: true

    # The description of the new Q App.
    member description : ::String, "description"

    # **Required.**
    # The definition of the new Q App, specifying the cards and flow.
    member app_definition : AWS::QApps::AppDefinitionInput, "appDefinition", required: true

    # Optional tags to associate with the new Q App.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateQAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the new Q App.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the new Q App.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The title of the new Q App.
    member title : ::String, "title", required: true

    # **Required.**
    # The version of the new Q App.
    member app_version : ::Int32, "appVersion", required: true

    # **Required.**
    # The status of the new Q App, such as "Created".
    member status : (AWS::QApps::AppStatus | ::String), "status", converter: AWS::QApps::Converters::AppStatus, required: true

    # **Required.**
    # The date and time the Q App was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who created the Q App.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time the Q App was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who last updated the Q App.
    member updated_by : ::String, "updatedBy", required: true

    # The description of the new Q App.
    member description : ::String, "description"

    # The initial prompt displayed when the Q App is started.
    member initial_prompt : ::String, "initialPrompt"

    # The capabilities required to run the Q App, such as file upload or
    # third-party integrations.
    member required_capabilities : ::Array((AWS::QApps::AppRequiredCapability | ::String)), "requiredCapabilities", converter: ::JSON::ArrayConverter(AWS::QApps::Converters::AppRequiredCapability)

    define_shape_methods
  end

  class DeleteLibraryItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the library item to delete.
    member library_item_id : ::String, "libraryItemId", required: true

    define_shape_methods
  end

  class DeleteQAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App to delete.
    member app_id : ::String, "appId", required: true

    define_shape_methods
  end

  class DescribeQAppPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Amazon Q App for which to retrieve
    # permissions.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :query, wire: "appId"}

    define_shape_methods
  end

  class DescribeQAppPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Q App for which
    # permissions are returned.
    member resource_arn : ::String, "resourceArn"

    # The unique identifier of the Amazon Q App for which permissions are
    # returned.
    member app_id : ::String, "appId"

    # The list of permissions granted for the Amazon Q App.
    member permissions : ::Array(AWS::QApps::PermissionOutput), "permissions"

    define_shape_methods
  end

  class DisassociateLibraryItemReviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the library item to remove the review from.
    member library_item_id : ::String, "libraryItemId", required: true

    define_shape_methods
  end

  class DisassociateQAppFromUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App to disassociate from the user.
    member app_id : ::String, "appId", required: true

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
    member value : AWS::QApps::DocumentAttributeValue::Type, "value", converter: AWS::QApps::DocumentAttributeValue, required: true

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
      # It's important for the time zone to be included in the *ISO 8601
      # date-time* format. For example, 2012-03-25T12:30:10+01:00 is the ISO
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QApps::DocumentAttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::QApps::DocumentAttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QApps::DocumentAttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QApps::DocumentAttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QApps::DocumentAttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::DocumentScope, DocumentScope,
    {Application, "APPLICATION", ""},
    {Session, "SESSION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::QApps::ExecutionStatus, ExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Waiting, "WAITING", ""},
    {Completed, "COMPLETED", ""},
    {Error, "ERROR", ""},
  )

  class ExportQAppSessionDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App data collection session.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  class ExportQAppSessionDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The link where the exported Q App session data can be downloaded from.
    member csv_file_link : ::String, "csvFileLink", required: true

    # **Required.**
    # The date and time when the link for the exported Q App session data
    # expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Q App data collection session.
    member session_arn : ::String, "sessionArn", required: true

    define_shape_methods
  end

  # A card in an Amazon Q App that allows the user to upload a file.
  class FileUploadCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the file upload card.
    member id : ::String, "id", required: true

    # **Required.**
    # The title of the file upload card.
    member title : ::String, "title", required: true

    # **Required.**
    # Any dependencies or requirements for the file upload card.
    member dependencies : ::Array(::String), "dependencies", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", converter: AWS::QApps::Converters::CardType, required: true

    # The name of the file being uploaded.
    member filename : ::String, "filename"

    # The unique identifier of the file associated with the card.
    member file_id : ::String, "fileId"

    # A flag indicating if the user can override the default file for the
    # upload card.
    member allow_override : ::Bool, "allowOverride"

    define_shape_methods
  end

  # Represents a file upload card. It can optionally receive a `filename`
  # and `fileId` to set a default file. If not received, the user must
  # provide the file when the Q App runs.
  class FileUploadCardInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title or label of the file upload card.
    member title : ::String, "title", required: true

    # **Required.**
    # The unique identifier of the file upload card.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", default: AWS::QApps::CardType::FileUpload, converter: AWS::QApps::Converters::CardType, required: true

    # The default filename to use for the file upload card.
    member filename : ::String, "filename"

    # The identifier of a pre-uploaded file associated with the card.
    member file_id : ::String, "fileId"

    # A flag indicating if the user can override the default file for the
    # upload card.
    member allow_override : ::Bool, "allowOverride"

    define_shape_methods
  end

  # A card in an Amazon Q App that allows the user to submit a response.
  class FormInputCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the form input card.
    member id : ::String, "id", required: true

    # **Required.**
    # The title of the form input card.
    member title : ::String, "title", required: true

    # **Required.**
    # Any dependencies or requirements for the form input card.
    member dependencies : ::Array(::String), "dependencies", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", converter: AWS::QApps::Converters::CardType, required: true

    # **Required.**
    # The metadata that defines the form input card data.
    member metadata : AWS::QApps::FormInputCardMetadata, "metadata", required: true

    # The compute mode of the form input card. This property determines
    # whether individual participants of a data collection session can
    # submit multiple response or one response. A compute mode of `append`
    # shall allow participants to submit the same form multiple times with
    # different values. A compute mode of `replace`code> shall overwrite the
    # current value for each participant.
    member compute_mode : (AWS::QApps::InputCardComputeMode | ::String), "computeMode", converter: AWS::QApps::Converters::InputCardComputeMode

    define_shape_methods
  end

  # Represents a form input card for an Amazon Q App.
  class FormInputCardInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title or label of the form input card.
    member title : ::String, "title", required: true

    # **Required.**
    # The unique identifier of the form input card.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", default: AWS::QApps::CardType::FormInput, converter: AWS::QApps::Converters::CardType, required: true

    # **Required.**
    # The metadata that defines the form input card data.
    member metadata : AWS::QApps::FormInputCardMetadata, "metadata", required: true

    # The compute mode of the form input card. This property determines
    # whether individual participants of a data collection session can
    # submit multiple response or one response. A compute mode of `append`
    # shall allow participants to submit the same form multiple times with
    # different values. A compute mode of `replace`code> shall overwrite the
    # current value for each participant.
    member compute_mode : (AWS::QApps::InputCardComputeMode | ::String), "computeMode", converter: AWS::QApps::Converters::InputCardComputeMode

    define_shape_methods
  end

  # The metadata of the form input card.
  class FormInputCardMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The JSON schema that defines the shape of the response data.
    member schema : ::AWS::Document, "schema", required: true

    define_shape_methods
  end

  class GetLibraryItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the library item to retrieve.
    member library_item_id : ::String, "libraryItemId", ignore_serialize: true, required: true, http: {location: :query, wire: "libraryItemId"}

    # The unique identifier of the Amazon Q App associated with the library
    # item.
    member app_id : ::String, "appId", ignore_serialize: true, http: {location: :query, wire: "appId"}

    define_shape_methods
  end

  class GetLibraryItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the library item.
    member library_item_id : ::String, "libraryItemId", required: true

    # **Required.**
    # The unique identifier of the Q App associated with the library item.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The version of the Q App associated with the library item.
    member app_version : ::Int32, "appVersion", required: true

    # **Required.**
    # The categories associated with the library item for discovery.
    member categories : ::Array(AWS::QApps::Category), "categories", required: true

    # **Required.**
    # The status of the library item, such as "Published".
    member status : ::String, "status", required: true

    # **Required.**
    # The date and time the library item was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who created the library item.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The number of ratings the library item has received from users.
    member rating_count : ::Int32, "ratingCount", required: true

    # The date and time the library item was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user who last updated the library item.
    member updated_by : ::String, "updatedBy"

    # Whether the current user has rated the library item.
    member is_rated_by_user : ::Bool, "isRatedByUser"

    # The number of users who have associated the Q App with their account.
    member user_count : ::Int32, "userCount"

    # Indicates whether the library item has been verified.
    member is_verified : ::Bool, "isVerified"

    define_shape_methods
  end

  class GetQAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App to retrieve.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :query, wire: "appId"}

    # The version of the Q App.
    member app_version : ::Int32, "appVersion", ignore_serialize: true, http: {location: :query, wire: "appVersion"}

    define_shape_methods
  end

  class GetQAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Q App.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Q App.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The title of the Q App.
    member title : ::String, "title", required: true

    # **Required.**
    # The version of the Q App.
    member app_version : ::Int32, "appVersion", required: true

    # **Required.**
    # The status of the Q App.
    member status : (AWS::QApps::AppStatus | ::String), "status", converter: AWS::QApps::Converters::AppStatus, required: true

    # **Required.**
    # The date and time the Q App was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who created the Q App.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time the Q App was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who last updated the Q App.
    member updated_by : ::String, "updatedBy", required: true

    # **Required.**
    # The full definition of the Q App, specifying the cards and flow.
    member app_definition : AWS::QApps::AppDefinition, "appDefinition", required: true

    # The description of the Q App.
    member description : ::String, "description"

    # The initial prompt displayed when the Q App is started.
    member initial_prompt : ::String, "initialPrompt"

    # The capabilities required to run the Q App, such as file upload or
    # third-party integrations.
    member required_capabilities : ::Array((AWS::QApps::AppRequiredCapability | ::String)), "requiredCapabilities", converter: ::JSON::ArrayConverter(AWS::QApps::Converters::AppRequiredCapability)

    define_shape_methods
  end

  class GetQAppSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App session to retrieve.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionId"}

    define_shape_methods
  end

  class GetQAppSessionMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionId"}

    define_shape_methods
  end

  class GetQAppSessionMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Q App session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Q App session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The sharing configuration of the Q App data collection session.
    member sharing_configuration : AWS::QApps::SessionSharingConfiguration, "sharingConfiguration", required: true

    # The name of the Q App session.
    member session_name : ::String, "sessionName"

    # Indicates whether the current user is the owner of the Q App session.
    member session_owner : ::Bool, "sessionOwner"

    define_shape_methods
  end

  class GetQAppSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Q App session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Q App session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The current status of the Q App session.
    member status : (AWS::QApps::ExecutionStatus | ::String), "status", converter: AWS::QApps::Converters::ExecutionStatus, required: true

    # **Required.**
    # The current status for each card in the Q App session.
    member card_status : ::Hash(::String, AWS::QApps::CardStatus), "cardStatus", required: true

    # The name of the Q App session.
    member session_name : ::String, "sessionName"

    # The version of the Q App used for the session.
    member app_version : ::Int32, "appVersion"

    # The latest published version of the Q App used for the session.
    member latest_published_app_version : ::Int32, "latestPublishedAppVersion"

    # Indicates whether the current user is the owner of the Q App data
    # collection session.
    member user_is_host : ::Bool, "userIsHost"

    define_shape_methods
  end

  class ImportDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the card the file is associated with.
    member card_id : ::String, "cardId", required: true

    # **Required.**
    # The unique identifier of the Q App the file is associated with.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The base64-encoded contents of the file to upload.
    member file_contents_base64 : ::String, "fileContentsBase64", required: true

    # **Required.**
    # The name of the file being uploaded.
    member file_name : ::String, "fileName", required: true

    # **Required.**
    # Whether the file is associated with a Q App definition or a specific Q
    # App session.
    member scope : (AWS::QApps::DocumentScope | ::String), "scope", converter: AWS::QApps::Converters::DocumentScope, required: true

    # The unique identifier of the Q App session the file is associated
    # with, if applicable.
    member session_id : ::String, "sessionId"

    define_shape_methods
  end

  class ImportDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the uploaded file.
    member file_id : ::String, "fileId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::InputCardComputeMode, InputCardComputeMode,
    {Append, "append", ""},
    {Replace, "replace", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the operation
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An internal service error occurred while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # A library item is a snapshot of an Amazon Q App that can be published so
  # the users in their Amazon Q Apps library can discover it, clone it, and
  # run it.
  class LibraryItemMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the library item.
    member library_item_id : ::String, "libraryItemId", required: true

    # **Required.**
    # The unique identifier of the Q App associated with the library item.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The version of the Q App associated with the library item.
    member app_version : ::Int32, "appVersion", required: true

    # **Required.**
    # The categories associated with the library item.
    member categories : ::Array(AWS::QApps::Category), "categories", required: true

    # **Required.**
    # The status of the library item.
    member status : ::String, "status", required: true

    # **Required.**
    # The date and time the library item was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who created the library item.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The number of ratings the library item has received.
    member rating_count : ::Int32, "ratingCount", required: true

    # The date and time the library item was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user who last updated the library item.
    member updated_by : ::String, "updatedBy"

    # Whether the current user has rated the library item.
    member is_rated_by_user : ::Bool, "isRatedByUser"

    # The number of users who have the associated Q App.
    member user_count : ::Int32, "userCount"

    # Indicates whether the library item has been verified.
    member is_verified : ::Bool, "isVerified"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::LibraryItemStatus, LibraryItemStatus,
    {Published, "PUBLISHED", ""},
    {Disabled, "DISABLED", ""},
  )

  class ListCategoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    define_shape_methods
  end

  class ListCategoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The categories of a Amazon Q Business application environment
    # instance.
    member categories : ::Array(AWS::QApps::Category), "categories"

    define_shape_methods
  end

  class ListLibraryItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # The maximum number of library items to return in the response.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional category to filter the library items by.
    member category_id : ::String, "categoryId", ignore_serialize: true, http: {location: :query, wire: "categoryId"}

    define_shape_methods
  end

  class ListLibraryItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of library items meeting the request criteria.
    member library_items : ::Array(AWS::QApps::LibraryItemMember), "libraryItems"

    # The token to use to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQAppSessionDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App data collection session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionId"}

    define_shape_methods
  end

  class ListQAppSessionDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Q App data collection session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Q App data collection session.
    member session_arn : ::String, "sessionArn", required: true

    # The collected responses of a Q App session.
    member session_data : ::Array(AWS::QApps::QAppSessionData), "sessionData"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListQAppsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # The maximum number of Q Apps to return in the response.
    member limit : ::Int32, "limit", ignore_serialize: true, http: {location: :query, wire: "limit"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListQAppsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Amazon Q Apps meeting the request criteria.
    member apps : ::Array(AWS::QApps::UserAppItem), "apps", required: true

    # The token to use to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose tags should be
    # listed.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags that are assigned to the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The permission to grant or revoke for a Amazon Q App.
  class PermissionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action associated with the permission.
    member action : (AWS::QApps::Action | ::String), "action", converter: AWS::QApps::Converters::Action, required: true

    # **Required.**
    # The principal user to which the permission applies.
    member principal : ::String, "principal", required: true

    define_shape_methods
  end

  # The permission granted to the Amazon Q App.
  class PermissionOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action associated with the permission.
    member action : (AWS::QApps::Action | ::String), "action", converter: AWS::QApps::Converters::Action, required: true

    # **Required.**
    # The principal user to which the permission applies.
    member principal : AWS::QApps::PrincipalOutput, "principal", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::PluginType, PluginType,
    {ServiceNow, "SERVICE_NOW", ""},
    {Salesforce, "SALESFORCE", ""},
    {Jira, "JIRA", ""},
    {Zendesk, "ZENDESK", ""},
    {Custom, "CUSTOM", ""},
    {Asana, "ASANA", ""},
    {AtlassianConfluence, "ATLASSIAN_CONFLUENCE", ""},
    {GoogleCalendar, "GOOGLE_CALENDAR", ""},
    {JiraCloud, "JIRA_CLOUD", ""},
    {MicrosoftExchange, "MICROSOFT_EXCHANGE", ""},
    {MicrosoftTeams, "MICROSOFT_TEAMS", ""},
    {PagerdutyAdvance, "PAGERDUTY_ADVANCE", ""},
    {SalesforceCrm, "SALESFORCE_CRM", ""},
    {ServicenowNowPlatform, "SERVICENOW_NOW_PLATFORM", ""},
    {Smartsheet, "SMARTSHEET", ""},
    {ZendeskSuite, "ZENDESK_SUITE", ""},
  )

  # The definition of an Amazon Q App generated based on input such as a
  # conversation or problem statement.
  class PredictAppDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the generated Q App definition.
    member title : ::String, "title", required: true

    # **Required.**
    # The definition specifying the cards and flow of the generated Q App.
    member app_definition : AWS::QApps::AppDefinitionInput, "appDefinition", required: true

    # The description of the generated Q App definition.
    member description : ::String, "description"

    define_shape_methods
  end

  class PredictQAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # The input to generate the Q App definition from, either a conversation
    # or problem statement.
    member options : AWS::QApps::PredictQAppInputOptions::Type, "options", converter: AWS::QApps::PredictQAppInputOptions

    define_shape_methods
  end

  # The input options for generating an Q App definition.
  module PredictQAppInputOptions
    module Readers
      define_variant_readers(
        {as_conversation, Variants::Conversation, ::Array(AWS::QApps::ConversationMessage)},
        {as_problem_statement, Variants::ProblemStatement, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A conversation to use as input for generating the Q App definition.
      class Conversation
        getter value : ::Array(AWS::QApps::ConversationMessage)

        def initialize(@value : ::Array(AWS::QApps::ConversationMessage))
        end

        include Readers
        override_variant_reader(as_conversation, ::Array(AWS::QApps::ConversationMessage))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::QApps::ConversationMessage
          pull.read_array { arr << AWS::QApps::ConversationMessage.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A problem statement to use as input for generating the Q App
      # definition.
      class ProblemStatement
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_problem_statement, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Conversation | Variants::ProblemStatement | Unknown

    define_variant_factories(
      {conversation, Conversation, ::Array(AWS::QApps::ConversationMessage)},
      {problem_statement, ProblemStatement, ::String},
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
                 when "conversation"     then Variants::Conversation.new(pull)
                 when "problemStatement" then Variants::ProblemStatement.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PredictQAppInputOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PredictQAppInputOptions",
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
              in Variants::Conversation     then "conversation"
              in Variants::ProblemStatement then "problemStatement"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("QApps::PredictQAppInputOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::QApps::PredictQAppInputOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::QApps::PredictQAppInputOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::QApps::PredictQAppInputOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::QApps::PredictQAppInputOptions.to_json(__v, json) } }
        end
      end
    end
  end

  class PredictQAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The generated Q App definition.
    member app : AWS::QApps::PredictAppDefinition, "app", required: true

    # **Required.**
    # The problem statement extracted from the input conversation, if
    # provided.
    member problem_statement : ::String, "problemStatement", required: true

    define_shape_methods
  end

  # The principal for which the permission applies.
  class PrincipalOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the user.
    member user_id : ::String, "userId"

    # The type of the user.
    member user_type : (AWS::QApps::UserType | ::String), "userType", converter: AWS::QApps::Converters::UserType

    # The email address associated with the user.
    member email : ::String, "email"

    define_shape_methods
  end

  # The response collected for a Amazon Q App session. This container
  # represents a single response to a Q App session.
  class QAppSessionData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The card Id associated with the response submitted for a Q App
    # session.
    member card_id : ::String, "cardId", required: true

    # **Required.**
    # The user who submitted the response for a Q App session.
    member user : AWS::QApps::User, "user", required: true

    # The response submitted for a Q App session.
    member value : ::AWS::Document, "value"

    # The unique identifier of the submission.
    member submission_id : ::String, "submissionId"

    # The date and time when the session data is submitted.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A card in an Q App that integrates with a third-party plugin or service.
  class QPluginCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the plugin card.
    member id : ::String, "id", required: true

    # **Required.**
    # The title or label of the plugin card.
    member title : ::String, "title", required: true

    # **Required.**
    # Any dependencies or requirements for the plugin card.
    member dependencies : ::Array(::String), "dependencies", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", converter: AWS::QApps::Converters::CardType, required: true

    # **Required.**
    # The prompt or instructions displayed for the plugin card.
    member prompt : ::String, "prompt", required: true

    # **Required.**
    # The type or category of the plugin used by the card.
    member plugin_type : (AWS::QApps::PluginType | ::String), "pluginType", converter: AWS::QApps::Converters::PluginType, required: true

    # **Required.**
    # The unique identifier of the plugin used by the card.
    member plugin_id : ::String, "pluginId", required: true

    # The action identifier of the action to be performed by the plugin
    # card.
    member action_identifier : ::String, "actionIdentifier"

    define_shape_methods
  end

  # The input shape for defining a plugin card in an Amazon Q App.
  class QPluginCardInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title or label of the plugin card.
    member title : ::String, "title", required: true

    # **Required.**
    # The unique identifier of the plugin card.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", default: AWS::QApps::CardType::QPlugin, converter: AWS::QApps::Converters::CardType, required: true

    # **Required.**
    # The prompt or instructions displayed for the plugin card.
    member prompt : ::String, "prompt", required: true

    # **Required.**
    # The unique identifier of the plugin used by the card.
    member plugin_id : ::String, "pluginId", required: true

    # The action identifier of the action to be performed by the plugin
    # card.
    member action_identifier : ::String, "actionIdentifier"

    define_shape_methods
  end

  # A card in a Amazon Q App that generates a response based on the Amazon Q
  # Business service.
  class QQueryCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the query card.
    member id : ::String, "id", required: true

    # **Required.**
    # The title or label of the query card.
    member title : ::String, "title", required: true

    # **Required.**
    # Any dependencies or requirements for the query card.
    member dependencies : ::Array(::String), "dependencies", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", converter: AWS::QApps::Converters::CardType, required: true

    # **Required.**
    # The prompt or instructions displayed for the query card.
    member prompt : ::String, "prompt", required: true

    # **Required.**
    # The source or type of output generated by the query card.
    member output_source : (AWS::QApps::CardOutputSource | ::String), "outputSource", converter: AWS::QApps::Converters::CardOutputSource, required: true

    # The Amazon Q Business filters applied in this query card when
    # resolving data sources
    member attribute_filter : AWS::QApps::AttributeFilter, "attributeFilter"

    # Any dependencies for the query card, where the dependencies are
    # references to the collected responses.
    member memory_references : ::Array(::String), "memoryReferences"

    define_shape_methods
  end

  # The input shape for defining a query card in an Amazon Q App.
  class QQueryCardInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title or label of the query card.
    member title : ::String, "title", required: true

    # **Required.**
    # The unique identifier of the query card.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", default: AWS::QApps::CardType::QQuery, converter: AWS::QApps::Converters::CardType, required: true

    # **Required.**
    # The prompt or instructions displayed for the query card.
    member prompt : ::String, "prompt", required: true

    # The source or type of output to generate for the query card.
    member output_source : (AWS::QApps::CardOutputSource | ::String), "outputSource", default: AWS::QApps::CardOutputSource::ApprovedSources, converter: AWS::QApps::Converters::CardOutputSource

    # Turns on filtering of responses based on document attributes or
    # metadata fields.
    member attribute_filter : AWS::QApps::AttributeFilter, "attributeFilter"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique identifier of the resource
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::Sender, Sender,
    {User, "USER", ""},
    {System, "SYSTEM", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique identifier of the resource
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The code for the service where the quota was exceeded
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The code of the quota that was exceeded
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The requested operation could not be completed because it would exceed
  # the service's quota or limit.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The sharing configuration of an Amazon Q App data collection session.
  class SessionSharingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether an Q App session is shareable with other users.
    member enabled : ::Bool, "enabled", required: true

    # Indicates whether an Q App session can accept responses from users.
    member accept_responses : ::Bool, "acceptResponses"

    # Indicates whether collected responses for an Q App session are
    # revealed for all users.
    member reveal_cards : ::Bool, "revealCards"

    define_shape_methods
  end

  class StartQAppSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App to start a session for.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The version of the Q App to use for the session.
    member app_version : ::Int32, "appVersion", required: true

    # Optional initial input values to provide for the Q App session.
    member initial_values : ::Array(AWS::QApps::CardValue), "initialValues"

    # The unique identifier of the a Q App session.
    member session_id : ::String, "sessionId"

    # Optional tags to associate with the new Q App session.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartQAppSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the new or retrieved Q App session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the new Q App session.
    member session_arn : ::String, "sessionArn", required: true

    define_shape_methods
  end

  class StopQAppSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App session to stop.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  # A record created when a user submits a form card.
  class Submission
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data submitted by the user.
    member value : ::AWS::Document, "value"

    # The unique identifier of the submission.
    member submission_id : ::String, "submissionId"

    # The date and time when the card is submitted.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Represents an action performed on a submission.
  class SubmissionMutation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the submission.
    member submission_id : ::String, "submissionId", required: true

    # **Required.**
    # The operation that is performed on a submission.
    member mutation_type : (AWS::QApps::SubmissionMutationKind | ::String), "mutationType", converter: AWS::QApps::Converters::SubmissionMutationKind, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::SubmissionMutationKind, SubmissionMutationKind,
    {Edit, "edit", ""},
    {Delete, "delete", ""},
    {Add, "add", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    # **Required.**
    # The tags to associate with the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A card in an Amazon Q App that allows the user to input text.
  class TextInputCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the text input card.
    member id : ::String, "id", required: true

    # **Required.**
    # The title or label of the text input card.
    member title : ::String, "title", required: true

    # **Required.**
    # Any dependencies or requirements for the text input card.
    member dependencies : ::Array(::String), "dependencies", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", converter: AWS::QApps::Converters::CardType, required: true

    # The placeholder text to display in the text input field.
    member placeholder : ::String, "placeholder"

    # The default value to pre-populate in the text input field.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  # The input shape for defining a text input card in an Amazon Q App.
  class TextInputCardInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title or label of the text input card.
    member title : ::String, "title", required: true

    # **Required.**
    # The unique identifier of the text input card.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the card.
    member type_ : (AWS::QApps::CardType | ::String), "type", default: AWS::QApps::CardType::TextInput, converter: AWS::QApps::Converters::CardType, required: true

    # The placeholder text to display in the text input field.
    member placeholder : ::String, "placeholder"

    # The default value to pre-populate in the text input field.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The code for the service where the quota was exceeded
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The code of the quota that was exceeded
    member quota_code : ::String, "quotaCode"

    # The number of seconds to wait before retrying the operation
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The requested operation could not be completed because too many requests
  # were sent at once. Wait a bit and try again later.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The client is not authenticated or authorized to perform the requested
  # operation.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to disassociate the tag
    # from.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    # **Required.**
    # The keys of the tags to disassociate from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLibraryItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the library item to update.
    member library_item_id : ::String, "libraryItemId", required: true

    # The new status to set for the library item, such as "Published" or
    # "Hidden".
    member status : (AWS::QApps::LibraryItemStatus | ::String), "status", converter: AWS::QApps::Converters::LibraryItemStatus

    # The new categories to associate with the library item.
    member categories : ::Array(::String), "categories"

    define_shape_methods
  end

  class UpdateLibraryItemMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the updated library item.
    member library_item_id : ::String, "libraryItemId", required: true

    # The verification status of the library item
    member is_verified : ::Bool, "isVerified"

    define_shape_methods
  end

  class UpdateLibraryItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated library item.
    member library_item_id : ::String, "libraryItemId", required: true

    # **Required.**
    # The unique identifier of the Q App associated with the library item.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The version of the Q App associated with the library item.
    member app_version : ::Int32, "appVersion", required: true

    # **Required.**
    # The categories associated with the updated library item.
    member categories : ::Array(AWS::QApps::Category), "categories", required: true

    # **Required.**
    # The new status of the updated library item.
    member status : ::String, "status", required: true

    # **Required.**
    # The date and time the library item was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who originally created the library item.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The number of ratings the library item has received.
    member rating_count : ::Int32, "ratingCount", required: true

    # The date and time the library item was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The user who last updated the library item.
    member updated_by : ::String, "updatedBy"

    # Whether the current user has rated the library item.
    member is_rated_by_user : ::Bool, "isRatedByUser"

    # The number of users who have the associated Q App.
    member user_count : ::Int32, "userCount"

    # Indicates whether the library item has been verified.
    member is_verified : ::Bool, "isVerified"

    define_shape_methods
  end

  class UpdateQAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App to update.
    member app_id : ::String, "appId", required: true

    # The new title for the Q App.
    member title : ::String, "title"

    # The new description for the Q App.
    member description : ::String, "description"

    # The new definition specifying the cards and flow for the Q App.
    member app_definition : AWS::QApps::AppDefinitionInput, "appDefinition"

    define_shape_methods
  end

  class UpdateQAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated Q App.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated Q App.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The new title of the updated Q App.
    member title : ::String, "title", required: true

    # **Required.**
    # The new version of the updated Q App.
    member app_version : ::Int32, "appVersion", required: true

    # **Required.**
    # The status of the updated Q App.
    member status : (AWS::QApps::AppStatus | ::String), "status", converter: AWS::QApps::Converters::AppStatus, required: true

    # **Required.**
    # The date and time the Q App was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who originally created the Q App.
    member created_by : ::String, "createdBy", required: true

    # **Required.**
    # The date and time the Q App was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The user who last updated the Q App.
    member updated_by : ::String, "updatedBy", required: true

    # The new description of the updated Q App.
    member description : ::String, "description"

    # The initial prompt for the updated Q App.
    member initial_prompt : ::String, "initialPrompt"

    # The capabilities required for the updated Q App.
    member required_capabilities : ::Array((AWS::QApps::AppRequiredCapability | ::String)), "requiredCapabilities", converter: ::JSON::ArrayConverter(AWS::QApps::Converters::AppRequiredCapability)

    define_shape_methods
  end

  class UpdateQAppPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Amazon Q App for which permissions are
    # being updated.
    member app_id : ::String, "appId", required: true

    # The list of permissions to grant for the Amazon Q App.
    member grant_permissions : ::Array(AWS::QApps::PermissionInput), "grantPermissions"

    # The list of permissions to revoke for the Amazon Q App.
    member revoke_permissions : ::Array(AWS::QApps::PermissionInput), "revokePermissions"

    define_shape_methods
  end

  class UpdateQAppPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Q App for which
    # permissions were updated.
    member resource_arn : ::String, "resourceArn"

    # The unique identifier of the Amazon Q App for which permissions were
    # updated.
    member app_id : ::String, "appId"

    # The updated list of permissions for the Amazon Q App.
    member permissions : ::Array(AWS::QApps::PermissionOutput), "permissions"

    define_shape_methods
  end

  class UpdateQAppSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App session to provide input for.
    member session_id : ::String, "sessionId", required: true

    # The input values to provide for the current state of the Q App
    # session.
    member values : ::Array(AWS::QApps::CardValue), "values"

    define_shape_methods
  end

  class UpdateQAppSessionMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the Amazon Q Business application environment
    # instance.
    member instance_id : ::String, "instanceId", ignore_serialize: true, required: true, http: {location: :header, wire: "instance-id"}

    # **Required.**
    # The unique identifier of the Q App session to update configuration
    # for.
    member session_id : ::String, "sessionId", required: true

    # The new name for the Q App session.
    member session_name : ::String, "sessionName"

    # **Required.**
    # The new sharing configuration for the Q App data collection session.
    member sharing_configuration : AWS::QApps::SessionSharingConfiguration, "sharingConfiguration", required: true

    define_shape_methods
  end

  class UpdateQAppSessionMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated Q App session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated Q App session.
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The new sharing configuration of the updated Q App data collection
    # session.
    member sharing_configuration : AWS::QApps::SessionSharingConfiguration, "sharingConfiguration", required: true

    # The new name of the updated Q App session.
    member session_name : ::String, "sessionName"

    define_shape_methods
  end

  class UpdateQAppSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated Q App session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated Q App session.
    member session_arn : ::String, "sessionArn", required: true

    define_shape_methods
  end

  # A user of an Amazon Q App.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of a user.
    member user_id : ::String, "userId"

    define_shape_methods
  end

  # An Amazon Q App associated with a user, either owned by the user or
  # favorited.
  class UserAppItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Q App.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Q App.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The title of the Q App.
    member title : ::String, "title", required: true

    # **Required.**
    # The date and time the user's association with the Q App was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the Q App.
    member description : ::String, "description"

    # A flag indicating whether the user can edit the Q App.
    member can_edit : ::Bool, "canEdit"

    # The status of the user's association with the Q App.
    member status : ::String, "status"

    # Indicates whether the Q App has been verified.
    member is_verified : ::Bool, "isVerified", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::QApps::UserType, UserType,
    {Owner, "owner", ""},
    {User, "user", ""},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input failed to satisfy the constraints specified by the service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
