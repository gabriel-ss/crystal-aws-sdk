require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppConfigCloudExtension
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # Why access was denied.
    member reason : (AWS::AppConfigCloudExtension::AccessDeniedReason | ::String), "reason", converter: AWS::AppConfigCloudExtension::Converters::AccessDeniedReason

    define_shape_methods
  end

  # Access was denied. The reason says whether AWS Cloud Extensions couldn't
  # authenticate the caller, or a service the Extension calls denied it.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The reasons access is denied.
  ::AWS::Core.define_aws_enum(::AWS::AppConfigCloudExtension::AccessDeniedReason, AccessDeniedReason,
    {MissingAuthentication, "MISSING_AUTHENTICATION", "The request isn't signed."},
    {SignatureExpired, "SIGNATURE_EXPIRED", "The request's signing time is too far from the clock of AWS Cloud\nExtensions."},
    {UnknownAccessKey, "UNKNOWN_ACCESS_KEY", "The request is signed with an access key id the Extension doesn't accept."},
    {IamCredentialUsed, "IAM_CREDENTIAL_USED", "The request is signed with an IAM credential rather than the access key id\nissued for the profile."},
    {SignatureMismatch, "SIGNATURE_MISMATCH", "The request's signature doesn't match the one AWS Cloud Extensions\ncalculated, or the Authorization header can't be read."},
    {AccessDeniedByRemote, "ACCESS_DENIED_BY_REMOTE", "A service the Extension calls denied it access, such as an IAM policy that\ndoesn't allow the call, or credentials the service doesn't accept. The\nmessage gives the service's error."},
  )

  struct BadGatewayExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # Why no usable answer came back, and so what to fix.
    member reason : (AWS::AppConfigCloudExtension::BadGatewayReason | ::String), "reason", converter: AWS::AppConfigCloudExtension::Converters::BadGatewayReason

    # The Extension the request is for, when the reason concerns one.
    member extension : ::String, "extension"

    # The Extension's version, when the reason concerns one.
    member version : ::String, "version"

    define_shape_methods
  end

  # No usable answer came back: from the service AWS Cloud Extensions
  # retrieves its profile from, from the Extension, or from a service the
  # Extension calls. The reason says what to do, such as fixing the profile
  # or role, checking the Extension's settings, or using an earlier version
  # of the Extension.
  class BadGatewayException < ServiceError
    json_error BadGatewayExceptionPayload, message: message, message_key: "message"
  end

  # The reasons no usable answer came back.
  ::AWS::Core.define_aws_enum(::AWS::AppConfigCloudExtension::BadGatewayReason, BadGatewayReason,
    {ProfileNotFound, "PROFILE_NOT_FOUND", "The AWS Cloud Extensions profile doesn't exist, or the account has no\ndefault profile."},
    {ProfileAccessDenied, "PROFILE_ACCESS_DENIED", "The credentials of AWS Cloud Extensions aren't allowed to retrieve its\nprofile."},
    {ProfileRetrievalThrottled, "PROFILE_RETRIEVAL_THROTTLED", "Retrieving the profile was throttled. If it persists, request a higher\nlimit."},
    {ProfileRetrievalFailed, "PROFILE_RETRIEVAL_FAILED", "Retrieving the profile failed for another reason, such as the network."},
    {ProfileUnreadable, "PROFILE_UNREADABLE", "The profile that was retrieved can't be read."},
    {ExtensionInvalidResponse, "EXTENSION_INVALID_RESPONSE", "The Extension returned an error the operation doesn't declare, or output\nthat doesn't fit the model."},
    {ExtensionCrashed, "EXTENSION_CRASHED", "The Extension failed while handling the call."},
    {ExtensionInitializeFailed, "EXTENSION_INITIALIZE_FAILED", "The Extension's initialize failed, which is often a setting the Extension\ncan't use."},
    {ExtensionUnreadable, "EXTENSION_UNREADABLE", "The Extension's code can't be run: it doesn't compile, or it was built in\na mode AWS Cloud Extensions doesn't support."},
    {ExtensionLoadFailed, "EXTENSION_LOAD_FAILED", "The Extension failed to load for another reason. That version isn't\nretried."},
    {RemoteUnreachable, "REMOTE_UNREACHABLE", "The Extension couldn't reach a service it calls, for example because of\nDNS, a refused connection, or TLS. The Extension doesn't raise it today;\nsuch failures are an InternalServerException."},
  )

  # The constraint a value failed, named for the Smithy trait or rule that
  # declares it, with what it allows.
  module Constraint
    module Readers
      define_variant_readers(
        {as_required, Variants::Required, ::Bool},
        {as_type_v, Variants::Type, AWS::AppConfigCloudExtension::TypeConstraint},
        {as_length, Variants::Length, AWS::AppConfigCloudExtension::LengthConstraint},
        {as_range, Variants::Range_, AWS::AppConfigCloudExtension::RangeConstraint},
        {as_pattern, Variants::Pattern, AWS::AppConfigCloudExtension::PatternConstraint},
        {as_enum_v, Variants::Enum, AWS::AppConfigCloudExtension::EnumConstraint},
        {as_union_v, Variants::Union, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The member is @required and missing. Always true when set.
      class Required
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_required, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value is not the member's type.
      class Type
        getter value : AWS::AppConfigCloudExtension::TypeConstraint

        def initialize(@value : AWS::AppConfigCloudExtension::TypeConstraint)
        end

        include Readers
        override_variant_reader(as_type_v, AWS::AppConfigCloudExtension::TypeConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppConfigCloudExtension::TypeConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value's length is outside @length.
      class Length
        getter value : AWS::AppConfigCloudExtension::LengthConstraint

        def initialize(@value : AWS::AppConfigCloudExtension::LengthConstraint)
        end

        include Readers
        override_variant_reader(as_length, AWS::AppConfigCloudExtension::LengthConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppConfigCloudExtension::LengthConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value is outside @range.
      class Range_
        getter value : AWS::AppConfigCloudExtension::RangeConstraint

        def initialize(@value : AWS::AppConfigCloudExtension::RangeConstraint)
        end

        include Readers
        override_variant_reader(as_range, AWS::AppConfigCloudExtension::RangeConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppConfigCloudExtension::RangeConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value doesn't match @pattern.
      class Pattern
        getter value : AWS::AppConfigCloudExtension::PatternConstraint

        def initialize(@value : AWS::AppConfigCloudExtension::PatternConstraint)
        end

        include Readers
        override_variant_reader(as_pattern, AWS::AppConfigCloudExtension::PatternConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppConfigCloudExtension::PatternConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value is not one of the enum's values.
      class Enum
        getter value : AWS::AppConfigCloudExtension::EnumConstraint

        def initialize(@value : AWS::AppConfigCloudExtension::EnumConstraint)
        end

        include Readers
        override_variant_reader(as_enum_v, AWS::AppConfigCloudExtension::EnumConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppConfigCloudExtension::EnumConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The union sets no member or more than one. Always true when set.
      class Union
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_union_v, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Required | Variants::Type | Variants::Length | Variants::Range_ | Variants::Pattern | Variants::Enum | Variants::Union | Unknown

    define_variant_factories(
      {required, Required, ::Bool},
      {type_v, Type, AWS::AppConfigCloudExtension::TypeConstraint},
      {length, Length, AWS::AppConfigCloudExtension::LengthConstraint},
      {range, Range_, AWS::AppConfigCloudExtension::RangeConstraint},
      {pattern, Pattern, AWS::AppConfigCloudExtension::PatternConstraint},
      {enum_v, Enum, AWS::AppConfigCloudExtension::EnumConstraint},
      {union_v, Union, ::Bool},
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
                 when "required" then Variants::Required.new(pull)
                 when "type"     then Variants::Type.new(pull)
                 when "length"   then Variants::Length.new(pull)
                 when "range"    then Variants::Range_.new(pull)
                 when "pattern"  then Variants::Pattern.new(pull)
                 when "enum"     then Variants::Enum.new(pull)
                 when "union"    then Variants::Union.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Constraint",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Constraint",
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
              in Variants::Required then "required"
              in Variants::Type     then "type"
              in Variants::Length   then "length"
              in Variants::Range_   then "range"
              in Variants::Pattern  then "pattern"
              in Variants::Enum     then "enum"
              in Variants::Union    then "union"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppConfigCloudExtension::Constraint::Unknown"))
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
        pull.read_array { arr << ::AWS::AppConfigCloudExtension::Constraint.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppConfigCloudExtension::Constraint.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppConfigCloudExtension::Constraint.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppConfigCloudExtension::Constraint.to_json(__v, json) } }
        end
      end
    end
  end

  # The value is not one of the allowed values.
  class EnumConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The values allowed.
    member allowed : ::Array(::String), "allowed", required: true

    define_shape_methods
  end

  # A member whose value failed one of its constraints.
  class FieldConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The member's path from the input: a.b for a nested member, a[0] for a
    # list element, a[key] for a map value.
    member field : ::String, "field", required: true

    # **Required.**
    # The constraint the value failed.
    member constraint : AWS::AppConfigCloudExtension::Constraint::Type, "constraint", converter: AWS::AppConfigCloudExtension::Constraint, required: true

    # The value as sent. It is omitted for a missing member, a length or
    # union failure, and a @sensitive member.
    member value : ::String, "value"

    define_shape_methods
  end

  # A flag attribute value. Exactly one member is set, according to the
  # attribute's type.
  module FlagAttributeValue
    module Readers
      define_variant_readers(
        {as_string, Variants::String_, ::String},
        {as_number, Variants::Number, ::Float64},
        {as_boolean, Variants::Boolean, ::Bool},
        {as_string_list, Variants::StringList, ::Array(::String)},
        {as_number_list, Variants::NumberList, ::Array(::Float64)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string attribute value.
      class String_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A number attribute value.
      class Number
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_number, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # A boolean attribute value.
      class Boolean
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of strings attribute value.
      class StringList
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of numbers attribute value.
      class NumberList
        getter value : ::Array(::Float64)

        def initialize(@value : ::Array(::Float64))
        end

        include Readers
        override_variant_reader(as_number_list, ::Array(::Float64))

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

    alias Type = Variants::String_ | Variants::Number | Variants::Boolean | Variants::StringList | Variants::NumberList | Unknown

    define_variant_factories(
      {string, String_, ::String},
      {number, Number, ::Float64},
      {boolean, Boolean, ::Bool},
      {string_list, StringList, ::Array(::String)},
      {number_list, NumberList, ::Array(::Float64)},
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
                 when "string"     then Variants::String_.new(pull)
                 when "number"     then Variants::Number.new(pull)
                 when "boolean"    then Variants::Boolean.new(pull)
                 when "stringList" then Variants::StringList.new(pull)
                 when "numberList" then Variants::NumberList.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FlagAttributeValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FlagAttributeValue",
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
              in Variants::String_    then "string"
              in Variants::Number     then "number"
              in Variants::Boolean    then "boolean"
              in Variants::StringList then "stringList"
              in Variants::NumberList then "numberList"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppConfigCloudExtension::FlagAttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::AppConfigCloudExtension::FlagAttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppConfigCloudExtension::FlagAttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppConfigCloudExtension::FlagAttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppConfigCloudExtension::FlagAttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The input of GetConfiguration.
  class GetConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the AWS AppConfig application.
    member application : ::String, "application", required: true

    # **Required.**
    # The name or ID of the AWS AppConfig environment the configuration is
    # deployed to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name or ID of the AWS AppConfig configuration profile.
    member configuration : ::String, "configuration", required: true

    define_shape_methods
  end

  # The output of GetConfiguration.
  class GetConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The deployed configuration's content. For a feature flag profile, the
    # flags rendered as JSON without request context.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The content type of the deployed configuration, such as
    # application/json.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # A value that changes whenever the served content changes. Compare it
    # with an earlier value to detect a change.
    member revision : ::String, "revision", required: true

    # The label of the deployed configuration version, present only when the
    # version has a label.
    member version_label : ::String, "versionLabel"

    define_shape_methods
  end

  # The input of GetFlag.
  class GetFlagRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ID of the AWS AppConfig application.
    member application : ::String, "application", required: true

    # **Required.**
    # The name or ID of the AWS AppConfig environment the configuration is
    # deployed to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name or ID of the feature flag configuration profile.
    member configuration : ::String, "configuration", required: true

    # **Required.**
    # The key of the flag to return.
    member flag : ::String, "flag", required: true

    # The request context that the flag's variant rules are evaluated
    # against.
    member context : ::Hash(::String, ::String), "context"

    define_shape_methods
  end

  # The output of GetFlag.
  class GetFlagResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether the flag is enabled.
    member enabled : ::Bool, "enabled", required: true

    # The name of the variant the request context matched, absent when the
    # flag has no variants.
    member variant : ::String, "variant"

    # The flag's attribute values, by attribute key, absent when the flag
    # has none.
    member attributes : ::Hash(::String, AWS::AppConfigCloudExtension::FlagAttributeValue::Type), "attributes", converter: AWS::AppConfigCloudExtension::FlagAttributeValue::JSONHashValueConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected internal error occurred. Retry the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The value's length is outside the allowed range.
  class LengthConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value's length.
    member tested : ::Int64, "tested", required: true

    # The shortest length allowed.
    member min : ::Int64, "min"

    # The longest length allowed.
    member max : ::Int64, "max"

    define_shape_methods
  end

  struct LoopDetectedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is part of a chain of calls that loops back through AWS
  # Cloud Extensions.
  class LoopDetectedException < ServiceError
    json_error LoopDetectedExceptionPayload, message: message, message_key: "message"
  end

  # The value doesn't match the required pattern.
  class PatternConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pattern the value must match.
    member pattern : ::String, "pattern", required: true

    define_shape_methods
  end

  # The value is outside the allowed range.
  class RangeConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The smallest value allowed.
    member min : ::Float64, "min", converter: AWS::JSON::Float64Converter

    # The largest value allowed.
    member max : ::Float64, "max", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  struct RequestEntityTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request body is larger than AWS Cloud Extensions accepts.
  class RequestEntityTooLargeException < ServiceError
    json_error RequestEntityTooLargeExceptionPayload, message: message, message_key: "message"
  end

  # A request the Extension refused for a reason of its own, named by
  # problem.
  class SemanticError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An UPPER_SNAKE code for what was wrong.
    member problem : ::String, "problem", required: true

    # The member or item the problem concerns.
    member item : ::String, "item"

    # The value the problem concerns.
    member value : ::String, "value"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # Why the request can't be served now.
    member reason : (AWS::AppConfigCloudExtension::ServiceUnavailableReason | ::String), "reason", converter: AWS::AppConfigCloudExtension::Converters::ServiceUnavailableReason

    # The Extension the request is for, when the reason concerns one.
    member extension : ::String, "extension"

    define_shape_methods
  end

  # AWS Cloud Extensions can't serve the request now. Retry it.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # The reasons AWS Cloud Extensions can't serve a request now.
  ::AWS::Core.define_aws_enum(::AWS::AppConfigCloudExtension::ServiceUnavailableReason, ServiceUnavailableReason,
    {ProfileLoading, "PROFILE_LOADING", "The first retrieval of the AWS Cloud Extensions profile hasn't finished."},
    {ExtensionLoading, "EXTENSION_LOADING", "The profile lists the Extension, and it is still loading."},
    {ExtensionRemoved, "EXTENSION_REMOVED", "The Extension was removed from the profile before the call finished."},
    {ExtensionReloaded, "EXTENSION_RELOADED", "A new version or new settings of the Extension replaced the ones running\nthe call before it finished."},
    {ExtensionExited, "EXTENSION_EXITED", "The Extension exited before the call finished."},
    {RuntimeShuttingDown, "RUNTIME_SHUTTING_DOWN", "AWS Cloud Extensions is shutting down."},
    {SecretKeyUnavailable, "SECRET_KEY_UNAVAILABLE", "AWS Cloud Extensions can't read the Extension's secret key, so it can't\ncheck the caller's signature."},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # What throttled the call.
    member reason : (AWS::AppConfigCloudExtension::ThrottlingReason | ::String), "reason", converter: AWS::AppConfigCloudExtension::Converters::ThrottlingReason

    # **Required.**
    # The Extension the call is for.
    member extension : ::String, "extension"

    # Not set by AWS SDK clients: AWS Cloud Extensions sends the retry
    # delay, in seconds, only in the Retry-After response header.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The call was throttled. Retry after the time Retry-After gives, when it
  # is set. The reason says what throttled it.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # The sources of throttling.
  ::AWS::Core.define_aws_enum(::AWS::AppConfigCloudExtension::ThrottlingReason, ThrottlingReason,
    {ThrottledByRuntime, "THROTTLED_BY_RUNTIME", "The Extension has as many calls in progress as AWS Cloud Extensions admits\non this host."},
    {ThrottledByRemote, "THROTTLED_BY_REMOTE", "A service the Extension calls throttled it."},
  )

  # The value is not of the member's type.
  class TypeConstraint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Smithy type the value must have, such as integer or timestamp.
    member expected : ::String, "expected", required: true

    define_shape_methods
  end

  struct UpgradeRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # What needs the newer version.
    member reason : (AWS::AppConfigCloudExtension::UpgradeRequiredReason | ::String), "reason", converter: AWS::AppConfigCloudExtension::Converters::UpgradeRequiredReason

    # **Required.**
    # The Extension the request is for.
    member extension : ::String, "extension"

    # **Required.**
    # The Extension's version.
    member version : ::String, "version"

    define_shape_methods
  end

  # The Extension needs a newer version of AWS Cloud Extensions. Upgrade it,
  # or use an earlier version of the Extension.
  class UpgradeRequiredException < ServiceError
    json_error UpgradeRequiredExceptionPayload, message: message, message_key: "message"
  end

  # The reasons an Extension needs a newer version of AWS Cloud Extensions.
  ::AWS::Core.define_aws_enum(::AWS::AppConfigCloudExtension::UpgradeRequiredReason, UpgradeRequiredReason,
    {ExtensionRequiresRuntimeUpgrade, "EXTENSION_REQUIRES_RUNTIME_UPGRADE", "The Extension needs a host function or module only a newer version of AWS\nCloud Extensions provides."},
    {AuthenticationRequiresRuntimeUpgrade, "AUTHENTICATION_REQUIRES_RUNTIME_UPGRADE", "The Extension's profile entry uses an authentication only a newer version\nof AWS Cloud Extensions can check."},
  )

  # One validation failure: either a constraint a member failed, or a semantic
  # error.
  module ValidationError
    module Readers
      define_variant_readers(
        {as_field_constraint, Variants::FieldConstraint, AWS::AppConfigCloudExtension::FieldConstraint},
        {as_semantic_error, Variants::SemanticError, AWS::AppConfigCloudExtension::SemanticError},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A member's value failed a constraint the model declares.
      class FieldConstraint
        getter value : AWS::AppConfigCloudExtension::FieldConstraint

        def initialize(@value : AWS::AppConfigCloudExtension::FieldConstraint)
        end

        include Readers
        override_variant_reader(as_field_constraint, AWS::AppConfigCloudExtension::FieldConstraint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppConfigCloudExtension::FieldConstraint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A request the Extension refused for a reason of its own.
      class SemanticError
        getter value : AWS::AppConfigCloudExtension::SemanticError

        def initialize(@value : AWS::AppConfigCloudExtension::SemanticError)
        end

        include Readers
        override_variant_reader(as_semantic_error, AWS::AppConfigCloudExtension::SemanticError)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppConfigCloudExtension::SemanticError.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::FieldConstraint | Variants::SemanticError | Unknown

    define_variant_factories(
      {field_constraint, FieldConstraint, AWS::AppConfigCloudExtension::FieldConstraint},
      {semantic_error, SemanticError, AWS::AppConfigCloudExtension::SemanticError},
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
                 when "fieldConstraint" then Variants::FieldConstraint.new(pull)
                 when "semanticError"   then Variants::SemanticError.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ValidationError",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ValidationError",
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
              in Variants::FieldConstraint then "fieldConstraint"
              in Variants::SemanticError   then "semanticError"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppConfigCloudExtension::ValidationError::Unknown"))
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
        pull.read_array { arr << ::AWS::AppConfigCloudExtension::ValidationError.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppConfigCloudExtension::ValidationError.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppConfigCloudExtension::ValidationError.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppConfigCloudExtension::ValidationError.to_json(__v, json) } }
        end
      end
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # Why the request is invalid.
    member reason : (AWS::AppConfigCloudExtension::ValidationExceptionReason | ::String), "reason", converter: AWS::AppConfigCloudExtension::Converters::ValidationExceptionReason

    # The failures, when reason is FIELD_VALIDATION_FAILED. A configuration
    # or flag that doesn't exist is a semanticError with problem
    # RESOURCE_NOT_FOUND or FLAG_NOT_FOUND.
    member errors : ::Array(AWS::AppConfigCloudExtension::ValidationError::Type), "errors", converter: AWS::AppConfigCloudExtension::ValidationError::JSONArrayConverter

    define_shape_methods
  end

  # The request does not fit the operation's model. The message describes
  # every failure and may change; read reason and errors to act on them.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The reasons a request is invalid.
  ::AWS::Core.define_aws_enum(::AWS::AppConfigCloudExtension::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", "One or more members failed validation, or the request was refused for a\nreason in errors, such as a semanticError problem of RESOURCE_NOT_FOUND,\nFLAG_NOT_FOUND or FLAG_UNREADABLE."},
    {CannotParse, "CANNOT_PARSE", "The request body is not valid JSON or doesn't have the shape of the\noperation's input."},
    {UnknownOperation, "UNKNOWN_OPERATION", "No operation matches the request."},
  )
end
