require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppConfigData
  # Detailed information about the input that failed to satisfy the
  # constraints specified by a call.
  module BadRequestDetails
    module Readers
      define_variant_readers(
        {as_invalid_parameters, Variants::InvalidParameters, ::Hash(::String, AWS::AppConfigData::InvalidParameterDetail)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # One or more specified parameters are not valid for the call.
      class InvalidParameters
        getter value : ::Hash(::String, AWS::AppConfigData::InvalidParameterDetail)

        def initialize(@value : ::Hash(::String, AWS::AppConfigData::InvalidParameterDetail))
        end

        include Readers
        override_variant_reader(as_invalid_parameters, ::Hash(::String, AWS::AppConfigData::InvalidParameterDetail))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::AppConfigData::InvalidParameterDetail
          pull.read_object do |__key|
            h[__key] = AWS::AppConfigData::InvalidParameterDetail.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InvalidParameters | Unknown

    define_variant_factories(
      {invalid_parameters, InvalidParameters, ::Hash(::String, AWS::AppConfigData::InvalidParameterDetail)},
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
                 when "InvalidParameters" then Variants::InvalidParameters.new(pull)
                 else                          Unknown.new(pull)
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
              in Variants::InvalidParameters then "InvalidParameters"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppConfigData::BadRequestDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::AppConfigData::BadRequestDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppConfigData::BadRequestDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppConfigData::BadRequestDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppConfigData::BadRequestDetails.to_json(__v, json) } }
        end
      end
    end
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Code indicating the reason the request was invalid.
    member reason : (AWS::AppConfigData::BadRequestReason | ::String), "Reason", converter: AWS::AppConfigData::Converters::BadRequestReason

    # Details describing why the request was invalid.
    member details : AWS::AppConfigData::BadRequestDetails::Type, "Details", converter: AWS::AppConfigData::BadRequestDetails

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfigData::BadRequestReason, BadRequestReason,
    {InvalidParameters, "InvalidParameters", "Indicates there was a problem with one or more of the parameters. See\nInvalidParameters in the BadRequestDetails for more information."},
  )

  class GetLatestConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Token describing the current state of the configuration session. To
    # obtain a token, first call the StartConfigurationSession API. Note
    # that every call to `GetLatestConfiguration` will return a new
    # `ConfigurationToken` (`NextPollConfigurationToken` in the response)
    # and *must* be provided to subsequent `GetLatestConfiguration` API
    # calls.
    #
    # **Important:**
    #
    # This token should only be used once. To support long poll use cases,
    # the token is valid for up to 24 hours. If a `GetLatestConfiguration`
    # call uses an expired token, the system returns `BadRequestException`.
    member configuration_token : ::String, "ConfigurationToken", ignore_serialize: true, required: true, http: {location: :query, wire: "configuration_token"}

    define_shape_methods
  end

  class GetLatestConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The latest token describing the current state of the configuration
    # session. This *must* be provided to the next call to
    # `GetLatestConfiguration.`
    #
    # **Important:**
    #
    # This token should only be used once. To support long poll use cases,
    # the token is valid for up to 24 hours. If a `GetLatestConfiguration`
    # call uses an expired token, the system returns `BadRequestException`.
    member next_poll_configuration_token : ::String, "NextPollConfigurationToken", ignore_serialize: true, http: {location: :header, wire: "Next-Poll-Configuration-Token"}

    # The amount of time the client should wait before polling for
    # configuration updates again. Use
    # `RequiredMinimumPollIntervalInSeconds` to set the desired poll
    # interval.
    member next_poll_interval_in_seconds : ::Int32, "NextPollIntervalInSeconds", default: 0, ignore_serialize: true, http: {location: :header, wire: "Next-Poll-Interval-In-Seconds"}

    # A standard MIME type describing the format of the configuration
    # content.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The data of the configuration. This may be empty if the client already
    # has the latest version of configuration.
    member configuration : ::Bytes, "Configuration", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    # The user-defined label for the AppConfig hosted configuration version.
    # This attribute doesn't apply if the configuration is not from an
    # AppConfig hosted configuration version. If the client already has the
    # latest version of the configuration data, this value is empty.
    member version_label : ::String, "VersionLabel", ignore_serialize: true, http: {location: :header, wire: "Version-Label"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_poll_configuration_token="
      @next_poll_configuration_token.inspect(io)
      io << ", next_poll_interval_in_seconds="
      @next_poll_interval_in_seconds.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", version_label="
      @version_label.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was an internal failure in the service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Information about an invalid parameter.
  class InvalidParameterDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason the parameter is invalid.
    member problem : (AWS::AppConfigData::InvalidParameterProblem | ::String), "Problem", converter: AWS::AppConfigData::Converters::InvalidParameterProblem

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfigData::InvalidParameterProblem, InvalidParameterProblem,
    {Corrupted, "Corrupted", "The parameter was corrupted and could not be understood by the service."},
    {Expired, "Expired", "The parameter was expired and can no longer be used."},
    {PollIntervalNotSatisfied, "PollIntervalNotSatisfied", "The client called the service before the time specified in the poll\ninterval."},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The type of resource that was not found.
    member resource_type : (AWS::AppConfigData::ResourceType | ::String), "ResourceType", converter: AWS::AppConfigData::Converters::ResourceType

    # A map indicating which parameters in the request reference the
    # resource that was not found.
    member referenced_by : ::Hash(::String, ::String), "ReferencedBy"

    define_shape_methods
  end

  # The requested resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppConfigData::ResourceType, ResourceType,
    {Application, "Application", "Resource type value for the Application resource."},
    {ConfigurationProfile, "ConfigurationProfile", "Resource type value for the ConfigurationProfile resource."},
    {Deployment, "Deployment", "Resource type value for the Deployment resource."},
    {Environment, "Environment", "Resource type value for the Environment resource."},
    {Configuration, "Configuration", "Resource type value for the Configuration resource."},
  )

  class StartConfigurationSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The application ID or the application name.
    member application_identifier : ::String, "ApplicationIdentifier", required: true

    # **Required.**
    # The environment ID or the environment name.
    member environment_identifier : ::String, "EnvironmentIdentifier", required: true

    # **Required.**
    # The configuration profile ID or the configuration profile name.
    member configuration_profile_identifier : ::String, "ConfigurationProfileIdentifier", required: true

    # Sets a constraint on a session. If you specify a value of, for
    # example, 60 seconds, then the client that established the session
    # can't call GetLatestConfiguration more frequently than every 60
    # seconds.
    member required_minimum_poll_interval_in_seconds : ::Int32, "RequiredMinimumPollIntervalInSeconds"

    define_shape_methods
  end

  class StartConfigurationSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token encapsulating state about the configuration session. Provide
    # this token to the `GetLatestConfiguration` API to retrieve
    # configuration data.
    #
    # **Important:**
    #
    # This token should only be used once in your first call to
    # `GetLatestConfiguration`. You *must* use the new token in the
    # `GetLatestConfiguration` response (`NextPollConfigurationToken`) in
    # each subsequent call to `GetLatestConfiguration`.
    #
    # The `InitialConfigurationToken` and `NextPollConfigurationToken`
    # should only be used once. To support long poll use cases, the tokens
    # are valid for up to 24 hours. If a `GetLatestConfiguration` call uses
    # an expired token, the system returns `BadRequestException`.
    member initial_configuration_token : ::String, "InitialConfigurationToken"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end
end
