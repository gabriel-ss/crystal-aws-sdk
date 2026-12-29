require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ChimeSDKIdentity
  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::AllowMessages, AllowMessages,
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  # The details of an `AppInstance`, an instance of an Amazon Chime SDK
  # messaging application.
  class AppInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the messaging instance.
    member app_instance_arn : ::String, "AppInstanceArn"

    # The name of an `AppInstance`.
    member name : ::String, "Name"

    # The time at which an `AppInstance` was created. In epoch milliseconds.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time an `AppInstance` was last updated. In epoch milliseconds.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The metadata of an `AppInstance`.
    member metadata : ::String, "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The name and ARN of the admin for the `AppInstance`.
  class AppInstanceAdmin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `AppInstanceAdmin` data.
    member admin : AWS::ChimeSDKIdentity::Identity, "Admin"

    # The ARN of the `AppInstance` for which the user is an administrator.
    member app_instance_arn : ::String, "AppInstanceArn"

    # The time at which an administrator was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " admin="
      io << "[REDACTED]"
      io << ", app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ">"
    end
  end

  # Summary of the details of an `AppInstanceAdmin`.
  class AppInstanceAdminSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the `AppInstanceAdmin`.
    member admin : AWS::ChimeSDKIdentity::Identity, "Admin"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " admin="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An Amazon Lex V2 chat bot created under an `AppInstance`.
  class AppInstanceBot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the AppInstanceBot.
    member app_instance_bot_arn : ::String, "AppInstanceBotArn"

    # The name of the AppInstanceBot.
    member name : ::String, "Name"

    # The data processing instructions for an AppInstanceBot.
    member configuration : AWS::ChimeSDKIdentity::Configuration, "Configuration"

    # The time at which the `AppInstanceBot` was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the `AppInstanceBot` was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The metadata for an AppInstanceBot.
    member metadata : ::String, "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_bot_arn="
      @app_instance_bot_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", configuration="
      @configuration.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # High-level information about an AppInstanceBot.
  class AppInstanceBotSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the AppInstanceBot.
    member app_instance_bot_arn : ::String, "AppInstanceBotArn"

    # The name of the AppInstanceBox.
    member name : ::String, "Name"

    # The metadata of the AppInstanceBot.
    member metadata : ::String, "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_bot_arn="
      @app_instance_bot_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of the data-retention settings for an `AppInstance`.
  class AppInstanceRetentionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The length of time in days to retain the messages in a channel.
    member channel_retention_settings : AWS::ChimeSDKIdentity::ChannelRetentionSettings, "ChannelRetentionSettings"

    define_shape_methods
  end

  # Summary of the data for an `AppInstance`.
  class AppInstanceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `AppInstance` ARN.
    member app_instance_arn : ::String, "AppInstanceArn"

    # The name of the `AppInstance`.
    member name : ::String, "Name"

    # The metadata of the `AppInstance`.
    member metadata : ::String, "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of an `AppInstanceUser`.
  class AppInstanceUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    # The name of the `AppInstanceUser`.
    member name : ::String, "Name"

    # The metadata of the `AppInstanceUser`.
    member metadata : ::String, "Metadata"

    # The time at which the `AppInstanceUser` was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the `AppInstanceUser` was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The interval after which an `AppInstanceUser` is automatically
    # deleted.
    member expiration_settings : AWS::ChimeSDKIdentity::ExpirationSettings, "ExpirationSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      @app_instance_user_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", expiration_settings="
      @expiration_settings.inspect(io)
      io << ">"
    end
  end

  # An endpoint under an Amazon Chime `AppInstanceUser` that receives
  # messages for a user. For push notifications, the endpoint is a mobile
  # device used to receive mobile push notifications for a user.
  class AppInstanceUserEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    # The unique identifier of the `AppInstanceUserEndpoint`.
    member endpoint_id : ::String, "EndpointId"

    # The name of the `AppInstanceUserEndpoint`.
    member name : ::String, "Name"

    # The type of the `AppInstanceUserEndpoint`.
    member type_ : (AWS::ChimeSDKIdentity::AppInstanceUserEndpointType | ::String), "Type", converter: AWS::ChimeSDKIdentity::Converters::AppInstanceUserEndpointType

    # The ARN of the resource to which the endpoint belongs.
    member resource_arn : ::String, "ResourceArn"

    # The attributes of an `Endpoint`.
    member endpoint_attributes : AWS::ChimeSDKIdentity::EndpointAttributes, "EndpointAttributes"

    # The time at which an `AppInstanceUserEndpoint` was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time at which an `AppInstanceUserEndpoint` was last updated.
    member last_updated_timestamp : ::Time, "LastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Boolean that controls whether the `AppInstanceUserEndpoint` is opted
    # in to receive messages. `ALL` indicates the endpoint will receive all
    # messages. `NONE` indicates the endpoint will receive no messages.
    member allow_messages : (AWS::ChimeSDKIdentity::AllowMessages | ::String), "AllowMessages", converter: AWS::ChimeSDKIdentity::Converters::AllowMessages

    # A read-only field that represents the state of an
    # `AppInstanceUserEndpoint`. Supported values:
    #
    # - `ACTIVE`: The `AppInstanceUserEndpoint` is active and able to
    #   receive messages. When `ACTIVE`, the `EndpointStatusReason` remains
    #   empty.
    # - `INACTIVE`: The `AppInstanceUserEndpoint` is inactive and can't
    #   receive message. When `INACTIVE`, the corresponding reason will be
    #   conveyed through `EndpointStatusReason`.
    # - `INVALID_DEVICE_TOKEN` indicates that an `AppInstanceUserEndpoint`
    #   is `INACTIVE` due to invalid device token
    # - `INVALID_PINPOINT_ARN` indicates that an `AppInstanceUserEndpoint`
    #   is `INACTIVE` due to an invalid pinpoint ARN that was input through
    #   the `ResourceArn` field.
    member endpoint_state : AWS::ChimeSDKIdentity::EndpointState, "EndpointState"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      @app_instance_user_arn.inspect(io)
      io << ", endpoint_id="
      @endpoint_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", endpoint_attributes="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_updated_timestamp="
      @last_updated_timestamp.inspect(io)
      io << ", allow_messages="
      @allow_messages.inspect(io)
      io << ", endpoint_state="
      @endpoint_state.inspect(io)
      io << ">"
    end
  end

  # Summary of the details of an `AppInstanceUserEndpoint`.
  class AppInstanceUserEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    # The unique identifier of the `AppInstanceUserEndpoint`.
    member endpoint_id : ::String, "EndpointId"

    # The name of the `AppInstanceUserEndpoint`.
    member name : ::String, "Name"

    # The type of the `AppInstanceUserEndpoint`.
    member type_ : (AWS::ChimeSDKIdentity::AppInstanceUserEndpointType | ::String), "Type", converter: AWS::ChimeSDKIdentity::Converters::AppInstanceUserEndpointType

    # BBoolean that controls whether the `AppInstanceUserEndpoint` is opted
    # in to receive messages. `ALL` indicates the endpoint will receive all
    # messages. `NONE` indicates the endpoint will receive no messages.
    member allow_messages : (AWS::ChimeSDKIdentity::AllowMessages | ::String), "AllowMessages", converter: AWS::ChimeSDKIdentity::Converters::AllowMessages

    # A read-only field that represent the state of an
    # `AppInstanceUserEndpoint`.
    member endpoint_state : AWS::ChimeSDKIdentity::EndpointState, "EndpointState"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      @app_instance_user_arn.inspect(io)
      io << ", endpoint_id="
      @endpoint_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", allow_messages="
      @allow_messages.inspect(io)
      io << ", endpoint_state="
      @endpoint_state.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::AppInstanceUserEndpointType, AppInstanceUserEndpointType,
    {Apns, "APNS", ""},
    {ApnsSandbox, "APNS_SANDBOX", ""},
    {Gcm, "GCM", ""},
  )

  # Summary of the details of an `AppInstanceUser`.
  class AppInstanceUserSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    # The name of an `AppInstanceUser`.
    member name : ::String, "Name"

    # The metadata of the `AppInstanceUser`.
    member metadata : ::String, "Metadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      @app_instance_user_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input parameters don't match the service's restrictions.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # The details of the retention settings for a channel.
  class ChannelRetentionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time in days to retain the messages in a channel.
    member retention_days : ::Int32, "RetentionDays"

    define_shape_methods
  end

  # A structure that contains configuration data.
  class Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The configuration for an Amazon Lex V2 bot.
    member lex : AWS::ChimeSDKIdentity::LexConfiguration, "Lex", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateAppInstanceAdminRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the administrator of the current `AppInstance`.
    member app_instance_admin_arn : ::String, "AppInstanceAdminArn", required: true

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    define_shape_methods
  end

  class CreateAppInstanceAdminResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN and name of the administrator, the ARN of the `AppInstance`,
    # and the created and last-updated timestamps. All timestamps use epoch
    # milliseconds.
    member app_instance_admin : AWS::ChimeSDKIdentity::Identity, "AppInstanceAdmin"

    # The ARN of the of the admin for the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_admin="
      io << "[REDACTED]"
      io << ", app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ">"
    end
  end

  class CreateAppInstanceBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance` request.
    member app_instance_arn : ::String, "AppInstanceArn", required: true

    # The user's name.
    member name : ::String, "Name"

    # The request metadata. Limited to a 1KB string in UTF-8.
    member metadata : ::String, "Metadata"

    # **Required.**
    # The unique ID for the client making the request. Use different tokens
    # for different `AppInstanceBots`.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # The tags assigned to the `AppInstanceBot`.
    member tags : ::Array(AWS::ChimeSDKIdentity::Tag), "Tags"

    # **Required.**
    # Configuration information about the Amazon Lex V2 V2 bot.
    member configuration : AWS::ChimeSDKIdentity::Configuration, "Configuration", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", configuration="
      @configuration.inspect(io)
      io << ">"
    end
  end

  class CreateAppInstanceBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppinstanceBot`.
    member app_instance_bot_arn : ::String, "AppInstanceBotArn"

    define_shape_methods
  end

  class CreateAppInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the `AppInstance`.
    member name : ::String, "Name", required: true

    # The metadata of the `AppInstance`. Limited to a 1KB string in UTF-8.
    member metadata : ::String, "Metadata"

    # **Required.**
    # The unique ID of the request. Use different tokens to create different
    # `AppInstances`.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # Tags assigned to the `AppInstance`.
    member tags : ::Array(AWS::ChimeSDKIdentity::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAppInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Number (ARN) of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn"

    define_shape_methods
  end

  class CreateAppInstanceUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance` request.
    member app_instance_arn : ::String, "AppInstanceArn", required: true

    # **Required.**
    # The user ID of the `AppInstance`.
    member app_instance_user_id : ::String, "AppInstanceUserId", required: true

    # **Required.**
    # The user's name.
    member name : ::String, "Name", required: true

    # The request's metadata. Limited to a 1KB string in UTF-8.
    member metadata : ::String, "Metadata"

    # **Required.**
    # The unique ID of the request. Use different tokens to request
    # additional `AppInstances`.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # Tags assigned to the `AppInstanceUser`.
    member tags : ::Array(AWS::ChimeSDKIdentity::Tag), "Tags"

    # Settings that control the interval after which the `AppInstanceUser`
    # is automatically deleted.
    member expiration_settings : AWS::ChimeSDKIdentity::ExpirationSettings, "ExpirationSettings"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", app_instance_user_id="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", expiration_settings="
      @expiration_settings.inspect(io)
      io << ">"
    end
  end

  class CreateAppInstanceUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user's ARN.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    define_shape_methods
  end

  class DeleteAppInstanceAdminRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`'s administrator.
    member app_instance_admin_arn : ::String, "AppInstanceAdminArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceAdminArn"}

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    define_shape_methods
  end

  class DeleteAppInstanceBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceBot` being deleted.
    member app_instance_bot_arn : ::String, "AppInstanceBotArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceBotArn"}

    define_shape_methods
  end

  class DeleteAppInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    define_shape_methods
  end

  class DeleteAppInstanceUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the user request being deleted.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    define_shape_methods
  end

  class DeregisterAppInstanceUserEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    # **Required.**
    # The unique identifier of the `AppInstanceUserEndpoint`.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointId"}

    define_shape_methods
  end

  class DescribeAppInstanceAdminRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceAdmin`.
    member app_instance_admin_arn : ::String, "AppInstanceAdminArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceAdminArn"}

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    define_shape_methods
  end

  class DescribeAppInstanceAdminResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN and name of the `AppInstanceUser`, the ARN of the
    # `AppInstance`, and the created and last-updated timestamps. All
    # timestamps use epoch milliseconds.
    member app_instance_admin : AWS::ChimeSDKIdentity::AppInstanceAdmin, "AppInstanceAdmin"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_admin="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeAppInstanceBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceBot`.
    member app_instance_bot_arn : ::String, "AppInstanceBotArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceBotArn"}

    define_shape_methods
  end

  class DescribeAppInstanceBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detials of the `AppInstanceBot`.
    member app_instance_bot : AWS::ChimeSDKIdentity::AppInstanceBot, "AppInstanceBot"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_bot="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeAppInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    define_shape_methods
  end

  class DescribeAppInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN, metadata, created and last-updated timestamps, and the name
    # of the `AppInstance`. All timestamps use epoch milliseconds.
    member app_instance : AWS::ChimeSDKIdentity::AppInstance, "AppInstance"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeAppInstanceUserEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    # **Required.**
    # The unique identifier of the `AppInstanceUserEndpoint`.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointId"}

    define_shape_methods
  end

  class DescribeAppInstanceUserEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The full details of an `AppInstanceUserEndpoint`: the
    # `AppInstanceUserArn`, ID, name, type, resource ARN, attributes, allow
    # messages, state, and created and last updated timestamps. All
    # timestamps use epoch milliseconds.
    member app_instance_user_endpoint : AWS::ChimeSDKIdentity::AppInstanceUserEndpoint, "AppInstanceUserEndpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_endpoint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeAppInstanceUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    define_shape_methods
  end

  class DescribeAppInstanceUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the `AppInstanceUser`.
    member app_instance_user : AWS::ChimeSDKIdentity::AppInstanceUser, "AppInstanceUser"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The attributes of an `Endpoint`.
  class EndpointAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The device token for the GCM, APNS, and APNS_SANDBOX endpoint types.
    member device_token : ::String, "DeviceToken", required: true

    # The VOIP device token for the APNS and APNS_SANDBOX endpoint types.
    member voip_device_token : ::String, "VoipDeviceToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_token="
      io << "[REDACTED]"
      io << ", voip_device_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A read-only field that represents the state of an
  # `AppInstanceUserEndpoint`. Supported values:
  #
  # - `ACTIVE`: The `AppInstanceUserEndpoint` is active and able to receive
  #   messages. When `ACTIVE`, the `EndpointStatusReason` remains empty.
  # - `INACTIVE`: The `AppInstanceUserEndpoint` is inactive and can't
  #   receive message. When INACTIVE, the corresponding reason will be
  #   conveyed through EndpointStatusReason.
  # - `INVALID_DEVICE_TOKEN` indicates that an `AppInstanceUserEndpoint` is
  #   `INACTIVE` due to invalid device token
  # - `INVALID_PINPOINT_ARN` indicates that an `AppInstanceUserEndpoint` is
  #   `INACTIVE` due to an invalid pinpoint ARN that was input through the
  #   `ResourceArn` field.
  class EndpointState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Enum that indicates the Status of an `AppInstanceUserEndpoint`.
    member status : (AWS::ChimeSDKIdentity::EndpointStatus | ::String), "Status", converter: AWS::ChimeSDKIdentity::Converters::EndpointStatus, required: true

    # The reason for the `EndpointStatus`.
    member status_reason : (AWS::ChimeSDKIdentity::EndpointStatusReason | ::String), "StatusReason", converter: AWS::ChimeSDKIdentity::Converters::EndpointStatusReason

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::EndpointStatus, EndpointStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::EndpointStatusReason, EndpointStatusReason,
    {InvalidDeviceToken, "INVALID_DEVICE_TOKEN", ""},
    {InvalidPinpointArn, "INVALID_PINPOINT_ARN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::ErrorCode, ErrorCode,
    {BadRequest, "BadRequest", ""},
    {Conflict, "Conflict", ""},
    {Forbidden, "Forbidden", ""},
    {NotFound, "NotFound", ""},
    {PreconditionFailed, "PreconditionFailed", ""},
    {ResourceLimitExceeded, "ResourceLimitExceeded", ""},
    {ServiceFailure, "ServiceFailure", ""},
    {AccessDenied, "AccessDenied", ""},
    {ServiceUnavailable, "ServiceUnavailable", ""},
    {Throttled, "Throttled", ""},
    {Throttling, "Throttling", ""},
    {Unauthorized, "Unauthorized", ""},
    {Unprocessable, "Unprocessable", ""},
    {VoiceConnectorGroupAssociationsExist, "VoiceConnectorGroupAssociationsExist", ""},
    {PhoneNumberAssociationsExist, "PhoneNumberAssociationsExist", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::ExpirationCriterion, ExpirationCriterion,
    {CreatedTimestamp, "CREATED_TIMESTAMP", ""},
  )

  # Determines the interval after which an `AppInstanceUser` is
  # automatically deleted.
  class ExpirationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The period in days after which an `AppInstanceUser` will be
    # automatically deleted.
    member expiration_days : ::Int32, "ExpirationDays", required: true

    # **Required.**
    # Specifies the conditions under which an `AppInstanceUser` will expire.
    member expiration_criterion : (AWS::ChimeSDKIdentity::ExpirationCriterion | ::String), "ExpirationCriterion", converter: AWS::ChimeSDKIdentity::Converters::ExpirationCriterion, required: true

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client is permanently forbidden from making the request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  class GetAppInstanceRetentionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    define_shape_methods
  end

  class GetAppInstanceRetentionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retention settings for the `AppInstance`.
    member app_instance_retention_settings : AWS::ChimeSDKIdentity::AppInstanceRetentionSettings, "AppInstanceRetentionSettings"

    # The timestamp representing the time at which the specified items are
    # retained, in Epoch Seconds.
    member initiate_deletion_timestamp : ::Time, "InitiateDeletionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The details of a user or bot.
  class Identity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN in an Identity.
    member arn : ::String, "Arn"

    # The name in an Identity.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the type of message that triggers a bot.
  class InvokedBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Sets standard messages as the bot trigger. For standard messages:
    #
    # - `ALL`: The bot processes all standard messages.
    # - `AUTO`: The bot responds to ALL messages when the channel has one
    #   other non-hidden member, and responds to MENTIONS when the channel
    #   has more than one other non-hidden member.
    # - `MENTIONS`: The bot processes all standard messages that have a
    #   message attribute with `CHIME.mentions` and a value of the bot ARN.
    # - `NONE`: The bot processes no standard messages.
    member standard_messages : (AWS::ChimeSDKIdentity::StandardMessages | ::String), "StandardMessages", converter: AWS::ChimeSDKIdentity::Converters::StandardMessages, required: true

    # **Required.**
    # Sets targeted messages as the bot trigger. For targeted messages:
    #
    # - `ALL`: The bot processes all `TargetedMessages` sent to it. The bot
    #   then responds with a targeted message back to the sender.
    # - `NONE`: The bot processes no targeted messages.
    member targeted_messages : (AWS::ChimeSDKIdentity::TargetedMessages | ::String), "TargetedMessages", converter: AWS::ChimeSDKIdentity::Converters::TargetedMessages, required: true

    define_shape_methods
  end

  # The configuration for an Amazon Lex V2 bot.
  class LexConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Lex V2 bot's alias. The ARN uses this format:
    # `arn:aws:lex:REGION:ACCOUNT:bot-alias/MYBOTID/MYBOTALIAS`
    member lex_bot_alias_arn : ::String, "LexBotAliasArn", required: true

    # **Required.**
    # Identifies the Amazon Lex V2 bot's language and locale. The string
    # must match one of the supported locales in Amazon Lex V2. All of the
    # intents, slot types, and slots used in the bot must have the same
    # locale. For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    # in the *Amazon Lex V2 Developer Guide*.
    member locale_id : ::String, "LocaleId", required: true

    # **Important:**
    #
    # **Deprecated**. Use `InvokedBy` instead.
    #
    # Determines whether the Amazon Lex V2 bot responds to all standard
    # messages. Control messages are not supported.
    member responds_to : (AWS::ChimeSDKIdentity::RespondsTo | ::String), "RespondsTo", converter: AWS::ChimeSDKIdentity::Converters::RespondsTo, accessor: responds_to_v

    # Specifies the type of message that triggers a bot.
    member invoked_by : AWS::ChimeSDKIdentity::InvokedBy, "InvokedBy"

    # The name of the welcome intent configured in the Amazon Lex V2 bot.
    member welcome_intent : ::String, "WelcomeIntent"

    define_shape_methods
  end

  class ListAppInstanceAdminsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    # The maximum number of administrators that you want to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token returned from previous API requests until the number of
    # administrators is reached.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstanceAdminsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn"

    # The information for each administrator.
    member app_instance_admins : ::Array(AWS::ChimeSDKIdentity::AppInstanceAdminSummary), "AppInstanceAdmins"

    # The token returned from previous API requests until the number of
    # administrators is reached.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", app_instance_admins="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstanceBotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "app-instance-arn"}

    # The maximum number of requests to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested bots are
    # returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstanceBotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the AppInstance.
    member app_instance_arn : ::String, "AppInstanceArn"

    # The information for each requested `AppInstanceBot`.
    member app_instance_bots : ::Array(AWS::ChimeSDKIdentity::AppInstanceBotSummary), "AppInstanceBots"

    # The token passed by previous API calls until all requested bots are
    # returned.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", app_instance_bots="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstanceUserEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    # The maximum number of endpoints that you want to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested endpoints
    # are returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstanceUserEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information for each requested `AppInstanceUserEndpoint`.
    member app_instance_user_endpoints : ::Array(AWS::ChimeSDKIdentity::AppInstanceUserEndpointSummary), "AppInstanceUserEndpoints"

    # The token passed by previous API calls until all requested endpoints
    # are returned.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_endpoints="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstanceUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "app-instance-arn"}

    # The maximum number of requests that you want returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API calls until all requested users are
    # returned.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstanceUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn"

    # The information for each requested `AppInstanceUser`.
    member app_instance_users : ::Array(AWS::ChimeSDKIdentity::AppInstanceUserSummary), "AppInstanceUsers"

    # The token passed by previous API calls until all requested users are
    # returned.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", app_instance_users="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of `AppInstance`s that you want to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token passed by previous API requests until you reach the maximum
    # number of `AppInstances`.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " max_results="
      @max_results.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListAppInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The information for each `AppInstance`.
    member app_instances : ::Array(AWS::ChimeSDKIdentity::AppInstanceSummary), "AppInstances"

    # The token passed by previous API requests until the maximum number of
    # `AppInstance`s is reached.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instances="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "ResourceARN", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag key-value pairs.
    member tags : ::Array(AWS::ChimeSDKIdentity::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more of the resources in the request does not exist in the
  # system.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class PutAppInstanceRetentionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    # **Required.**
    # The time in days to retain data. Data type: number.
    member app_instance_retention_settings : AWS::ChimeSDKIdentity::AppInstanceRetentionSettings, "AppInstanceRetentionSettings", required: true

    define_shape_methods
  end

  class PutAppInstanceRetentionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time in days to retain data. Data type: number.
    member app_instance_retention_settings : AWS::ChimeSDKIdentity::AppInstanceRetentionSettings, "AppInstanceRetentionSettings"

    # The time at which the API deletes data.
    member initiate_deletion_timestamp : ::Time, "InitiateDeletionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class PutAppInstanceUserExpirationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    # Settings that control the interval after which an `AppInstanceUser` is
    # automatically deleted.
    member expiration_settings : AWS::ChimeSDKIdentity::ExpirationSettings, "ExpirationSettings"

    define_shape_methods
  end

  class PutAppInstanceUserExpirationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    # Settings that control the interval after which an `AppInstanceUser` is
    # automatically deleted.
    member expiration_settings : AWS::ChimeSDKIdentity::ExpirationSettings, "ExpirationSettings"

    define_shape_methods
  end

  class RegisterAppInstanceUserEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    # The name of the `AppInstanceUserEndpoint`.
    member name : ::String, "Name"

    # **Required.**
    # The type of the `AppInstanceUserEndpoint`. Supported types:
    #
    # - `APNS`: The mobile notification service for an Apple device.
    # - `APNS_SANDBOX`: The sandbox environment of the mobile notification
    #   service for an Apple device.
    # - `GCM`: The mobile notification service for an Android device.
    #
    # Populate the `ResourceArn` value of each type as `PinpointAppArn`.
    member type_ : (AWS::ChimeSDKIdentity::AppInstanceUserEndpointType | ::String), "Type", converter: AWS::ChimeSDKIdentity::Converters::AppInstanceUserEndpointType, required: true

    # **Required.**
    # The ARN of the resource to which the endpoint belongs.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The attributes of an `Endpoint`.
    member endpoint_attributes : AWS::ChimeSDKIdentity::EndpointAttributes, "EndpointAttributes", required: true

    # **Required.**
    # The unique ID assigned to the request. Use different tokens to
    # register other endpoints.
    member client_request_token : ::String, "ClientRequestToken", required: true

    # Boolean that controls whether the AppInstanceUserEndpoint is opted in
    # to receive messages. `ALL` indicates the endpoint receives all
    # messages. `NONE` indicates the endpoint receives no messages.
    member allow_messages : (AWS::ChimeSDKIdentity::AllowMessages | ::String), "AllowMessages", converter: AWS::ChimeSDKIdentity::Converters::AllowMessages

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", resource_arn="
      @resource_arn.inspect(io)
      io << ", endpoint_attributes="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", allow_messages="
      @allow_messages.inspect(io)
      io << ">"
    end
  end

  class RegisterAppInstanceUserEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    # The unique identifier of the `AppInstanceUserEndpoint`.
    member endpoint_id : ::String, "EndpointId"

    define_shape_methods
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds the resource limit.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::RespondsTo, RespondsTo,
    {StandardMessages, "STANDARD_MESSAGES", ""},
  )

  struct ServiceFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service encountered an unexpected error.
  class ServiceFailureException < ServiceError
    json_error ServiceFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is currently unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::StandardMessages, StandardMessages,
    {Auto, "AUTO", ""},
    {All, "ALL", ""},
    {Mentions, "MENTIONS", ""},
    {None, "NONE", ""},
  )

  # A tag object containing a key-value pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key in a tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value in a tag.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag key-value pairs.
    member tags : ::Array(AWS::ChimeSDKIdentity::Tag), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKIdentity::TargetedMessages, TargetedMessages,
    {All, "ALL", ""},
    {None, "NONE", ""},
  )

  struct ThrottledClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client exceeded its request rate limit.
  class ThrottledClientException < ServiceError
    json_error ThrottledClientExceptionPayload, message: message, message_key: "Message"
  end

  struct UnauthorizedClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKIdentity::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKIdentity::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client is not currently authorized to make the request.
  class UnauthorizedClientException < ServiceError
    json_error UnauthorizedClientExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAppInstanceBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceBot`.
    member app_instance_bot_arn : ::String, "AppInstanceBotArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceBotArn"}

    # **Required.**
    # The name of the `AppInstanceBot`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The metadata of the `AppInstanceBot`.
    member metadata : ::String, "Metadata", required: true

    # The configuration for the bot update.
    member configuration : AWS::ChimeSDKIdentity::Configuration, "Configuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_bot_arn="
      @app_instance_bot_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ", configuration="
      @configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateAppInstanceBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceBot`.
    member app_instance_bot_arn : ::String, "AppInstanceBotArn"

    define_shape_methods
  end

  class UpdateAppInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceArn"}

    # **Required.**
    # The name that you want to change.
    member name : ::String, "Name", required: true

    # **Required.**
    # The metadata that you want to change.
    member metadata : ::String, "Metadata", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_arn="
      @app_instance_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAppInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstance`.
    member app_instance_arn : ::String, "AppInstanceArn"

    define_shape_methods
  end

  class UpdateAppInstanceUserEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    # **Required.**
    # The unique identifier of the `AppInstanceUserEndpoint`.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointId"}

    # The name of the `AppInstanceUserEndpoint`.
    member name : ::String, "Name"

    # Boolean that controls whether the `AppInstanceUserEndpoint` is opted
    # in to receive messages. `ALL` indicates the endpoint will receive all
    # messages. `NONE` indicates the endpoint will receive no messages.
    member allow_messages : (AWS::ChimeSDKIdentity::AllowMessages | ::String), "AllowMessages", converter: AWS::ChimeSDKIdentity::Converters::AllowMessages

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      @app_instance_user_arn.inspect(io)
      io << ", endpoint_id="
      @endpoint_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", allow_messages="
      @allow_messages.inspect(io)
      io << ">"
    end
  end

  class UpdateAppInstanceUserEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    # The unique identifier of the `AppInstanceUserEndpoint`.
    member endpoint_id : ::String, "EndpointId"

    define_shape_methods
  end

  class UpdateAppInstanceUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn", ignore_serialize: true, required: true, http: {location: :label, wire: "AppInstanceUserArn"}

    # **Required.**
    # The name of the `AppInstanceUser`.
    member name : ::String, "Name", required: true

    # **Required.**
    # The metadata of the `AppInstanceUser`.
    member metadata : ::String, "Metadata", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_instance_user_arn="
      @app_instance_user_arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAppInstanceUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the `AppInstanceUser`.
    member app_instance_user_arn : ::String, "AppInstanceUserArn"

    define_shape_methods
  end
end
