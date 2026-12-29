require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AmplifyUIBuilder
  # Represents the event action configuration for an element of a
  # `Component` or `ComponentChild`. Use for the workflow feature in Amplify
  # Studio that allows you to bind events and actions to components.
  # `ActionParameters` defines the action that is performed when an event
  # occurs on the component.
  class ActionParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of navigation action. Valid values are `url` and `anchor`.
    # This value is required for a navigation action.
    member type_ : AWS::AmplifyUIBuilder::ComponentProperty, "type"

    # The URL to the location to open. Specify this value for a navigation
    # action.
    member url : AWS::AmplifyUIBuilder::ComponentProperty, "url"

    # The HTML anchor link to the location to open. Specify this value for a
    # navigation action.
    member anchor : AWS::AmplifyUIBuilder::ComponentProperty, "anchor"

    # The element within the same component to modify when the action
    # occurs.
    member target : AWS::AmplifyUIBuilder::ComponentProperty, "target"

    # Specifies whether the user should be signed out globally. Specify this
    # value for an auth sign out action.
    member global : AWS::AmplifyUIBuilder::ComponentProperty, "global"

    # The name of the data model. Use when the action performs an operation
    # on an Amplify DataStore model.
    member model : ::String, "model"

    # The unique ID of the component that the `ActionParameters` apply to.
    member id : AWS::AmplifyUIBuilder::ComponentProperty, "id"

    # A dictionary of key-value pairs mapping Amplify Studio properties to
    # fields in a data model. Use when the action performs an operation on
    # an Amplify DataStore model.
    member fields : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentProperty), "fields"

    # A key-value pair that specifies the state property name and its
    # initial value.
    member state : AWS::AmplifyUIBuilder::MutationActionSetStateParameter, "state"

    define_shape_methods
  end

  # Describes the API configuration for a code generation job.
  module ApiConfiguration
    module Readers
      define_variant_readers(
        {as_graph_ql_config, Variants::GraphQLConfig, AWS::AmplifyUIBuilder::GraphQLRenderConfig},
        {as_data_store_config, Variants::DataStoreConfig, AWS::AmplifyUIBuilder::DataStoreRenderConfig},
        {as_no_api_config, Variants::NoApiConfig, AWS::AmplifyUIBuilder::NoApiRenderConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The configuration for an application using GraphQL APIs.
      class GraphQLConfig
        getter value : AWS::AmplifyUIBuilder::GraphQLRenderConfig

        def initialize(@value : AWS::AmplifyUIBuilder::GraphQLRenderConfig)
        end

        include Readers
        override_variant_reader(as_graph_ql_config, AWS::AmplifyUIBuilder::GraphQLRenderConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyUIBuilder::GraphQLRenderConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for an application using DataStore APIs.
      class DataStoreConfig
        getter value : AWS::AmplifyUIBuilder::DataStoreRenderConfig

        def initialize(@value : AWS::AmplifyUIBuilder::DataStoreRenderConfig)
        end

        include Readers
        override_variant_reader(as_data_store_config, AWS::AmplifyUIBuilder::DataStoreRenderConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyUIBuilder::DataStoreRenderConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for an application with no API being used.
      class NoApiConfig
        getter value : AWS::AmplifyUIBuilder::NoApiRenderConfig

        def initialize(@value : AWS::AmplifyUIBuilder::NoApiRenderConfig)
        end

        include Readers
        override_variant_reader(as_no_api_config, AWS::AmplifyUIBuilder::NoApiRenderConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyUIBuilder::NoApiRenderConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GraphQLConfig | Variants::DataStoreConfig | Variants::NoApiConfig | Unknown

    define_variant_factories(
      {graph_ql_config, GraphQLConfig, AWS::AmplifyUIBuilder::GraphQLRenderConfig},
      {data_store_config, DataStoreConfig, AWS::AmplifyUIBuilder::DataStoreRenderConfig},
      {no_api_config, NoApiConfig, AWS::AmplifyUIBuilder::NoApiRenderConfig},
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
                 when "graphQLConfig"   then Variants::GraphQLConfig.new(pull)
                 when "dataStoreConfig" then Variants::DataStoreConfig.new(pull)
                 when "noApiConfig"     then Variants::NoApiConfig.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ApiConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ApiConfiguration",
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
              in Variants::GraphQLConfig   then "graphQLConfig"
              in Variants::DataStoreConfig then "dataStoreConfig"
              in Variants::NoApiConfig     then "noApiConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyUIBuilder::ApiConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyUIBuilder::ApiConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyUIBuilder::ApiConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyUIBuilder::ApiConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyUIBuilder::ApiConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Dependency package that may be required for the project code to run.
  class CodegenDependency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the dependency package.
    member name : ::String, "name"

    # Indicates the version of the supported dependency package.
    member supported_version : ::String, "supportedVersion"

    # Determines if the dependency package is using Semantic versioning. If
    # set to true, it indicates that the dependency package uses Semantic
    # versioning.
    member is_sem_ver : ::Bool, "isSemVer"

    # Indicates the reason to include the dependency package in your project
    # code.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Describes the feature flags that you can specify for a code generation
  # job.
  class CodegenFeatureFlags
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifes whether a code generation job supports data relationships.
    member is_relationship_supported : ::Bool, "isRelationshipSupported"

    # Specifies whether a code generation job supports non models.
    member is_non_model_supported : ::Bool, "isNonModelSupported"

    define_shape_methods
  end

  # Describes the enums in a generic data schema.
  class CodegenGenericDataEnum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of enum values in the generic data schema.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # Describes a field in a generic data schema.
  class CodegenGenericDataField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data type for the generic data field.
    member data_type : (AWS::AmplifyUIBuilder::CodegenGenericDataFieldDataType | ::String), "dataType", converter: AWS::AmplifyUIBuilder::Converters::CodegenGenericDataFieldDataType, required: true

    # **Required.**
    # The value of the data type for the generic data field.
    member data_type_value : ::String, "dataTypeValue", required: true

    # **Required.**
    # Specifies whether the generic data field is required.
    member required : ::Bool, "required", required: true

    # **Required.**
    # Specifies whether the generic data field is read-only.
    member read_only : ::Bool, "readOnly", required: true

    # **Required.**
    # Specifies whether the generic data field is an array.
    member is_array : ::Bool, "isArray", required: true

    # The relationship of the generic data schema.
    member relationship : AWS::AmplifyUIBuilder::CodegenGenericDataRelationshipType, "relationship"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::CodegenGenericDataFieldDataType, CodegenGenericDataFieldDataType,
    {Id, "ID", ""},
    {String, "String", ""},
    {Int, "Int", ""},
    {Float, "Float", ""},
    {AwsDate, "AWSDate", ""},
    {AwsTime, "AWSTime", ""},
    {AwsDateTime, "AWSDateTime", ""},
    {AwsTimestamp, "AWSTimestamp", ""},
    {AwsEmail, "AWSEmail", ""},
    {AwsUrl, "AWSURL", ""},
    {AwsIpAddress, "AWSIPAddress", ""},
    {Boolean, "Boolean", ""},
    {AwsJson, "AWSJSON", ""},
    {AwsPhone, "AWSPhone", ""},
    {Enum, "Enum", ""},
    {Model, "Model", ""},
    {NonModel, "NonModel", ""},
  )

  # Describes a model in a generic data schema.
  class CodegenGenericDataModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The fields in the generic data model.
    member fields : ::Hash(::String, AWS::AmplifyUIBuilder::CodegenGenericDataField), "fields", required: true

    # **Required.**
    # The primary keys of the generic data model.
    member primary_keys : ::Array(::String), "primaryKeys", required: true

    # Specifies whether the generic data model is a join table.
    member is_join_table : ::Bool, "isJoinTable"

    define_shape_methods
  end

  # Describes a non-model in a generic data schema.
  class CodegenGenericDataNonModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The fields in a generic data schema non model.
    member fields : ::Hash(::String, AWS::AmplifyUIBuilder::CodegenGenericDataField), "fields", required: true

    define_shape_methods
  end

  # Describes the relationship between generic data models.
  class CodegenGenericDataRelationshipType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data relationship type.
    member type_ : (AWS::AmplifyUIBuilder::GenericDataRelationshipType | ::String), "type", converter: AWS::AmplifyUIBuilder::Converters::GenericDataRelationshipType, required: true

    # **Required.**
    # The name of the related model in the data relationship.
    member related_model_name : ::String, "relatedModelName", required: true

    # The related model fields in the data relationship.
    member related_model_fields : ::Array(::String), "relatedModelFields"

    # Specifies whether the relationship can unlink the associated model.
    member can_unlink_associated_model : ::Bool, "canUnlinkAssociatedModel"

    # The name of the related join field in the data relationship.
    member related_join_field_name : ::String, "relatedJoinFieldName"

    # The name of the related join table in the data relationship.
    member related_join_table_name : ::String, "relatedJoinTableName"

    # The value of the `belongsTo` field on the related data model.
    member belongs_to_field_on_related_model : ::String, "belongsToFieldOnRelatedModel"

    # The associated fields of the data relationship.
    member associated_fields : ::Array(::String), "associatedFields"

    # Specifies whether the `@index` directive is supported for a `hasMany`
    # data relationship.
    member is_has_many_index : ::Bool, "isHasManyIndex"

    define_shape_methods
  end

  # Describes the configuration for a code generation job that is associated
  # with an Amplify app.
  class CodegenJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the code generation job.
    member id : ::String, "id", required: true

    # **Required.**
    # The ID of the Amplify app associated with the code generation job.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the backend environment associated with the code
    # generation job.
    member environment_name : ::String, "environmentName", required: true

    member render_config : AWS::AmplifyUIBuilder::CodegenJobRenderConfig::Type, "renderConfig", converter: AWS::AmplifyUIBuilder::CodegenJobRenderConfig

    member generic_data_schema : AWS::AmplifyUIBuilder::CodegenJobGenericDataSchema, "genericDataSchema"

    # Specifies whether to autogenerate forms in the code generation job.
    member auto_generate_forms : ::Bool, "autoGenerateForms"

    member features : AWS::AmplifyUIBuilder::CodegenFeatureFlags, "features"

    # The status of the code generation job.
    member status : (AWS::AmplifyUIBuilder::CodegenJobStatus | ::String), "status", converter: AWS::AmplifyUIBuilder::Converters::CodegenJobStatus

    # The customized status message for the code generation job.
    member status_message : ::String, "statusMessage"

    # The `CodegenJobAsset` to use for the code generation job.
    member asset : AWS::AmplifyUIBuilder::CodegenJobAsset, "asset"

    # One or more key-value pairs to use when tagging the code generation
    # job.
    member tags : ::Hash(::String, ::String), "tags"

    # The time that the code generation job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The time that the code generation job was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # Lists the dependency packages that may be required for the project
    # code to run.
    member dependencies : ::Array(AWS::AmplifyUIBuilder::CodegenDependency), "dependencies"

    define_shape_methods
  end

  # Describes an asset for a code generation job.
  class CodegenJobAsset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL to use to access the asset.
    member download_url : ::String, "downloadUrl"

    define_shape_methods
  end

  # Describes the data schema for a code generation job.
  class CodegenJobGenericDataSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the data source for the schema. Currently, the only valid
    # value is an Amplify `DataStore`.
    member data_source_type : (AWS::AmplifyUIBuilder::CodegenJobGenericDataSourceType | ::String), "dataSourceType", converter: AWS::AmplifyUIBuilder::Converters::CodegenJobGenericDataSourceType, required: true

    # **Required.**
    # The name of a `CodegenGenericDataModel`.
    member models : ::Hash(::String, AWS::AmplifyUIBuilder::CodegenGenericDataModel), "models", required: true

    # **Required.**
    # The name of a `CodegenGenericDataEnum`.
    member enums : ::Hash(::String, AWS::AmplifyUIBuilder::CodegenGenericDataEnum), "enums", required: true

    # **Required.**
    # The name of a `CodegenGenericDataNonModel`.
    member non_models : ::Hash(::String, AWS::AmplifyUIBuilder::CodegenGenericDataNonModel), "nonModels", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::CodegenJobGenericDataSourceType, CodegenJobGenericDataSourceType,
    {DataStore, "DataStore", ""},
  )

  # Describes the configuration information for rendering the UI component
  # associated with the code generation job.
  module CodegenJobRenderConfig
    module Readers
      define_variant_readers(
        {as_react, Variants::React, AWS::AmplifyUIBuilder::ReactStartCodegenJobData},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The name of the `ReactStartCodegenJobData` object.
      class React
        getter value : AWS::AmplifyUIBuilder::ReactStartCodegenJobData

        def initialize(@value : AWS::AmplifyUIBuilder::ReactStartCodegenJobData)
        end

        include Readers
        override_variant_reader(as_react, AWS::AmplifyUIBuilder::ReactStartCodegenJobData)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyUIBuilder::ReactStartCodegenJobData.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::React | Unknown

    define_variant_factories(
      {react, React, AWS::AmplifyUIBuilder::ReactStartCodegenJobData},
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
                 when "react" then Variants::React.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CodegenJobRenderConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CodegenJobRenderConfig",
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
              in Variants::React then "react"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyUIBuilder::CodegenJobRenderConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyUIBuilder::CodegenJobRenderConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyUIBuilder::CodegenJobRenderConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyUIBuilder::CodegenJobRenderConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyUIBuilder::CodegenJobRenderConfig.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::CodegenJobStatus, CodegenJobStatus,
    {InProgress, "in_progress", ""},
    {Failed, "failed", ""},
    {Succeeded, "succeeded", ""},
  )

  # A summary of the basic information about the code generation job.
  class CodegenJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the Amplify app associated with the code generation
    # job.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the backend environment associated with the code
    # generation job.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The unique ID for the code generation job summary.
    member id : ::String, "id", required: true

    # The time that the code generation job summary was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The time that the code generation job summary was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the configuration settings for a user interface (UI) element
  # for an Amplify app. A component is configured as a primary, stand-alone
  # UI element. Use `ComponentChild` to configure an instance of a
  # `Component`. A `ComponentChild` instance inherits the configuration of
  # the main `Component`.
  class Component
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the Amplify app associated with the component.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The unique ID of the component.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the component.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the component. This can be an Amplify custom UI component
    # or another custom component.
    member component_type : ::String, "componentType", required: true

    # **Required.**
    # Describes the component's properties. You can't specify `tags` as a
    # valid property for `properties`.
    member properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentProperty), "properties", required: true

    # **Required.**
    # A list of the component's variants. A variant is a unique style
    # configuration of a main component.
    member variants : ::Array(AWS::AmplifyUIBuilder::ComponentVariant), "variants", required: true

    # **Required.**
    # Describes the component's properties that can be overriden in a
    # customized instance of the component. You can't specify `tags` as a
    # valid property for `overrides`.
    member overrides : ::Hash(::String, ::Hash(::String, ::String)), "overrides", required: true

    # **Required.**
    # The information to connect a component's properties to data at
    # runtime. You can't specify `tags` as a valid property for
    # `bindingProperties`.
    member binding_properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentBindingPropertiesValue), "bindingProperties", required: true

    # **Required.**
    # The time that the component was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The unique ID of the component in its original source system, such as
    # Figma.
    member source_id : ::String, "sourceId"

    # A list of the component's `ComponentChild` instances.
    member children : ::Array(AWS::AmplifyUIBuilder::ComponentChild), "children"

    # The data binding configuration for the component's properties. Use
    # this for a collection component. You can't specify `tags` as a valid
    # property for `collectionProperties`.
    member collection_properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentDataConfiguration), "collectionProperties"

    # The time that the component was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # One or more key-value pairs to use when tagging the component.
    member tags : ::Hash(::String, ::String), "tags"

    # Describes the events that can be raised on the component. Use for the
    # workflow feature in Amplify Studio that allows you to bind events and
    # actions to components.
    member events : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentEvent), "events"

    # The schema version of the component when it was imported.
    member schema_version : ::String, "schemaVersion"

    define_shape_methods
  end

  # Represents the data binding configuration for a component at runtime.
  # You can use `ComponentBindingPropertiesValue` to add exposed properties
  # to a component to allow different values to be entered when a component
  # is reused in different places in an app.
  class ComponentBindingPropertiesValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property type.
    member type_ : ::String, "type"

    # Describes the properties to customize with data at runtime.
    member binding_properties : AWS::AmplifyUIBuilder::ComponentBindingPropertiesValueProperties, "bindingProperties"

    # The default value of the property.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  # Represents the data binding configuration for a specific property using
  # data stored in Amazon Web Services. For Amazon Web Services connected
  # properties, you can bind a property to data stored in an Amazon S3
  # bucket, an Amplify DataStore model or an authenticated user attribute.
  class ComponentBindingPropertiesValueProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An Amplify DataStore model.
    member model : ::String, "model"

    # The field to bind the data to.
    member field : ::String, "field"

    # A list of predicates for binding a component's properties to data.
    member predicates : ::Array(AWS::AmplifyUIBuilder::Predicate), "predicates"

    # An authenticated user attribute.
    member user_attribute : ::String, "userAttribute"

    # An Amazon S3 bucket.
    member bucket : ::String, "bucket"

    # The storage key for an Amazon S3 bucket.
    member key : ::String, "key"

    # The default value to assign to the property.
    member default_value : ::String, "defaultValue"

    # The name of a component slot.
    member slot_name : ::String, "slotName"

    define_shape_methods
  end

  # A nested UI configuration within a parent `Component`.
  class ComponentChild
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the child component.
    member component_type : ::String, "componentType", required: true

    # **Required.**
    # The name of the child component.
    member name : ::String, "name", required: true

    # **Required.**
    # Describes the properties of the child component. You can't specify
    # `tags` as a valid property for `properties`.
    member properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentProperty), "properties", required: true

    # The list of `ComponentChild` instances for this component.
    member children : ::Array(AWS::AmplifyUIBuilder::ComponentChild), "children"

    # Describes the events that can be raised on the child component. Use
    # for the workflow feature in Amplify Studio that allows you to bind
    # events and actions to components.
    member events : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentEvent), "events"

    # The unique ID of the child component in its original source system,
    # such as Figma.
    member source_id : ::String, "sourceId"

    define_shape_methods
  end

  # Represents a conditional expression to set a component property. Use
  # `ComponentConditionProperty` to set a property to different values
  # conditionally, based on the value of another property.
  class ComponentConditionProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the conditional property.
    member property : ::String, "property"

    # The name of a field. Specify this when the property is a data model.
    member field : ::String, "field"

    # The operator to use to perform the evaluation, such as `eq` to
    # represent equals.
    member operator : ::String, "operator"

    # The value of the property to evaluate.
    member operand : ::String, "operand"

    # The value to assign to the property if the condition is met.
    member then_ : AWS::AmplifyUIBuilder::ComponentProperty, "then"

    # The value to assign to the property if the condition is not met.
    member else_ : AWS::AmplifyUIBuilder::ComponentProperty, "else"

    # The type of the property to evaluate.
    member operand_type : ::String, "operandType"

    define_shape_methods
  end

  # Describes the configuration for binding a component's properties to
  # data.
  class ComponentDataConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data model to use to bind data to a component.
    member model : ::String, "model", required: true

    # Describes how to sort the component's properties.
    member sort : ::Array(AWS::AmplifyUIBuilder::SortProperty), "sort"

    # Represents the conditional logic to use when binding data to a
    # component. Use this property to retrieve only a subset of the data in
    # a collection.
    member predicate : AWS::AmplifyUIBuilder::Predicate, "predicate"

    # A list of IDs to use to bind data to a component. Use this property to
    # bind specifically chosen data, rather than data retrieved from a
    # query.
    member identifiers : ::Array(::String), "identifiers"

    define_shape_methods
  end

  # Describes the configuration of an event. You can bind an event and a
  # corresponding action to a `Component` or a `ComponentChild`. A button
  # click is an example of an event.
  class ComponentEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to perform when a specific event is raised.
    member action : ::String, "action"

    # Describes information about the action.
    member parameters : AWS::AmplifyUIBuilder::ActionParameters, "parameters"

    # Binds an event to an action on a component. When you specify a
    # `bindingEvent`, the event is called when the action is performed.
    member binding_event : ::String, "bindingEvent"

    define_shape_methods
  end

  # Describes the configuration for all of a component's properties. Use
  # `ComponentProperty` to specify the values to render or bind by default.
  class ComponentProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to assign to the component property.
    member value : ::String, "value"

    # The information to bind the component property to data at runtime.
    member binding_properties : AWS::AmplifyUIBuilder::ComponentPropertyBindingProperties, "bindingProperties"

    # The information to bind the component property to data at runtime. Use
    # this for collection components.
    member collection_binding_properties : AWS::AmplifyUIBuilder::ComponentPropertyBindingProperties, "collectionBindingProperties"

    # The default value to assign to the component property.
    member default_value : ::String, "defaultValue"

    # The data model to use to assign a value to the component property.
    member model : ::String, "model"

    # The information to bind the component property to form data.
    member bindings : ::Hash(::String, AWS::AmplifyUIBuilder::FormBindingElement), "bindings"

    # An event that occurs in your app. Use this for workflow data binding.
    member event : ::String, "event"

    # An authenticated user attribute to use to assign a value to the
    # component property.
    member user_attribute : ::String, "userAttribute"

    # A list of component properties to concatenate to create the value to
    # assign to this component property.
    member concat : ::Array(AWS::AmplifyUIBuilder::ComponentProperty), "concat"

    # The conditional expression to use to assign a value to the component
    # property.
    member condition : AWS::AmplifyUIBuilder::ComponentConditionProperty, "condition"

    # Specifies whether the user configured the property in Amplify Studio
    # after importing it.
    member configured : ::Bool, "configured"

    # The component type.
    member type_ : ::String, "type"

    # The default value assigned to the property when the component is
    # imported into an app.
    member imported_value : ::String, "importedValue"

    # The name of the component that is affected by an event.
    member component_name : ::String, "componentName"

    # The name of the component's property that is affected by an event.
    member property : ::String, "property"

    define_shape_methods
  end

  # Associates a component property to a binding property. This enables
  # exposed properties on the top level component to propagate data to the
  # component's property values.
  class ComponentPropertyBindingProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The component property to bind to the data field.
    member property : ::String, "property", required: true

    # The data field to bind the property to.
    member field : ::String, "field"

    define_shape_methods
  end

  # Contains a summary of a component. This is a read-only data type that is
  # returned by `ListComponents`.
  class ComponentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the Amplify app associated with the component.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The unique ID of the component.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the component.
    member name : ::String, "name", required: true

    # **Required.**
    # The component type.
    member component_type : ::String, "componentType", required: true

    define_shape_methods
  end

  # Describes the style configuration of a unique variation of a main
  # component.
  class ComponentVariant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The combination of variants that comprise this variant. You can't
    # specify `tags` as a valid property for `variantValues`.
    member variant_values : ::Hash(::String, ::String), "variantValues"

    # The properties of the component variant that can be overriden when
    # customizing an instance of the component. You can't specify `tags` as
    # a valid property for `overrides`.
    member overrides : ::Hash(::String, ::Hash(::String, ::String)), "overrides"

    define_shape_methods
  end

  # Represents all of the information that is required to create a
  # component.
  class CreateComponentData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the component
    member name : ::String, "name", required: true

    # **Required.**
    # The component type. This can be an Amplify custom UI component or
    # another custom component.
    member component_type : ::String, "componentType", required: true

    # **Required.**
    # Describes the component's properties.
    member properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentProperty), "properties", required: true

    # **Required.**
    # A list of the unique variants of this component.
    member variants : ::Array(AWS::AmplifyUIBuilder::ComponentVariant), "variants", required: true

    # **Required.**
    # Describes the component properties that can be overriden to customize
    # an instance of the component.
    member overrides : ::Hash(::String, ::Hash(::String, ::String)), "overrides", required: true

    # **Required.**
    # The data binding information for the component's properties.
    member binding_properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentBindingPropertiesValue), "bindingProperties", required: true

    # The unique ID of the component in its original source system, such as
    # Figma.
    member source_id : ::String, "sourceId"

    # A list of child components that are instances of the main component.
    member children : ::Array(AWS::AmplifyUIBuilder::ComponentChild), "children"

    # The data binding configuration for customizing a component's
    # properties. Use this for a collection component.
    member collection_properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentDataConfiguration), "collectionProperties"

    # One or more key-value pairs to use when tagging the component data.
    member tags : ::Hash(::String, ::String), "tags"

    # The event configuration for the component. Use for the workflow
    # feature in Amplify Studio that allows you to bind events and actions
    # to components.
    member events : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentEvent), "events"

    # The schema version of the component when it was imported.
    member schema_version : ::String, "schemaVersion"

    define_shape_methods
  end

  class CreateComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app to associate with the component.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # Represents the configuration of the component to create.
    member component_to_create : AWS::AmplifyUIBuilder::CreateComponentData, "componentToCreate", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "componentToCreate"}

    # The unique client token.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the configuration of the new component.
    member entity : AWS::AmplifyUIBuilder::Component, "entity", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Represents all of the information that is required to create a form.
  class CreateFormData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the form.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of data source to use to create the form.
    member data_type : AWS::AmplifyUIBuilder::FormDataTypeConfig, "dataType", required: true

    # **Required.**
    # Specifies whether to perform a create or update action on the form.
    member form_action_type : (AWS::AmplifyUIBuilder::FormActionType | ::String), "formActionType", converter: AWS::AmplifyUIBuilder::Converters::FormActionType, required: true

    # **Required.**
    # The configuration information for the form's fields.
    member fields : ::Hash(::String, AWS::AmplifyUIBuilder::FieldConfig), "fields", required: true

    # **Required.**
    # The configuration for the form's style.
    member style : AWS::AmplifyUIBuilder::FormStyle, "style", required: true

    # **Required.**
    # The configuration information for the visual helper elements for the
    # form. These elements are not associated with any data.
    member sectional_elements : ::Hash(::String, AWS::AmplifyUIBuilder::SectionalElement), "sectionalElements", required: true

    # **Required.**
    # The schema version of the form.
    member schema_version : ::String, "schemaVersion", required: true

    # The `FormCTA` object that stores the call to action configuration for
    # the form.
    member cta : AWS::AmplifyUIBuilder::FormCTA, "cta"

    # One or more key-value pairs to use when tagging the form data.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies an icon or decoration to display on the form.
    member label_decorator : (AWS::AmplifyUIBuilder::LabelDecorator | ::String), "labelDecorator", converter: AWS::AmplifyUIBuilder::Converters::LabelDecorator

    define_shape_methods
  end

  class CreateFormRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app to associate with the form.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # Represents the configuration of the form to create.
    member form_to_create : AWS::AmplifyUIBuilder::CreateFormData, "formToCreate", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "formToCreate"}

    # The unique client token.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFormResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the configuration of the new form.
    member entity : AWS::AmplifyUIBuilder::Form, "entity", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Represents all of the information that is required to create a theme.
  class CreateThemeData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the theme.
    member name : ::String, "name", required: true

    # **Required.**
    # A list of key-value pairs that deﬁnes the properties of the theme.
    member values : ::Array(AWS::AmplifyUIBuilder::ThemeValues), "values", required: true

    # Describes the properties that can be overriden to customize an
    # instance of the theme.
    member overrides : ::Array(AWS::AmplifyUIBuilder::ThemeValues), "overrides"

    # One or more key-value pairs to use when tagging the theme data.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateThemeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app associated with the theme.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # Represents the configuration of the theme to create.
    member theme_to_create : AWS::AmplifyUIBuilder::CreateThemeData, "themeToCreate", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "themeToCreate"}

    # The unique client token.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateThemeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the configuration of the new theme.
    member entity : AWS::AmplifyUIBuilder::Theme, "entity", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Describes the DataStore configuration for an API for a code generation
  # job.
  class DataStoreRenderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DeleteComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app associated with the component to
    # delete.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID of the component to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteFormRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app associated with the form to delete.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID of the form to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteThemeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app associated with the theme to delete.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID of the theme to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class ExchangeCodeForTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The third-party provider for the token. The only valid value is
    # `figma`.
    member provider : (AWS::AmplifyUIBuilder::TokenProviders | ::String), "provider", converter: AWS::AmplifyUIBuilder::Converters::TokenProviders, ignore_serialize: true, required: true, http: {location: :label, wire: "provider"}

    # **Required.**
    # Describes the configuration of the request.
    member request : AWS::AmplifyUIBuilder::ExchangeCodeForTokenRequestBody, "request", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "request"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provider="
      @provider.inspect(io)
      io << ", request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the configuration of a request to exchange an access code for
  # a token.
  class ExchangeCodeForTokenRequestBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The access code to send in the request.
    member code : ::String, "code", required: true

    # **Required.**
    # The location of the application that will receive the access code.
    member redirect_uri : ::String, "redirectUri", required: true

    # The ID of the client to request the token from.
    member client_id : ::String, "clientId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " code="
      io << "[REDACTED]"
      io << ", redirect_uri="
      @redirect_uri.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ExchangeCodeForTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access token.
    member access_token : ::String, "accessToken", required: true

    # **Required.**
    # The date and time when the new access token expires.
    member expires_in : ::Int32, "expiresIn", required: true

    # **Required.**
    # The token to use to refresh a previously issued access token that
    # might have expired.
    member refresh_token : ::String, "refreshToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ", refresh_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ExportComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app to export components to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ExportComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents the configuration of the exported components.
    member entities : ::Array(AWS::AmplifyUIBuilder::Component), "entities", required: true

    # The pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ExportFormsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app to export forms to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ExportFormsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents the configuration of the exported forms.
    member entities : ::Array(AWS::AmplifyUIBuilder::Form), "entities", required: true

    # The pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ExportThemesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app to export the themes to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ExportThemesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents the configuration of the exported themes.
    member entities : ::Array(AWS::AmplifyUIBuilder::Theme), "entities", required: true

    # The pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Describes the configuration information for a field in a table.
  class FieldConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The label for the field.
    member label : ::String, "label"

    # Specifies the field position.
    member position : AWS::AmplifyUIBuilder::FieldPosition::Type, "position", converter: AWS::AmplifyUIBuilder::FieldPosition

    # Specifies whether to hide a field.
    member excluded : ::Bool, "excluded"

    # Describes the configuration for the default input value to display for
    # a field.
    member input_type : AWS::AmplifyUIBuilder::FieldInputConfig, "inputType"

    # The validations to perform on the value in the field.
    member validations : ::Array(AWS::AmplifyUIBuilder::FieldValidationConfiguration), "validations"

    define_shape_methods
  end

  # Describes the configuration for the default input values to display for
  # a field.
  class FieldInputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The input type for the field.
    member type_ : ::String, "type", required: true

    # Specifies a field that requires input.
    member required : ::Bool, "required"

    # Specifies a read only field.
    member read_only : ::Bool, "readOnly"

    # The text to display as a placeholder for the field.
    member placeholder : ::String, "placeholder"

    # The default value for the field.
    member default_value : ::String, "defaultValue"

    # The text to display to describe the field.
    member descriptive_text : ::String, "descriptiveText"

    # Specifies whether a field has a default value.
    member default_checked : ::Bool, "defaultChecked"

    # The default country code for a phone number.
    member default_country_code : ::String, "defaultCountryCode"

    # The information to use to customize the input fields with data at
    # runtime.
    member value_mappings : AWS::AmplifyUIBuilder::ValueMappings, "valueMappings"

    # The name of the field.
    member name : ::String, "name"

    # The minimum value to display for the field.
    member min_value : ::Float32, "minValue", converter: AWS::JSON::Float32Converter

    # The maximum value to display for the field.
    member max_value : ::Float32, "maxValue", converter: AWS::JSON::Float32Converter

    # The stepping increment for a numeric value in a field.
    member step : ::Float32, "step", converter: AWS::JSON::Float32Converter

    # The value for the field.
    member value : ::String, "value"

    # Specifies whether to render the field as an array. This property is
    # ignored if the `dataSourceType` for the form is a Data Store.
    member is_array : ::Bool, "isArray"

    # The configuration for the file uploader field.
    member file_uploader_config : AWS::AmplifyUIBuilder::FileUploaderFieldConfig, "fileUploaderConfig"

    define_shape_methods
  end

  # Describes the field position.
  module FieldPosition
    module Readers
      define_variant_readers(
        {as_fixed, Variants::Fixed, (AWS::AmplifyUIBuilder::FixedPosition | ::String)},
        {as_right_of, Variants::RightOf, ::String},
        {as_below, Variants::Below, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The field position is fixed and doesn't change in relation to other
      # fields.
      class Fixed
        getter value : (AWS::AmplifyUIBuilder::FixedPosition | ::String)

        def initialize(@value : (AWS::AmplifyUIBuilder::FixedPosition | ::String))
        end

        include Readers
        override_variant_reader(as_fixed, (AWS::AmplifyUIBuilder::FixedPosition | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyUIBuilder::Converters::FixedPosition.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::AmplifyUIBuilder::Converters::FixedPosition.to_json(value, json)
        end
      end

      # The field position is to the right of the field specified by the
      # string.
      class RightOf
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_right_of, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The field position is below the field specified by the string.
      class Below
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_below, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Fixed | Variants::RightOf | Variants::Below | Unknown

    define_variant_factories(
      {fixed, Fixed, (AWS::AmplifyUIBuilder::FixedPosition | ::String)},
      {right_of, RightOf, ::String},
      {below, Below, ::String},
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
                 when "fixed"   then Variants::Fixed.new(pull)
                 when "rightOf" then Variants::RightOf.new(pull)
                 when "below"   then Variants::Below.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FieldPosition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FieldPosition",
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
              in Variants::Fixed   then "fixed"
              in Variants::RightOf then "rightOf"
              in Variants::Below   then "below"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyUIBuilder::FieldPosition::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyUIBuilder::FieldPosition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyUIBuilder::FieldPosition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyUIBuilder::FieldPosition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyUIBuilder::FieldPosition.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes the validation configuration for a field.
  class FieldValidationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The validation to perform on an object type.
    member type_ : ::String, "type", required: true

    # The validation to perform on a string value.
    member str_values : ::Array(::String), "strValues"

    # The validation to perform on a number value.
    member num_values : ::Array(::Int32), "numValues"

    # The validation message to display.
    member validation_message : ::String, "validationMessage"

    define_shape_methods
  end

  # Describes the configuration for the file uploader field.
  class FileUploaderFieldConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The access level to assign to the uploaded files in the Amazon S3
    # bucket where they are stored. The valid values for this property are
    # `private`, `protected`, or `public`. For detailed information about
    # the permissions associated with each access level, see [File access
    # levels](https://docs.amplify.aws/lib/storage/configureaccess/q/platform/js/)
    # in the *Amplify documentation*.
    member access_level : (AWS::AmplifyUIBuilder::StorageAccessLevel | ::String), "accessLevel", converter: AWS::AmplifyUIBuilder::Converters::StorageAccessLevel, required: true

    # **Required.**
    # The file types that are allowed to be uploaded by the file uploader.
    # Provide this information in an array of strings specifying the valid
    # file extensions.
    member accepted_file_types : ::Array(::String), "acceptedFileTypes", required: true

    # Specifies whether to display or hide the image preview after selecting
    # a file for upload. The default value is `true` to display the image
    # preview.
    member show_thumbnails : ::Bool, "showThumbnails"

    # Allows the file upload operation to be paused and resumed. The default
    # value is `false`.
    #
    # When `isResumable` is set to `true`, the file uploader uses a
    # multipart upload to break the files into chunks before upload. The
    # progress of the upload isn't continuous, because the file uploader
    # uploads a chunk at a time.
    member is_resumable : ::Bool, "isResumable"

    # Specifies the maximum number of files that can be selected to upload.
    # The default value is an unlimited number of files.
    member max_file_count : ::Int32, "maxFileCount"

    # The maximum file size in bytes that the file uploader will accept. The
    # default value is an unlimited file size.
    member max_size : ::Int32, "maxSize"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::FixedPosition, FixedPosition,
    {First, "first", ""},
  )

  # Contains the configuration settings for a `Form` user interface (UI)
  # element for an Amplify app. A form is a component you can add to your
  # project by specifying a data source as the default configuration for the
  # form.
  class Form
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the Amplify app associated with the form.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The unique ID of the form.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the form.
    member name : ::String, "name", required: true

    # **Required.**
    # The operation to perform on the specified form.
    member form_action_type : (AWS::AmplifyUIBuilder::FormActionType | ::String), "formActionType", converter: AWS::AmplifyUIBuilder::Converters::FormActionType, required: true

    # **Required.**
    # Stores the configuration for the form's style.
    member style : AWS::AmplifyUIBuilder::FormStyle, "style", required: true

    # **Required.**
    # The type of data source to use to create the form.
    member data_type : AWS::AmplifyUIBuilder::FormDataTypeConfig, "dataType", required: true

    # **Required.**
    # Stores the information about the form's fields.
    member fields : ::Hash(::String, AWS::AmplifyUIBuilder::FieldConfig), "fields", required: true

    # **Required.**
    # Stores the visual helper elements for the form that are not associated
    # with any data.
    member sectional_elements : ::Hash(::String, AWS::AmplifyUIBuilder::SectionalElement), "sectionalElements", required: true

    # **Required.**
    # The schema version of the form when it was imported.
    member schema_version : ::String, "schemaVersion", required: true

    # One or more key-value pairs to use when tagging the form.
    member tags : ::Hash(::String, ::String), "tags"

    # Stores the call to action configuration for the form.
    member cta : AWS::AmplifyUIBuilder::FormCTA, "cta"

    # Specifies an icon or decoration to display on the form.
    member label_decorator : (AWS::AmplifyUIBuilder::LabelDecorator | ::String), "labelDecorator", converter: AWS::AmplifyUIBuilder::Converters::LabelDecorator

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::FormActionType, FormActionType,
    {Create, "create", ""},
    {Update, "update", ""},
  )

  # Describes how to bind a component property to form data.
  class FormBindingElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the component to retrieve a value from.
    member element : ::String, "element", required: true

    # **Required.**
    # The property to retrieve a value from.
    member property : ::String, "property", required: true

    define_shape_methods
  end

  # Describes the configuration for a button UI element that is a part of a
  # form.
  class FormButton
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether the button is visible on the form.
    member excluded : ::Bool, "excluded"

    # Describes the button's properties.
    member children : ::String, "children"

    # The position of the button.
    member position : AWS::AmplifyUIBuilder::FieldPosition::Type, "position", converter: AWS::AmplifyUIBuilder::FieldPosition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::FormButtonsPosition, FormButtonsPosition,
    {Top, "top", ""},
    {Bottom, "bottom", ""},
    {TopAndBottom, "top_and_bottom", ""},
  )

  # Describes the call to action button configuration for the form.
  class FormCTA
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The position of the button.
    member position : (AWS::AmplifyUIBuilder::FormButtonsPosition | ::String), "position", converter: AWS::AmplifyUIBuilder::Converters::FormButtonsPosition

    # Displays a clear button.
    member clear : AWS::AmplifyUIBuilder::FormButton, "clear"

    # Displays a cancel button.
    member cancel : AWS::AmplifyUIBuilder::FormButton, "cancel"

    # Displays a submit button.
    member submit : AWS::AmplifyUIBuilder::FormButton, "submit"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::FormDataSourceType, FormDataSourceType,
    {Datastore, "DataStore", "Will use a provided Amplify DataStore enabled API"},
    {Custom, "Custom", "Will use passed in hooks to use when creating a form from scratch"},
  )

  # Describes the data type configuration for the data source associated
  # with a form.
  class FormDataTypeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data source type, either an Amplify DataStore model or a custom
    # data type.
    member data_source_type : (AWS::AmplifyUIBuilder::FormDataSourceType | ::String), "dataSourceType", converter: AWS::AmplifyUIBuilder::Converters::FormDataSourceType, required: true

    # **Required.**
    # The unique name of the data type you are using as the data source for
    # the form.
    member data_type_name : ::String, "dataTypeName", required: true

    define_shape_methods
  end

  # Represents the data binding configuration for a form's input fields at
  # runtime.You can use `FormInputBindingPropertiesValue` to add exposed
  # properties to a form to allow different values to be entered when a form
  # is reused in different places in an app.
  class FormInputBindingPropertiesValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The property type.
    member type_ : ::String, "type"

    # Describes the properties to customize with data at runtime.
    member binding_properties : AWS::AmplifyUIBuilder::FormInputBindingPropertiesValueProperties, "bindingProperties"

    define_shape_methods
  end

  # Represents the data binding configuration for a specific property using
  # data stored in Amazon Web Services. For Amazon Web Services connected
  # properties, you can bind a property to data stored in an Amplify
  # DataStore model.
  class FormInputBindingPropertiesValueProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An Amplify DataStore model.
    member model : ::String, "model"

    define_shape_methods
  end

  # Describes the configuration for an input field on a form. Use
  # `FormInputValueProperty` to specify the values to render or bind by
  # default.
  class FormInputValueProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to assign to the input field.
    member value : ::String, "value"

    # The information to bind fields to data at runtime.
    member binding_properties : AWS::AmplifyUIBuilder::FormInputValuePropertyBindingProperties, "bindingProperties"

    # A list of form properties to concatenate to create the value to assign
    # to this field property.
    member concat : ::Array(AWS::AmplifyUIBuilder::FormInputValueProperty), "concat"

    define_shape_methods
  end

  # Associates a form property to a binding property. This enables exposed
  # properties on the top level form to propagate data to the form's
  # property values.
  class FormInputValuePropertyBindingProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The form property to bind to the data field.
    member property : ::String, "property", required: true

    # The data field to bind the property to.
    member field : ::String, "field"

    define_shape_methods
  end

  # Describes the configuration for the form's style.
  class FormStyle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The spacing for the horizontal gap.
    member horizontal_gap : AWS::AmplifyUIBuilder::FormStyleConfig::Type, "horizontalGap", converter: AWS::AmplifyUIBuilder::FormStyleConfig

    # The spacing for the vertical gap.
    member vertical_gap : AWS::AmplifyUIBuilder::FormStyleConfig::Type, "verticalGap", converter: AWS::AmplifyUIBuilder::FormStyleConfig

    # The size of the outer padding for the form.
    member outer_padding : AWS::AmplifyUIBuilder::FormStyleConfig::Type, "outerPadding", converter: AWS::AmplifyUIBuilder::FormStyleConfig

    define_shape_methods
  end

  # Describes the configuration settings for the form's style properties.
  module FormStyleConfig
    module Readers
      define_variant_readers(
        {as_token_reference, Variants::TokenReference, ::String},
        {as_value, Variants::Value_, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A reference to a design token to use to bind the form's style
      # properties to an existing theme.
      class TokenReference
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_token_reference, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value of the style setting.
      class Value_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TokenReference | Variants::Value_ | Unknown

    define_variant_factories(
      {token_reference, TokenReference, ::String},
      {value, Value_, ::String},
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
                 when "tokenReference" then Variants::TokenReference.new(pull)
                 when "value"          then Variants::Value_.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FormStyleConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FormStyleConfig",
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
              in Variants::TokenReference then "tokenReference"
              in Variants::Value_         then "value"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyUIBuilder::FormStyleConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyUIBuilder::FormStyleConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyUIBuilder::FormStyleConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyUIBuilder::FormStyleConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyUIBuilder::FormStyleConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes the basic information about a form.
  class FormSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the app associated with the form summary.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The form's data source type.
    member data_type : AWS::AmplifyUIBuilder::FormDataTypeConfig, "dataType", required: true

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The type of operation to perform on the form.
    member form_action_type : (AWS::AmplifyUIBuilder::FormActionType | ::String), "formActionType", converter: AWS::AmplifyUIBuilder::Converters::FormActionType, required: true

    # **Required.**
    # The ID of the form.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the form.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::GenericDataRelationshipType, GenericDataRelationshipType,
    {HasMany, "HAS_MANY", ""},
    {HasOne, "HAS_ONE", ""},
    {BelongsTo, "BELONGS_TO", ""},
  )

  class GetCodegenJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app associated with the code generation
    # job.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app
    # associated with the code generation job.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID of the code generation job.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetCodegenJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration settings for the code generation job.
    member job : AWS::AmplifyUIBuilder::CodegenJob, "job", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID of the component.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents the configuration settings for the component.
    member component : AWS::AmplifyUIBuilder::Component, "component", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetFormRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID of the form.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetFormResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents the configuration settings for the form.
    member form : AWS::AmplifyUIBuilder::Form, "form", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    define_shape_methods
  end

  class GetMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents the configuration settings for the features metadata.
    member features : ::Hash(::String, ::String), "features", required: true

    define_shape_methods
  end

  class GetThemeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID for the theme.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetThemeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents the configuration settings for the theme.
    member theme : AWS::AmplifyUIBuilder::Theme, "theme", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Describes the GraphQL configuration for an API for a code generation
  # job.
  class GraphQLRenderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path to the GraphQL types file, relative to the component output
    # directory.
    member types_file_path : ::String, "typesFilePath", required: true

    # **Required.**
    # The path to the GraphQL queries file, relative to the component output
    # directory.
    member queries_file_path : ::String, "queriesFilePath", required: true

    # **Required.**
    # The path to the GraphQL mutations file, relative to the component
    # output directory.
    member mutations_file_path : ::String, "mutationsFilePath", required: true

    # **Required.**
    # The path to the GraphQL subscriptions file, relative to the component
    # output directory.
    member subscriptions_file_path : ::String, "subscriptionsFilePath", required: true

    # **Required.**
    # The path to the GraphQL fragments file, relative to the component
    # output directory.
    member fragments_file_path : ::String, "fragmentsFilePath", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error has occurred. Please retry your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An invalid or out-of-range value was supplied for the input parameter.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::JSModule, JSModule,
    {Es2020, "es2020", ""},
    {Esnext, "esnext", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::JSScript, JSScript,
    {Jsx, "jsx", ""},
    {Tsx, "tsx", ""},
    {Js, "js", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::JSTarget, JSTarget,
    {Es2015, "es2015", ""},
    {Es2020, "es2020", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::LabelDecorator, LabelDecorator,
    {Required, "required", ""},
    {Optional, "optional", ""},
    {None, "none", ""},
  )

  class ListCodegenJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of jobs to retrieve.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCodegenJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of code generation jobs for the Amplify app.
    member entities : ::Array(AWS::AmplifyUIBuilder::CodegenJobSummary), "entities", required: true

    # The pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of components to retrieve.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of components for the Amplify app.
    member entities : ::Array(AWS::AmplifyUIBuilder::ComponentSummary), "entities", required: true

    # The pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFormsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of forms to retrieve.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListFormsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of forms for the Amplify app.
    member entities : ::Array(AWS::AmplifyUIBuilder::FormSummary), "entities", required: true

    # The pagination token that's included if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to list tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tag key value pairs for a specified Amazon Resource Name
    # (ARN).
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class ListThemesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # The token to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of theme results to return in the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListThemesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of themes for the Amplify app.
    member entities : ::Array(AWS::AmplifyUIBuilder::ThemeSummary), "entities", required: true

    # The pagination token that's returned if more results are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Represents the state configuration when an action modifies a property of
  # another element within the same component.
  class MutationActionSetStateParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the component that is being modified.
    member component_name : ::String, "componentName", required: true

    # **Required.**
    # The name of the component property to apply the state configuration
    # to.
    member property : ::String, "property", required: true

    # **Required.**
    # The state configuration to assign to the property.
    member set : AWS::AmplifyUIBuilder::ComponentProperty, "set", required: true

    define_shape_methods
  end

  # Describes the configuration for an application with no API being used.
  class NoApiRenderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Stores information for generating Amplify DataStore queries. Use a
  # `Predicate` to retrieve a subset of the data in a collection.
  class Predicate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of predicates to combine logically.
    member or : ::Array(AWS::AmplifyUIBuilder::Predicate), "or"

    # A list of predicates to combine logically.
    member and : ::Array(AWS::AmplifyUIBuilder::Predicate), "and"

    # The field to query.
    member field : ::String, "field"

    # The operator to use to perform the evaluation.
    member operator : ::String, "operator"

    # The value to use when performing the evaluation.
    member operand : ::String, "operand"

    # The type of value to use when performing the evaluation.
    member operand_type : ::String, "operandType"

    define_shape_methods
  end

  # Stores the metadata information about a feature on a form.
  class PutMetadataFlagBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The new information to store.
    member new_value : ::String, "newValue", required: true

    define_shape_methods
  end

  class PutMetadataFlagRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The name of the feature associated with the metadata.
    member feature_name : ::String, "featureName", ignore_serialize: true, required: true, http: {location: :label, wire: "featureName"}

    # **Required.**
    # The metadata information to store.
    member body : AWS::AmplifyUIBuilder::PutMetadataFlagBody, "body", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "body"}

    define_shape_methods
  end

  # Describes the code generation job configuration for a React project.
  class ReactStartCodegenJobData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The JavaScript module type.
    member module_ : (AWS::AmplifyUIBuilder::JSModule | ::String), "module", converter: AWS::AmplifyUIBuilder::Converters::JSModule

    # The ECMAScript specification to use.
    member target : (AWS::AmplifyUIBuilder::JSTarget | ::String), "target", converter: AWS::AmplifyUIBuilder::Converters::JSTarget

    # The file type to use for a JavaScript project.
    member script : (AWS::AmplifyUIBuilder::JSScript | ::String), "script", converter: AWS::AmplifyUIBuilder::Converters::JSScript

    # Specifies whether the code generation job should render type
    # declaration files.
    member render_type_declarations : ::Bool, "renderTypeDeclarations", default: false

    # Specifies whether the code generation job should render inline source
    # maps.
    member inline_source_map : ::Bool, "inlineSourceMap", default: false

    # The API configuration for the code generation job.
    member api_configuration : AWS::AmplifyUIBuilder::ApiConfiguration::Type, "apiConfiguration", converter: AWS::AmplifyUIBuilder::ApiConfiguration

    # Lists the dependency packages that may be required for the project
    # code to run.
    member dependencies : ::Hash(::String, ::String), "dependencies"

    define_shape_methods
  end

  class RefreshTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The third-party provider for the token. The only valid value is
    # `figma`.
    member provider : (AWS::AmplifyUIBuilder::TokenProviders | ::String), "provider", converter: AWS::AmplifyUIBuilder::Converters::TokenProviders, ignore_serialize: true, required: true, http: {location: :label, wire: "provider"}

    # **Required.**
    # Information about the refresh token request.
    member refresh_token_body : AWS::AmplifyUIBuilder::RefreshTokenRequestBody, "refreshTokenBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "refreshTokenBody"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provider="
      @provider.inspect(io)
      io << ", refresh_token_body="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a refresh token.
  class RefreshTokenRequestBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The token to use to refresh a previously issued access token that
    # might have expired.
    member token : ::String, "token", required: true

    # The ID of the client to request the token from.
    member client_id : ::String, "clientId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token="
      io << "[REDACTED]"
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RefreshTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access token.
    member access_token : ::String, "accessToken", required: true

    # **Required.**
    # The date and time when the new access token expires.
    member expires_in : ::Int32, "expiresIn", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ">"
    end
  end

  struct ResourceConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource specified in the request conflicts with an existing
  # resource.
  class ResourceConflictException < ServiceError
    json_error ResourceConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource does not exist, or access was denied.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Stores the configuration information for a visual helper element for a
  # form. A sectional element can be a header, a text block, or a divider.
  # These elements are static and not associated with any data.
  class SectionalElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of sectional element. Valid values are `Heading`, `Text`, and
    # `Divider`.
    member type_ : ::String, "type", required: true

    # Specifies the position of the text in a field for a `Text` sectional
    # element.
    member position : AWS::AmplifyUIBuilder::FieldPosition::Type, "position", converter: AWS::AmplifyUIBuilder::FieldPosition

    # The text for a `Text` sectional element.
    member text : ::String, "text"

    # Specifies the size of the font for a `Heading` sectional element.
    # Valid values are `1 | 2 | 3 | 4 | 5 | 6`.
    member level : ::Int32, "level"

    # Specifies the orientation for a `Divider` sectional element. Valid
    # values are `horizontal` or `vertical`.
    member orientation : ::String, "orientation"

    # Excludes a sectional element that was generated by default for a
    # specified data model.
    member excluded : ::Bool, "excluded"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You exceeded your service quota. Service quotas, also referred to as
  # limits, are the maximum number of service resources or operations for
  # your Amazon Web Services account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::SortDirection, SortDirection,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # Describes how to sort the data that you bind to a component.
  class SortProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The field to perform the sort on.
    member field : ::String, "field", required: true

    # **Required.**
    # The direction of the sort, either ascending or descending.
    member direction : (AWS::AmplifyUIBuilder::SortDirection | ::String), "direction", converter: AWS::AmplifyUIBuilder::Converters::SortDirection, required: true

    define_shape_methods
  end

  # The code generation job resource configuration.
  class StartCodegenJobData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The code generation configuration for the codegen job.
    member render_config : AWS::AmplifyUIBuilder::CodegenJobRenderConfig::Type, "renderConfig", converter: AWS::AmplifyUIBuilder::CodegenJobRenderConfig, required: true

    # The data schema to use for a code generation job.
    member generic_data_schema : AWS::AmplifyUIBuilder::CodegenJobGenericDataSchema, "genericDataSchema"

    # Specifies whether to autogenerate forms in the code generation job.
    member auto_generate_forms : ::Bool, "autoGenerateForms"

    # The feature flags for a code generation job.
    member features : AWS::AmplifyUIBuilder::CodegenFeatureFlags, "features"

    # One or more key-value pairs to use when tagging the code generation
    # job data.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartCodegenJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # The idempotency token used to ensure that the code generation job
    # request completes only once.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    # **Required.**
    # The code generation job resource configuration.
    member codegen_job_to_create : AWS::AmplifyUIBuilder::StartCodegenJobData, "codegenJobToCreate", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartCodegenJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The code generation job for a UI component that is associated with an
    # Amplify app.
    member entity : AWS::AmplifyUIBuilder::CodegenJob, "entity", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::StorageAccessLevel, StorageAccessLevel,
    {Public, "public", ""},
    {Protected, "protected", ""},
    {Private, "private", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to tag a resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of tag key value pairs for a specified Amazon Resource Name
    # (ARN).
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A theme is a collection of style settings that apply globally to the
  # components associated with an Amplify application.
  class Theme
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the Amplify app associated with the theme.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the backend environment that is a part of the Amplify app.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The ID for the theme.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the theme.
    member name : ::String, "name", required: true

    # **Required.**
    # The time that the theme was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A list of key-value pairs that defines the properties of the theme.
    member values : ::Array(AWS::AmplifyUIBuilder::ThemeValues), "values", required: true

    # The time that the theme was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # Describes the properties that can be overriden to customize a theme.
    member overrides : ::Array(AWS::AmplifyUIBuilder::ThemeValues), "overrides"

    # One or more key-value pairs to use when tagging the theme.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Describes the basic information about a theme.
  class ThemeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the app associated with the theme summary.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The ID of the theme.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the theme.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Describes the configuration of a theme's properties.
  class ThemeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value of a theme property.
    member value : ::String, "value"

    # A list of key-value pairs that define the theme's properties.
    member children : ::Array(AWS::AmplifyUIBuilder::ThemeValues), "children"

    define_shape_methods
  end

  # A key-value pair that defines a property of a theme.
  class ThemeValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the property.
    member key : ::String, "key"

    # The value of the property.
    member value : AWS::AmplifyUIBuilder::ThemeValue, "value"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyUIBuilder::TokenProviders, TokenProviders,
    {Figma, "figma", "The figma token provider."},
  )

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have permission to perform this operation.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to untag a resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys to use to untag a resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Updates and saves all of the information about a component, based on
  # component ID.
  class UpdateComponentData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique ID of the component to update.
    member id : ::String, "id"

    # The name of the component to update.
    member name : ::String, "name"

    # The unique ID of the component in its original source system, such as
    # Figma.
    member source_id : ::String, "sourceId"

    # The type of the component. This can be an Amplify custom UI component
    # or another custom component.
    member component_type : ::String, "componentType"

    # Describes the component's properties.
    member properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentProperty), "properties"

    # The components that are instances of the main component.
    member children : ::Array(AWS::AmplifyUIBuilder::ComponentChild), "children"

    # A list of the unique variants of the main component being updated.
    member variants : ::Array(AWS::AmplifyUIBuilder::ComponentVariant), "variants"

    # Describes the properties that can be overriden to customize the
    # component.
    member overrides : ::Hash(::String, ::Hash(::String, ::String)), "overrides"

    # The data binding information for the component's properties.
    member binding_properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentBindingPropertiesValue), "bindingProperties"

    # The configuration for binding a component's properties to a data
    # model. Use this for a collection component.
    member collection_properties : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentDataConfiguration), "collectionProperties"

    # The event configuration for the component. Use for the workflow
    # feature in Amplify Studio that allows you to bind events and actions
    # to components.
    member events : ::Hash(::String, AWS::AmplifyUIBuilder::ComponentEvent), "events"

    # The schema version of the component when it was imported.
    member schema_version : ::String, "schemaVersion"

    define_shape_methods
  end

  class UpdateComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID for the component.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The configuration of the updated component.
    member updated_component : AWS::AmplifyUIBuilder::UpdateComponentData, "updatedComponent", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "updatedComponent"}

    # The unique client token.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the configuration of the updated component.
    member entity : AWS::AmplifyUIBuilder::Component, "entity", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Updates and saves all of the information about a form, based on form ID.
  class UpdateFormData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the form.
    member name : ::String, "name"

    # The type of data source to use to create the form.
    member data_type : AWS::AmplifyUIBuilder::FormDataTypeConfig, "dataType"

    # Specifies whether to perform a create or update action on the form.
    member form_action_type : (AWS::AmplifyUIBuilder::FormActionType | ::String), "formActionType", converter: AWS::AmplifyUIBuilder::Converters::FormActionType

    # The configuration information for the form's fields.
    member fields : ::Hash(::String, AWS::AmplifyUIBuilder::FieldConfig), "fields"

    # The configuration for the form's style.
    member style : AWS::AmplifyUIBuilder::FormStyle, "style"

    # The configuration information for the visual helper elements for the
    # form. These elements are not associated with any data.
    member sectional_elements : ::Hash(::String, AWS::AmplifyUIBuilder::SectionalElement), "sectionalElements"

    # The schema version of the form.
    member schema_version : ::String, "schemaVersion"

    # The `FormCTA` object that stores the call to action configuration for
    # the form.
    member cta : AWS::AmplifyUIBuilder::FormCTA, "cta"

    # Specifies an icon or decoration to display on the form.
    member label_decorator : (AWS::AmplifyUIBuilder::LabelDecorator | ::String), "labelDecorator", converter: AWS::AmplifyUIBuilder::Converters::LabelDecorator

    define_shape_methods
  end

  class UpdateFormRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID for the form.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The request accepts the following data in JSON format.
    member updated_form : AWS::AmplifyUIBuilder::UpdateFormData, "updatedForm", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "updatedForm"}

    # The unique client token.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateFormResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the configuration of the updated form.
    member entity : AWS::AmplifyUIBuilder::Form, "entity", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Saves the data binding information for a theme.
  class UpdateThemeData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of key-value pairs that define the theme's properties.
    member values : ::Array(AWS::AmplifyUIBuilder::ThemeValues), "values", required: true

    # The unique ID of the theme to update.
    member id : ::String, "id"

    # The name of the theme to update.
    member name : ::String, "name"

    # Describes the properties that can be overriden to customize the theme.
    member overrides : ::Array(AWS::AmplifyUIBuilder::ThemeValues), "overrides"

    define_shape_methods
  end

  class UpdateThemeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for the Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the backend environment that is part of the Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    # **Required.**
    # The unique ID for the theme.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    # The configuration of the updated theme.
    member updated_theme : AWS::AmplifyUIBuilder::UpdateThemeData, "updatedTheme", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "updatedTheme"}

    # The unique client token.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateThemeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the configuration of the updated theme.
    member entity : AWS::AmplifyUIBuilder::Theme, "entity", ignore_serialize: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Associates a complex object with a display value. Use `ValueMapping` to
  # store how to represent complex objects when they are displayed.
  class ValueMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The complex object.
    member value : AWS::AmplifyUIBuilder::FormInputValueProperty, "value", required: true

    # The value to display for the complex object.
    member display_value : AWS::AmplifyUIBuilder::FormInputValueProperty, "displayValue"

    define_shape_methods
  end

  # Represents the data binding configuration for a value map.
  class ValueMappings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value and display value pairs.
    member values : ::Array(AWS::AmplifyUIBuilder::ValueMapping), "values", required: true

    # The information to bind fields to data at runtime.
    member binding_properties : ::Hash(::String, AWS::AmplifyUIBuilder::FormInputBindingPropertiesValue), "bindingProperties"

    define_shape_methods
  end
end
