require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppConfig
  class AccountSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A parameter to configure deletion protection. Deletion protection
    # prevents a user from deleting a configuration profile or an
    # environment if AppConfig has called either
    # [GetLatestConfiguration](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html)
    # or for the configuration profile or from the environment during the
    # specified interval. The default interval for
    # `ProtectionPeriodInMinutes` is 60.
    member deletion_protection : AWS::AppConfig::DeletionProtectionSettings, "DeletionProtection"

    # The configuration for vended metrics in the account.
    member vended_metrics : AWS::AppConfig::VendedMetricsSettings, "VendedMetrics"

    define_shape_methods
  end

  # An action defines the tasks that the extension performs during the
  # AppConfig workflow. Each action includes an action point, as shown in
  # the following list:
  #
  # - `PRE_CREATE_HOSTED_CONFIGURATION_VERSION`
  # - `PRE_START_DEPLOYMENT`
  # - `AT_DEPLOYMENT_TICK`
  # - `ON_DEPLOYMENT_START`
  # - `ON_DEPLOYMENT_STEP`
  # - `ON_DEPLOYMENT_BAKING`
  # - `ON_DEPLOYMENT_COMPLETE`
  # - `ON_DEPLOYMENT_ROLLED_BACK`
  #
  # Each action also includes a name, a URI to an Lambda function, and an
  # Amazon Resource Name (ARN) for an Identity and Access Management assume
  # role. You specify the name, URI, and ARN for each *action point* defined
  # in the extension.
  class Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action name.
    member name : ::String, "Name"

    # Information about the action.
    member description : ::String, "Description"

    # The extension URI associated to the action point in the extension
    # definition. The URI can be an Amazon Resource Name (ARN) for one of
    # the following: an Lambda function, an Amazon Simple Queue Service
    # queue, an Amazon Simple Notification Service topic, or the Amazon
    # EventBridge default event bus.
    member uri : ::String, "Uri"

    # An Amazon Resource Name (ARN) for an Identity and Access Management
    # assume role.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # An extension that was invoked as part of a deployment event.
  class ActionInvocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    member extension_identifier : ::String, "ExtensionIdentifier"

    # The name of the action.
    member action_name : ::String, "ActionName"

    # The extension URI associated to the action point in the extension
    # definition. The URI can be an Amazon Resource Name (ARN) for one of
    # the following: an Lambda function, an Amazon Simple Queue Service
    # queue, an Amazon Simple Notification Service topic, or the Amazon
    # EventBridge default event bus.
    member uri : ::String, "Uri"

    # An Amazon Resource Name (ARN) for an Identity and Access Management
    # assume role.
    member role_arn : ::String, "RoleArn"

    # The error message when an extension invocation fails.
    member error_message : ::String, "ErrorMessage"

    # The error code when an extension invocation fails.
    member error_code : ::String, "ErrorCode"

    # A system-generated ID for this invocation.
    member invocation_id : ::String, "InvocationId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::ActionPoint, ActionPoint,
    {PreCreateHostedConfigurationVersion, "PRE_CREATE_HOSTED_CONFIGURATION_VERSION", ""},
    {PreStartDeployment, "PRE_START_DEPLOYMENT", ""},
    {AtDeploymentTick, "AT_DEPLOYMENT_TICK", ""},
    {OnDeploymentStart, "ON_DEPLOYMENT_START", ""},
    {OnDeploymentStep, "ON_DEPLOYMENT_STEP", ""},
    {OnDeploymentBaking, "ON_DEPLOYMENT_BAKING", ""},
    {OnDeploymentComplete, "ON_DEPLOYMENT_COMPLETE", ""},
    {OnDeploymentRolledBack, "ON_DEPLOYMENT_ROLLED_BACK", ""},
  )

  class Application
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID.
    member id : ::String, "Id"

    # The application name.
    member name : ::String, "Name"

    # The description of the application.
    member description : ::String, "Description"

    define_shape_methods
  end

  class Applications
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::AppConfig::Application), "Items"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # An extension that was invoked during a deployment.
  class AppliedExtension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the extension.
    member extension_id : ::String, "ExtensionId"

    # The system-generated ID for the association.
    member extension_association_id : ::String, "ExtensionAssociationId"

    # The extension version number.
    member version_number : ::Int32, "VersionNumber", default: 0

    # One or more parameters for the actions called by the extension.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  # A value for a feature flag attribute. Only one of the members can be set.
  module AttributeValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_number_value, Variants::NumberValue, ::Float64},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_string_array, Variants::StringArray, ::Array(::String)},
        {as_number_array, Variants::NumberArray, ::Array(::Float64)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string value for the attribute.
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

      # A numeric value for the attribute.
      class NumberValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_number_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # A Boolean value for the attribute.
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

      # An array of string values for the attribute.
      class StringArray
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_array, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An array of numeric values for the attribute.
      class NumberArray
        getter value : ::Array(::Float64)

        def initialize(@value : ::Array(::Float64))
        end

        include Readers
        override_variant_reader(as_number_array, ::Array(::Float64))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::Float64
          pull.read_array { arr << AWS::JSON::Float64Converter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::JSON::Float64Converter).to_json(value, json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::NumberValue | Variants::BooleanValue | Variants::StringArray | Variants::NumberArray | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {number_value, NumberValue, ::Float64},
      {boolean_value, BooleanValue, ::Bool},
      {string_array, StringArray, ::Array(::String)},
      {number_array, NumberArray, ::Array(::Float64)},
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
                 when "StringValue"  then Variants::StringValue.new(pull)
                 when "NumberValue"  then Variants::NumberValue.new(pull)
                 when "BooleanValue" then Variants::BooleanValue.new(pull)
                 when "StringArray"  then Variants::StringArray.new(pull)
                 when "NumberArray"  then Variants::NumberArray.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AttributeValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AttributeValue",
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
              in Variants::StringValue  then "StringValue"
              in Variants::NumberValue  then "NumberValue"
              in Variants::BooleanValue then "BooleanValue"
              in Variants::StringArray  then "StringArray"
              in Variants::NumberArray  then "NumberArray"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppConfig::AttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::AppConfig::AttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppConfig::AttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppConfig::AttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppConfig::AttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Detailed information about the input that failed to satisfy the
  # constraints specified by a call.
  module BadRequestDetails
    module Readers
      define_variant_readers(
        {as_invalid_configuration, Variants::InvalidConfiguration, ::Array(AWS::AppConfig::InvalidConfigurationDetail)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Detailed information about the bad request exception error when
      # creating a hosted configuration version.
      class InvalidConfiguration
        getter value : ::Array(AWS::AppConfig::InvalidConfigurationDetail)

        def initialize(@value : ::Array(AWS::AppConfig::InvalidConfigurationDetail))
        end

        include Readers
        override_variant_reader(as_invalid_configuration, ::Array(AWS::AppConfig::InvalidConfigurationDetail))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::AppConfig::InvalidConfigurationDetail
          pull.read_array { arr << AWS::AppConfig::InvalidConfigurationDetail.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InvalidConfiguration | Unknown

    define_variant_factories(
      {invalid_configuration, InvalidConfiguration, ::Array(AWS::AppConfig::InvalidConfigurationDetail)},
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
                 when "InvalidConfiguration" then Variants::InvalidConfiguration.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "BadRequestDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "BadRequestDetails",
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
              in Variants::InvalidConfiguration then "InvalidConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppConfig::BadRequestDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::AppConfig::BadRequestDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppConfig::BadRequestDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppConfig::BadRequestDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppConfig::BadRequestDetails.to_json(__v, json) } }
        end
      end
    end
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member reason : (AWS::AppConfig::BadRequestReason | ::String), "Reason", converter: AWS::AppConfig::Converters::BadRequestReason

    member details : AWS::AppConfig::BadRequestDetails::Type, "Details", converter: AWS::AppConfig::BadRequestDetails

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::BadRequestReason, BadRequestReason,
    {InvalidConfiguration, "InvalidConfiguration", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::BytesMeasure, BytesMeasure,
    {Kilobytes, "KILOBYTES", ""},
  )

  class Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The content of the configuration or the configuration data.
    #
    # **Important:**
    #
    # The `Content` attribute only contains data if the system finds new or
    # updated configuration data. If there is no new or updated data and
    # `ClientConfigurationVersion` matches the version of the current
    # configuration, AppConfig returns a `204 No Content` HTTP response code
    # and the `Content` value will be empty.
    member content : ::Bytes, "Content", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The configuration version.
    member configuration_version : ::String, "ConfigurationVersion", ignore_serialize: true, http: {location: :header, wire: "Configuration-Version"}

    # A standard MIME type describing the format of the configuration
    # content. For more information, see
    # [Content-Type](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17).
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", configuration_version="
      @configuration_version.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  class ConfigurationProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID.
    member application_id : ::String, "ApplicationId"

    # The configuration profile ID.
    member id : ::String, "Id"

    # The name of the configuration profile.
    member name : ::String, "Name"

    # The configuration profile description.
    member description : ::String, "Description"

    # The URI location of the configuration.
    member location_uri : ::String, "LocationUri"

    # The ARN of an IAM role with permission to access the configuration at
    # the specified `LocationUri`.
    member retrieval_role_arn : ::String, "RetrievalRoleArn"

    # A list of methods for validating the configuration.
    member validators : ::Array(AWS::AppConfig::Validator), "Validators"

    # The type of configurations contained in the profile. AppConfig
    # supports `feature flags` and `freeform` configurations. We recommend
    # you create feature flag configurations to enable or disable new
    # features and freeform configurations to distribute configurations to
    # an application. When calling this API, enter one of the following
    # values for `Type`:
    #
    # `AWS.AppConfig.FeatureFlags`
    #
    # `AWS.Freeform`
    member type_ : ::String, "Type"

    # The Amazon Resource Name of the Key Management Service key to encrypt
    # new configuration data versions in the AppConfig hosted configuration
    # store. This attribute is only used for `hosted` configuration types.
    # To encrypt data managed in other configuration stores, see the
    # documentation for how to specify an KMS key for that particular
    # service.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The Key Management Service key identifier (key ID, key alias, or key
    # ARN) provided when the resource was created or updated.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", location_uri="
      @location_uri.inspect(io)
      io << ", retrieval_role_arn="
      @retrieval_role_arn.inspect(io)
      io << ", validators="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ">"
    end
  end

  # A summary of a configuration profile.
  class ConfigurationProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID.
    member application_id : ::String, "ApplicationId"

    # The ID of the configuration profile.
    member id : ::String, "Id"

    # The name of the configuration profile.
    member name : ::String, "Name"

    # The URI location of the configuration.
    member location_uri : ::String, "LocationUri"

    # The types of validators in the configuration profile.
    member validator_types : ::Array((AWS::AppConfig::ValidatorType | ::String)), "ValidatorTypes", converter: ::JSON::ArrayConverter(AWS::AppConfig::Converters::ValidatorType)

    # The type of configurations contained in the profile. AppConfig
    # supports `feature flags` and `freeform` configurations. We recommend
    # you create feature flag configurations to enable or disable new
    # features and freeform configurations to distribute configurations to
    # an application. When calling this API, enter one of the following
    # values for `Type`:
    #
    # `AWS.AppConfig.FeatureFlags`
    #
    # `AWS.Freeform`
    member type_ : ::String, "Type"

    define_shape_methods
  end

  class ConfigurationProfiles
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::AppConfig::ConfigurationProfileSummary), "Items"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the application.
    member name : ::String, "Name", required: true

    # A description of the application.
    member description : ::String, "Description"

    # Metadata to assign to the application. Tags help organize and
    # categorize your AppConfig resources. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateConfigurationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # A name for the configuration profile.
    member name : ::String, "Name", required: true

    # A description of the configuration profile.
    member description : ::String, "Description"

    # **Required.**
    # A URI to locate the configuration. You can specify the following:
    #
    # - For the AppConfig hosted configuration store and for feature flags,
    #   specify `hosted`.
    # - For an Amazon Web Services Systems Manager Parameter Store
    #   parameter, specify either the parameter name in the format
    #   `ssm-parameter://` or the ARN.
    # - For an Amazon Web Services CodePipeline pipeline, specify the URI in
    #   the following format: `codepipeline`://.
    # - For an Secrets Manager secret, specify the URI in the following
    #   format: `secretsmanager`://.
    # - For an Amazon S3 object, specify the URI in the following format:
    #   `s3:///`. Here is an example:
    #   `s3://amzn-s3-demo-bucket/my-app/us-east-1/my-config.json`
    # - For an SSM document, specify either the document name in the format
    #   `ssm-document://` or the Amazon Resource Name (ARN).
    member location_uri : ::String, "LocationUri", required: true

    # The ARN of an IAM role with permission to access the configuration at
    # the specified `LocationUri`.
    #
    # **Important:**
    #
    # A retrieval role ARN is not required for configurations stored in
    # CodePipeline or the AppConfig hosted configuration store. It is
    # required for all other sources that store your configuration.
    member retrieval_role_arn : ::String, "RetrievalRoleArn"

    # A list of methods for validating the configuration.
    member validators : ::Array(AWS::AppConfig::Validator), "Validators"

    # Metadata to assign to the configuration profile. Tags help organize
    # and categorize your AppConfig resources. Each tag consists of a key
    # and an optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    # The type of configurations contained in the profile. AppConfig
    # supports `feature flags` and `freeform` configurations. We recommend
    # you create feature flag configurations to enable or disable new
    # features and freeform configurations to distribute configurations to
    # an application. When calling this API, enter one of the following
    # values for `Type`:
    #
    # `AWS.AppConfig.FeatureFlags`
    #
    # `AWS.Freeform`
    member type_ : ::String, "Type"

    # The identifier for an Key Management Service key to encrypt new
    # configuration data versions in the AppConfig hosted configuration
    # store. This attribute is only used for `hosted` configuration types.
    # The identifier can be an KMS key ID, alias, or the Amazon Resource
    # Name (ARN) of the key ID or alias. To encrypt data managed in other
    # configuration stores, see the documentation for how to specify an KMS
    # key for that particular service.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", location_uri="
      @location_uri.inspect(io)
      io << ", retrieval_role_arn="
      @retrieval_role_arn.inspect(io)
      io << ", validators="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ">"
    end
  end

  class CreateDeploymentStrategyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the deployment strategy.
    member name : ::String, "Name", required: true

    # A description of the deployment strategy.
    member description : ::String, "Description"

    # **Required.**
    # Total amount of time for a deployment to last.
    #
    # **Note:**
    #
    # AppConfig Agent supports deploying feature flag or free-form
    # configuration data to specific segments or individual users during a
    # gradual rollout. Entity-based gradual deployments ensure that once a
    # user or segment receives a configuration version, they continue to
    # receive that same version throughout the deployment period, regardless
    # of which compute resource serves their requests. For more information,
    # see [Using AppConfig Agent for user-based or entity-based gradual
    # deployments](https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-agent-how-to-use.html#appconfig-entity-based-gradual-deployments)
    member deployment_duration_in_minutes : ::Int32, "DeploymentDurationInMinutes", required: true

    # Specifies the amount of time AppConfig monitors for Amazon CloudWatch
    # alarms after the configuration has been deployed to 100% of its
    # targets, before considering the deployment to be complete. If an alarm
    # is triggered during this time, AppConfig rolls back the deployment.
    # You must configure permissions for AppConfig to roll back based on
    # CloudWatch alarms. For more information, see [Configuring permissions
    # for rollback based on Amazon CloudWatch
    # alarms](https://docs.aws.amazon.com/appconfig/latest/userguide/getting-started-with-appconfig-cloudwatch-alarms-permissions.html)
    # in the *AppConfig User Guide*.
    member final_bake_time_in_minutes : ::Int32, "FinalBakeTimeInMinutes"

    # **Required.**
    # The percentage of targets to receive a deployed configuration during
    # each interval.
    member growth_factor : ::Float32, "GrowthFactor", converter: AWS::JSON::Float32Converter, required: true

    # The algorithm used to define how percentage grows over time. AppConfig
    # supports the following growth types:
    #
    # **Linear**: For this type, AppConfig processes the deployment by
    # dividing the total number of targets by the value specified for `Step
    # percentage`. For example, a linear deployment that uses a `Step
    # percentage` of 10 deploys the configuration to 10 percent of the
    # hosts. After those deployments are complete, the system deploys the
    # configuration to the next 10 percent. This continues until 100% of the
    # targets have successfully received the configuration.
    #
    # **Exponential**: For this type, AppConfig processes the deployment
    # exponentially using the following formula: `G*(2^N)`. In this formula,
    # `G` is the growth factor specified by the user and `N` is the number
    # of steps until the configuration is deployed to all targets. For
    # example, if you specify a growth factor of 2, then the system rolls
    # out the configuration as follows:
    #
    # `2*(2^0)`
    #
    # `2*(2^1)`
    #
    # `2*(2^2)`
    #
    # Expressed numerically, the deployment rolls out as follows: 2% of the
    # targets, 4% of the targets, 8% of the targets, and continues until the
    # configuration has been deployed to all targets.
    member growth_type : (AWS::AppConfig::GrowthType | ::String), "GrowthType", converter: AWS::AppConfig::Converters::GrowthType

    # Save the deployment strategy to a Systems Manager (SSM) document.
    member replicate_to : (AWS::AppConfig::ReplicateTo | ::String), "ReplicateTo", converter: AWS::AppConfig::Converters::ReplicateTo

    # Metadata to assign to the deployment strategy. Tags help organize and
    # categorize your AppConfig resources. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # A name for the environment.
    member name : ::String, "Name", required: true

    # A description of the environment.
    member description : ::String, "Description"

    # Amazon CloudWatch alarms to monitor during the deployment process.
    member monitors : ::Array(AWS::AppConfig::Monitor), "Monitors"

    # Metadata to assign to the environment. Tags help organize and
    # categorize your AppConfig resources. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateExperimentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # A name for the experiment definition.
    member name : ::String, "Name", required: true

    # **Required.**
    # The configuration profile ID or name that stores the feature flag.
    member configuration_profile_identifier : ::String, "ConfigurationProfileIdentifier", required: true

    # **Required.**
    # The environment ID or name where the experiment will run.
    member environment_identifier : ::String, "EnvironmentIdentifier", required: true

    # **Required.**
    # The key of the existing feature flag to use with the experiment.
    member flag_key : ::String, "FlagKey", required: true

    # **Required.**
    # A list of treatments to evaluate during the experiment. Each treatment
    # defines a distinct variation compared to the control.
    member treatments : ::Array(AWS::AppConfig::TreatmentInput), "Treatments", required: true

    # **Required.**
    # The control treatment that represents the baseline experience for
    # comparison.
    member control : AWS::AppConfig::TreatmentInput, "Control", required: true

    # **Required.**
    # A rule that defines which users are eligible to be assigned to
    # treatments during the experiment.
    member audience_rule : ::String, "AudienceRule", required: true

    # A description of the goal or hypothesis the experiment is designed to
    # validate.
    member hypothesis : ::String, "Hypothesis"

    # A description of the intended audience for the experiment.
    member audience_description : ::String, "AudienceDescription"

    # Information about the conditions under which you would launch the
    # winning treatment.
    member launch_criteria : ::String, "LaunchCriteria"

    # The tags to assign to the experiment definition. Tags help organize
    # and categorize your AppConfig resources.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateExtensionAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    member extension_identifier : ::String, "ExtensionIdentifier", required: true

    # The version number of the extension. If not specified, AppConfig uses
    # the maximum version of the extension.
    member extension_version_number : ::Int32, "ExtensionVersionNumber"

    # **Required.**
    # The ARN of an application, configuration profile, or environment.
    member resource_identifier : ::String, "ResourceIdentifier", required: true

    # The parameter names and values defined in the extensions. Extension
    # parameters marked `Required` must be entered for this field.
    member parameters : ::Hash(::String, ::String), "Parameters"

    # Adds one or more tags for the specified extension association. Tags
    # are metadata that help you categorize resources in different ways, for
    # example, by purpose, owner, or environment. Each tag consists of a key
    # and an optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateExtensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the extension. Each extension name in your account must be
    # unique. Extension versions use the same name.
    member name : ::String, "Name", required: true

    # Information about the extension.
    member description : ::String, "Description"

    # **Required.**
    # The actions defined in the extension.
    member actions : ::Hash((AWS::AppConfig::ActionPoint | ::String), ::Array(AWS::AppConfig::Action)), "Actions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::AppConfig::ActionPoint, AWS::JSON::IdentityConverter(::Array(AWS::AppConfig::Action))), required: true

    # The parameters accepted by the extension. You specify parameter values
    # when you associate the extension to an AppConfig resource by using the
    # `CreateExtensionAssociation` API action. For Lambda extension actions,
    # these parameters are included in the Lambda request object.
    member parameters : ::Hash(::String, AWS::AppConfig::Parameter), "Parameters"

    # Adds one or more tags for the specified extension. Tags are metadata
    # that help you categorize resources in different ways, for example, by
    # purpose, owner, or environment. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    # You can omit this field when you create an extension. When you create
    # a new version, specify the most recent current version number. For
    # example, you create version 3, enter 2 for this field.
    member latest_version_number : ::Int32, "LatestVersionNumber", ignore_serialize: true, http: {location: :header, wire: "Latest-Version-Number"}

    define_shape_methods
  end

  class CreateHostedConfigurationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The configuration profile ID.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationProfileId"}

    # A description of the configuration.
    #
    # **Note:**
    #
    # Due to HTTP limitations, this field only supports ASCII characters.
    member description : ::String, "Description", ignore_serialize: true, http: {location: :header, wire: "Description"}

    # **Required.**
    # The configuration data, as bytes.
    #
    # **Note:**
    #
    # AppConfig accepts any type of data, including text formats like JSON
    # or TOML, or binary formats like protocol buffers or compressed data.
    member content : ::Bytes, "Content", converter: AWS::JSON::Base64Converter, ignore_serialize: true, required: true, http: {location: :payload, payload: :blob}

    # **Required.**
    # A standard MIME type describing the format of the configuration
    # content. For more information, see
    # [Content-Type](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17).
    member content_type : ::String, "ContentType", ignore_serialize: true, required: true, http: {location: :header, wire: "Content-Type"}

    # An optional locking token used to prevent race conditions from
    # overwriting configuration updates when creating a new version. To
    # ensure your data is not overwritten when creating multiple hosted
    # configuration versions in rapid succession, specify the version number
    # of the latest hosted configuration version.
    member latest_version_number : ::Int32, "LatestVersionNumber", ignore_serialize: true, http: {location: :header, wire: "Latest-Version-Number"}

    # An optional, user-defined label for the AppConfig hosted configuration
    # version. This value must contain at least one non-numeric character.
    # For example, "v2.2.0".
    member version_label : ::String, "VersionLabel", ignore_serialize: true, http: {location: :header, wire: "VersionLabel"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", configuration_profile_id="
      @configuration_profile_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", latest_version_number="
      @latest_version_number.inspect(io)
      io << ", version_label="
      @version_label.inspect(io)
      io << ">"
    end
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application to delete.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteConfigurationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID that includes the configuration profile you want to
    # delete.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The ID of the configuration profile you want to delete.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationProfileId"}

    # A parameter to configure deletion protection. Deletion protection
    # prevents a user from deleting a configuration profile if your
    # application has called either
    # [GetLatestConfiguration](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html)
    # or for the configuration profile during the specified interval.
    #
    # This parameter supports the following values:
    #
    # - `BYPASS`: Instructs AppConfig to bypass the deletion protection
    #   check and delete a configuration profile even if deletion protection
    #   would have otherwise prevented it.
    # - `APPLY`: Instructs the deletion protection check to run, even if
    #   deletion protection is disabled at the account level. `APPLY` also
    #   forces the deletion protection check to run against resources
    #   created in the past hour, which are normally excluded from deletion
    #   protection checks.
    # - `ACCOUNT_DEFAULT`: The default setting, which instructs AppConfig to
    #   implement the deletion protection value specified in the
    #   `UpdateAccountSettings` API.
    member deletion_protection_check : (AWS::AppConfig::DeletionProtectionCheck | ::String), "DeletionProtectionCheck", converter: AWS::AppConfig::Converters::DeletionProtectionCheck, ignore_serialize: true, http: {location: :header, wire: "x-amzn-deletion-protection-check"}

    define_shape_methods
  end

  class DeleteDeploymentStrategyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment strategy you want to delete.
    member deployment_strategy_id : ::String, "DeploymentStrategyId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentStrategyId"}

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the environment that you want to delete.
    member environment_id : ::String, "EnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentId"}

    # **Required.**
    # The application ID that includes the environment that you want to
    # delete.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # A parameter to configure deletion protection. Deletion protection
    # prevents a user from deleting an environment if your application
    # called either
    # [GetLatestConfiguration](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html)
    # or in the environment during the specified interval.
    #
    # This parameter supports the following values:
    #
    # - `BYPASS`: Instructs AppConfig to bypass the deletion protection
    #   check and delete a configuration profile even if deletion protection
    #   would have otherwise prevented it.
    # - `APPLY`: Instructs the deletion protection check to run, even if
    #   deletion protection is disabled at the account level. `APPLY` also
    #   forces the deletion protection check to run against resources
    #   created in the past hour, which are normally excluded from deletion
    #   protection checks.
    # - `ACCOUNT_DEFAULT`: The default setting, which instructs AppConfig to
    #   implement the deletion protection value specified in the
    #   `UpdateAccountSettings` API.
    member deletion_protection_check : (AWS::AppConfig::DeletionProtectionCheck | ::String), "DeletionProtectionCheck", converter: AWS::AppConfig::Converters::DeletionProtectionCheck, ignore_serialize: true, http: {location: :header, wire: "x-amzn-deletion-protection-check"}

    define_shape_methods
  end

  class DeleteExperimentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    # The type of deletion to perform. Valid values include archive (hide
    # but preserve) and permanent (delete permanently).
    member delete_type : (AWS::AppConfig::DeleteType | ::String), "DeleteType", converter: AWS::AppConfig::Converters::DeleteType, ignore_serialize: true, http: {location: :query, wire: "delete_type"}

    define_shape_methods
  end

  class DeleteExtensionAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the extension association to delete.
    member extension_association_id : ::String, "ExtensionAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ExtensionAssociationId"}

    define_shape_methods
  end

  class DeleteExtensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, ID, or Amazon Resource Name (ARN) of the extension you want
    # to delete.
    member extension_identifier : ::String, "ExtensionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExtensionIdentifier"}

    # A specific version of an extension to delete. If omitted, the highest
    # version is deleted.
    member version_number : ::Int32, "VersionNumber", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class DeleteHostedConfigurationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The configuration profile ID.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationProfileId"}

    # **Required.**
    # The versions number to delete.
    member version_number : ::Int32, "VersionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionNumber"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::DeleteType, DeleteType,
    {Archive, "ARCHIVE", ""},
    {Destroy, "DESTROY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::DeletionProtectionCheck, DeletionProtectionCheck,
    {AccountDefault, "ACCOUNT_DEFAULT", ""},
    {Apply, "APPLY", ""},
    {Bypass, "BYPASS", ""},
  )

  # A parameter to configure deletion protection. Deletion protection
  # prevents a user from deleting a configuration profile or an environment
  # if AppConfig has called either
  # [GetLatestConfiguration](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html)
  # or for the configuration profile or from the environment during the
  # specified interval.
  #
  # The default interval specified by `ProtectionPeriodInMinutes` is 60.
  # `DeletionProtectionCheck` skips configuration profiles and environments
  # that were created in the past hour.
  class DeletionProtectionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A parameter that indicates if deletion protection is enabled or not.
    member enabled : ::Bool, "Enabled"

    # The time interval during which AppConfig monitors for calls to
    # [GetLatestConfiguration](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html)
    # or for a configuration profile or from an environment. AppConfig
    # returns an error if a user calls or for the designated configuration
    # profile or environment. To bypass the error and delete a configuration
    # profile or an environment, specify `BYPASS` for the
    # `DeletionProtectionCheck` parameter for either or .
    member protection_period_in_minutes : ::Int32, "ProtectionPeriodInMinutes"

    define_shape_methods
  end

  class Deployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the application that was deployed.
    member application_id : ::String, "ApplicationId"

    # The ID of the environment that was deployed.
    member environment_id : ::String, "EnvironmentId"

    # The ID of the deployment strategy that was deployed.
    member deployment_strategy_id : ::String, "DeploymentStrategyId"

    # The ID of the configuration profile that was deployed.
    member configuration_profile_id : ::String, "ConfigurationProfileId"

    # The sequence number of the deployment.
    member deployment_number : ::Int32, "DeploymentNumber", default: 0

    # The name of the configuration.
    member configuration_name : ::String, "ConfigurationName"

    # Information about the source location of the configuration.
    member configuration_location_uri : ::String, "ConfigurationLocationUri"

    # The configuration version that was deployed.
    member configuration_version : ::String, "ConfigurationVersion"

    # The description of the deployment.
    member description : ::String, "Description"

    # Total amount of time the deployment lasted.
    member deployment_duration_in_minutes : ::Int32, "DeploymentDurationInMinutes", default: 0

    # The algorithm used to define how percentage grew over time.
    member growth_type : (AWS::AppConfig::GrowthType | ::String), "GrowthType", converter: AWS::AppConfig::Converters::GrowthType

    # The percentage of targets to receive a deployed configuration during
    # each interval.
    member growth_factor : ::Float32, "GrowthFactor", converter: AWS::JSON::Float32Converter

    # The amount of time that AppConfig monitored for alarms before
    # considering the deployment to be complete and no longer eligible for
    # automatic rollback.
    member final_bake_time_in_minutes : ::Int32, "FinalBakeTimeInMinutes", default: 0

    # The state of the deployment.
    member state : (AWS::AppConfig::DeploymentState | ::String), "State", converter: AWS::AppConfig::Converters::DeploymentState

    # A list containing all events related to a deployment. The most recent
    # events are displayed first.
    member event_log : ::Array(AWS::AppConfig::DeploymentEvent), "EventLog"

    # The percentage of targets for which the deployment is available.
    member percentage_complete : ::Float32, "PercentageComplete", converter: AWS::JSON::Float32Converter

    # The time the deployment started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    # The time the deployment completed.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    # A list of extensions that were processed as part of the deployment.
    # The extensions that were previously associated to the configuration
    # profile, environment, or the application when `StartDeployment` was
    # called.
    member applied_extensions : ::Array(AWS::AppConfig::AppliedExtension), "AppliedExtensions"

    # The Amazon Resource Name of the Key Management Service key used to
    # encrypt configuration data. You can encrypt secrets stored in Secrets
    # Manager, Amazon Simple Storage Service (Amazon S3) objects encrypted
    # with SSE-KMS, or secure string parameters stored in Amazon Web
    # Services Systems Manager Parameter Store.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The Key Management Service key identifier (key ID, key alias, or key
    # ARN) provided when the resource was created or updated.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    # A user-defined label for an AppConfig hosted configuration version.
    member version_label : ::String, "VersionLabel"

    define_shape_methods
  end

  # An object that describes a deployment event.
  class DeploymentEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of deployment event. Deployment event types include the
    # start, stop, or completion of a deployment; a percentage update; the
    # start or stop of a bake period; and the start or completion of a
    # rollback.
    member event_type : (AWS::AppConfig::DeploymentEventType | ::String), "EventType", converter: AWS::AppConfig::Converters::DeploymentEventType

    # The entity that triggered the deployment event. Events can be
    # triggered by a user, AppConfig, an Amazon CloudWatch alarm, or an
    # internal error.
    member triggered_by : (AWS::AppConfig::TriggeredBy | ::String), "TriggeredBy", converter: AWS::AppConfig::Converters::TriggeredBy

    # A description of the deployment event. Descriptions include, but are
    # not limited to, the following:
    #
    # - The Amazon Web Services account or the Amazon CloudWatch alarm ARN
    #   that initiated a rollback.
    # - The percentage of hosts that received the deployment.
    # - A recommendation to attempt a new deployment (in the case of an
    #   internal error).
    member description : ::String, "Description"

    # The list of extensions that were invoked as part of the deployment.
    member action_invocations : ::Array(AWS::AppConfig::ActionInvocation), "ActionInvocations"

    # The date and time the event occurred.
    member occurred_at : ::Time, "OccurredAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::DeploymentEventType, DeploymentEventType,
    {PercentageUpdated, "PERCENTAGE_UPDATED", ""},
    {RollbackStarted, "ROLLBACK_STARTED", ""},
    {RollbackCompleted, "ROLLBACK_COMPLETED", ""},
    {BakeTimeStarted, "BAKE_TIME_STARTED", ""},
    {DeploymentStarted, "DEPLOYMENT_STARTED", ""},
    {DeploymentCompleted, "DEPLOYMENT_COMPLETED", ""},
    {RevertCompleted, "REVERT_COMPLETED", ""},
  )

  # The deployment parameters for an experiment run, including dynamic
  # extension parameters and tags.
  class DeploymentParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of extension parameters for the deployment.
    member dynamic_extension_parameters : ::Hash(::String, ::String), "DynamicExtensionParameters"

    # The tags to assign to the deployment.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dynamic_extension_parameters="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::DeploymentState, DeploymentState,
    {Baking, "BAKING", ""},
    {Validating, "VALIDATING", ""},
    {Deploying, "DEPLOYING", ""},
    {Complete, "COMPLETE", ""},
    {RollingBack, "ROLLING_BACK", ""},
    {RolledBack, "ROLLED_BACK", ""},
    {Reverted, "REVERTED", ""},
  )

  class DeploymentStrategies
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::AppConfig::DeploymentStrategy), "Items"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DeploymentStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deployment strategy ID.
    member id : ::String, "Id"

    # The name of the deployment strategy.
    member name : ::String, "Name"

    # The description of the deployment strategy.
    member description : ::String, "Description"

    # Total amount of time the deployment lasted.
    member deployment_duration_in_minutes : ::Int32, "DeploymentDurationInMinutes", default: 0

    # The algorithm used to define how percentage grew over time.
    member growth_type : (AWS::AppConfig::GrowthType | ::String), "GrowthType", converter: AWS::AppConfig::Converters::GrowthType

    # The percentage of targets that received a deployed configuration
    # during each interval.
    member growth_factor : ::Float32, "GrowthFactor", converter: AWS::JSON::Float32Converter

    # The amount of time that AppConfig monitored for alarms before
    # considering the deployment to be complete and no longer eligible for
    # automatic rollback.
    member final_bake_time_in_minutes : ::Int32, "FinalBakeTimeInMinutes", default: 0

    # Save the deployment strategy to a Systems Manager (SSM) document.
    member replicate_to : (AWS::AppConfig::ReplicateTo | ::String), "ReplicateTo", converter: AWS::AppConfig::Converters::ReplicateTo

    define_shape_methods
  end

  # Information about the deployment.
  class DeploymentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sequence number of the deployment.
    member deployment_number : ::Int32, "DeploymentNumber", default: 0

    # The ID of the configuration profile that was deployed.
    member configuration_profile_id : ::String, "ConfigurationProfileId"

    # The name of the configuration.
    member configuration_name : ::String, "ConfigurationName"

    # The version of the configuration.
    member configuration_version : ::String, "ConfigurationVersion"

    # Total amount of time the deployment lasted.
    member deployment_duration_in_minutes : ::Int32, "DeploymentDurationInMinutes", default: 0

    # The algorithm used to define how percentage grows over time.
    member growth_type : (AWS::AppConfig::GrowthType | ::String), "GrowthType", converter: AWS::AppConfig::Converters::GrowthType

    # The percentage of targets to receive a deployed configuration during
    # each interval.
    member growth_factor : ::Float32, "GrowthFactor", converter: AWS::JSON::Float32Converter

    # The amount of time that AppConfig monitors for alarms before
    # considering the deployment to be complete and no longer eligible for
    # automatic rollback.
    member final_bake_time_in_minutes : ::Int32, "FinalBakeTimeInMinutes", default: 0

    # The state of the deployment.
    member state : (AWS::AppConfig::DeploymentState | ::String), "State", converter: AWS::AppConfig::Converters::DeploymentState

    # The percentage of targets for which the deployment is available.
    member percentage_complete : ::Float32, "PercentageComplete", converter: AWS::JSON::Float32Converter

    # Time the deployment started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    # Time the deployment completed.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    # A user-defined label for an AppConfig hosted configuration version.
    member version_label : ::String, "VersionLabel"

    # The type of deployment.
    member type_ : (AWS::AppConfig::DeploymentType | ::String), "Type", converter: AWS::AppConfig::Converters::DeploymentType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::DeploymentType, DeploymentType,
    {User, "USER", ""},
    {Managed, "MANAGED", ""},
  )

  class Deployments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::AppConfig::DeploymentSummary), "Items"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class Environment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID.
    member application_id : ::String, "ApplicationId"

    # The environment ID.
    member id : ::String, "Id"

    # The name of the environment.
    member name : ::String, "Name"

    # The description of the environment.
    member description : ::String, "Description"

    # The state of the environment. An environment can be in one of the
    # following states: `READY_FOR_DEPLOYMENT`, `DEPLOYING`, `ROLLING_BACK`,
    # or `ROLLED_BACK`
    member state : (AWS::AppConfig::EnvironmentState | ::String), "State", converter: AWS::AppConfig::Converters::EnvironmentState

    # Amazon CloudWatch alarms monitored during the deployment.
    member monitors : ::Array(AWS::AppConfig::Monitor), "Monitors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::EnvironmentState, EnvironmentState,
    {ReadyForDeployment, "READY_FOR_DEPLOYMENT", ""},
    {Deploying, "DEPLOYING", ""},
    {RollingBack, "ROLLING_BACK", ""},
    {RolledBack, "ROLLED_BACK", ""},
    {Reverted, "REVERTED", ""},
  )

  class Environments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::AppConfig::Environment), "Items"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes an experiment definition, including the target audience,
  # feature flag, treatments, and current status.
  class ExperimentDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID.
    member application_id : ::String, "ApplicationId"

    # The experiment definition ID.
    member id : ::String, "Id"

    # The name of the experiment definition.
    member name : ::String, "Name"

    # The hypothesis that the experiment is designed to validate.
    member hypothesis : ::String, "Hypothesis"

    # The current status of the experiment definition. Valid values:
    # `ACTIVE`, `IDLE`, `ARCHIVED`.
    member status : (AWS::AppConfig::ExperimentDefinitionStatus | ::String), "Status", converter: AWS::AppConfig::Converters::ExperimentDefinitionStatus

    # The configuration profile ID associated with the experiment.
    member configuration_profile_id : ::String, "ConfigurationProfileId"

    # The environment ID where the experiment runs.
    member environment_id : ::String, "EnvironmentId"

    # The key of the feature flag used by the experiment.
    member flag_key : ::String, "FlagKey"

    # The rule that defines which users are eligible to be assigned to
    # treatments.
    member audience_rule : ::String, "AudienceRule"

    # A description of the intended audience for the experiment.
    member audience_description : ::String, "AudienceDescription"

    # The conditions under which the winning treatment should be launched.
    member launch_criteria : ::String, "LaunchCriteria"

    # The list of treatments defined for the experiment.
    member treatments : ::Array(AWS::AppConfig::Treatment), "Treatments"

    # The control treatment used as the baseline for comparison.
    member control : AWS::AppConfig::Treatment, "Control"

    # The date and time the experiment definition was created, in ISO 8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the experiment definition was last updated, in ISO
    # 8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt
    # experiment data.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods
  end

  # A snapshot of the experiment definition captured at the time an
  # experiment run was started. This preserves the configuration that was
  # active during the run.
  class ExperimentDefinitionSnapshot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID at the time the run was started.
    member application_id : ::String, "ApplicationId"

    # The experiment definition ID.
    member id : ::String, "Id"

    # The name of the experiment definition at the time the run was started.
    member name : ::String, "Name"

    # The hypothesis at the time the run was started.
    member hypothesis : ::String, "Hypothesis"

    # The configuration profile ID at the time the run was started.
    member configuration_profile_id : ::String, "ConfigurationProfileId"

    # The environment ID at the time the run was started.
    member environment_id : ::String, "EnvironmentId"

    # The feature flag key at the time the run was started.
    member flag_key : ::String, "FlagKey"

    # The audience rule at the time the run was started.
    member audience_rule : ::String, "AudienceRule"

    # The audience description at the time the run was started.
    member audience_description : ::String, "AudienceDescription"

    # The launch criteria at the time the run was started.
    member launch_criteria : ::String, "LaunchCriteria"

    # The treatments at the time the run was started.
    member treatments : ::Array(AWS::AppConfig::Treatment), "Treatments"

    # The control treatment at the time the run was started.
    member control : AWS::AppConfig::Treatment, "Control"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::ExperimentDefinitionStatus, ExperimentDefinitionStatus,
    {Active, "ACTIVE", ""},
    {Idle, "IDLE", ""},
    {Archived, "ARCHIVED", ""},
  )

  # Summary information about an experiment definition.
  class ExperimentDefinitionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID.
    member application_id : ::String, "ApplicationId"

    # The experiment definition ID.
    member id : ::String, "Id"

    # The name of the experiment definition.
    member name : ::String, "Name"

    # The hypothesis that the experiment is designed to validate.
    member hypothesis : ::String, "Hypothesis"

    # The current status of the experiment definition.
    member status : (AWS::AppConfig::ExperimentDefinitionStatus | ::String), "Status", converter: AWS::AppConfig::Converters::ExperimentDefinitionStatus

    # The configuration profile ID associated with the experiment.
    member configuration_profile_id : ::String, "ConfigurationProfileId"

    # The environment ID where the experiment runs.
    member environment_id : ::String, "EnvironmentId"

    # The key of the feature flag used by the experiment.
    member flag_key : ::String, "FlagKey"

    # The date and time the experiment definition was created, in ISO 8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the experiment definition was last updated, in ISO
    # 8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The response for a list experiment definitions request.
  class ExperimentDefinitions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of experiment definitions.
    member items : ::Array(AWS::AppConfig::ExperimentDefinitionSummary), "Items"

    # A token to use for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes an experiment run, including its status, exposure settings,
  # and treatment overrides.
  class ExperimentRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID.
    member application_id : ::String, "ApplicationId"

    # The experiment definition ID.
    member experiment_definition_id : ::String, "ExperimentDefinitionId"

    # The experiment run number.
    member run : ::Int32, "Run", default: 0

    # A description of the experiment run.
    member description : ::String, "Description"

    # The current status of the experiment run. Valid values: `RUNNING`,
    # `DONE`.
    member status : (AWS::AppConfig::ExperimentRunStatus | ::String), "Status", converter: AWS::AppConfig::Converters::ExperimentRunStatus

    # The percentage of the target audience exposed to treatments.
    member exposure_percentage : ::Float32, "ExposurePercentage", converter: AWS::JSON::Float32Converter

    # Treatment assignment overrides that assign specific entity IDs to
    # treatments.
    member treatment_overrides : AWS::AppConfig::TreatmentOverrides::Type, "TreatmentOverrides", converter: AWS::AppConfig::TreatmentOverrides

    # The result of the experiment run, including the executive summary and
    # launch decision rationale.
    member result : AWS::AppConfig::ExperimentRunResult, "Result"

    # The date and time the experiment run started, in ISO 8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the experiment run was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the experiment run ended, in ISO 8601 format.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    # A snapshot of the experiment definition at the time the run was
    # started.
    member experiment_definition_snapshot : AWS::AppConfig::ExperimentDefinitionSnapshot, "ExperimentDefinitionSnapshot"

    define_shape_methods
  end

  # Describes an event that occurred during an experiment run.
  class ExperimentRunEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the event.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the deployment associated with this
    # event.
    member associated_deployment : ::String, "AssociatedDeployment"

    # The type of event. Valid values: `RUN_STARTED`, `EXPOSURE_UPDATED`,
    # `OVERRIDES_UPDATED`, `RUN_STOPPED`.
    member event_type : (AWS::AppConfig::ExperimentRunEventType | ::String), "EventType", converter: AWS::AppConfig::Converters::ExperimentRunEventType

    # The date and time the event occurred, in ISO 8601 format.
    member occurred_at : ::Time, "OccurredAt", converter: AWS::JSON::DateTimeStringConverter

    # The principal that triggered the event.
    member triggered_by : (AWS::AppConfig::TriggeredBy | ::String), "TriggeredBy", converter: AWS::AppConfig::Converters::TriggeredBy

    # The exposure percentage at the time of the event.
    member exposure_percentage : ::Float32, "ExposurePercentage", converter: AWS::JSON::Float32Converter

    # The treatment overrides at the time of the event.
    member treatment_overrides : AWS::AppConfig::TreatmentOverrides::Type, "TreatmentOverrides", converter: AWS::AppConfig::TreatmentOverrides

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::ExperimentRunEventType, ExperimentRunEventType,
    {RunStarted, "RUN_STARTED", ""},
    {ExposureUpdated, "EXPOSURE_UPDATED", ""},
    {OverridesUpdated, "OVERRIDES_UPDATED", ""},
    {RunStopped, "RUN_STOPPED", ""},
  )

  # The response for a list experiment run events request.
  class ExperimentRunEvents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of experiment run events.
    member items : ::Array(AWS::AppConfig::ExperimentRunEvent), "Items"

    # A token to use for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The result of an experiment run, including the executive summary and
  # launch decision rationale.
  class ExperimentRunResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A summary of the experiment outcome and key findings.
    member executive_summary : ::String, "ExecutiveSummary"

    # Evidence in favor of launching the winning treatment.
    member reasons_to_launch : ::String, "ReasonsToLaunch"

    # Evidence against launching the treatment.
    member reasons_not_to_launch : ::String, "ReasonsNotToLaunch"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::ExperimentRunStatus, ExperimentRunStatus,
    {Running, "RUNNING", ""},
    {Done, "DONE", ""},
  )

  # Summary information about an experiment run.
  class ExperimentRunSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The experiment definition ID.
    member experiment_definition_id : ::String, "ExperimentDefinitionId"

    # The experiment run number.
    member run : ::Int32, "Run", default: 0

    # A description of the experiment run.
    member description : ::String, "Description"

    # The current status of the experiment run.
    member status : (AWS::AppConfig::ExperimentRunStatus | ::String), "Status", converter: AWS::AppConfig::Converters::ExperimentRunStatus

    # The date and time the experiment run started, in ISO 8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the experiment run was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time the experiment run ended, in ISO 8601 format.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The response for a list experiment runs request.
  class ExperimentRuns
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of experiment runs.
    member items : ::Array(AWS::AppConfig::ExperimentRunSummary), "Items"

    # A token to use for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class Extension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the extension.
    member id : ::String, "Id"

    # The extension name.
    member name : ::String, "Name"

    # The extension version number.
    member version_number : ::Int32, "VersionNumber", default: 0

    # The system-generated Amazon Resource Name (ARN) for the extension.
    member arn : ::String, "Arn"

    # Information about the extension.
    member description : ::String, "Description"

    # The actions defined in the extension.
    member actions : ::Hash((AWS::AppConfig::ActionPoint | ::String), ::Array(AWS::AppConfig::Action)), "Actions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::AppConfig::ActionPoint, AWS::JSON::IdentityConverter(::Array(AWS::AppConfig::Action)))

    # The parameters accepted by the extension. You specify parameter values
    # when you associate the extension to an AppConfig resource by using the
    # `CreateExtensionAssociation` API action. For Lambda extension actions,
    # these parameters are included in the Lambda request object.
    member parameters : ::Hash(::String, AWS::AppConfig::Parameter), "Parameters"

    define_shape_methods
  end

  class ExtensionAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID for the association.
    member id : ::String, "Id"

    # The ARN of the extension defined in the association.
    member extension_arn : ::String, "ExtensionArn"

    # The ARNs of applications, configuration profiles, or environments
    # defined in the association.
    member resource_arn : ::String, "ResourceArn"

    # The system-generated Amazon Resource Name (ARN) for the extension.
    member arn : ::String, "Arn"

    # The parameter names and values defined in the association.
    member parameters : ::Hash(::String, ::String), "Parameters"

    # The version number for the extension defined in the association.
    member extension_version_number : ::Int32, "ExtensionVersionNumber", default: 0

    define_shape_methods
  end

  # Information about an association between an extension and an AppConfig
  # resource such as an application, environment, or configuration profile.
  # Call `GetExtensionAssociation` to get more information about an
  # association.
  class ExtensionAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The extension association ID. This ID is used to call other
    # `ExtensionAssociation` API actions such as `GetExtensionAssociation`
    # or `DeleteExtensionAssociation`.
    member id : ::String, "Id"

    # The system-generated Amazon Resource Name (ARN) for the extension.
    member extension_arn : ::String, "ExtensionArn"

    # The ARNs of applications, configuration profiles, or environments
    # defined in the association.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  class ExtensionAssociations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of extension associations. Each item represents an extension
    # association to an application, environment, or configuration profile.
    member items : ::Array(AWS::AppConfig::ExtensionAssociationSummary), "Items"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about an extension. Call `GetExtension` to get more
  # information about an extension.
  class ExtensionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the extension.
    member id : ::String, "Id"

    # The extension name.
    member name : ::String, "Name"

    # The extension version number.
    member version_number : ::Int32, "VersionNumber", default: 0

    # The system-generated Amazon Resource Name (ARN) for the extension.
    member arn : ::String, "Arn"

    # Information about the extension.
    member description : ::String, "Description"

    define_shape_methods
  end

  class Extensions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of available extensions. The list includes Amazon Web
    # Services authored and user-created extensions.
    member items : ::Array(AWS::AppConfig::ExtensionSummary), "Items"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The feature flag value configuration for a treatment, including the
  # enabled state and attribute values.
  class FlagValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the feature flag is enabled for this treatment.
    member enabled : ::Bool, "Enabled", default: false, required: true

    # The attribute values associated with this flag value.
    member attribute_values : ::Hash(::String, AWS::AppConfig::AttributeValue::Type), "AttributeValues", converter: AWS::AppConfig::AttributeValue::JSONHashValueConverter

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application you want to get.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetConfigurationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that includes the configuration profile you
    # want to get.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The ID of the configuration profile that you want to get.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationProfileId"}

    define_shape_methods
  end

  class GetConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application to get. Specify either the application name or the
    # application ID.
    member application : ::String, "Application", ignore_serialize: true, required: true, http: {location: :label, wire: "Application"}

    # **Required.**
    # The environment to get. Specify either the environment name or the
    # environment ID.
    member environment : ::String, "Environment", ignore_serialize: true, required: true, http: {location: :label, wire: "Environment"}

    # **Required.**
    # The configuration to get. Specify either the configuration name or the
    # configuration ID.
    member configuration : ::String, "Configuration", ignore_serialize: true, required: true, http: {location: :label, wire: "Configuration"}

    # **Required.**
    # The clientId parameter in the following command is a unique,
    # user-specified ID to identify the client for the configuration. This
    # ID enables AppConfig to deploy the configuration in intervals, as
    # defined in the deployment strategy.
    member client_id : ::String, "ClientId", ignore_serialize: true, required: true, http: {location: :query, wire: "client_id"}

    # The configuration version returned in the most recent GetConfiguration
    # response.
    #
    # **Important:**
    #
    # AppConfig uses the value of the `ClientConfigurationVersion` parameter
    # to identify the configuration version on your clients. If you don’t
    # send `ClientConfigurationVersion` with each call to GetConfiguration,
    # your clients receive the current configuration. You are charged each
    # time your clients receive a configuration.
    #
    # To avoid excess charges, we recommend you use the
    # [StartConfigurationSession](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/StartConfigurationSession.html)
    # and
    # [GetLatestConfiguration](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/GetLatestConfiguration.html)
    # APIs, which track the client configuration version on your behalf. If
    # you choose to continue using GetConfiguration, we recommend that you
    # include the `ClientConfigurationVersion` value with every call to
    # GetConfiguration. The value to use for `ClientConfigurationVersion`
    # comes from the `ConfigurationVersion` attribute returned by
    # GetConfiguration when there is new or updated data, and should be
    # saved for subsequent calls to GetConfiguration.
    #
    # For more information about working with configurations, see
    # [Retrieving feature flags and configuration data in
    # AppConfig](http://docs.aws.amazon.com/appconfig/latest/userguide/retrieving-feature-flags.html)
    # in the *AppConfig User Guide*.
    member client_configuration_version : ::String, "ClientConfigurationVersion", ignore_serialize: true, http: {location: :query, wire: "client_configuration_version"}

    define_shape_methods
  end

  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that includes the deployment you want to
    # get.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The ID of the environment that includes the deployment you want to
    # get.
    member environment_id : ::String, "EnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentId"}

    # **Required.**
    # The sequence number of the deployment.
    member deployment_number : ::Int32, "DeploymentNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentNumber"}

    define_shape_methods
  end

  class GetDeploymentStrategyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment strategy to get.
    member deployment_strategy_id : ::String, "DeploymentStrategyId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentStrategyId"}

    define_shape_methods
  end

  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application that includes the environment you want to
    # get.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The ID of the environment that you want to get.
    member environment_id : ::String, "EnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentId"}

    define_shape_methods
  end

  class GetExperimentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    define_shape_methods
  end

  class GetExperimentRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    # **Required.**
    # The run number to retrieve.
    member run : ::Int32, "Run", ignore_serialize: true, required: true, http: {location: :label, wire: "Run"}

    define_shape_methods
  end

  class GetExtensionAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The extension association ID to get.
    member extension_association_id : ::String, "ExtensionAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ExtensionAssociationId"}

    define_shape_methods
  end

  class GetExtensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    member extension_identifier : ::String, "ExtensionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExtensionIdentifier"}

    # The extension version number. If no version number was defined,
    # AppConfig uses the highest version.
    member version_number : ::Int32, "VersionNumber", ignore_serialize: true, http: {location: :query, wire: "version_number"}

    define_shape_methods
  end

  class GetHostedConfigurationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The configuration profile ID.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationProfileId"}

    # **Required.**
    # The version.
    member version_number : ::Int32, "VersionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "VersionNumber"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::GrowthType, GrowthType,
    {Linear, "LINEAR", ""},
    {Exponential, "EXPONENTIAL", ""},
  )

  class HostedConfigurationVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, http: {location: :header, wire: "Application-Id"}

    # The configuration profile ID.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, http: {location: :header, wire: "Configuration-Profile-Id"}

    # The configuration version.
    member version_number : ::Int32, "VersionNumber", default: 0, ignore_serialize: true, http: {location: :header, wire: "Version-Number"}

    # A description of the configuration.
    member description : ::String, "Description", ignore_serialize: true, http: {location: :header, wire: "Description"}

    # The content of the configuration or the configuration data.
    member content : ::Bytes, "Content", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # A standard MIME type describing the format of the configuration
    # content. For more information, see
    # [Content-Type](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17).
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # A user-defined label for an AppConfig hosted configuration version.
    member version_label : ::String, "VersionLabel", ignore_serialize: true, http: {location: :header, wire: "VersionLabel"}

    # The Amazon Resource Name of the Key Management Service key that was
    # used to encrypt this specific version of the configuration data in the
    # AppConfig hosted configuration store.
    member kms_key_arn : ::String, "KmsKeyArn", ignore_serialize: true, http: {location: :header, wire: "KmsKeyArn"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", configuration_profile_id="
      @configuration_profile_id.inspect(io)
      io << ", version_number="
      @version_number.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", version_label="
      @version_label.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ">"
    end
  end

  # Information about the configuration.
  class HostedConfigurationVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application ID.
    member application_id : ::String, "ApplicationId"

    # The configuration profile ID.
    member configuration_profile_id : ::String, "ConfigurationProfileId"

    # The configuration version.
    member version_number : ::Int32, "VersionNumber", default: 0

    # A description of the configuration.
    member description : ::String, "Description"

    # A standard MIME type describing the format of the configuration
    # content. For more information, see
    # [Content-Type](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17).
    member content_type : ::String, "ContentType"

    # A user-defined label for an AppConfig hosted configuration version.
    member version_label : ::String, "VersionLabel"

    # The Amazon Resource Name of the Key Management Service key that was
    # used to encrypt this specific version of the configuration data in the
    # AppConfig hosted configuration store.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  class HostedConfigurationVersions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The elements from this collection.
    member items : ::Array(AWS::AppConfig::HostedConfigurationVersionSummary), "Items"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an internal failure in the AppConfig service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Detailed information about the bad request exception error when creating
  # a hosted configuration version.
  class InvalidConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The invalid or out-of-range validation constraint in your JSON schema
    # that failed validation.
    member constraint : ::String, "Constraint"

    # Location of the validation constraint in the configuration JSON schema
    # that failed validation.
    member location : ::String, "Location"

    # The reason for an invalid configuration error.
    member reason : ::String, "Reason"

    # The type of error for an invalid configuration.
    member type_ : ::String, "Type"

    # Details about an error with Lambda when a synchronous extension
    # experiences an error during an invocation.
    member value : ::String, "Value"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list. Next token is a pagination token generated
    # by AppConfig to describe what page the previous List call ended on.
    # For the first List request, the nextToken should not be set. On
    # subsequent calls, the nextToken parameter should be set to the
    # previous responses nextToken value. Use this token to get the next set
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListConfigurationProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # A filter based on the type of configurations that the configuration
    # profile contains. A configuration can be a feature flag or a freeform
    # configuration.
    member type_ : ::String, "Type", ignore_serialize: true, http: {location: :query, wire: "type"}

    define_shape_methods
  end

  class ListDeploymentStrategiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "EnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentId"}

    # The maximum number of items that may be returned for this call. If
    # there are items that have not yet been returned, the response will
    # include a non-null `NextToken` that you can provide in a subsequent
    # call to get the next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # The token returned by a prior call to this operation indicating the
    # next set of results to be returned. If not specified, the operation
    # will return the first set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListExperimentDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The application ID or name to filter results.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, http: {location: :query, wire: "application_identifier"}

    # The configuration profile ID or name to filter results.
    member configuration_profile_identifier : ::String, "ConfigurationProfileIdentifier", ignore_serialize: true, http: {location: :query, wire: "configuration_profile_identifier"}

    # The environment ID or name to filter results.
    member environment_identifier : ::String, "EnvironmentIdentifier", ignore_serialize: true, http: {location: :query, wire: "environment_identifier"}

    # A filter for the experiment definition status.
    member status : (AWS::AppConfig::ExperimentDefinitionStatus | ::String), "Status", converter: AWS::AppConfig::Converters::ExperimentDefinitionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of items to return for this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list from a previously truncated response.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListExperimentRunEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    # **Required.**
    # The run number.
    member run : ::Int32, "Run", ignore_serialize: true, required: true, http: {location: :label, wire: "Run"}

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list from a previously truncated response.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListExperimentRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list from a previously truncated response.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # A filter for the experiment run status.
    member status : (AWS::AppConfig::ExperimentRunStatus | ::String), "Status", converter: AWS::AppConfig::Converters::ExperimentRunStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListExtensionAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of an application, configuration profile, or environment.
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, http: {location: :query, wire: "resource_identifier"}

    # The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    member extension_identifier : ::String, "ExtensionIdentifier", ignore_serialize: true, http: {location: :query, wire: "extension_identifier"}

    # The version number for the extension defined in the association.
    member extension_version_number : ::Int32, "ExtensionVersionNumber", ignore_serialize: true, http: {location: :query, wire: "extension_version_number"}

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list. Use this token to get the next set of
    # results or pass null to get the first set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    define_shape_methods
  end

  class ListExtensionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # The extension name.
    member name : ::String, "Name", ignore_serialize: true, http: {location: :query, wire: "name"}

    define_shape_methods
  end

  class ListHostedConfigurationVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The configuration profile ID.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationProfileId"}

    # The maximum number of items to return for this call. If `MaxResults`
    # is not provided in the call, AppConfig returns the maximum of 50. The
    # call also returns a token that you can specify in a subsequent call to
    # get the next set of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max_results"}

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next_token"}

    # An optional filter that can be used to specify the version label of an
    # AppConfig hosted configuration version. This parameter supports
    # filtering by prefix using a wildcard, for example "v2*". If you don't
    # specify an asterisk at the end of the value, only an exact match is
    # returned.
    member version_label : ::String, "VersionLabel", ignore_serialize: true, http: {location: :query, wire: "version_label"}

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  # Amazon CloudWatch alarms to monitor during the deployment process.
  class Monitor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) of the Amazon CloudWatch alarm.
    member alarm_arn : ::String, "AlarmArn", required: true

    # ARN of an Identity and Access Management (IAM) role for AppConfig to
    # monitor `AlarmArn`.
    member alarm_role_arn : ::String, "AlarmRoleArn"

    define_shape_methods
  end

  # A value such as an Amazon Resource Name (ARN) or an Amazon Simple
  # Notification Service topic entered in an extension when invoked.
  # Parameter values are specified in an extension association. For more
  # information about extensions, see [Extending
  # workflows](https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html)
  # in the *AppConfig User Guide*.
  class Parameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Information about the parameter.
    member description : ::String, "Description"

    # A parameter value must be specified in the extension association.
    member required : ::Bool, "Required", default: false

    # Indicates whether this parameter's value can be supplied at the
    # extension's action point instead of during extension association.
    # Dynamic parameters can't be marked `Required`.
    member dynamic : ::Bool, "Dynamic", default: false

    define_shape_methods
  end

  struct PayloadTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member measure : (AWS::AppConfig::BytesMeasure | ::String), "Measure", converter: AWS::AppConfig::Converters::BytesMeasure

    member limit : ::Float32, "Limit", converter: AWS::JSON::Float32Converter

    member size : ::Float32, "Size", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # The configuration size is too large.
  class PayloadTooLargeException < ServiceError
    json_error PayloadTooLargeExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::ReplicateTo, ReplicateTo,
    {None, "NONE", ""},
    {SsmDocument, "SSM_DOCUMENT", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The requested resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class ResourceTags
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata to assign to AppConfig resources. Tags help organize and
    # categorize your AppConfig resources. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of one more AppConfig resources exceeds the maximum allowed.
  # Verify that your environment doesn't exceed the following service
  # quotas:
  #
  # Applications: 100 max
  #
  # To resolve this issue, you can delete one or more resources and try
  # again. Or, you can request a quota increase. For more information about
  # quotas and to request an increase, see [Service quotas for
  # AppConfig](https://docs.aws.amazon.com/general/latest/gr/appconfig.html#limits_appconfig)
  # in the Amazon Web Services General Reference.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  class StartDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "EnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentId"}

    # **Required.**
    # The deployment strategy ID.
    member deployment_strategy_id : ::String, "DeploymentStrategyId", required: true

    # **Required.**
    # The configuration profile ID.
    member configuration_profile_id : ::String, "ConfigurationProfileId", required: true

    # **Required.**
    # The configuration version to deploy. If deploying an AppConfig hosted
    # configuration version, you can specify either the version number or
    # version label. For all other configurations, you must specify the
    # version number.
    member configuration_version : ::String, "ConfigurationVersion", required: true

    # A description of the deployment.
    member description : ::String, "Description"

    # Metadata to assign to the deployment. Tags help organize and
    # categorize your AppConfig resources. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "Tags"

    # The KMS key identifier (key ID, key alias, or key ARN). AppConfig uses
    # this ID to encrypt the configuration data using a customer managed
    # key.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    # A map of dynamic extension parameter names to values to pass to
    # associated extensions with `PRE_START_DEPLOYMENT` actions.
    member dynamic_extension_parameters : ::Hash(::String, ::String), "DynamicExtensionParameters"

    # The number of the latest deployment. Use this value to ensure that the
    # deployment starts from the expected state and to prevent conflicting
    # updates.
    member latest_deployment_number : ::Int32, "LatestDeploymentNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", environment_id="
      @environment_id.inspect(io)
      io << ", deployment_strategy_id="
      @deployment_strategy_id.inspect(io)
      io << ", configuration_profile_id="
      @configuration_profile_id.inspect(io)
      io << ", configuration_version="
      @configuration_version.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ", dynamic_extension_parameters="
      io << "[REDACTED]"
      io << ", latest_deployment_number="
      @latest_deployment_number.inspect(io)
      io << ">"
    end
  end

  class StartExperimentRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    # A description of this experiment run.
    member description : ::String, "Description"

    # The percentage of the target audience to expose to treatments. Set to
    # 0 to validate the experiment before exposing production users.
    member exposure_percentage : ::Float32, "ExposurePercentage", converter: AWS::JSON::Float32Converter

    # Treatment assignment overrides that assign specific entity IDs to
    # treatments directly, bypassing random assignment.
    member treatment_overrides : AWS::AppConfig::TreatmentOverrides::Type, "TreatmentOverrides", converter: AWS::AppConfig::TreatmentOverrides

    # The tags to assign to the experiment run.
    member tags : ::Hash(::String, ::String), "Tags"

    # The deployment parameters for the experiment run, including a KMS key
    # identifier for encryption.
    member deployment_parameters : AWS::AppConfig::DeploymentParameters, "DeploymentParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_identifier="
      @application_identifier.inspect(io)
      io << ", experiment_definition_identifier="
      @experiment_definition_identifier.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", exposure_percentage="
      @exposure_percentage.inspect(io)
      io << ", treatment_overrides="
      @treatment_overrides.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", deployment_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StopDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "EnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentId"}

    # **Required.**
    # The sequence number of the deployment.
    member deployment_number : ::Int32, "DeploymentNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentNumber"}

    # A Boolean that enables AppConfig to rollback a `COMPLETED` deployment
    # to the previous configuration version. This action moves the
    # deployment to a status of `REVERTED`.
    member allow_revert : ::Bool, "AllowRevert", ignore_serialize: true, http: {location: :header, wire: "Allow-Revert"}

    define_shape_methods
  end

  class StopExperimentRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    # **Required.**
    # The run number to stop.
    member run : ::Int32, "Run", ignore_serialize: true, required: true, http: {location: :label, wire: "Run"}

    # The result of the experiment run, including an executive summary and
    # reasons for or against launching.
    member result : AWS::AppConfig::ExperimentRunResult, "Result"

    # The deployment parameters for the stop operation.
    member deployment_parameters : AWS::AppConfig::DeploymentParameters, "DeploymentParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_identifier="
      @application_identifier.inspect(io)
      io << ", experiment_definition_identifier="
      @experiment_definition_identifier.inspect(io)
      io << ", run="
      @run.inspect(io)
      io << ", result="
      @result.inspect(io)
      io << ", deployment_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which to retrieve tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The key-value string map. The valid character set is [a-zA-Z+-=._:/].
    # The tag key can be up to 128 characters and must not start with
    # `aws:`. The tag value can be up to 256 characters.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  # Describes a treatment in an experiment, including its traffic allocation
  # weight and feature flag value.
  class Treatment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The traffic allocation weight for this treatment.
    member weight : ::Float32, "Weight", default: 0.0_f32, converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The feature flag value served to users assigned to this treatment.
    member flag_value : AWS::AppConfig::FlagValue, "FlagValue", required: true

    # The unique key that identifies this treatment.
    member key : ::String, "Key"

    # A description of the treatment.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Input structure for defining a treatment when creating or updating an
  # experiment definition.
  class TreatmentInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The traffic allocation weight for this treatment.
    member weight : ::Float32, "Weight", default: 0.0_f32, converter: AWS::JSON::Float32Converter, required: true

    # **Required.**
    # The feature flag value to serve to users assigned to this treatment.
    member flag_value : AWS::AppConfig::FlagValue, "FlagValue", required: true

    # A description of the treatment.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Treatment assignment overrides that assign specific entity IDs to
  # treatments, bypassing random assignment.
  module TreatmentOverrides
    module Readers
      define_variant_readers(
        {as_inline, Variants::Inline, ::Hash(::String, ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A map of entity IDs to treatment keys. Each entry assigns the
      # specified entity to the specified treatment, bypassing random
      # assignment.
      class Inline
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_inline, ::Hash(::String, ::String))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => ::String
          pull.read_object do |__key|
            h[__key] = ::String.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Inline | Unknown

    define_variant_factories(
      {inline, Inline, ::Hash(::String, ::String)},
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
                 when "Inline" then Variants::Inline.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TreatmentOverrides",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TreatmentOverrides",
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
              in Variants::Inline then "Inline"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppConfig::TreatmentOverrides::Unknown"))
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
        pull.read_array { arr << ::AWS::AppConfig::TreatmentOverrides.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppConfig::TreatmentOverrides.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppConfig::TreatmentOverrides.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppConfig::TreatmentOverrides.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::TriggeredBy, TriggeredBy,
    {User, "USER", ""},
    {Appconfig, "APPCONFIG", ""},
    {CloudwatchAlarm, "CLOUDWATCH_ALARM", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which to remove tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys to delete.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A parameter to configure deletion protection. Deletion protection
    # prevents a user from deleting a configuration profile or an
    # environment if AppConfig has called either
    # [GetLatestConfiguration](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html)
    # or for the configuration profile or from the environment during the
    # specified interval. The default interval for
    # `ProtectionPeriodInMinutes` is 60.
    member deletion_protection : AWS::AppConfig::DeletionProtectionSettings, "DeletionProtection"

    # The configuration for vended metrics in the account.
    member vended_metrics : AWS::AppConfig::VendedMetricsSettings, "VendedMetrics"

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The name of the application.
    member name : ::String, "Name"

    # A description of the application.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateConfigurationProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The ID of the configuration profile.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationProfileId"}

    # The name of the configuration profile.
    member name : ::String, "Name"

    # A description of the configuration profile.
    member description : ::String, "Description"

    # The ARN of an IAM role with permission to access the configuration at
    # the specified `LocationUri`.
    #
    # **Important:**
    #
    # A retrieval role ARN is not required for configurations stored in
    # CodePipeline or the AppConfig hosted configuration store. It is
    # required for all other sources that store your configuration.
    member retrieval_role_arn : ::String, "RetrievalRoleArn"

    # A list of methods for validating the configuration.
    member validators : ::Array(AWS::AppConfig::Validator), "Validators"

    # The identifier for a Key Management Service key to encrypt new
    # configuration data versions in the AppConfig hosted configuration
    # store. This attribute is only used for `hosted` configuration types.
    # The identifier can be an KMS key ID, alias, or the Amazon Resource
    # Name (ARN) of the key ID or alias. To encrypt data managed in other
    # configuration stores, see the documentation for how to specify an KMS
    # key for that particular service.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", configuration_profile_id="
      @configuration_profile_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", retrieval_role_arn="
      @retrieval_role_arn.inspect(io)
      io << ", validators="
      io << "[REDACTED]"
      io << ", kms_key_identifier="
      @kms_key_identifier.inspect(io)
      io << ">"
    end
  end

  class UpdateDeploymentStrategyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The deployment strategy ID.
    member deployment_strategy_id : ::String, "DeploymentStrategyId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentStrategyId"}

    # A description of the deployment strategy.
    member description : ::String, "Description"

    # Total amount of time for a deployment to last.
    member deployment_duration_in_minutes : ::Int32, "DeploymentDurationInMinutes"

    # The amount of time that AppConfig monitors for alarms before
    # considering the deployment to be complete and no longer eligible for
    # automatic rollback.
    member final_bake_time_in_minutes : ::Int32, "FinalBakeTimeInMinutes"

    # The percentage of targets to receive a deployed configuration during
    # each interval.
    member growth_factor : ::Float32, "GrowthFactor", converter: AWS::JSON::Float32Converter

    # The algorithm used to define how percentage grows over time. AppConfig
    # supports the following growth types:
    #
    # **Linear**: For this type, AppConfig processes the deployment by
    # increments of the growth factor evenly distributed over the deployment
    # time. For example, a linear deployment that uses a growth factor of 20
    # initially makes the configuration available to 20 percent of the
    # targets. After 1/5th of the deployment time has passed, the system
    # updates the percentage to 40 percent. This continues until 100% of the
    # targets are set to receive the deployed configuration.
    #
    # **Exponential**: For this type, AppConfig processes the deployment
    # exponentially using the following formula: `G*(2^N)`. In this formula,
    # `G` is the growth factor specified by the user and `N` is the number
    # of steps until the configuration is deployed to all targets. For
    # example, if you specify a growth factor of 2, then the system rolls
    # out the configuration as follows:
    #
    # `2*(2^0)`
    #
    # `2*(2^1)`
    #
    # `2*(2^2)`
    #
    # Expressed numerically, the deployment rolls out as follows: 2% of the
    # targets, 4% of the targets, 8% of the targets, and continues until the
    # configuration has been deployed to all targets.
    member growth_type : (AWS::AppConfig::GrowthType | ::String), "GrowthType", converter: AWS::AppConfig::Converters::GrowthType

    define_shape_methods
  end

  class UpdateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The environment ID.
    member environment_id : ::String, "EnvironmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentId"}

    # The name of the environment.
    member name : ::String, "Name"

    # A description of the environment.
    member description : ::String, "Description"

    # Amazon CloudWatch alarms to monitor during the deployment process.
    member monitors : ::Array(AWS::AppConfig::Monitor), "Monitors"

    define_shape_methods
  end

  class UpdateExperimentDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    # The updated list of treatments to evaluate during the experiment. Each
    # treatment defines a distinct variation compared to the control.
    member treatments : ::Array(AWS::AppConfig::TreatmentInput), "Treatments"

    # An updated control treatment.
    member control : AWS::AppConfig::TreatmentInput, "Control"

    # An updated hypothesis.
    member hypothesis : ::String, "Hypothesis"

    # An updated audience rule.
    member audience_rule : ::String, "AudienceRule"

    # An updated audience description.
    member audience_description : ::String, "AudienceDescription"

    # Updated launch criteria.
    member launch_criteria : ::String, "LaunchCriteria"

    define_shape_methods
  end

  class UpdateExperimentRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or name.
    member application_identifier : ::String, "ApplicationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationIdentifier"}

    # **Required.**
    # The experiment definition ID or name.
    member experiment_definition_identifier : ::String, "ExperimentDefinitionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExperimentDefinitionIdentifier"}

    # **Required.**
    # The run number to update.
    member run : ::Int32, "Run", ignore_serialize: true, required: true, http: {location: :label, wire: "Run"}

    # An updated description for the experiment run.
    member description : ::String, "Description"

    # The new exposure percentage. This value can only be increased from the
    # current setting.
    member exposure_percentage : ::Float32, "ExposurePercentage", converter: AWS::JSON::Float32Converter

    # The updated treatment assignment overrides that assign specific entity
    # IDs to treatments, bypassing random assignment.
    member treatment_overrides : AWS::AppConfig::TreatmentOverrides::Type, "TreatmentOverrides", converter: AWS::AppConfig::TreatmentOverrides

    # The updated deployment parameters for the experiment run.
    member deployment_parameters : AWS::AppConfig::DeploymentParameters, "DeploymentParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_identifier="
      @application_identifier.inspect(io)
      io << ", experiment_definition_identifier="
      @experiment_definition_identifier.inspect(io)
      io << ", run="
      @run.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", exposure_percentage="
      @exposure_percentage.inspect(io)
      io << ", treatment_overrides="
      @treatment_overrides.inspect(io)
      io << ", deployment_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateExtensionAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The system-generated ID for the association.
    member extension_association_id : ::String, "ExtensionAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ExtensionAssociationId"}

    # The parameter names and values defined in the extension.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  class UpdateExtensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name, the ID, or the Amazon Resource Name (ARN) of the extension.
    member extension_identifier : ::String, "ExtensionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExtensionIdentifier"}

    # Information about the extension.
    member description : ::String, "Description"

    # The actions defined in the extension.
    member actions : ::Hash((AWS::AppConfig::ActionPoint | ::String), ::Array(AWS::AppConfig::Action)), "Actions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::AppConfig::ActionPoint, AWS::JSON::IdentityConverter(::Array(AWS::AppConfig::Action)))

    # One or more parameters for the actions called by the extension.
    member parameters : ::Hash(::String, AWS::AppConfig::Parameter), "Parameters"

    # The extension version number.
    member version_number : ::Int32, "VersionNumber"

    define_shape_methods
  end

  class ValidateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The configuration profile ID.
    member configuration_profile_id : ::String, "ConfigurationProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationProfileId"}

    # **Required.**
    # The version of the configuration to validate.
    member configuration_version : ::String, "ConfigurationVersion", ignore_serialize: true, required: true, http: {location: :query, wire: "configuration_version"}

    define_shape_methods
  end

  # A validator provides a syntactic or semantic check to ensure the
  # configuration that you want to deploy functions as intended. To validate
  # your application configuration data, you provide a schema or an Amazon
  # Web Services Lambda function that runs against the configuration. The
  # configuration deployment or update can only proceed when the
  # configuration data is valid. For more information, see [About
  # validators](https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-creating-configuration-profile.html#appconfig-creating-configuration-and-profile-validators)
  # in the *AppConfig User Guide*.
  class Validator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # AppConfig supports validators of type `JSON_SCHEMA` and `LAMBDA`
    member type_ : (AWS::AppConfig::ValidatorType | ::String), "Type", converter: AWS::AppConfig::Converters::ValidatorType, required: true

    # **Required.**
    # Either the JSON Schema content or the Amazon Resource Name (ARN) of an
    # Lambda function.
    member content : ::String, "Content", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfig::ValidatorType, ValidatorType,
    {JsonSchema, "JSON_SCHEMA", ""},
    {Lambda, "LAMBDA", ""},
  )

  # The configuration settings for vended metrics in your AppConfig account.
  class VendedMetricsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether vended metrics are enabled for the account.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end
end
