require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::B2bi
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

  # A structure that contains advanced options for EDI processing.
  # Currently, only X12 advanced options are supported.
  class AdvancedOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains X12-specific advanced options, such as split
    # options for processing X12 EDI files.
    member x12 : AWS::B2bi::X12AdvancedOptions, "x12"

    define_shape_methods
  end

  # A capability object. Currently, only EDI (electronic data interchange)
  # capabilities are supported. A trading capability contains the information
  # required to transform incoming EDI documents into JSON or XML outputs.
  module CapabilityConfiguration
    module Readers
      define_variant_readers(
        {as_edi, Variants::Edi, AWS::B2bi::EdiConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An EDI (electronic data interchange) configuration object.
      class Edi
        getter value : AWS::B2bi::EdiConfiguration

        def initialize(@value : AWS::B2bi::EdiConfiguration)
        end

        include Readers
        override_variant_reader(as_edi, AWS::B2bi::EdiConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::EdiConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Edi | Unknown

    define_variant_factories(
      {edi, Edi, AWS::B2bi::EdiConfiguration},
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
                 when "edi" then Variants::Edi.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CapabilityConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CapabilityConfiguration",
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
              in Variants::Edi then "edi"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::CapabilityConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::CapabilityConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::CapabilityConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::CapabilityConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::CapabilityConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::CapabilityDirection, CapabilityDirection,
    {Inbound, "INBOUND", ""},
    {Outbound, "OUTBOUND", ""},
  )

  # Contains the details for an Outbound EDI capability.
  class CapabilityOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains the outbound EDI options.
    member outbound_edi : AWS::B2bi::OutboundEdiOptions::Type, "outboundEdi", converter: AWS::B2bi::OutboundEdiOptions

    # A structure that contains the inbound EDI options for the capability.
    member inbound_edi : AWS::B2bi::InboundEdiOptions, "inboundEdi"

    define_shape_methods
  end

  # Returns the capability summary details. A trading capability contains
  # the information required to transform incoming EDI documents into JSON
  # or XML outputs.
  class CapabilitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a system-assigned unique identifier for the capability.
    member capability_id : ::String, "capabilityId", required: true

    # **Required.**
    # The display name of the capability.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the type of the capability. Currently, only `edi` is
    # supported.
    member type_ : (AWS::B2bi::CapabilityType | ::String), "type", converter: AWS::B2bi::Converters::CapabilityType, required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the capability.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns a timestamp that identifies the most recent date and time that
    # the capability was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::CapabilityType, CapabilityType,
    {Edi, "edi", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # A conflict exception is thrown when you attempt to delete a resource
  # (such as a profile or a capability) that is being used by other
  # resources.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Describes the input for an outbound transformation.
  class ConversionSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format for the input file: either JSON or XML.
    member file_format : (AWS::B2bi::ConversionSourceFormat | ::String), "fileFormat", converter: AWS::B2bi::Converters::ConversionSourceFormat, required: true

    # **Required.**
    # File to be converted
    member input_file : AWS::B2bi::InputFileSource::Type, "inputFile", converter: AWS::B2bi::InputFileSource, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::ConversionSourceFormat, ConversionSourceFormat,
    {Json, "JSON", ""},
    {Xml, "XML", ""},
  )

  # Provide a sample of what the output of the transformation should look
  # like.
  class ConversionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Currently, only X12 format is supported.
    member file_format : (AWS::B2bi::ConversionTargetFormat | ::String), "fileFormat", converter: AWS::B2bi::Converters::ConversionTargetFormat, required: true

    # A structure that contains the formatting details for the conversion
    # target.
    member format_details : AWS::B2bi::ConversionTargetFormatDetails::Type, "formatDetails", converter: AWS::B2bi::ConversionTargetFormatDetails

    # Customer uses this to provide a sample on what should file look like
    # after conversion X12 EDI use case around this would be discovering the
    # file syntax
    member output_sample_file : AWS::B2bi::OutputSampleFileSource::Type, "outputSampleFile", converter: AWS::B2bi::OutputSampleFileSource

    member advanced_options : AWS::B2bi::AdvancedOptions, "advancedOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::ConversionTargetFormat, ConversionTargetFormat,
    {X12, "X12", ""},
  )

  # Contains a structure describing the X12 details for the conversion target.
  module ConversionTargetFormatDetails
    module Readers
      define_variant_readers(
        {as_x12, Variants::X12, AWS::B2bi::X12Details},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class X12
        getter value : AWS::B2bi::X12Details

        def initialize(@value : AWS::B2bi::X12Details)
        end

        include Readers
        override_variant_reader(as_x12, AWS::B2bi::X12Details)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::X12Details.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::X12 | Unknown

    define_variant_factories(
      {x12, X12, AWS::B2bi::X12Details},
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
                 when "x12" then Variants::X12.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConversionTargetFormatDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConversionTargetFormatDetails",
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
              in Variants::X12 then "x12"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::ConversionTargetFormatDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::ConversionTargetFormatDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::ConversionTargetFormatDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::ConversionTargetFormatDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::ConversionTargetFormatDetails.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the capability, used to identify it.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies the type of the capability. Currently, only `edi` is
    # supported.
    member type_ : (AWS::B2bi::CapabilityType | ::String), "type", converter: AWS::B2bi::Converters::CapabilityType, required: true

    # **Required.**
    # Specifies a structure that contains the details for a capability.
    member configuration : AWS::B2bi::CapabilityConfiguration::Type, "configuration", converter: AWS::B2bi::CapabilityConfiguration, required: true

    # Specifies one or more locations in Amazon S3, each specifying an EDI
    # document that can be used with this capability. Each item contains the
    # name of the bucket and the key, to identify the document's location.
    member instructions_documents : ::Array(AWS::B2bi::S3Location), "instructionsDocuments"

    # Reserved for future use.
    member client_token : ::String, "clientToken"

    # Specifies the key-value pairs assigned to ARNs that you can use to
    # group and search for resources by type. You can attach this metadata
    # to resources (capabilities, partnerships, and so on) for any purpose.
    member tags : ::Array(AWS::B2bi::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a system-assigned unique identifier for the capability.
    member capability_id : ::String, "capabilityId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member capability_arn : ::String, "capabilityArn", required: true

    # **Required.**
    # Returns the name of the capability used to identify it.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the type of the capability. Currently, only `edi` is
    # supported.
    member type_ : (AWS::B2bi::CapabilityType | ::String), "type", converter: AWS::B2bi::Converters::CapabilityType, required: true

    # **Required.**
    # Returns a structure that contains the details for a capability.
    member configuration : AWS::B2bi::CapabilityConfiguration::Type, "configuration", converter: AWS::B2bi::CapabilityConfiguration, required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the capability.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns one or more locations in Amazon S3, each specifying an EDI
    # document that can be used with this capability. Each item contains the
    # name of the bucket and the key, to identify the document's location.
    member instructions_documents : ::Array(AWS::B2bi::S3Location), "instructionsDocuments"

    define_shape_methods
  end

  class CreatePartnershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique, system-generated identifier for the profile
    # connected to this partnership.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Specifies a descriptive name for the partnership.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies the email address associated with this trading partner.
    member email : ::String, "email", required: true

    # Specifies the phone number associated with the partnership.
    member phone : ::String, "phone"

    # **Required.**
    # Specifies a list of the capabilities associated with this partnership.
    member capabilities : ::Array(::String), "capabilities", required: true

    # Specify the structure that contains the details for the associated
    # capabilities.
    member capability_options : AWS::B2bi::CapabilityOptions, "capabilityOptions"

    # Reserved for future use.
    member client_token : ::String, "clientToken"

    # Specifies the key-value pairs assigned to ARNs that you can use to
    # group and search for resources by type. You can attach this metadata
    # to resources (capabilities, partnerships, and so on) for any purpose.
    member tags : ::Array(AWS::B2bi::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", capability_options="
      @capability_options.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePartnershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for the profile
    # connected to this partnership.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Returns the unique, system-generated identifier for a partnership.
    member partnership_id : ::String, "partnershipId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member partnership_arn : ::String, "partnershipArn", required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the partnership.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns a descriptive name for the partnership.
    member name : ::String, "name"

    # Returns the email address associated with this trading partner.
    member email : ::String, "email"

    # Returns the phone number associated with the partnership.
    member phone : ::String, "phone"

    # Returns one or more capabilities associated with this partnership.
    member capabilities : ::Array(::String), "capabilities"

    # Returns the structure that contains the details for the associated
    # capabilities.
    member capability_options : AWS::B2bi::CapabilityOptions, "capabilityOptions"

    # Returns the unique, system-generated identifier for a trading partner.
    member trading_partner_id : ::String, "tradingPartnerId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", partnership_id="
      @partnership_id.inspect(io)
      io << ", partnership_arn="
      @partnership_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", capability_options="
      @capability_options.inspect(io)
      io << ", trading_partner_id="
      @trading_partner_id.inspect(io)
      io << ">"
    end
  end

  class CreateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the profile.
    member name : ::String, "name", required: true

    # Specifies the email address associated with this customer profile.
    member email : ::String, "email"

    # **Required.**
    # Specifies the phone number associated with the profile.
    member phone : ::String, "phone", required: true

    # **Required.**
    # Specifies the name for the business associated with this profile.
    member business_name : ::String, "businessName", required: true

    # **Required.**
    # Specifies whether or not logging is enabled for this profile.
    member logging : (AWS::B2bi::Logging | ::String), "logging", converter: AWS::B2bi::Converters::Logging, required: true

    # Reserved for future use.
    member client_token : ::String, "clientToken"

    # Specifies the key-value pairs assigned to ARNs that you can use to
    # group and search for resources by type. You can attach this metadata
    # to resources (capabilities, partnerships, and so on) for any purpose.
    member tags : ::Array(AWS::B2bi::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ", business_name="
      @business_name.inspect(io)
      io << ", logging="
      @logging.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for the profile.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for the profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # Returns the name of the profile, used to identify it.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the name for the business associated with this profile.
    member business_name : ::String, "businessName", required: true

    # **Required.**
    # Returns the phone number associated with the profile.
    member phone : ::String, "phone", required: true

    # **Required.**
    # Returns a timestamp representing the time the profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns the email address associated with this customer profile.
    member email : ::String, "email"

    # Returns whether or not logging is turned on for this profile.
    member logging : (AWS::B2bi::Logging | ::String), "logging", converter: AWS::B2bi::Converters::Logging

    # Returns the name of the logging group.
    member log_group_name : ::String, "logGroupName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", business_name="
      @business_name.inspect(io)
      io << ", phone="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", logging="
      @logging.inspect(io)
      io << ", log_group_name="
      @log_group_name.inspect(io)
      io << ">"
    end
  end

  class CreateStarterMappingTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify the location of the sample EDI file that is used to generate
    # the mapping template.
    member output_sample_location : AWS::B2bi::S3Location, "outputSampleLocation"

    # **Required.**
    # Specify the format for the mapping template: either JSONATA or XSLT.
    member mapping_type : (AWS::B2bi::MappingType | ::String), "mappingType", converter: AWS::B2bi::Converters::MappingType, required: true

    # **Required.**
    # Describes the details needed for generating the template. Specify the
    # X12 transaction set and version for which the template is used:
    # currently, we only support X12.
    member template_details : AWS::B2bi::TemplateDetails::Type, "templateDetails", converter: AWS::B2bi::TemplateDetails, required: true

    define_shape_methods
  end

  class CreateStarterMappingTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a string that represents the mapping template.
    member mapping_template : ::String, "mappingTemplate", required: true

    define_shape_methods
  end

  class CreateTransformerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the transformer, used to identify it.
    member name : ::String, "name", required: true

    # Reserved for future use.
    member client_token : ::String, "clientToken"

    # Specifies the key-value pairs assigned to ARNs that you can use to
    # group and search for resources by type. You can attach this metadata
    # to resources (capabilities, partnerships, and so on) for any purpose.
    member tags : ::Array(AWS::B2bi::Tag), "tags"

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Specifies that the currently supported file formats for EDI
    # transformations are `JSON` and `XML`.
    member file_format : (AWS::B2bi::FileFormat | ::String), "fileFormat", converter: AWS::B2bi::Converters::FileFormat

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Specifies the mapping template for the transformer. This template is
    # used to map the parsed EDI file using JSONata or XSLT.
    #
    # **Note:**
    #
    # This parameter is available for backwards compatibility. Use the
    # [Mapping](https://docs.aws.amazon.com/b2bi/latest/APIReference/API_Mapping.html)
    # data type instead.
    member mapping_template : ::String, "mappingTemplate"

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Specifies the details for the EDI standard that is being used for the
    # transformer. Currently, only X12 is supported. X12 is a set of
    # standards and corresponding messages that define specific business
    # documents.
    member edi_type : AWS::B2bi::EdiType::Type, "ediType", converter: AWS::B2bi::EdiType

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Specifies a sample EDI document that is used by a transformer as a
    # guide for processing the EDI data.
    member sample_document : ::String, "sampleDocument"

    # Specify the `InputConversion` object, which contains the format
    # options for the inbound transformation.
    member input_conversion : AWS::B2bi::InputConversion, "inputConversion"

    # Specify the structure that contains the mapping template and its
    # language (either XSLT or JSONATA).
    member mapping : AWS::B2bi::Mapping, "mapping"

    # A structure that contains the `OutputConversion` object, which
    # contains the format options for the outbound transformation.
    member output_conversion : AWS::B2bi::OutputConversion, "outputConversion"

    # Specify a structure that contains the Amazon S3 bucket and an array of
    # the corresponding keys used to identify the location for your sample
    # documents.
    member sample_documents : AWS::B2bi::SampleDocuments, "sampleDocuments"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTransformerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member transformer_arn : ::String, "transformerArn", required: true

    # **Required.**
    # Returns the name of the transformer, used to identify it.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the state of the newly created transformer. The transformer
    # can be either `active` or `inactive`. For the transformer to be used
    # in a capability, its status must `active`.
    member status : (AWS::B2bi::TransformerStatus | ::String), "status", converter: AWS::B2bi::Converters::TransformerStatus, required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the transformer.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns that the currently supported file formats for EDI
    # transformations are `JSON` and `XML`.
    member file_format : (AWS::B2bi::FileFormat | ::String), "fileFormat", default: AWS::B2bi::FileFormat::NotUsed, converter: AWS::B2bi::Converters::FileFormat

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns the mapping template for the transformer. This template is
    # used to map the parsed EDI file using JSONata or XSLT.
    member mapping_template : ::String, "mappingTemplate", default: "NOT_USED"

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns the details for the EDI standard that is being used for the
    # transformer. Currently, only X12 is supported. X12 is a set of
    # standards and corresponding messages that define specific business
    # documents.
    member edi_type : AWS::B2bi::EdiType::Type, "ediType", converter: AWS::B2bi::EdiType

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns a sample EDI document that is used by a transformer as a guide
    # for processing the EDI data.
    member sample_document : ::String, "sampleDocument"

    # Returns the `InputConversion` object, which contains the format
    # options for the inbound transformation.
    member input_conversion : AWS::B2bi::InputConversion, "inputConversion"

    # Returns the structure that contains the mapping template and its
    # language (either XSLT or JSONATA).
    member mapping : AWS::B2bi::Mapping, "mapping"

    # Returns the `OutputConversion` object, which contains the format
    # options for the outbound transformation.
    member output_conversion : AWS::B2bi::OutputConversion, "outputConversion"

    # Returns a structure that contains the Amazon S3 bucket and an array of
    # the corresponding keys used to identify the location for your sample
    # documents.
    member sample_documents : AWS::B2bi::SampleDocuments, "sampleDocuments"

    define_shape_methods
  end

  class DeleteCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies a system-assigned unique identifier for the capability.
    member capability_id : ::String, "capabilityId", required: true

    define_shape_methods
  end

  class DeletePartnershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique, system-generated identifier for a partnership.
    member partnership_id : ::String, "partnershipId", required: true

    define_shape_methods
  end

  class DeleteProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique, system-generated identifier for the profile.
    member profile_id : ::String, "profileId", required: true

    define_shape_methods
  end

  class DeleteTransformerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    define_shape_methods
  end

  # Specifies the details for the EDI (electronic data interchange)
  # transformation.
  class EdiConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the type of the capability. Currently, only `edi` is
    # supported.
    member type_ : AWS::B2bi::EdiType::Type, "type", converter: AWS::B2bi::EdiType, required: true

    # **Required.**
    # Contains the Amazon S3 bucket and prefix for the location of the input
    # file, which is contained in an `S3Location` object.
    member input_location : AWS::B2bi::S3Location, "inputLocation", required: true

    # **Required.**
    # Contains the Amazon S3 bucket and prefix for the location of the
    # output file, which is contained in an `S3Location` object.
    member output_location : AWS::B2bi::S3Location, "outputLocation", required: true

    # **Required.**
    # Returns the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    # Specifies whether this is capability is for inbound or outbound
    # transformations.
    member capability_direction : (AWS::B2bi::CapabilityDirection | ::String), "capabilityDirection", converter: AWS::B2bi::Converters::CapabilityDirection

    define_shape_methods
  end

  # Specifies the details for the EDI standard that is being used for the
  # transformer. Currently, only X12 is supported. X12 is a set of standards
  # and corresponding messages that define specific business documents.
  module EdiType
    module Readers
      define_variant_readers(
        {as_x12_details, Variants::X12Details, AWS::B2bi::X12Details},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Returns the details for the EDI standard that is being used for the
      # transformer. Currently, only X12 is supported. X12 is a set of
      # standards and corresponding messages that define specific business
      # documents.
      class X12Details
        getter value : AWS::B2bi::X12Details

        def initialize(@value : AWS::B2bi::X12Details)
        end

        include Readers
        override_variant_reader(as_x12_details, AWS::B2bi::X12Details)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::X12Details.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::X12Details | Unknown

    define_variant_factories(
      {x12_details, X12Details, AWS::B2bi::X12Details},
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
                 when "x12Details" then Variants::X12Details.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EdiType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EdiType",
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
              in Variants::X12Details then "x12Details"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::EdiType::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::EdiType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::EdiType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::EdiType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::EdiType.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::ElementRequirement, ElementRequirement,
    {Optional, "OPTIONAL", ""},
    {Mandatory, "MANDATORY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::B2bi::FileFormat, FileFormat,
    {Xml, "XML", ""},
    {Json, "JSON", ""},
    {NotUsed, "NOT_USED", ""},
  )

  # A structure that contains the X12 transaction set and version.
  module FormatOptions
    module Readers
      define_variant_readers(
        {as_x12, Variants::X12, AWS::B2bi::X12Details},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class X12
        getter value : AWS::B2bi::X12Details

        def initialize(@value : AWS::B2bi::X12Details)
        end

        include Readers
        override_variant_reader(as_x12, AWS::B2bi::X12Details)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::X12Details.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::X12 | Unknown

    define_variant_factories(
      {x12, X12, AWS::B2bi::X12Details},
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
                 when "x12" then Variants::X12.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FormatOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FormatOptions",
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
              in Variants::X12 then "x12"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::FormatOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::FormatOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::FormatOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::FormatOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::FormatOptions.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::FromFormat, FromFormat,
    {X12, "X12", ""},
  )

  class GenerateMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provide the contents of a sample X12 EDI file, either in JSON or XML
    # format, to use as a starting point for the mapping.
    member input_file_content : ::String, "inputFileContent", required: true

    # **Required.**
    # Provide the contents of a sample X12 EDI file, either in JSON or XML
    # format, to use as a target for the mapping.
    member output_file_content : ::String, "outputFileContent", required: true

    # **Required.**
    # Specify the mapping type: either `JSONATA` or `XSLT.`
    member mapping_type : (AWS::B2bi::MappingType | ::String), "mappingType", converter: AWS::B2bi::Converters::MappingType, required: true

    define_shape_methods
  end

  class GenerateMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a mapping template based on your inputs.
    member mapping_template : ::String, "mappingTemplate", required: true

    # Returns a percentage that estimates the accuracy of the generated
    # mapping.
    member mapping_accuracy : ::Float32, "mappingAccuracy", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class GetCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies a system-assigned unique identifier for the capability.
    member capability_id : ::String, "capabilityId", required: true

    define_shape_methods
  end

  class GetCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a system-assigned unique identifier for the capability.
    member capability_id : ::String, "capabilityId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member capability_arn : ::String, "capabilityArn", required: true

    # **Required.**
    # Returns the name of the capability, used to identify it.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the type of the capability. Currently, only `edi` is
    # supported.
    member type_ : (AWS::B2bi::CapabilityType | ::String), "type", converter: AWS::B2bi::Converters::CapabilityType, required: true

    # **Required.**
    # Returns a structure that contains the details for a capability.
    member configuration : AWS::B2bi::CapabilityConfiguration::Type, "configuration", converter: AWS::B2bi::CapabilityConfiguration, required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the capability.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns one or more locations in Amazon S3, each specifying an EDI
    # document that can be used with this capability. Each item contains the
    # name of the bucket and the key, to identify the document's location.
    member instructions_documents : ::Array(AWS::B2bi::S3Location), "instructionsDocuments"

    # Returns a timestamp for last time the capability was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetPartnershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique, system-generated identifier for a partnership.
    member partnership_id : ::String, "partnershipId", required: true

    define_shape_methods
  end

  class GetPartnershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for the profile
    # connected to this partnership.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Returns the unique, system-generated identifier for a partnership.
    member partnership_id : ::String, "partnershipId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member partnership_arn : ::String, "partnershipArn", required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the partnership.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns the display name of the partnership
    member name : ::String, "name"

    # Returns the email address associated with this trading partner.
    member email : ::String, "email"

    # Returns the phone number associated with the partnership.
    member phone : ::String, "phone"

    # Returns one or more capabilities associated with this partnership.
    member capabilities : ::Array(::String), "capabilities"

    member capability_options : AWS::B2bi::CapabilityOptions, "capabilityOptions"

    # Returns the unique identifier for the partner for this partnership.
    member trading_partner_id : ::String, "tradingPartnerId"

    # Returns a timestamp that identifies the most recent date and time that
    # the partnership was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", partnership_id="
      @partnership_id.inspect(io)
      io << ", partnership_arn="
      @partnership_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", capability_options="
      @capability_options.inspect(io)
      io << ", trading_partner_id="
      @trading_partner_id.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ">"
    end
  end

  class GetProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique, system-generated identifier for the profile.
    member profile_id : ::String, "profileId", required: true

    define_shape_methods
  end

  class GetProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for the profile.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # Returns the name of the profile, used to identify it.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the phone number associated with the profile.
    member phone : ::String, "phone", required: true

    # **Required.**
    # Returns the name for the business associated with this profile.
    member business_name : ::String, "businessName", required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the transformer.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns the email address associated with this customer profile.
    member email : ::String, "email"

    # Returns whether or not logging is enabled for this profile.
    member logging : (AWS::B2bi::Logging | ::String), "logging", converter: AWS::B2bi::Converters::Logging

    # Returns the name of the logging group.
    member log_group_name : ::String, "logGroupName"

    # Returns a timestamp for last time the profile was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", phone="
      io << "[REDACTED]"
      io << ", business_name="
      @business_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", logging="
      @logging.inspect(io)
      io << ", log_group_name="
      @log_group_name.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ">"
    end
  end

  class GetTransformerJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique, system-generated identifier for a transformer
    # run.
    member transformer_job_id : ::String, "transformerJobId", required: true

    # **Required.**
    # Specifies the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    define_shape_methods
  end

  class GetTransformerJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the current state of the transformer job, either `running`,
    # `succeeded`, or `failed`.
    member status : (AWS::B2bi::TransformerJobStatus | ::String), "status", converter: AWS::B2bi::Converters::TransformerJobStatus, required: true

    # Returns the location for the output files. If the caller specified a
    # directory for the output, then this contains the full path to the
    # output file, including the file name generated by the service.
    member output_files : ::Array(AWS::B2bi::S3Location), "outputFiles"

    # Returns an optional error message, which gets populated when the job
    # is not run successfully.
    member message : ::String, "message"

    define_shape_methods
  end

  class GetTransformerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    define_shape_methods
  end

  class GetTransformerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member transformer_arn : ::String, "transformerArn", required: true

    # **Required.**
    # Returns the name of the transformer, used to identify it.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the state of the newly created transformer. The transformer
    # can be either `active` or `inactive`. For the transformer to be used
    # in a capability, its status must `active`.
    member status : (AWS::B2bi::TransformerStatus | ::String), "status", converter: AWS::B2bi::Converters::TransformerStatus, required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the transformer.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns a timestamp for last time the transformer was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns that the currently supported file formats for EDI
    # transformations are `JSON` and `XML`.
    member file_format : (AWS::B2bi::FileFormat | ::String), "fileFormat", default: AWS::B2bi::FileFormat::NotUsed, converter: AWS::B2bi::Converters::FileFormat

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns the mapping template for the transformer. This template is
    # used to map the parsed EDI file using JSONata or XSLT.
    member mapping_template : ::String, "mappingTemplate", default: "NOT_USED"

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns the details for the EDI standard that is being used for the
    # transformer. Currently, only X12 is supported. X12 is a set of
    # standards and corresponding messages that define specific business
    # documents.
    member edi_type : AWS::B2bi::EdiType::Type, "ediType", converter: AWS::B2bi::EdiType

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns a sample EDI document that is used by a transformer as a guide
    # for processing the EDI data.
    member sample_document : ::String, "sampleDocument"

    # Returns the `InputConversion` object, which contains the format
    # options for the inbound transformation.
    member input_conversion : AWS::B2bi::InputConversion, "inputConversion"

    # Returns the structure that contains the mapping template and its
    # language (either XSLT or JSONATA).
    member mapping : AWS::B2bi::Mapping, "mapping"

    # Returns the `OutputConversion` object, which contains the format
    # options for the outbound transformation.
    member output_conversion : AWS::B2bi::OutputConversion, "outputConversion"

    # Returns a structure that contains the Amazon S3 bucket and an array of
    # the corresponding keys used to identify the location for your sample
    # documents.
    member sample_documents : AWS::B2bi::SampleDocuments, "sampleDocuments"

    define_shape_methods
  end

  # Contains options for processing inbound EDI files. These options allow
  # for customizing how incoming EDI documents are processed.
  class InboundEdiOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A structure that contains X12-specific options for processing inbound
    # X12 EDI files.
    member x12 : AWS::B2bi::X12InboundEdiOptions, "x12"

    define_shape_methods
  end

  # Contains the input formatting options for an inbound transformer (takes
  # an X12-formatted EDI document as input and converts it to JSON or XML.
  class InputConversion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format for the transformer input: currently on `X12` is supported.
    member from_format : (AWS::B2bi::FromFormat | ::String), "fromFormat", converter: AWS::B2bi::Converters::FromFormat, required: true

    # A structure that contains the formatting options for an inbound
    # transformer.
    member format_options : AWS::B2bi::FormatOptions::Type, "formatOptions", converter: AWS::B2bi::FormatOptions

    # Specifies advanced options for the input conversion process. These
    # options provide additional control over how EDI files are processed
    # during transformation.
    member advanced_options : AWS::B2bi::AdvancedOptions, "advancedOptions"

    define_shape_methods
  end

  # The input file to use for an outbound transformation.
  module InputFileSource
    module Readers
      define_variant_readers(
        {as_file_content, Variants::FileContent, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specify the input contents, as a string, for the source of an outbound
      # transformation.
      class FileContent
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_file_content, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FileContent | Unknown

    define_variant_factories(
      {file_content, FileContent, ::String},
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
                 when "fileContent" then Variants::FileContent.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "InputFileSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "InputFileSource",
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
              in Variants::FileContent then "fileContent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::InputFileSource::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::InputFileSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::InputFileSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::InputFileSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::InputFileSource.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The server attempts to retry a failed command.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # This exception is thrown when an error occurs in the Amazon Web Services
  # B2B Data Interchange service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::LineTerminator, LineTerminator,
    {Crlf, "CRLF", ""},
    {Lf, "LF", ""},
    {Cr, "CR", ""},
  )

  class ListCapabilitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When additional results are obtained from the command, a `NextToken`
    # parameter is returned in the output. You can then pass the `NextToken`
    # parameter in a subsequent command to continue listing additional
    # resources.
    member next_token : ::String, "nextToken"

    # Specifies the maximum number of capabilities to return.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCapabilitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns one or more capabilities associated with this partnership.
    member capabilities : ::Array(AWS::B2bi::CapabilitySummary), "capabilities", required: true

    # When additional results are obtained from the command, a `NextToken`
    # parameter is returned in the output. You can then pass the `NextToken`
    # parameter in a subsequent command to continue listing additional
    # resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPartnershipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the unique, system-generated identifier for the profile
    # connected to this partnership.
    member profile_id : ::String, "profileId"

    # When additional results are obtained from the command, a `NextToken`
    # parameter is returned in the output. You can then pass the `NextToken`
    # parameter in a subsequent command to continue listing additional
    # resources.
    member next_token : ::String, "nextToken"

    # Specifies the maximum number of capabilities to return.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPartnershipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies a list of your partnerships.
    member partnerships : ::Array(AWS::B2bi::PartnershipSummary), "partnerships", required: true

    # When additional results are obtained from the command, a `NextToken`
    # parameter is returned in the output. You can then pass the `NextToken`
    # parameter in a subsequent command to continue listing additional
    # resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When additional results are obtained from the command, a `NextToken`
    # parameter is returned in the output. You can then pass the `NextToken`
    # parameter in a subsequent command to continue listing additional
    # resources.
    member next_token : ::String, "nextToken"

    # Specifies the maximum number of profiles to return.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns an array of `ProfileSummary` objects.
    member profiles : ::Array(AWS::B2bi::ProfileSummary), "profiles", required: true

    # When additional results are obtained from the command, a `NextToken`
    # parameter is returned in the output. You can then pass the `NextToken`
    # parameter in a subsequent command to continue listing additional
    # resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Requests the tags associated with a particular Amazon Resource Name
    # (ARN). An ARN is an identifier for a specific Amazon Web Services
    # resource, such as a capability, partnership, profile, or transformer.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the key-value pairs assigned to ARNs that you can use to group
    # and search for resources by type. You can attach this metadata to
    # resources (capabilities, partnerships, and so on) for any purpose.
    member tags : ::Array(AWS::B2bi::Tag), "Tags"

    define_shape_methods
  end

  class ListTransformersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When additional results are obtained from the command, a `NextToken`
    # parameter is returned in the output. You can then pass the `NextToken`
    # parameter in a subsequent command to continue listing additional
    # resources.
    member next_token : ::String, "nextToken"

    # Specifies the number of items to return for the API response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTransformersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns an array of one or more transformer objects.
    #
    # For each transformer, a `TransformerSummary` object is returned. The
    # `TransformerSummary` contains all the details for a specific
    # transformer.
    member transformers : ::Array(AWS::B2bi::TransformerSummary), "transformers", required: true

    # When additional results are obtained from the command, a `NextToken`
    # parameter is returned in the output. You can then pass the `NextToken`
    # parameter in a subsequent command to continue listing additional
    # resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::Logging, Logging,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies the mapping template for the transformer. This template is
  # used to map the parsed EDI file using JSONata or XSLT.
  class Mapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The transformation language for the template, either XSLT or JSONATA.
    member template_language : (AWS::B2bi::MappingTemplateLanguage | ::String), "templateLanguage", converter: AWS::B2bi::Converters::MappingTemplateLanguage, required: true

    # A string that represents the mapping template, in the transformation
    # language specified in `templateLanguage`.
    member template : ::String, "template"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::MappingTemplateLanguage, MappingTemplateLanguage,
    {Xslt, "XSLT", ""},
    {Jsonata, "JSONATA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::B2bi::MappingType, MappingType,
    {Jsonata, "JSONATA", ""},
    {Xslt, "XSLT", ""},
  )

  # A container for outbound EDI options.
  module OutboundEdiOptions
    module Readers
      define_variant_readers(
        {as_x12, Variants::X12, AWS::B2bi::X12Envelope},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A structure that contains an X12 envelope structure.
      class X12
        getter value : AWS::B2bi::X12Envelope

        def initialize(@value : AWS::B2bi::X12Envelope)
        end

        include Readers
        override_variant_reader(as_x12, AWS::B2bi::X12Envelope)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::X12Envelope.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::X12 | Unknown

    define_variant_factories(
      {x12, X12, AWS::B2bi::X12Envelope},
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
                 when "x12" then Variants::X12.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OutboundEdiOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OutboundEdiOptions",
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
              in Variants::X12 then "x12"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::OutboundEdiOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::OutboundEdiOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::OutboundEdiOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::OutboundEdiOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::OutboundEdiOptions.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the formatting options for an outbound transformer (takes JSON
  # or XML as input and converts it to an EDI document (currently only X12
  # format is supported).
  class OutputConversion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The format for the output from an outbound transformer: only X12 is
    # currently supported.
    member to_format : (AWS::B2bi::ToFormat | ::String), "toFormat", converter: AWS::B2bi::Converters::ToFormat, required: true

    # A structure that contains the X12 transaction set and version for the
    # transformer output.
    member format_options : AWS::B2bi::FormatOptions::Type, "formatOptions", converter: AWS::B2bi::FormatOptions

    member advanced_options : AWS::B2bi::AdvancedOptions, "advancedOptions"

    define_shape_methods
  end

  # Container for the location of a sample file used for outbound
  # transformations.
  module OutputSampleFileSource
    module Readers
      define_variant_readers(
        {as_file_location, Variants::FileLocation, AWS::B2bi::S3Location},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class FileLocation
        getter value : AWS::B2bi::S3Location

        def initialize(@value : AWS::B2bi::S3Location)
        end

        include Readers
        override_variant_reader(as_file_location, AWS::B2bi::S3Location)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::S3Location.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FileLocation | Unknown

    define_variant_factories(
      {file_location, FileLocation, AWS::B2bi::S3Location},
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
                 when "fileLocation" then Variants::FileLocation.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OutputSampleFileSource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OutputSampleFileSource",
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
              in Variants::FileLocation then "fileLocation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::OutputSampleFileSource::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::OutputSampleFileSource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::OutputSampleFileSource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::OutputSampleFileSource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::OutputSampleFileSource.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that contains the details for a partnership. A partnership
  # represents the connection between you and your trading partner. It ties
  # together a profile and one or more trading capabilities.
  class PartnershipSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for the profile
    # connected to this partnership.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Returns the unique, system-generated identifier for a partnership.
    member partnership_id : ::String, "partnershipId", required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the partnership.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns the name of the partnership.
    member name : ::String, "name"

    # Returns one or more capabilities associated with this partnership.
    member capabilities : ::Array(::String), "capabilities"

    member capability_options : AWS::B2bi::CapabilityOptions, "capabilityOptions"

    # Returns the unique, system-generated identifier for a trading partner.
    member trading_partner_id : ::String, "tradingPartnerId"

    # Returns a timestamp that identifies the most recent date and time that
    # the partnership was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the details for a profile. A profile is the mechanism used to
  # create the concept of a private network.
  class ProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for the profile.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Returns the display name for profile.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the name for the business associated with this profile.
    member business_name : ::String, "businessName", required: true

    # **Required.**
    # Returns the timestamp for creation date and time of the profile.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Specifies whether or not logging is enabled for this profile.
    member logging : (AWS::B2bi::Logging | ::String), "logging", converter: AWS::B2bi::Converters::Logging

    # Returns the name of the logging group.
    member log_group_name : ::String, "logGroupName"

    # Returns the timestamp that identifies the most recent date and time
    # that the profile was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Occurs when the requested resource does not exist, or cannot be found.
  # In some cases, the resource exists in a region other than the region
  # specified in the API call.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Specifies the details for the Amazon S3 file location that is being used
  # with Amazon Web Services B2B Data Interchange. File locations in Amazon
  # S3 are identified using a combination of the bucket and key.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the name of the Amazon S3 bucket.
    member bucket_name : ::String, "bucketName"

    # Specifies the Amazon S3 key for the file location.
    member key : ::String, "key"

    define_shape_methods
  end

  # An array of the Amazon S3 keys used to identify the location for your
  # sample documents.
  class SampleDocumentKeys
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of keys for your input sample documents.
    member input : ::String, "input"

    # An array of keys for your output sample documents.
    member output : ::String, "output"

    define_shape_methods
  end

  # Describes a structure that contains the Amazon S3 bucket and an array of
  # the corresponding keys used to identify the location for your sample
  # documents.
  class SampleDocuments
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains the Amazon S3 bucket that is used to hold your sample
    # documents.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # Contains an array of the Amazon S3 keys used to identify the location
    # for your sample documents.
    member keys : ::Array(AWS::B2bi::SampleDocumentKeys), "keys", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID for the resource that exceeded the quota, which caused the
    # exception.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type (profile, partnership, transformer, or capability)
    # that exceeded the quota, which caused the exception.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The code responsible for exceeding the quota, which caused the
    # exception.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The quota that was exceeded, which caused the exception.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # Occurs when the calling command attempts to exceed one of the service
  # quotas, for example trying to create a capability when you already have
  # the maximum number of capabilities allowed.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class StartTransformerJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the location of the input file for the transformation. The
    # location consists of an Amazon S3 bucket and prefix.
    member input_file : AWS::B2bi::S3Location, "inputFile", required: true

    # **Required.**
    # Specifies the location of the output file for the transformation. The
    # location consists of an Amazon S3 bucket and prefix.
    member output_location : AWS::B2bi::S3Location, "outputLocation", required: true

    # **Required.**
    # Specifies the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    # Reserved for future use.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartTransformerJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for a transformer run.
    member transformer_job_id : ::String, "transformerJobId", required: true

    define_shape_methods
  end

  # Creates a key-value pair for a specific resource. Tags are metadata that
  # you can use to search for and group a resource for various purposes. You
  # can apply tags to capabilities, partnerships, profiles and transformers.
  # A tag key can take more than one value. For example, to group
  # capabilities for accounting purposes, you might create a tag called
  # `Group` and assign the values `Research` and `Accounting` to that group.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name assigned to the tag that you create.
    member key : ::String, "Key", required: true

    # **Required.**
    # Contains one or more values that you assigned to the key name that you
    # create.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # Specifies the key-value pairs assigned to ARNs that you can use to
    # group and search for resources by type. You can attach this metadata
    # to resources (capabilities, partnerships, and so on) for any purpose.
    member tags : ::Array(AWS::B2bi::Tag), "Tags", required: true

    define_shape_methods
  end

  # A data structure that contains the information to use when generating a
  # mapping template.
  module TemplateDetails
    module Readers
      define_variant_readers(
        {as_x12, Variants::X12, AWS::B2bi::X12Details},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class X12
        getter value : AWS::B2bi::X12Details

        def initialize(@value : AWS::B2bi::X12Details)
        end

        include Readers
        override_variant_reader(as_x12, AWS::B2bi::X12Details)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::X12Details.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::X12 | Unknown

    define_variant_factories(
      {x12, X12, AWS::B2bi::X12Details},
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
                 when "x12" then Variants::X12.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TemplateDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TemplateDetails",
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
              in Variants::X12 then "x12"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::TemplateDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::TemplateDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::TemplateDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::TemplateDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::TemplateDetails.to_json(__v, json) } }
        end
      end
    end
  end

  class TestConversionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify the source file for an outbound EDI request.
    member source : AWS::B2bi::ConversionSource, "source", required: true

    # **Required.**
    # Specify the format (X12 is the only currently supported format), and
    # other details for the conversion target.
    member target : AWS::B2bi::ConversionTarget, "target", required: true

    define_shape_methods
  end

  class TestConversionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the converted file content.
    member converted_file_content : ::String, "convertedFileContent", required: true

    # Returns an array of validation messages that Amazon Web Services B2B
    # Data Interchange generates during the conversion process. These
    # messages include both standard EDI validation results and custom
    # validation messages when custom validation rules are configured.
    # Custom validation messages provide detailed feedback on element length
    # constraints, code list validations, and element requirement checks
    # applied during the outbound EDI generation process.
    member validation_messages : ::Array(::String), "validationMessages"

    define_shape_methods
  end

  class TestMappingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify the contents of the EDI (electronic data interchange) XML or
    # JSON file that is used as input for the transform.
    member input_file_content : ::String, "inputFileContent", required: true

    # **Required.**
    # Specifies the mapping template for the transformer. This template is
    # used to map the parsed EDI file using JSONata or XSLT.
    #
    # **Note:**
    #
    # This parameter is available for backwards compatibility. Use the
    # [Mapping](https://docs.aws.amazon.com/b2bi/latest/APIReference/API_Mapping.html)
    # data type instead.
    member mapping_template : ::String, "mappingTemplate", required: true

    # **Required.**
    # Specifies that the currently supported file formats for EDI
    # transformations are `JSON` and `XML`.
    member file_format : (AWS::B2bi::FileFormat | ::String), "fileFormat", converter: AWS::B2bi::Converters::FileFormat, required: true

    define_shape_methods
  end

  class TestMappingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a string for the mapping that can be used to identify the
    # mapping. Similar to a fingerprint
    member mapped_file_content : ::String, "mappedFileContent", required: true

    define_shape_methods
  end

  class TestParsingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies an `S3Location` object, which contains the Amazon S3 bucket
    # and prefix for the location of the input file.
    member input_file : AWS::B2bi::S3Location, "inputFile", required: true

    # **Required.**
    # Specifies that the currently supported file formats for EDI
    # transformations are `JSON` and `XML`.
    member file_format : (AWS::B2bi::FileFormat | ::String), "fileFormat", converter: AWS::B2bi::Converters::FileFormat, required: true

    # **Required.**
    # Specifies the details for the EDI standard that is being used for the
    # transformer. Currently, only X12 is supported. X12 is a set of
    # standards and corresponding messages that define specific business
    # documents.
    member edi_type : AWS::B2bi::EdiType::Type, "ediType", converter: AWS::B2bi::EdiType, required: true

    # Specifies advanced options for parsing the input EDI file. These
    # options allow for more granular control over the parsing process,
    # including split options for X12 files.
    member advanced_options : AWS::B2bi::AdvancedOptions, "advancedOptions"

    define_shape_methods
  end

  class TestParsingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the contents of the input file being tested, parsed according
    # to the specified EDI (electronic data interchange) type.
    member parsed_file_content : ::String, "parsedFileContent", required: true

    # Returns an array of parsed file contents when the input file is split
    # according to the specified split options. Each element in the array
    # represents a separate split file's parsed content.
    member parsed_split_file_contents : ::Array(::String), "parsedSplitFileContents"

    # Returns an array of validation messages generated during EDI
    # validation. These messages provide detailed information about
    # validation errors, warnings, or confirmations based on the configured
    # X12 validation rules such as element length constraints, code list
    # validations, and element requirement checks. This field is populated
    # when the `TestParsing` API validates EDI documents.
    member validation_messages : ::Array(::String), "validationMessages"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The server attempts to retry a command that was throttled.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to throttling: the data speed and rendering
  # may be limited depending on various parameters and conditions.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::ToFormat, ToFormat,
    {X12, "X12", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::B2bi::TransformerJobStatus, TransformerJobStatus,
    {Running, "running", ""},
    {Succeeded, "succeeded", ""},
    {Failed, "failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::B2bi::TransformerStatus, TransformerStatus,
    {Active, "active", ""},
    {Inactive, "inactive", ""},
  )

  # Contains the details for a transformer object. A transformer can take an
  # EDI file as input and transform it into a JSON-or XML-formatted
  # document. Alternatively, a transformer can take a JSON-or XML-formatted
  # document as input and transform it into an EDI file.
  class TransformerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    # **Required.**
    # Returns the descriptive name for the transformer.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the state of the newly created transformer. The transformer
    # can be either `active` or `inactive`. For the transformer to be used
    # in a capability, its status must `active`.
    member status : (AWS::B2bi::TransformerStatus | ::String), "status", converter: AWS::B2bi::Converters::TransformerStatus, required: true

    # **Required.**
    # Returns a timestamp indicating when the transformer was created. For
    # example, `2023-07-20T19:58:44.624Z`.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns a timestamp representing the date and time for the most recent
    # change for the transformer object.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns that the currently supported file formats for EDI
    # transformations are `JSON` and `XML`.
    member file_format : (AWS::B2bi::FileFormat | ::String), "fileFormat", default: AWS::B2bi::FileFormat::NotUsed, converter: AWS::B2bi::Converters::FileFormat

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns the mapping template for the transformer. This template is
    # used to map the parsed EDI file using JSONata or XSLT.
    member mapping_template : ::String, "mappingTemplate", default: "NOT_USED"

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns the details for the EDI standard that is being used for the
    # transformer. Currently, only X12 is supported. X12 is a set of
    # standards and corresponding messages that define specific business
    # documents.
    member edi_type : AWS::B2bi::EdiType::Type, "ediType", converter: AWS::B2bi::EdiType

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns a sample EDI document that is used by a transformer as a guide
    # for processing the EDI data.
    member sample_document : ::String, "sampleDocument"

    # Returns a structure that contains the format options for the
    # transformation.
    member input_conversion : AWS::B2bi::InputConversion, "inputConversion"

    # Returns the structure that contains the mapping template and its
    # language (either XSLT or JSONATA).
    member mapping : AWS::B2bi::Mapping, "mapping"

    # Returns the `OutputConversion` object, which contains the format
    # options for the outbound transformation.
    member output_conversion : AWS::B2bi::OutputConversion, "outputConversion"

    # Returns a structure that contains the Amazon S3 bucket and an array of
    # the corresponding keys used to identify the location for your sample
    # documents.
    member sample_documents : AWS::B2bi::SampleDocuments, "sampleDocuments"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # Specifies the key-value pairs assigned to ARNs that you can use to
    # group and search for resources by type. You can attach this metadata
    # to resources (capabilities, partnerships, and so on) for any purpose.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UpdateCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies a system-assigned unique identifier for the capability.
    member capability_id : ::String, "capabilityId", required: true

    # Specifies a new name for the capability, to replace the existing name.
    member name : ::String, "name"

    # Specifies a structure that contains the details for a capability.
    member configuration : AWS::B2bi::CapabilityConfiguration::Type, "configuration", converter: AWS::B2bi::CapabilityConfiguration

    # Specifies one or more locations in Amazon S3, each specifying an EDI
    # document that can be used with this capability. Each item contains the
    # name of the bucket and the key, to identify the document's location.
    member instructions_documents : ::Array(AWS::B2bi::S3Location), "instructionsDocuments"

    define_shape_methods
  end

  class UpdateCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a system-assigned unique identifier for the capability.
    member capability_id : ::String, "capabilityId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member capability_arn : ::String, "capabilityArn", required: true

    # **Required.**
    # Returns the name of the capability, used to identify it.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the type of the capability. Currently, only `edi` is
    # supported.
    member type_ : (AWS::B2bi::CapabilityType | ::String), "type", converter: AWS::B2bi::Converters::CapabilityType, required: true

    # **Required.**
    # Returns a structure that contains the details for a capability.
    member configuration : AWS::B2bi::CapabilityConfiguration::Type, "configuration", converter: AWS::B2bi::CapabilityConfiguration, required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the capability.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns one or more locations in Amazon S3, each specifying an EDI
    # document that can be used with this capability. Each item contains the
    # name of the bucket and the key, to identify the document's location.
    member instructions_documents : ::Array(AWS::B2bi::S3Location), "instructionsDocuments"

    # Returns a timestamp for last time the capability was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdatePartnershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique, system-generated identifier for a partnership.
    member partnership_id : ::String, "partnershipId", required: true

    # The name of the partnership, used to identify it.
    member name : ::String, "name"

    # List of the capabilities associated with this partnership.
    member capabilities : ::Array(::String), "capabilities"

    # To update, specify the structure that contains the details for the
    # associated capabilities.
    member capability_options : AWS::B2bi::CapabilityOptions, "capabilityOptions"

    define_shape_methods
  end

  class UpdatePartnershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for the profile
    # connected to this partnership.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Returns the unique, system-generated identifier for a partnership.
    member partnership_id : ::String, "partnershipId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member partnership_arn : ::String, "partnershipArn", required: true

    # **Required.**
    # Returns a timestamp that identifies the most recent date and time that
    # the partnership was modified.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the partnership, used to identify it.
    member name : ::String, "name"

    # Returns the email address associated with this trading partner.
    member email : ::String, "email"

    # Returns the phone number associated with the partnership.
    member phone : ::String, "phone"

    # Returns one or more capabilities associated with this partnership.
    member capabilities : ::Array(::String), "capabilities"

    # Returns the structure that contains the details for the associated
    # capabilities.
    member capability_options : AWS::B2bi::CapabilityOptions, "capabilityOptions"

    # Returns the unique, system-generated identifier for a trading partner.
    member trading_partner_id : ::String, "tradingPartnerId"

    # Returns a timestamp that identifies the most recent date and time that
    # the partnership was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", partnership_id="
      @partnership_id.inspect(io)
      io << ", partnership_arn="
      @partnership_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", capability_options="
      @capability_options.inspect(io)
      io << ", trading_partner_id="
      @trading_partner_id.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ">"
    end
  end

  class UpdateProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the unique, system-generated identifier for the profile.
    member profile_id : ::String, "profileId", required: true

    # The name of the profile, used to identify it.
    member name : ::String, "name"

    # Specifies the email address associated with this customer profile.
    member email : ::String, "email"

    # Specifies the phone number associated with the profile.
    member phone : ::String, "phone"

    # Specifies the name for the business associated with this profile.
    member business_name : ::String, "businessName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ", business_name="
      @business_name.inspect(io)
      io << ">"
    end
  end

  class UpdateProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the unique, system-generated identifier for the profile.
    member profile_id : ::String, "profileId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for the profile.
    member profile_arn : ::String, "profileArn", required: true

    # **Required.**
    # Returns the name of the profile.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the phone number associated with the profile.
    member phone : ::String, "phone", required: true

    # **Required.**
    # Returns the name for the business associated with this profile.
    member business_name : ::String, "businessName", required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the profile.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Returns the email address associated with this customer profile.
    member email : ::String, "email"

    # Specifies whether or not logging is enabled for this profile.
    member logging : (AWS::B2bi::Logging | ::String), "logging", converter: AWS::B2bi::Converters::Logging

    # Returns the name of the logging group.
    member log_group_name : ::String, "logGroupName"

    # Returns a timestamp for last time the profile was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " profile_id="
      @profile_id.inspect(io)
      io << ", profile_arn="
      @profile_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", phone="
      io << "[REDACTED]"
      io << ", business_name="
      @business_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", logging="
      @logging.inspect(io)
      io << ", log_group_name="
      @log_group_name.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ">"
    end
  end

  class UpdateTransformerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    # Specify a new name for the transformer, if you want to update it.
    member name : ::String, "name"

    # Specifies the transformer's status. You can update the state of the
    # transformer from `inactive` to `active`.
    member status : (AWS::B2bi::TransformerStatus | ::String), "status", converter: AWS::B2bi::Converters::TransformerStatus

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Specifies that the currently supported file formats for EDI
    # transformations are `JSON` and `XML`.
    member file_format : (AWS::B2bi::FileFormat | ::String), "fileFormat", converter: AWS::B2bi::Converters::FileFormat

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Specifies the mapping template for the transformer. This template is
    # used to map the parsed EDI file using JSONata or XSLT.
    #
    # **Note:**
    #
    # This parameter is available for backwards compatibility. Use the
    # [Mapping](https://docs.aws.amazon.com/b2bi/latest/APIReference/API_Mapping.html)
    # data type instead.
    member mapping_template : ::String, "mappingTemplate"

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Specifies the details for the EDI standard that is being used for the
    # transformer. Currently, only X12 is supported. X12 is a set of
    # standards and corresponding messages that define specific business
    # documents.
    member edi_type : AWS::B2bi::EdiType::Type, "ediType", converter: AWS::B2bi::EdiType

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Specifies a sample EDI document that is used by a transformer as a
    # guide for processing the EDI data.
    member sample_document : ::String, "sampleDocument"

    # To update, specify the `InputConversion` object, which contains the
    # format options for the inbound transformation.
    member input_conversion : AWS::B2bi::InputConversion, "inputConversion"

    # Specify the structure that contains the mapping template and its
    # language (either XSLT or JSONATA).
    member mapping : AWS::B2bi::Mapping, "mapping"

    # To update, specify the `OutputConversion` object, which contains the
    # format options for the outbound transformation.
    member output_conversion : AWS::B2bi::OutputConversion, "outputConversion"

    # Specify a structure that contains the Amazon S3 bucket and an array of
    # the corresponding keys used to identify the location for your sample
    # documents.
    member sample_documents : AWS::B2bi::SampleDocuments, "sampleDocuments"

    define_shape_methods
  end

  class UpdateTransformerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the system-assigned unique identifier for the transformer.
    member transformer_id : ::String, "transformerId", required: true

    # **Required.**
    # Returns an Amazon Resource Name (ARN) for a specific Amazon Web
    # Services resource, such as a capability, partnership, profile, or
    # transformer.
    member transformer_arn : ::String, "transformerArn", required: true

    # **Required.**
    # Returns the name of the transformer.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns the state of the newly created transformer. The transformer
    # can be either `active` or `inactive`. For the transformer to be used
    # in a capability, its status must `active`.
    member status : (AWS::B2bi::TransformerStatus | ::String), "status", converter: AWS::B2bi::Converters::TransformerStatus, required: true

    # **Required.**
    # Returns a timestamp for creation date and time of the transformer.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Returns a timestamp for last time the transformer was modified.
    member modified_at : ::Time, "modifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns that the currently supported file formats for EDI
    # transformations are `JSON` and `XML`.
    member file_format : (AWS::B2bi::FileFormat | ::String), "fileFormat", default: AWS::B2bi::FileFormat::NotUsed, converter: AWS::B2bi::Converters::FileFormat

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns the mapping template for the transformer. This template is
    # used to map the parsed EDI file using JSONata or XSLT.
    member mapping_template : ::String, "mappingTemplate", default: "NOT_USED"

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns the details for the EDI standard that is being used for the
    # transformer. Currently, only X12 is supported. X12 is a set of
    # standards and corresponding messages that define specific business
    # documents.
    member edi_type : AWS::B2bi::EdiType::Type, "ediType", converter: AWS::B2bi::EdiType

    # **Deprecated.** This is a legacy trait. Please use input-conversion or
    # output-conversion.
    #
    # Returns a sample EDI document that is used by a transformer as a guide
    # for processing the EDI data.
    member sample_document : ::String, "sampleDocument"

    # Returns the `InputConversion` object, which contains the format
    # options for the inbound transformation.
    member input_conversion : AWS::B2bi::InputConversion, "inputConversion"

    # Returns the structure that contains the mapping template and its
    # language (either XSLT or JSONATA).
    member mapping : AWS::B2bi::Mapping, "mapping"

    # Returns the `OutputConversion` object, which contains the format
    # options for the outbound transformation.
    member output_conversion : AWS::B2bi::OutputConversion, "outputConversion"

    # Returns a structure that contains the Amazon S3 bucket and an array of
    # the corresponding keys used to identify the location for your sample
    # documents.
    member sample_documents : AWS::B2bi::SampleDocuments, "sampleDocuments"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when a B2BI object cannot be validated against a request from
  # another object. This exception can be thrown during standard EDI
  # validation or when custom validation rules fail, such as when element
  # length constraints are violated, invalid codes are used in code list
  # validations, or required elements are missing based on configured
  # element requirement rules.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::WrapFormat, WrapFormat,
    {Segment, "SEGMENT", ""},
    {OneLine, "ONE_LINE", ""},
    {LineLength, "LINE_LENGTH", ""},
  )

  # Contains options for wrapping (line folding) in X12 EDI files. Wrapping
  # controls how long lines are handled in the EDI output.
  class WrapOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the method used for wrapping lines in the EDI output. Valid
    # values:
    #
    # - `SEGMENT`: Wraps by segment.
    # - `ONE_LINE`: Indicates that the entire content is on a single line.
    #   When you specify `ONE_LINE`, do not provide either the line length
    #   nor the line terminator value.
    # - `LINE_LENGTH`: Wraps by character count, as specified by
    #   `lineLength` value.
    member wrap_by : (AWS::B2bi::WrapFormat | ::String), "wrapBy", converter: AWS::B2bi::Converters::WrapFormat, required: true

    # Specifies the character sequence used to terminate lines when
    # wrapping. Valid values:
    #
    # - `CRLF`: carriage return and line feed
    # - `LF`: line feed)
    # - `CR`: carriage return
    member line_terminator : (AWS::B2bi::LineTerminator | ::String), "lineTerminator", converter: AWS::B2bi::Converters::LineTerminator

    # Specifies the maximum length of a line before wrapping occurs. This
    # value is used when `wrapBy` is set to `LINE_LENGTH`.
    member line_length : ::Int32, "lineLength"

    define_shape_methods
  end

  # Contains options for configuring X12 acknowledgments. These options
  # control how functional and technical acknowledgments are handled.
  class X12AcknowledgmentOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether functional acknowledgments (997/999) should be
    # generated for incoming X12 transactions. Valid values are
    # `DO_NOT_GENERATE`, `GENERATE_ALL_SEGMENTS` and
    # `GENERATE_WITHOUT_TRANSACTION_SET_RESPONSE_LOOP`.
    #
    # If you choose `GENERATE_WITHOUT_TRANSACTION_SET_RESPONSE_LOOP`, Amazon
    # Web Services B2B Data Interchange skips the AK2_Loop when generating
    # an acknowledgment document.
    member functional_acknowledgment : (AWS::B2bi::X12FunctionalAcknowledgment | ::String), "functionalAcknowledgment", converter: AWS::B2bi::Converters::X12FunctionalAcknowledgment, required: true

    # **Required.**
    # Specifies whether technical acknowledgments (TA1) should be generated
    # for incoming X12 interchanges. Valid values are `DO_NOT_GENERATE` and
    # `GENERATE_ALL_SEGMENTS` and.
    member technical_acknowledgment : (AWS::B2bi::X12TechnicalAcknowledgment | ::String), "technicalAcknowledgment", converter: AWS::B2bi::Converters::X12TechnicalAcknowledgment, required: true

    define_shape_methods
  end

  # Contains advanced options specific to X12 EDI processing, such as
  # splitting large X12 files into smaller units.
  class X12AdvancedOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies options for splitting X12 EDI files. These options control
    # how large X12 files are divided into smaller, more manageable units.
    member split_options : AWS::B2bi::X12SplitOptions, "splitOptions"

    # Specifies validation options for X12 EDI processing. These options
    # control how validation rules are applied during EDI document
    # processing, including custom validation rules for element length
    # constraints, code list validations, and element requirement checks.
    member validation_options : AWS::B2bi::X12ValidationOptions, "validationOptions"

    define_shape_methods
  end

  # Defines a validation rule that modifies the allowed code values for a
  # specific X12 element. This rule allows you to add or remove valid codes
  # from an element's standard code list, providing flexibility to
  # accommodate trading partner-specific requirements or industry
  # variations. You can specify codes to add to expand the allowed values
  # beyond the X12 standard, or codes to remove to restrict the allowed
  # values for stricter validation.
  class X12CodeListValidationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the four-digit element ID to which the code list
    # modifications apply. This identifies which X12 element will have its
    # allowed code values modified.
    member element_id : ::String, "elementId", required: true

    # Specifies a list of code values to add to the element's allowed
    # values. These codes will be considered valid for the specified element
    # in addition to the standard codes defined by the X12 specification.
    member codes_to_add : ::Array(::String), "codesToAdd"

    # Specifies a list of code values to remove from the element's allowed
    # values. These codes will be considered invalid for the specified
    # element, even if they are part of the standard codes defined by the
    # X12 specification.
    member codes_to_remove : ::Array(::String), "codesToRemove"

    define_shape_methods
  end

  # Contains configuration for X12 control numbers used in X12 EDI
  # generation. Control numbers are used to uniquely identify interchanges,
  # functional groups, and transaction sets.
  class X12ControlNumbers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the starting interchange control number (ISA13) to use for
    # X12 EDI generation. This number is incremented for each new
    # interchange. For the ISA (interchange) envelope, Amazon Web Services
    # B2B Data Interchange generates an interchange control number that is
    # unique for the ISA05 and ISA06 (sender) & ISA07 and ISA08 (receiver)
    # combination.
    member starting_interchange_control_number : ::Int32, "startingInterchangeControlNumber"

    # Specifies the starting functional group control number (GS06) to use
    # for X12 EDI generation. This number is incremented for each new
    # functional group. For the GS (functional group) envelope, Amazon Web
    # Services B2B Data Interchange generates a functional group control
    # number that is unique to the sender ID, receiver ID, and functional
    # identifier code combination.
    member starting_functional_group_control_number : ::Int32, "startingFunctionalGroupControlNumber"

    # Specifies the starting transaction set control number (ST02) to use
    # for X12 EDI generation. This number is incremented for each new
    # transaction set.
    member starting_transaction_set_control_number : ::Int32, "startingTransactionSetControlNumber"

    define_shape_methods
  end

  # In X12 EDI messages, delimiters are used to mark the end of segments or
  # elements, and are defined in the interchange control header. The
  # delimiters are part of the message's syntax and divide up its different
  # elements.
  class X12Delimiters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The component, or sub-element, separator. The default value is `:`
    # (colon).
    member component_separator : ::String, "componentSeparator"

    # The data element separator. The default value is `*` (asterisk).
    member data_element_separator : ::String, "dataElementSeparator"

    # The segment terminator. The default value is `~` (tilde).
    member segment_terminator : ::String, "segmentTerminator"

    define_shape_methods
  end

  # A structure that contains the X12 transaction set and version. The X12
  # structure is used when the system transforms an EDI (electronic data
  # interchange) file.
  #
  # **Note:**
  #
  # If an EDI input file contains more than one transaction, each
  # transaction must have the same transaction set and version, for example
  # 214/4010. If not, the transformer cannot parse the file.
  class X12Details
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns an enumerated type where each value identifies an X12
    # transaction set. Transaction sets are maintained by the X12 Accredited
    # Standards Committee.
    member transaction_set : (AWS::B2bi::X12TransactionSet | ::String), "transactionSet", converter: AWS::B2bi::Converters::X12TransactionSet

    # Returns the version to use for the specified X12 transaction set.
    member version : (AWS::B2bi::X12Version | ::String), "version", converter: AWS::B2bi::Converters::X12Version

    define_shape_methods
  end

  # Defines a validation rule that specifies custom length constraints for a
  # specific X12 element. This rule allows you to override the standard
  # minimum and maximum length requirements for an element, enabling
  # validation of trading partner-specific length requirements that may
  # differ from the X12 specification. Both minimum and maximum length
  # values must be specified and must be between 1 and 200 characters.
  class X12ElementLengthValidationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the four-digit element ID to which the length constraints
    # will be applied. This identifies which X12 element will have its
    # length requirements modified.
    member element_id : ::String, "elementId", required: true

    # **Required.**
    # Specifies the maximum allowed length for the identified element. This
    # value must be between 1 and 200 characters and defines the upper limit
    # for the element's content length.
    member max_length : ::Int32, "maxLength", required: true

    # **Required.**
    # Specifies the minimum required length for the identified element. This
    # value must be between 1 and 200 characters and defines the lower limit
    # for the element's content length.
    member min_length : ::Int32, "minLength", required: true

    define_shape_methods
  end

  # Defines a validation rule that modifies the requirement status of a
  # specific X12 element within a segment. This rule allows you to make
  # optional elements mandatory or mandatory elements optional, providing
  # flexibility to accommodate different trading partner requirements and
  # business rules. The rule targets a specific element position within a
  # segment and sets its requirement status to either OPTIONAL or MANDATORY.
  class X12ElementRequirementValidationRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the position of the element within an X12 segment for which
    # the requirement status will be modified. The format follows the
    # pattern of segment identifier followed by element position (e.g.,
    # "ST-01" for the first element of the ST segment).
    member element_position : ::String, "elementPosition", required: true

    # **Required.**
    # Specifies the requirement status for the element at the specified
    # position. Valid values are OPTIONAL (the element may be omitted) or
    # MANDATORY (the element must be present).
    member requirement : (AWS::B2bi::ElementRequirement | ::String), "requirement", converter: AWS::B2bi::Converters::ElementRequirement, required: true

    define_shape_methods
  end

  # A wrapper structure for an X12 definition object.
  #
  # the X12 envelope ensures the integrity of the data and the efficiency of
  # the information exchange. The X12 message structure has hierarchical
  # levels. From highest to the lowest, they are:
  #
  # - Interchange Envelope
  # - Functional Group
  # - Transaction Set
  class X12Envelope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A container for the X12 outbound EDI headers.
    member common : AWS::B2bi::X12OutboundEdiHeaders, "common"

    member wrap_options : AWS::B2bi::WrapOptions, "wrapOptions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::X12FunctionalAcknowledgment, X12FunctionalAcknowledgment,
    {DoNotGenerate, "DO_NOT_GENERATE", ""},
    {GenerateAllSegments, "GENERATE_ALL_SEGMENTS", ""},
    {GenerateWithoutTransactionSetResponseLoop, "GENERATE_WITHOUT_TRANSACTION_SET_RESPONSE_LOOP", ""},
  )

  # Part of the X12 message structure. These are the functional group
  # headers for the X12 EDI object.
  class X12FunctionalGroupHeaders
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value representing the code used to identify the party transmitting
    # a message, at position GS-02.
    member application_sender_code : ::String, "applicationSenderCode"

    # A value representing the code used to identify the party receiving a
    # message, at position GS-03.
    member application_receiver_code : ::String, "applicationReceiverCode"

    # A code that identifies the issuer of the standard, at position GS-07.
    member responsible_agency_code : ::String, "responsibleAgencyCode"

    define_shape_methods
  end

  # Specifies the time format in the GS05 element (time) of the functional
  # group header. The following formats use 24-hour clock time:
  #
  # - `HHMM` - Hours and minutes
  # - `HHMMSS` - Hours, minutes, and seconds
  # - `HHMMSSDD` - Hours, minutes, seconds, and decimal seconds
  #
  # Where:
  #
  # - `HH` - Hours (00-23)
  # - `MM` - Minutes (00-59)
  # - `SS` - Seconds (00-59)
  # - `DD` - Hundredths of seconds (00-99)
  ::AWS::Core.define_aws_enum(::AWS::B2bi::X12GS05TimeFormat, X12GS05TimeFormat,
    {Hhmm, "HHMM", ""},
    {Hhmmss, "HHMMSS", ""},
    {Hhmmssdd, "HHMMSSDD", ""},
  )

  # Contains options specific to processing inbound X12 EDI files.
  class X12InboundEdiOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies acknowledgment options for inbound X12 EDI files. These
    # options control how functional and technical acknowledgments are
    # handled.
    member acknowledgment_options : AWS::B2bi::X12AcknowledgmentOptions, "acknowledgmentOptions"

    define_shape_methods
  end

  # In X12, the Interchange Control Header is the first segment of an EDI
  # document and is part of the Interchange Envelope. It contains
  # information about the sender and receiver, the date and time of
  # transmission, and the X12 version being used. It also includes delivery
  # information, such as the sender and receiver IDs.
  class X12InterchangeControlHeaders
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Located at position ISA-05 in the header. Qualifier for the sender ID.
    # Together, the ID and qualifier uniquely identify the sending trading
    # partner.
    member sender_id_qualifier : ::String, "senderIdQualifier"

    # Located at position ISA-06 in the header. This value (along with the
    # `senderIdQualifier`) identifies the sender of the interchange.
    member sender_id : ::String, "senderId"

    # Located at position ISA-07 in the header. Qualifier for the receiver
    # ID. Together, the ID and qualifier uniquely identify the receiving
    # trading partner.
    member receiver_id_qualifier : ::String, "receiverIdQualifier"

    # Located at position ISA-08 in the header. This value (along with the
    # `receiverIdQualifier`) identifies the intended recipient of the
    # interchange.
    member receiver_id : ::String, "receiverId"

    # Located at position ISA-11 in the header. This string makes it easier
    # when you need to group similar adjacent element values together
    # without using extra segments.
    #
    # **Note:**
    #
    # This parameter is only honored for version greater than 401
    # (`VERSION_4010` and higher).
    #
    # For versions less than 401, this field is called
    # [StandardsId](https://www.stedi.com/edi/x12-004010/segment/ISA#ISA-11),
    # in which case our service sets the value to `U`.
    member repetition_separator : ::String, "repetitionSeparator"

    # Located at position ISA-14 in the header. The value "1" indicates that
    # the sender is requesting an interchange acknowledgment at receipt of
    # the interchange. The value "0" is used otherwise.
    member acknowledgment_requested_code : ::String, "acknowledgmentRequestedCode"

    # Located at position ISA-15 in the header. Specifies how this
    # interchange is being used:
    #
    # - `T` indicates this interchange is for testing.
    # - `P` indicates this interchange is for production.
    # - `I` indicates this interchange is informational.
    member usage_indicator_code : ::String, "usageIndicatorCode"

    define_shape_methods
  end

  # A structure containing the details for an outbound EDI object.
  class X12OutboundEdiHeaders
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # In X12 EDI messages, delimiters are used to mark the end of segments
    # or elements, and are defined in the interchange control header.
    member interchange_control_headers : AWS::B2bi::X12InterchangeControlHeaders, "interchangeControlHeaders"

    # The functional group headers for the X12 object.
    member functional_group_headers : AWS::B2bi::X12FunctionalGroupHeaders, "functionalGroupHeaders"

    # The delimiters, for example semicolon (`;`), that separates sections
    # of the headers for the X12 object.
    member delimiters : AWS::B2bi::X12Delimiters, "delimiters"

    # Specifies whether or not to validate the EDI for this X12 object:
    # `TRUE` or `FALSE`. When enabled, this performs both standard EDI
    # validation and applies any configured custom validation rules
    # including element length constraints, code list validations, and
    # element requirement checks. Validation results are returned in the
    # response validation messages.
    member validate_edi : ::Bool, "validateEdi"

    # Specifies control number configuration for outbound X12 EDI headers.
    # These settings determine the starting values for interchange,
    # functional group, and transaction set control numbers.
    member control_numbers : AWS::B2bi::X12ControlNumbers, "controlNumbers"

    member gs05_time_format : (AWS::B2bi::X12GS05TimeFormat | ::String), "gs05TimeFormat", converter: AWS::B2bi::Converters::X12GS05TimeFormat

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::X12SplitBy, X12SplitBy,
    {None, "NONE", ""},
    {Transaction, "TRANSACTION", ""},
  )

  # Contains options for splitting X12 EDI files into smaller units. This is
  # useful for processing large EDI files more efficiently.
  class X12SplitOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the method used to split X12 EDI files. Valid values include
    # `TRANSACTION` (split by individual transaction sets), or `NONE` (no
    # splitting).
    member split_by : (AWS::B2bi::X12SplitBy | ::String), "splitBy", converter: AWS::B2bi::Converters::X12SplitBy, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::X12TechnicalAcknowledgment, X12TechnicalAcknowledgment,
    {DoNotGenerate, "DO_NOT_GENERATE", ""},
    {GenerateAllSegments, "GENERATE_ALL_SEGMENTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::B2bi::X12TransactionSet, X12TransactionSet,
    {X12100, "X12_100", ""},
    {X12101, "X12_101", ""},
    {X12102, "X12_102", ""},
    {X12103, "X12_103", ""},
    {X12104, "X12_104", ""},
    {X12105, "X12_105", ""},
    {X12106, "X12_106", ""},
    {X12107, "X12_107", ""},
    {X12108, "X12_108", ""},
    {X12109, "X12_109", ""},
    {X12110, "X12_110", ""},
    {X12111, "X12_111", ""},
    {X12112, "X12_112", ""},
    {X12113, "X12_113", ""},
    {X12120, "X12_120", ""},
    {X12121, "X12_121", ""},
    {X12124, "X12_124", ""},
    {X12125, "X12_125", ""},
    {X12126, "X12_126", ""},
    {X12127, "X12_127", ""},
    {X12128, "X12_128", ""},
    {X12129, "X12_129", ""},
    {X12130, "X12_130", ""},
    {X12131, "X12_131", ""},
    {X12132, "X12_132", ""},
    {X12133, "X12_133", ""},
    {X12135, "X12_135", ""},
    {X12138, "X12_138", ""},
    {X12139, "X12_139", ""},
    {X12140, "X12_140", ""},
    {X12141, "X12_141", ""},
    {X12142, "X12_142", ""},
    {X12143, "X12_143", ""},
    {X12144, "X12_144", ""},
    {X12146, "X12_146", ""},
    {X12147, "X12_147", ""},
    {X12148, "X12_148", ""},
    {X12149, "X12_149", ""},
    {X12150, "X12_150", ""},
    {X12151, "X12_151", ""},
    {X12152, "X12_152", ""},
    {X12153, "X12_153", ""},
    {X12154, "X12_154", ""},
    {X12155, "X12_155", ""},
    {X12157, "X12_157", ""},
    {X12158, "X12_158", ""},
    {X12159, "X12_159", ""},
    {X12160, "X12_160", ""},
    {X12161, "X12_161", ""},
    {X12163, "X12_163", ""},
    {X12170, "X12_170", ""},
    {X12175, "X12_175", ""},
    {X12176, "X12_176", ""},
    {X12179, "X12_179", ""},
    {X12180, "X12_180", ""},
    {X12185, "X12_185", ""},
    {X12186, "X12_186", ""},
    {X12187, "X12_187", ""},
    {X12188, "X12_188", ""},
    {X12189, "X12_189", ""},
    {X12190, "X12_190", ""},
    {X12191, "X12_191", ""},
    {X12194, "X12_194", ""},
    {X12195, "X12_195", ""},
    {X12196, "X12_196", ""},
    {X12197, "X12_197", ""},
    {X12198, "X12_198", ""},
    {X12199, "X12_199", ""},
    {X12200, "X12_200", ""},
    {X12201, "X12_201", ""},
    {X12202, "X12_202", ""},
    {X12203, "X12_203", ""},
    {X12204, "X12_204", ""},
    {X12205, "X12_205", ""},
    {X12206, "X12_206", ""},
    {X12210, "X12_210", ""},
    {X12211, "X12_211", ""},
    {X12212, "X12_212", ""},
    {X12213, "X12_213", ""},
    {X12214, "X12_214", ""},
    {X12215, "X12_215", ""},
    {X12216, "X12_216", ""},
    {X12217, "X12_217", ""},
    {X12218, "X12_218", ""},
    {X12219, "X12_219", ""},
    {X12220, "X12_220", ""},
    {X12222, "X12_222", ""},
    {X12223, "X12_223", ""},
    {X12224, "X12_224", ""},
    {X12225, "X12_225", ""},
    {X12227, "X12_227", ""},
    {X12228, "X12_228", ""},
    {X12240, "X12_240", ""},
    {X12242, "X12_242", ""},
    {X12244, "X12_244", ""},
    {X12245, "X12_245", ""},
    {X12248, "X12_248", ""},
    {X12249, "X12_249", ""},
    {X12250, "X12_250", ""},
    {X12251, "X12_251", ""},
    {X12252, "X12_252", ""},
    {X12255, "X12_255", ""},
    {X12256, "X12_256", ""},
    {X12259, "X12_259", ""},
    {X12260, "X12_260", ""},
    {X12261, "X12_261", ""},
    {X12262, "X12_262", ""},
    {X12263, "X12_263", ""},
    {X12264, "X12_264", ""},
    {X12265, "X12_265", ""},
    {X12266, "X12_266", ""},
    {X12267, "X12_267", ""},
    {X12268, "X12_268", ""},
    {X12269, "X12_269", ""},
    {X12270, "X12_270", ""},
    {X12271, "X12_271", ""},
    {X12272, "X12_272", ""},
    {X12273, "X12_273", ""},
    {X12274, "X12_274", ""},
    {X12275, "X12_275", ""},
    {X12276, "X12_276", ""},
    {X12277, "X12_277", ""},
    {X12278, "X12_278", ""},
    {X12280, "X12_280", ""},
    {X12283, "X12_283", ""},
    {X12284, "X12_284", ""},
    {X12285, "X12_285", ""},
    {X12286, "X12_286", ""},
    {X12288, "X12_288", ""},
    {X12290, "X12_290", ""},
    {X12300, "X12_300", ""},
    {X12301, "X12_301", ""},
    {X12303, "X12_303", ""},
    {X12304, "X12_304", ""},
    {X12309, "X12_309", ""},
    {X12310, "X12_310", ""},
    {X12311, "X12_311", ""},
    {X12312, "X12_312", ""},
    {X12313, "X12_313", ""},
    {X12315, "X12_315", ""},
    {X12317, "X12_317", ""},
    {X12319, "X12_319", ""},
    {X12322, "X12_322", ""},
    {X12323, "X12_323", ""},
    {X12324, "X12_324", ""},
    {X12325, "X12_325", ""},
    {X12326, "X12_326", ""},
    {X12350, "X12_350", ""},
    {X12352, "X12_352", ""},
    {X12353, "X12_353", ""},
    {X12354, "X12_354", ""},
    {X12355, "X12_355", ""},
    {X12356, "X12_356", ""},
    {X12357, "X12_357", ""},
    {X12358, "X12_358", ""},
    {X12361, "X12_361", ""},
    {X12362, "X12_362", ""},
    {X12404, "X12_404", ""},
    {X12410, "X12_410", ""},
    {X12412, "X12_412", ""},
    {X12414, "X12_414", ""},
    {X12417, "X12_417", ""},
    {X12418, "X12_418", ""},
    {X12419, "X12_419", ""},
    {X12420, "X12_420", ""},
    {X12421, "X12_421", ""},
    {X12422, "X12_422", ""},
    {X12423, "X12_423", ""},
    {X12424, "X12_424", ""},
    {X12425, "X12_425", ""},
    {X12426, "X12_426", ""},
    {X12429, "X12_429", ""},
    {X12431, "X12_431", ""},
    {X12432, "X12_432", ""},
    {X12433, "X12_433", ""},
    {X12434, "X12_434", ""},
    {X12435, "X12_435", ""},
    {X12436, "X12_436", ""},
    {X12437, "X12_437", ""},
    {X12440, "X12_440", ""},
    {X12451, "X12_451", ""},
    {X12452, "X12_452", ""},
    {X12453, "X12_453", ""},
    {X12455, "X12_455", ""},
    {X12456, "X12_456", ""},
    {X12460, "X12_460", ""},
    {X12463, "X12_463", ""},
    {X12466, "X12_466", ""},
    {X12468, "X12_468", ""},
    {X12470, "X12_470", ""},
    {X12475, "X12_475", ""},
    {X12485, "X12_485", ""},
    {X12486, "X12_486", ""},
    {X12490, "X12_490", ""},
    {X12492, "X12_492", ""},
    {X12494, "X12_494", ""},
    {X12500, "X12_500", ""},
    {X12501, "X12_501", ""},
    {X12503, "X12_503", ""},
    {X12504, "X12_504", ""},
    {X12511, "X12_511", ""},
    {X12517, "X12_517", ""},
    {X12521, "X12_521", ""},
    {X12527, "X12_527", ""},
    {X12536, "X12_536", ""},
    {X12540, "X12_540", ""},
    {X12561, "X12_561", ""},
    {X12567, "X12_567", ""},
    {X12568, "X12_568", ""},
    {X12601, "X12_601", ""},
    {X12602, "X12_602", ""},
    {X12620, "X12_620", ""},
    {X12625, "X12_625", ""},
    {X12650, "X12_650", ""},
    {X12715, "X12_715", ""},
    {X12753, "X12_753", ""},
    {X12754, "X12_754", ""},
    {X12805, "X12_805", ""},
    {X12806, "X12_806", ""},
    {X12810, "X12_810", ""},
    {X12811, "X12_811", ""},
    {X12812, "X12_812", ""},
    {X12813, "X12_813", ""},
    {X12814, "X12_814", ""},
    {X12815, "X12_815", ""},
    {X12816, "X12_816", ""},
    {X12818, "X12_818", ""},
    {X12819, "X12_819", ""},
    {X12820, "X12_820", ""},
    {X12821, "X12_821", ""},
    {X12822, "X12_822", ""},
    {X12823, "X12_823", ""},
    {X12824, "X12_824", ""},
    {X12826, "X12_826", ""},
    {X12827, "X12_827", ""},
    {X12828, "X12_828", ""},
    {X12829, "X12_829", ""},
    {X12830, "X12_830", ""},
    {X12831, "X12_831", ""},
    {X12832, "X12_832", ""},
    {X12833, "X12_833", ""},
    {X12834, "X12_834", ""},
    {X12835, "X12_835", ""},
    {X12836, "X12_836", ""},
    {X12837, "X12_837", ""},
    {X12838, "X12_838", ""},
    {X12839, "X12_839", ""},
    {X12840, "X12_840", ""},
    {X12841, "X12_841", ""},
    {X12842, "X12_842", ""},
    {X12843, "X12_843", ""},
    {X12844, "X12_844", ""},
    {X12845, "X12_845", ""},
    {X12846, "X12_846", ""},
    {X12847, "X12_847", ""},
    {X12848, "X12_848", ""},
    {X12849, "X12_849", ""},
    {X12850, "X12_850", ""},
    {X12851, "X12_851", ""},
    {X12852, "X12_852", ""},
    {X12853, "X12_853", ""},
    {X12854, "X12_854", ""},
    {X12855, "X12_855", ""},
    {X12856, "X12_856", ""},
    {X12857, "X12_857", ""},
    {X12858, "X12_858", ""},
    {X12859, "X12_859", ""},
    {X12860, "X12_860", ""},
    {X12861, "X12_861", ""},
    {X12862, "X12_862", ""},
    {X12863, "X12_863", ""},
    {X12864, "X12_864", ""},
    {X12865, "X12_865", ""},
    {X12866, "X12_866", ""},
    {X12867, "X12_867", ""},
    {X12868, "X12_868", ""},
    {X12869, "X12_869", ""},
    {X12870, "X12_870", ""},
    {X12871, "X12_871", ""},
    {X12872, "X12_872", ""},
    {X12873, "X12_873", ""},
    {X12874, "X12_874", ""},
    {X12875, "X12_875", ""},
    {X12876, "X12_876", ""},
    {X12877, "X12_877", ""},
    {X12878, "X12_878", ""},
    {X12879, "X12_879", ""},
    {X12880, "X12_880", ""},
    {X12881, "X12_881", ""},
    {X12882, "X12_882", ""},
    {X12883, "X12_883", ""},
    {X12884, "X12_884", ""},
    {X12885, "X12_885", ""},
    {X12886, "X12_886", ""},
    {X12887, "X12_887", ""},
    {X12888, "X12_888", ""},
    {X12889, "X12_889", ""},
    {X12891, "X12_891", ""},
    {X12893, "X12_893", ""},
    {X12894, "X12_894", ""},
    {X12895, "X12_895", ""},
    {X12896, "X12_896", ""},
    {X12920, "X12_920", ""},
    {X12924, "X12_924", ""},
    {X12925, "X12_925", ""},
    {X12926, "X12_926", ""},
    {X12928, "X12_928", ""},
    {X12940, "X12_940", ""},
    {X12943, "X12_943", ""},
    {X12944, "X12_944", ""},
    {X12945, "X12_945", ""},
    {X12947, "X12_947", ""},
    {X12980, "X12_980", ""},
    {X12990, "X12_990", ""},
    {X12993, "X12_993", ""},
    {X12996, "X12_996", ""},
    {X12997, "X12_997", ""},
    {X12998, "X12_998", ""},
    {X12999, "X12_999", ""},
    {X12270X279, "X12_270_X279", ""},
    {X12271X279, "X12_271_X279", ""},
    {X12275X210, "X12_275_X210", ""},
    {X12275X211, "X12_275_X211", ""},
    {X12276X212, "X12_276_X212", ""},
    {X12277X212, "X12_277_X212", ""},
    {X12277X214, "X12_277_X214", ""},
    {X12277X364, "X12_277_X364", ""},
    {X12278X217, "X12_278_X217", ""},
    {X12820X218, "X12_820_X218", ""},
    {X12820X306, "X12_820_X306", ""},
    {X12824X186, "X12_824_X186", ""},
    {X12834X220, "X12_834_X220", ""},
    {X12834X307, "X12_834_X307", ""},
    {X12834X318, "X12_834_X318", ""},
    {X12835X221, "X12_835_X221", ""},
    {X12837X222, "X12_837_X222", ""},
    {X12837X223, "X12_837_X223", ""},
    {X12837X224, "X12_837_X224", ""},
    {X12837X291, "X12_837_X291", ""},
    {X12837X292, "X12_837_X292", ""},
    {X12837X298, "X12_837_X298", ""},
    {X12999X231, "X12_999_X231", ""},
  )

  # Contains configuration options for X12 EDI validation. This structure
  # allows you to specify custom validation rules that will be applied
  # during EDI document processing, including element length constraints,
  # code list modifications, and element requirement changes. These
  # validation options provide flexibility to accommodate trading
  # partner-specific requirements while maintaining EDI compliance. The
  # validation rules are applied in addition to standard X12 validation to
  # ensure documents meet both standard and custom requirements.
  class X12ValidationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a list of validation rules to apply during EDI document
    # processing. These rules can include code list modifications, element
    # length constraints, and element requirement changes.
    member validation_rules : ::Array(AWS::B2bi::X12ValidationRule::Type), "validationRules", converter: AWS::B2bi::X12ValidationRule::JSONArrayConverter

    define_shape_methods
  end

  # Represents a single validation rule that can be applied during X12 EDI
  # processing. This is a union type that can contain one of several specific
  # validation rule types: code list validation rules for modifying allowed
  # element codes, element length validation rules for enforcing custom length
  # constraints, or element requirement validation rules for changing
  # mandatory/optional status. Each validation rule targets specific aspects
  # of EDI document validation to ensure compliance with trading partner
  # requirements and business rules.
  module X12ValidationRule
    module Readers
      define_variant_readers(
        {as_code_list_validation_rule, Variants::CodeListValidationRule, AWS::B2bi::X12CodeListValidationRule},
        {as_element_length_validation_rule, Variants::ElementLengthValidationRule, AWS::B2bi::X12ElementLengthValidationRule},
        {as_element_requirement_validation_rule, Variants::ElementRequirementValidationRule, AWS::B2bi::X12ElementRequirementValidationRule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies a code list validation rule that modifies the allowed code
      # values for a specific X12 element. This rule enables you to customize
      # which codes are considered valid for an element, allowing for trading
      # partner-specific code requirements.
      class CodeListValidationRule
        getter value : AWS::B2bi::X12CodeListValidationRule

        def initialize(@value : AWS::B2bi::X12CodeListValidationRule)
        end

        include Readers
        override_variant_reader(as_code_list_validation_rule, AWS::B2bi::X12CodeListValidationRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::X12CodeListValidationRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies an element length validation rule that defines custom length
      # constraints for a specific X12 element. This rule allows you to
      # enforce minimum and maximum length requirements that may differ from
      # the standard X12 specification.
      class ElementLengthValidationRule
        getter value : AWS::B2bi::X12ElementLengthValidationRule

        def initialize(@value : AWS::B2bi::X12ElementLengthValidationRule)
        end

        include Readers
        override_variant_reader(as_element_length_validation_rule, AWS::B2bi::X12ElementLengthValidationRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::X12ElementLengthValidationRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies an element requirement validation rule that modifies whether
      # a specific X12 element is required or optional within a segment. This
      # rule provides flexibility to accommodate different trading partner
      # requirements for element presence.
      class ElementRequirementValidationRule
        getter value : AWS::B2bi::X12ElementRequirementValidationRule

        def initialize(@value : AWS::B2bi::X12ElementRequirementValidationRule)
        end

        include Readers
        override_variant_reader(as_element_requirement_validation_rule, AWS::B2bi::X12ElementRequirementValidationRule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::B2bi::X12ElementRequirementValidationRule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CodeListValidationRule | Variants::ElementLengthValidationRule | Variants::ElementRequirementValidationRule | Unknown

    define_variant_factories(
      {code_list_validation_rule, CodeListValidationRule, AWS::B2bi::X12CodeListValidationRule},
      {element_length_validation_rule, ElementLengthValidationRule, AWS::B2bi::X12ElementLengthValidationRule},
      {element_requirement_validation_rule, ElementRequirementValidationRule, AWS::B2bi::X12ElementRequirementValidationRule},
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
                 when "codeListValidationRule"           then Variants::CodeListValidationRule.new(pull)
                 when "elementLengthValidationRule"      then Variants::ElementLengthValidationRule.new(pull)
                 when "elementRequirementValidationRule" then Variants::ElementRequirementValidationRule.new(pull)
                 else                                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "X12ValidationRule",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "X12ValidationRule",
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
              in Variants::CodeListValidationRule           then "codeListValidationRule"
              in Variants::ElementLengthValidationRule      then "elementLengthValidationRule"
              in Variants::ElementRequirementValidationRule then "elementRequirementValidationRule"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("B2bi::X12ValidationRule::Unknown"))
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
        pull.read_array { arr << ::AWS::B2bi::X12ValidationRule.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::B2bi::X12ValidationRule.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::B2bi::X12ValidationRule.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::B2bi::X12ValidationRule.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::B2bi::X12Version, X12Version,
    {Version4010, "VERSION_4010", ""},
    {Version4030, "VERSION_4030", ""},
    {Version4050, "VERSION_4050", ""},
    {Version4060, "VERSION_4060", ""},
    {Version5010, "VERSION_5010", ""},
    {Version5010Hipaa, "VERSION_5010_HIPAA", ""},
  )
end
