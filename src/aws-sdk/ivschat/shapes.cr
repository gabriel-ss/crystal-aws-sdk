require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Ivschat
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Ivschat::ChatTokenCapability, ChatTokenCapability,
    {SendMessage, "SEND_MESSAGE", ""},
    {DisconnectUser, "DISCONNECT_USER", ""},
    {DeleteMessage, "DELETE_MESSAGE", ""},
  )

  # Specifies a CloudWatch Logs location where chat logs will be stored.
  class CloudWatchLogsDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the Amazon Cloudwatch Logs destination where chat activity
    # will be logged.
    member log_group_name : ::String, "logGroupName", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member resource_id : ::String, "resourceId"

    # **Required.**
    member resource_type : (AWS::Ivschat::ResourceType | ::String), "resourceType", converter: AWS::Ivschat::Converters::ResourceType

    define_shape_methods
  end

  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateChatTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the room that the client is trying to access. Currently
    # this must be an ARN.
    member room_identifier : ::String, "roomIdentifier", required: true

    # **Required.**
    # Application-provided ID that uniquely identifies the user associated
    # with this token. This can be any UTF-8 encoded text.
    member user_id : ::String, "userId", required: true

    # Set of capabilities that the user is allowed to perform in the room.
    # Default: None (the capability to view messages is implicitly included
    # in all requests).
    member capabilities : ::Array((AWS::Ivschat::ChatTokenCapability | ::String)), "capabilities", converter: ::JSON::ArrayConverter(AWS::Ivschat::Converters::ChatTokenCapability)

    # Session duration (in minutes), after which the session expires.
    # Default: 60 (1 hour).
    member session_duration_in_minutes : ::Int32, "sessionDurationInMinutes"

    # Application-provided attributes to encode into the token and attach to
    # a chat session. Map keys and values can contain UTF-8 encoded text.
    # The maximum length of this field is 1 KB total.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room_identifier="
      @room_identifier.inspect(io)
      io << ", user_id="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", session_duration_in_minutes="
      @session_duration_in_minutes.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateChatTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The issued client token, encrypted.
    member token : ::String, "token"

    # Time after which the token is no longer valid and cannot be used to
    # connect to a room. This is an ISO 8601 timestamp; *note that this is
    # returned as a string*.
    member token_expiration_time : ::Time, "tokenExpirationTime", converter: AWS::JSON::DateTimeStringConverter

    # Time after which an end user's session is no longer valid. This is an
    # ISO 8601 timestamp; *note that this is returned as a string*.
    member session_expiration_time : ::Time, "sessionExpirationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token="
      io << "[REDACTED]"
      io << ", token_expiration_time="
      @token_expiration_time.inspect(io)
      io << ", session_expiration_time="
      @session_expiration_time.inspect(io)
      io << ">"
    end
  end

  class CreateLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A complex type that contains a destination configuration for where
    # chat content will be logged. There can be only one type of destination
    # (`cloudWatchLogs`, `firehose`, or `s3`) in a
    # `destinationConfiguration`.
    member destination_configuration : AWS::Ivschat::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::Ivschat::DestinationConfiguration, required: true

    # Logging-configuration name. The value does not need to be unique.
    member name : ::String, "name"

    # Tags to attach to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS Chat has no constraints on tags beyond what
    # is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Logging-configuration ARN, assigned by the system.
    member arn : ::String, "arn"

    # Logging-configuration ID, generated by the system. This is a relative
    # identifier, the part of the ARN that uniquely identifies the logging
    # configuration.
    member id : ::String, "id"

    # Time when the logging configuration was created. This is an ISO 8601
    # timestamp; *note that this is returned as a string*.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter

    # Time of the logging configuration’s last update. This is an ISO 8601
    # timestamp; *note that this is returned as a string*.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # Logging-configuration name, from the request (if specified).
    member name : ::String, "name"

    # A complex type that contains a destination configuration for where
    # chat content will be logged, from the request. There is only one type
    # of destination (`cloudWatchLogs`, `firehose`, or `s3`) in a
    # `destinationConfiguration`.
    member destination_configuration : AWS::Ivschat::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::Ivschat::DestinationConfiguration

    # The state of the logging configuration. When the state is `ACTIVE`,
    # the configuration is ready to log chat content.
    member state : (AWS::Ivschat::CreateLoggingConfigurationState | ::String), "state", converter: AWS::Ivschat::Converters::CreateLoggingConfigurationState

    # Tags attached to the resource, from the request (if specified). Array
    # of maps, each of the form `string:string (key:value)`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Ivschat::CreateLoggingConfigurationState, CreateLoggingConfigurationState,
    {Active, "ACTIVE", ""},
  )

  class CreateRoomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Room name. The value does not need to be unique.
    member name : ::String, "name"

    # Maximum number of messages per second that can be sent to the room (by
    # all clients). Default: 10.
    member maximum_message_rate_per_second : ::Int32, "maximumMessageRatePerSecond"

    # Maximum number of characters in a single message. Messages are
    # expected to be UTF-8 encoded and this limit applies specifically to
    # rune/code-point count, not number of bytes. Default: 500.
    member maximum_message_length : ::Int32, "maximumMessageLength"

    # Configuration information for optional review of messages.
    member message_review_handler : AWS::Ivschat::MessageReviewHandler, "messageReviewHandler"

    # Tags to attach to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS Chat has no constraints beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # Array of logging-configuration identifiers attached to the room.
    member logging_configuration_identifiers : ::Array(::String), "loggingConfigurationIdentifiers"

    define_shape_methods
  end

  class CreateRoomResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Room ARN, assigned by the system.
    member arn : ::String, "arn"

    # Room ID, generated by the system. This is a relative identifier, the
    # part of the ARN that uniquely identifies the room.
    member id : ::String, "id"

    # Room name, from the request (if specified).
    member name : ::String, "name"

    # Time when the room was created. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter

    # Time of the room’s last update. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # Maximum number of messages per second that can be sent to the room (by
    # all clients), from the request (if specified).
    member maximum_message_rate_per_second : ::Int32, "maximumMessageRatePerSecond"

    # Maximum number of characters in a single message, from the request (if
    # specified).
    member maximum_message_length : ::Int32, "maximumMessageLength"

    # Configuration information for optional review of messages.
    member message_review_handler : AWS::Ivschat::MessageReviewHandler, "messageReviewHandler"

    # Tags attached to the resource, from the request (if specified).
    member tags : ::Hash(::String, ::String), "tags"

    # Array of logging configurations attached to the room, from the request
    # (if specified).
    member logging_configuration_identifiers : ::Array(::String), "loggingConfigurationIdentifiers"

    define_shape_methods
  end

  class DeleteLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the logging configuration to be deleted.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class DeleteMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the room where the message should be deleted. Currently
    # this must be an ARN.
    member room_identifier : ::String, "roomIdentifier", required: true

    # **Required.**
    # ID of the message to be deleted. This is the `Id` field in the
    # received message (see [Message
    # (Subscribe)](https://docs.aws.amazon.com/ivs/latest/chatmsgapireference/actions-message-subscribe.html)
    # in the Chat Messaging API).
    member id : ::String, "id", required: true

    # Reason for deleting the message.
    member reason : ::String, "reason"

    define_shape_methods
  end

  class DeleteMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Operation identifier, generated by Amazon IVS Chat.
    member id : ::String, "id"

    define_shape_methods
  end

  class DeleteRoomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the room to be deleted. Currently this must be an ARN.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  # A complex type that describes a location where chat logs will be stored.
  # Each member represents the configuration of one log destination. For
  # logging, you define only one type of destination (for CloudWatch Logs,
  # Kinesis Firehose, or S3).
  module DestinationConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::Ivschat::S3DestinationConfiguration},
        {as_cloud_watch_logs, Variants::CloudWatchLogs, AWS::Ivschat::CloudWatchLogsDestinationConfiguration},
        {as_firehose, Variants::Firehose, AWS::Ivschat::FirehoseDestinationConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An Amazon S3 destination configuration where chat activity will be
      # logged.
      class S3
        getter value : AWS::Ivschat::S3DestinationConfiguration

        def initialize(@value : AWS::Ivschat::S3DestinationConfiguration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Ivschat::S3DestinationConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Ivschat::S3DestinationConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon CloudWatch Logs destination configuration where chat
      # activity will be logged.
      class CloudWatchLogs
        getter value : AWS::Ivschat::CloudWatchLogsDestinationConfiguration

        def initialize(@value : AWS::Ivschat::CloudWatchLogsDestinationConfiguration)
        end

        include Readers
        override_variant_reader(as_cloud_watch_logs, AWS::Ivschat::CloudWatchLogsDestinationConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Ivschat::CloudWatchLogsDestinationConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An Amazon Kinesis Data Firehose destination configuration where chat
      # activity will be logged.
      class Firehose
        getter value : AWS::Ivschat::FirehoseDestinationConfiguration

        def initialize(@value : AWS::Ivschat::FirehoseDestinationConfiguration)
        end

        include Readers
        override_variant_reader(as_firehose, AWS::Ivschat::FirehoseDestinationConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Ivschat::FirehoseDestinationConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::CloudWatchLogs | Variants::Firehose | Unknown

    define_variant_factories(
      {s3, S3, AWS::Ivschat::S3DestinationConfiguration},
      {cloud_watch_logs, CloudWatchLogs, AWS::Ivschat::CloudWatchLogsDestinationConfiguration},
      {firehose, Firehose, AWS::Ivschat::FirehoseDestinationConfiguration},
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
                 when "s3"             then Variants::S3.new(pull)
                 when "cloudWatchLogs" then Variants::CloudWatchLogs.new(pull)
                 when "firehose"       then Variants::Firehose.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DestinationConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DestinationConfiguration",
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
              in Variants::S3             then "s3"
              in Variants::CloudWatchLogs then "cloudWatchLogs"
              in Variants::Firehose       then "firehose"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Ivschat::DestinationConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::Ivschat::DestinationConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Ivschat::DestinationConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Ivschat::DestinationConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Ivschat::DestinationConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class DisconnectUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the room from which the user's clients should be
    # disconnected. Currently this must be an ARN.
    member room_identifier : ::String, "roomIdentifier", required: true

    # **Required.**
    # ID of the user (connection) to disconnect from the room.
    member user_id : ::String, "userId", required: true

    # Reason for disconnecting the user.
    member reason : ::String, "reason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room_identifier="
      @room_identifier.inspect(io)
      io << ", user_id="
      io << "[REDACTED]"
      io << ", reason="
      @reason.inspect(io)
      io << ">"
    end
  end

  class DisconnectUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Ivschat::FallbackResult, FallbackResult,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # Specifies a Kinesis Firehose location where chat logs will be stored.
  class FirehoseDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the Amazon Kinesis Firehose delivery stream where chat
    # activity will be logged.
    member delivery_stream_name : ::String, "deliveryStreamName", required: true

    define_shape_methods
  end

  class GetLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the logging configuration to be retrieved.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Logging-configuration ARN, from the request (if `identifier` was an
    # ARN).
    member arn : ::String, "arn"

    # Logging-configuration ID, generated by the system. This is a relative
    # identifier, the part of the ARN that uniquely identifies the logging
    # configuration.
    member id : ::String, "id"

    # Time when the logging configuration was created. This is an ISO 8601
    # timestamp; *note that this is returned as a string*.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter

    # Time of the logging configuration’s last update. This is an ISO 8601
    # timestamp; *note that this is returned as a string*.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # Logging-configuration name. This value does not need to be unique.
    member name : ::String, "name"

    # A complex type that contains a destination configuration for where
    # chat content will be logged. There is only one type of destination
    # (`cloudWatchLogs`, `firehose`, or `s3`) in a
    # `destinationConfiguration`.
    member destination_configuration : AWS::Ivschat::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::Ivschat::DestinationConfiguration

    # The state of the logging configuration. When the state is `ACTIVE`,
    # the configuration is ready to log chat content.
    member state : (AWS::Ivschat::LoggingConfigurationState | ::String), "state", converter: AWS::Ivschat::Converters::LoggingConfigurationState

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetRoomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the room for which the configuration is to be retrieved.
    # Currently this must be an ARN.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetRoomResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Room ARN, from the request (if `identifier` was an ARN).
    member arn : ::String, "arn"

    # Room ID, generated by the system. This is a relative identifier, the
    # part of the ARN that uniquely identifies the room.
    member id : ::String, "id"

    # Room name. The value does not need to be unique.
    member name : ::String, "name"

    # Time when the room was created. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter

    # Time of the room’s last update. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # Maximum number of messages per second that can be sent to the room (by
    # all clients). Default: 10.
    member maximum_message_rate_per_second : ::Int32, "maximumMessageRatePerSecond"

    # Maximum number of characters in a single message. Messages are
    # expected to be UTF-8 encoded and this limit applies specifically to
    # rune/code-point count, not number of bytes. Default: 500.
    member maximum_message_length : ::Int32, "maximumMessageLength"

    # Configuration information for optional review of messages.
    member message_review_handler : AWS::Ivschat::MessageReviewHandler, "messageReviewHandler"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`.
    member tags : ::Hash(::String, ::String), "tags"

    # Array of logging configurations attached to the room.
    member logging_configuration_identifiers : ::Array(::String), "loggingConfigurationIdentifiers"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListLoggingConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The first logging configurations to retrieve. This is used for
    # pagination; see the `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of logging configurations to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListLoggingConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching logging configurations (summary information
    # only). There is only one type of destination (`cloudWatchLogs`,
    # `firehose`, or `s3`) in a `destinationConfiguration`.
    member logging_configurations : ::Array(AWS::Ivschat::LoggingConfigurationSummary), "loggingConfigurations", required: true

    # If there are more logging configurations than `maxResults`, use
    # `nextToken` in the request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoomsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the list to match the specified room name.
    member name : ::String, "name"

    # The first room to retrieve. This is used for pagination; see the
    # `nextToken` response field.
    member next_token : ::String, "nextToken"

    # Maximum number of rooms to return. Default: 50.
    member max_results : ::Int32, "maxResults"

    # Filters the list to match the specified message review handler URI.
    member message_review_handler_uri : ::String, "messageReviewHandlerUri"

    # Logging-configuration identifier.
    member logging_configuration_identifier : ::String, "loggingConfigurationIdentifier"

    define_shape_methods
  end

  class ListRoomsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of the matching rooms (summary information only).
    member rooms : ::Array(AWS::Ivschat::RoomSummary), "rooms", required: true

    # If there are more rooms than `maxResults`, use `nextToken` in the
    # request to get the next set.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to be retrieved. The ARN must be URL-encoded.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Ivschat::LoggingConfigurationState, LoggingConfigurationState,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Active, "ACTIVE", ""},
  )

  # Summary information about a logging configuration.
  class LoggingConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Logging-configuration ARN.
    member arn : ::String, "arn"

    # Logging-configuration ID, generated by the system. This is a relative
    # identifier, the part of the ARN that uniquely identifies the room.
    member id : ::String, "id"

    # Time when the logging configuration was created. This is an ISO 8601
    # timestamp; *note that this is returned as a string*.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter

    # Time of the logging configuration’s last update. This is an ISO 8601
    # timestamp; *note that this is returned as a string*.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # Logging-configuration name. The value does not need to be unique.
    member name : ::String, "name"

    # A complex type that contains a destination configuration for where
    # chat content will be logged.
    member destination_configuration : AWS::Ivschat::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::Ivschat::DestinationConfiguration

    # The state of the logging configuration. When this is `ACTIVE`, the
    # configuration is ready for logging chat content.
    member state : (AWS::Ivschat::LoggingConfigurationState | ::String), "state", converter: AWS::Ivschat::Converters::LoggingConfigurationState

    # Tags to attach to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS Chat has no constraints on tags beyond what
    # is documented there.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Configuration information for optional message review.
  class MessageReviewHandler
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Identifier of the message review handler. Currently this must be an
    # ARN of a lambda function.
    member uri : ::String, "uri"

    # Specifies the fallback behavior (whether the message is allowed or
    # denied) if the handler does not return a valid response, encounters an
    # error, or times out. (For the timeout period, see [Service
    # Quotas](https://docs.aws.amazon.com/ivs/latest/ChatUserGuide/service-quotas.html).)
    # If allowed, the message is delivered with returned content to all
    # users connected to the room. If denied, the message is not delivered
    # to any user. Default: `ALLOW`.
    member fallback_result : (AWS::Ivschat::FallbackResult | ::String), "fallbackResult", converter: AWS::Ivschat::Converters::FallbackResult

    define_shape_methods
  end

  struct PendingVerificationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  class PendingVerification < ServiceError
    json_error PendingVerificationPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member resource_id : ::String, "resourceId"

    # **Required.**
    member resource_type : (AWS::Ivschat::ResourceType | ::String), "resourceType", converter: AWS::Ivschat::Converters::ResourceType

    define_shape_methods
  end

  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Ivschat::ResourceType, ResourceType,
    {Room, "ROOM", ""},
  )

  # Summary information about a room.
  class RoomSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Room ARN.
    member arn : ::String, "arn"

    # Room ID, generated by the system. This is a relative identifier, the
    # part of the ARN that uniquely identifies the room.
    member id : ::String, "id"

    # Room name. The value does not need to be unique.
    member name : ::String, "name"

    # Configuration information for optional review of messages.
    member message_review_handler : AWS::Ivschat::MessageReviewHandler, "messageReviewHandler"

    # Time when the room was created. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter

    # Time of the room’s last update. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS Chat has no constraints beyond what is
    # documented there.
    member tags : ::Hash(::String, ::String), "tags"

    # List of logging-configuration identifiers attached to the room.
    member logging_configuration_identifiers : ::Array(::String), "loggingConfigurationIdentifiers"

    define_shape_methods
  end

  # Specifies an S3 location where chat logs will be stored.
  class S3DestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the Amazon S3 bucket where chat activity will be logged.
    member bucket_name : ::String, "bucketName", required: true

    define_shape_methods
  end

  class SendEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the room to which the event will be sent. Currently this
    # must be an ARN.
    member room_identifier : ::String, "roomIdentifier", required: true

    # **Required.**
    # Application-defined name of the event to send to clients.
    member event_name : ::String, "eventName", required: true

    # Application-defined metadata to attach to the event sent to clients.
    # The maximum length of the metadata is 4 KB total.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  class SendEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An identifier generated by Amazon IVS Chat. This identifier must be
    # used in subsequent operations for this message, such as DeleteMessage.
    member id : ::String, "id"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member resource_id : ::String, "resourceId"

    # **Required.**
    member resource_type : (AWS::Ivschat::ResourceType | ::String), "resourceType", converter: AWS::Ivschat::Converters::ResourceType

    # **Required.**
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to be tagged. The ARN must be URL-encoded.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Array of tags to be added or updated. Array of maps, each of the form
    # `string:string (key:value)`. See [Best practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS Chat has no constraints beyond what is
    # documented there.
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
    member resource_id : ::String, "resourceId"

    # **Required.**
    member resource_type : (AWS::Ivschat::ResourceType | ::String), "resourceType", converter: AWS::Ivschat::Converters::ResourceType

    # **Required.**
    member limit : ::Int32, "limit"

    define_shape_methods
  end

  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to be untagged. The ARN must be URL-encoded.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Array of tag keys (strings) for the tags to be removed. See [Best
    # practices and
    # strategies](https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html)
    # in *Tagging Amazon Web Services Resources and Tag Editor* for details,
    # including restrictions that apply to tags and "Tag naming limits and
    # requirements"; Amazon IVS Chat has no constraints on tags beyond what
    # is documented there.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the logging configuration to be updated.
    member identifier : ::String, "identifier", required: true

    # Logging-configuration name. The value does not need to be unique.
    member name : ::String, "name"

    # A complex type that contains a destination configuration for where
    # chat content will be logged. There can be only one type of destination
    # (`cloudWatchLogs`, `firehose`, or `s3`) in a
    # `destinationConfiguration`.
    member destination_configuration : AWS::Ivschat::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::Ivschat::DestinationConfiguration

    define_shape_methods
  end

  class UpdateLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Logging-configuration ARN, from the request (if `identifier` was an
    # ARN).
    member arn : ::String, "arn"

    # Logging-configuration ID, generated by the system. This is a relative
    # identifier, the part of the ARN that uniquely identifies the room.
    member id : ::String, "id"

    # Time when the logging configuration was created. This is an ISO 8601
    # timestamp; *note that this is returned as a string*.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter

    # Time of the logging configuration’s last update. This is an ISO 8601
    # timestamp; *note that this is returned as a string*.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # Logging-configuration name, from the request (if specified).
    member name : ::String, "name"

    # A complex type that contains a destination configuration for where
    # chat content will be logged, from the request. There is only one type
    # of destination (`cloudWatchLogs`, `firehose`, or `s3`) in a
    # `destinationConfiguration`.
    member destination_configuration : AWS::Ivschat::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::Ivschat::DestinationConfiguration

    # The state of the logging configuration. When the state is `ACTIVE`,
    # the configuration is ready to log chat content.
    member state : (AWS::Ivschat::UpdateLoggingConfigurationState | ::String), "state", converter: AWS::Ivschat::Converters::UpdateLoggingConfigurationState

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Ivschat::UpdateLoggingConfigurationState, UpdateLoggingConfigurationState,
    {Active, "ACTIVE", ""},
  )

  class UpdateRoomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the room to be updated. Currently this must be an ARN.
    member identifier : ::String, "identifier", required: true

    # Room name. The value does not need to be unique.
    member name : ::String, "name"

    # Maximum number of messages per second that can be sent to the room (by
    # all clients). Default: 10.
    member maximum_message_rate_per_second : ::Int32, "maximumMessageRatePerSecond"

    # The maximum number of characters in a single message. Messages are
    # expected to be UTF-8 encoded and this limit applies specifically to
    # rune/code-point count, not number of bytes. Default: 500.
    member maximum_message_length : ::Int32, "maximumMessageLength"

    # Configuration information for optional review of messages. Specify an
    # empty `uri` string to disassociate a message review handler from the
    # specified room.
    member message_review_handler : AWS::Ivschat::MessageReviewHandler, "messageReviewHandler"

    # Array of logging-configuration identifiers attached to the room.
    member logging_configuration_identifiers : ::Array(::String), "loggingConfigurationIdentifiers"

    define_shape_methods
  end

  class UpdateRoomResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Room ARN, from the request (if `identifier` was an ARN).
    member arn : ::String, "arn"

    # Room ID, generated by the system. This is a relative identifier, the
    # part of the ARN that uniquely identifies the room.
    member id : ::String, "id"

    # Room name, from the request (if specified).
    member name : ::String, "name"

    # Time when the room was created. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member create_time : ::Time, "createTime", converter: AWS::JSON::DateTimeStringConverter

    # Time of the room’s last update. This is an ISO 8601 timestamp; *note
    # that this is returned as a string*.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::DateTimeStringConverter

    # Maximum number of messages per second that can be sent to the room (by
    # all clients), from the request (if specified).
    member maximum_message_rate_per_second : ::Int32, "maximumMessageRatePerSecond"

    # Maximum number of characters in a single message, from the request (if
    # specified).
    member maximum_message_length : ::Int32, "maximumMessageLength"

    # Configuration information for optional review of messages.
    member message_review_handler : AWS::Ivschat::MessageReviewHandler, "messageReviewHandler"

    # Tags attached to the resource. Array of maps, each of the form
    # `string:string (key:value)`.
    member tags : ::Hash(::String, ::String), "tags"

    # Array of logging configurations attached to the room, from the request
    # (if specified).
    member logging_configuration_identifiers : ::Array(::String), "loggingConfigurationIdentifiers"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member reason : (AWS::Ivschat::ValidationExceptionReason | ::String), "reason", converter: AWS::Ivschat::Converters::ValidationExceptionReason

    member field_list : ::Array(AWS::Ivschat::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # This object is used in the ValidationException error.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the field which failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # Explanation of the reason for the validation error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Ivschat::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )
end
