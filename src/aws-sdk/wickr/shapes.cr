require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Wickr
  ::AWS::Core.define_aws_enum(::AWS::Wickr::AccessLevel, AccessLevel,
    {Standard, "STANDARD", ""},
    {Premium, "PREMIUM", ""},
  )

  struct BadRequestErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A detailed message explaining what was wrong with the request and how
    # to correct it.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was invalid or malformed. This error occurs when the request
  # parameters do not meet the API requirements, such as invalid field
  # values, missing required parameters, or improperly formatted data.
  class BadRequestError < ServiceError
    json_error BadRequestErrorPayload, message: message, message_key: "message"
  end

  # Represents a device where a user has logged into Wickr, containing
  # information about the device's type, status, and login history.
  class BasicDeviceObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique application ID for the Wickr app on this device.
    member app_id : ::String, "appId"

    # The timestamp when the device first appeared in the Wickr database.
    member created : ::String, "created"

    # The timestamp when the device last successfully logged into Wickr.
    # This is also used to determine SSO idle time.
    member last_login : ::String, "lastLogin"

    # The current status of the device, either 'Active' or 'Reset' depending
    # on whether the device is currently active or has been marked for
    # reset.
    member status_text : ::String, "statusText"

    # Indicates whether the device is suspended.
    member suspend : ::Bool, "suspend"

    # The operating system of the device (e.g., 'MacOSX', 'Windows', 'iOS',
    # 'Android').
    member type_ : ::String, "type"

    define_shape_methods
  end

  class BatchCreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network where users will be created.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # A list of user objects containing the details for each user to be
    # created, including username, name, security groups, and optional
    # invite codes. Maximum 50 users per batch request.
    member users : ::Array(AWS::Wickr::BatchCreateUserRequestItem), "users", required: true

    # A unique identifier for this request to ensure idempotency. If you
    # retry a request with the same client token, the service will return
    # the same response without creating duplicate users.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", users="
      io << "[REDACTED]"
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the details for a single user to be created in a batch user
  # creation request.
  #
  # **Note:**
  #
  # A user can only be assigned to a single security group. Attempting to
  # add a user to multiple security groups is not supported and will result
  # in an error.
  #
  # **Note:**
  #
  # `codeValidation`, `inviteCode`, and `inviteCodeTtl` are restricted to
  # networks under preview only.
  class BatchCreateUserRequestItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of security group IDs to which the user should be assigned.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The email address or username for the user. Must be unique within the
    # network.
    member username : ::String, "username", required: true

    # The first name of the user.
    member first_name : ::String, "firstName"

    # The last name of the user.
    member last_name : ::String, "lastName"

    # A custom invite code for the user. If not provided, one will be
    # generated automatically.
    member invite_code : ::String, "inviteCode"

    # The time-to-live for the invite code in days. After this period, the
    # invite code will expire.
    member invite_code_ttl : ::Int32, "inviteCodeTtl"

    # Indicates whether the user can be verified through a custom invite
    # code.
    member code_validation : ::Bool, "codeValidation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " security_group_ids="
      @security_group_ids.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", invite_code="
      @invite_code.inspect(io)
      io << ", invite_code_ttl="
      @invite_code_ttl.inspect(io)
      io << ", code_validation="
      @code_validation.inspect(io)
      io << ">"
    end
  end

  class BatchCreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the overall result of the batch operation.
    member message : ::String, "message"

    # A list of user objects that were successfully created, including their
    # assigned user IDs and invite codes.
    member successful : ::Array(AWS::Wickr::User), "successful"

    # A list of user creation attempts that failed, including error details
    # explaining why each user could not be created.
    member failed : ::Array(AWS::Wickr::BatchUserErrorResponseItem), "failed"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      @message.inspect(io)
      io << ", successful="
      io << "[REDACTED]"
      io << ", failed="
      @failed.inspect(io)
      io << ">"
    end
  end

  class BatchDeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which users will be deleted.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # A list of user IDs identifying the users to be deleted from the
    # network. Maximum 50 users per batch request.
    member user_ids : ::Array(::String), "userIds", required: true

    # A unique identifier for this request to ensure idempotency. If you
    # retry a request with the same client token, the service will return
    # the same response without attempting to delete users again.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", user_ids="
      @user_ids.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchDeleteUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the overall result of the batch deletion
    # operation.
    member message : ::String, "message"

    # A list of user IDs that were successfully deleted from the network.
    member successful : ::Array(AWS::Wickr::BatchUserSuccessResponseItem), "successful"

    # A list of user deletion attempts that failed, including error details
    # explaining why each user could not be deleted.
    member failed : ::Array(AWS::Wickr::BatchUserErrorResponseItem), "failed"

    define_shape_methods
  end

  # Contains error information for a device operation that failed in a batch
  # device request.
  class BatchDeviceErrorResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The application ID of the device that failed to be processed.
    member app_id : ::String, "appId", required: true

    # The field that caused the error.
    member field : ::String, "field"

    # A description of why the device operation failed.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Contains information about a device that was successfully processed in a
  # batch device operation.
  class BatchDeviceSuccessResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The application ID of the device that was successfully processed.
    member app_id : ::String, "appId", required: true

    define_shape_methods
  end

  class BatchLookupUserUnameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network where the users will be looked up.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # A list of username hashes (unames) to look up. Each uname is a unique
    # identifier for a user's username. Maximum 50 unames per batch request.
    member unames : ::Array(::String), "unames", required: true

    # A unique identifier for this request to ensure idempotency.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", unames="
      @unames.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchLookupUserUnameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the overall result of the batch lookup operation.
    member message : ::String, "message"

    # A list of successfully resolved username hashes with their
    # corresponding email addresses.
    member successful : ::Array(AWS::Wickr::BatchUnameSuccessResponseItem), "successful"

    # A list of username hash lookup attempts that failed, including error
    # details explaining why each lookup failed.
    member failed : ::Array(AWS::Wickr::BatchUnameErrorResponseItem), "failed"

    define_shape_methods
  end

  class BatchReinviteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network where users will be reinvited.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # A list of user IDs identifying the users to be reinvited to the
    # network. Maximum 50 users per batch request.
    member user_ids : ::Array(::String), "userIds", required: true

    # A unique identifier for this request to ensure idempotency.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", user_ids="
      @user_ids.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchReinviteUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the overall result of the batch reinvitation
    # operation.
    member message : ::String, "message"

    # A list of user IDs that were successfully reinvited.
    member successful : ::Array(AWS::Wickr::BatchUserSuccessResponseItem), "successful"

    # A list of reinvitation attempts that failed, including error details
    # explaining why each user could not be reinvited.
    member failed : ::Array(AWS::Wickr::BatchUserErrorResponseItem), "failed"

    define_shape_methods
  end

  class BatchResetDevicesForUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the user whose devices will be
    # reset.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The ID of the user whose devices will be reset.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # **Required.**
    # A list of application IDs identifying the specific devices to be reset
    # for the user. Maximum 50 devices per batch request.
    member app_ids : ::Array(::String), "appIds", required: true

    # A unique identifier for this request to ensure idempotency.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", app_ids="
      @app_ids.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchResetDevicesForUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the overall result of the batch device reset
    # operation.
    member message : ::String, "message"

    # A list of application IDs that were successfully reset.
    member successful : ::Array(AWS::Wickr::BatchDeviceSuccessResponseItem), "successful"

    # A list of device reset attempts that failed, including error details
    # explaining why each device could not be reset.
    member failed : ::Array(AWS::Wickr::BatchDeviceErrorResponseItem), "failed"

    define_shape_methods
  end

  class BatchToggleUserSuspendStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network where users will be suspended or
    # unsuspended.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # A boolean value indicating whether to suspend (true) or unsuspend
    # (false) the specified users.
    member suspend : ::Bool, "suspend", ignore_serialize: true, required: true, http: {location: :query, wire: "suspend"}

    # **Required.**
    # A list of user IDs identifying the users whose suspend status will be
    # toggled. Maximum 50 users per batch request.
    member user_ids : ::Array(::String), "userIds", required: true

    # A unique identifier for this request to ensure idempotency.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", suspend="
      @suspend.inspect(io)
      io << ", user_ids="
      @user_ids.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchToggleUserSuspendStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the overall result of the batch suspend status
    # toggle operation.
    member message : ::String, "message"

    # A list of user IDs whose suspend status was successfully toggled.
    member successful : ::Array(AWS::Wickr::BatchUserSuccessResponseItem), "successful"

    # A list of suspend status toggle attempts that failed, including error
    # details explaining why each user's status could not be changed.
    member failed : ::Array(AWS::Wickr::BatchUserErrorResponseItem), "failed"

    define_shape_methods
  end

  # Contains error information for a username hash lookup that failed in a
  # batch uname lookup request.
  class BatchUnameErrorResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The username hash that failed to be looked up.
    member uname : ::String, "uname", required: true

    # The field that caused the error.
    member field : ::String, "field"

    # A description of why the username hash lookup failed.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Contains information about a username hash that was successfully
  # resolved in a batch uname lookup operation.
  class BatchUnameSuccessResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The username hash that was successfully resolved.
    member uname : ::String, "uname", required: true

    # **Required.**
    # The email address or username corresponding to the username hash.
    member username : ::String, "username", required: true

    define_shape_methods
  end

  # Contains error information for a user operation that failed in a batch
  # user request.
  class BatchUserErrorResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user ID associated with the failed operation.
    member user_id : ::String, "userId", required: true

    # The field that caused the error.
    member field : ::String, "field"

    # A description of why the user operation failed.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Contains information about a user that was successfully processed in a
  # batch user operation.
  class BatchUserSuccessResponseItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user ID that was successfully processed.
    member user_id : ::String, "userId", required: true

    define_shape_methods
  end

  # Represents a guest user who has been blocked from accessing a Wickr
  # network.
  class BlockedGuestUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The username of the blocked guest user.
    member username : ::String, "username", required: true

    # **Required.**
    # The username of the administrator who blocked this guest user.
    member admin : ::String, "admin", required: true

    # **Required.**
    # The timestamp when the guest user was blocked or last modified.
    member modified : ::String, "modified", required: true

    # **Required.**
    # The unique username hash identifier for the blocked guest user.
    member username_hash : ::String, "usernameHash", required: true

    define_shape_methods
  end

  # Represents a bot account in a Wickr network with all its informational
  # fields.
  class Bot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot.
    member bot_id : ::String, "botId"

    # The display name of the bot that is visible to users.
    member display_name : ::String, "displayName"

    # The username of the bot.
    member username : ::String, "username"

    # The unique username hash identifier for the bot.
    member uname : ::String, "uname"

    # The public key of the bot used for encryption.
    member pubkey : ::String, "pubkey"

    # The current status of the bot (1 for pending, 2 for active).
    member status : ::Int32, "status"

    # The ID of the security group to which the bot belongs.
    member group_id : ::String, "groupId"

    # Indicates whether the bot has a password set.
    member has_challenge : ::Bool, "hasChallenge"

    # Indicates whether the bot is currently suspended.
    member suspended : ::Bool, "suspended"

    # The timestamp of the bot's last login.
    member last_login : ::String, "lastLogin"

    define_shape_methods
  end

  # Defines the calling feature permissions and settings for users in a
  # security group, controlling what types of calls users can initiate and
  # participate in.
  class CallingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether users can start one-to-one calls.
    member can_start11_call : ::Bool, "canStart11Call"

    # Specifies whether users can make video calls (as opposed to audio-only
    # calls). Valid only when audio call(canStart11Call) is enabled.
    member can_video_call : ::Bool, "canVideoCall"

    # When enabled, forces all calls to use TCP protocol instead of UDP for
    # network traversal.
    member force_tcp_call : ::Bool, "forceTcpCall"

    define_shape_methods
  end

  # Consent popup configuration displayed to users on login.
  class ConsentPopupConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the consent popup is enabled. When set to true, the popup is
    # displayed to users on login.
    member enabled : ::Bool, "enabled", required: true

    # Header text displayed at the top of the consent popup. Maximum 100
    # characters.
    member header : ::String, "header"

    # Body content of the consent popup in Markdown format. Maximum 5000
    # characters.
    member content : ::String, "content"

    # Label for the close button on the consent popup. Maximum 20
    # characters. Defaults to "Acknowledge" if not provided.
    member close_button_label : ::String, "closeButtonLabel"

    define_shape_methods
  end

  class CreateBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network where the bot will be created.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The username for the bot. This must be unique within the network and
    # follow the network's naming conventions.
    member username : ::String, "username", required: true

    # The display name for the bot that will be visible to users in the
    # network.
    member display_name : ::String, "displayName"

    # **Required.**
    # The ID of the security group to which the bot will be assigned.
    member group_id : ::String, "groupId", required: true

    # **Required.**
    # The password for the bot account.
    member challenge : ::String, "challenge", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", group_id="
      @group_id.inspect(io)
      io << ", challenge="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier assigned to the newly created bot.
    member bot_id : ::String, "botId", required: true

    # A message indicating the result of the bot creation operation.
    member message : ::String, "message"

    # The ID of the network where the bot was created.
    member network_id : ::String, "networkId"

    # The username of the newly created bot.
    member username : ::String, "username"

    # The display name of the newly created bot.
    member display_name : ::String, "displayName"

    # The ID of the security group to which the bot was assigned.
    member group_id : ::String, "groupId"

    define_shape_methods
  end

  class CreateDataRetentionBotChallengeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the data retention bot.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class CreateDataRetentionBotChallengeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The newly generated challenge password for the data retention bot.
    member challenge : ::String, "challenge", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " challenge="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDataRetentionBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network where the data retention bot will be
    # created.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class CreateDataRetentionBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating that the data retention bot was successfully
    # provisioned.
    member message : ::String, "message"

    define_shape_methods
  end

  class CreateNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the new network. Must be between 1 and 20 characters.
    member network_name : ::String, "networkName", required: true

    # **Required.**
    # The access level for the network. Valid values are STANDARD or
    # PREMIUM, which determine the features and capabilities available to
    # network members.
    member access_level : (AWS::Wickr::AccessLevel | ::String), "accessLevel", converter: AWS::Wickr::Converters::AccessLevel, required: true

    # Specifies whether to enable a premium free trial for the network. It
    # is optional and has a default value as false. When set to true, the
    # network starts with premium features for a limited trial period.
    member enable_premium_free_trial : ::Bool, "enablePremiumFreeTrial"

    # A unique token used to make CreateNetwork idempotent. Requests using
    # the same token and identical parameters return the original result for
    # eight hours; reusing the token with different parameters returns a
    # validation error.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    # The ARN of the Amazon Web Services KMS customer managed key to use for
    # encrypting sensitive data in the network.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    # The tag key-value pairs to apply to the network when it is created. If
    # you don't specify tags, the network is created without any.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_name="
      @network_name.inspect(io)
      io << ", access_level="
      @access_level.inspect(io)
      io << ", enable_premium_free_trial="
      @enable_premium_free_trial.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ", encryption_key_arn="
      @encryption_key_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the newly created network.
    member network_id : ::String, "networkId"

    # The name of the newly created network.
    member network_name : ::String, "networkName"

    # The ARN of the KMS key being used to encrypt sensitive data in the
    # network.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    define_shape_methods
  end

  class CreateSecurityGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network where the security group will be created.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The name for the new security group.
    member name : ::String, "name", required: true

    # **Required.**
    # The configuration settings for the security group, including
    # permissions, federation settings, and feature controls.
    member security_group_settings : AWS::Wickr::SecurityGroupSettingsRequest, "securityGroupSettings", required: true

    # A unique identifier for this request to ensure idempotency.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", security_group_settings="
      @security_group_settings.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSecurityGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the newly created security group, including its ID,
    # name, and settings.
    member security_group : AWS::Wickr::SecurityGroup, "securityGroup", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wickr::DataRetentionActionType, DataRetentionActionType,
    {Enable, "ENABLE", ""},
    {Disable, "DISABLE", ""},
    {PubkeyMsgAck, "PUBKEY_MSG_ACK", ""},
  )

  class DeleteBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which the bot will be deleted.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the bot to be deleted.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    define_shape_methods
  end

  class DeleteBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the result of the bot deletion operation.
    member message : ::String, "message"

    define_shape_methods
  end

  class DeleteDataRetentionBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which the data retention bot will be
    # deleted.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class DeleteDataRetentionBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating that the data retention bot and all associated
    # data were successfully deleted.
    member message : ::String, "message"

    define_shape_methods
  end

  class DeleteNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network to delete.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # A unique identifier for this request to ensure idempotency. If you
    # retry a request with the same client token, the service will return
    # the same response without attempting to delete the network again.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating that the network deletion has been initiated
    # successfully.
    member message : ::String, "message"

    define_shape_methods
  end

  class DeleteSecurityGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which the security group will be
    # deleted.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the security group to delete.
    member group_id : ::String, "groupId", ignore_serialize: true, required: true, http: {location: :label, wire: "groupId"}

    define_shape_methods
  end

  class DeleteSecurityGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the result of the security group deletion
    # operation.
    member message : ::String, "message"

    # The ID of the network from which the security group was deleted.
    member network_id : ::String, "networkId"

    # The ID of the security group that was deleted.
    member group_id : ::String, "groupId"

    define_shape_methods
  end

  # Contains detailed error information explaining why an operation failed,
  # including which field caused the error and the reason for the failure.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the field that contains an error or warning.
    member field : ::String, "field"

    # A detailed description of the error or warning.
    member reason : ::String, "reason"

    define_shape_methods
  end

  struct ForbiddenErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message explaining why access was denied and what permissions are
    # required.
    member message : ::String, "message"

    define_shape_methods
  end

  # Access to the requested resource is forbidden. This error occurs when
  # the authenticated user does not have the necessary permissions to
  # perform the requested operation, even though they are authenticated.
  class ForbiddenError < ServiceError
    json_error ForbiddenErrorPayload, message: message, message_key: "message"
  end

  class GetBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the bot.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the bot to retrieve.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    define_shape_methods
  end

  class GetBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot.
    member bot_id : ::String, "botId"

    # The display name of the bot that is visible to users.
    member display_name : ::String, "displayName"

    # The username of the bot.
    member username : ::String, "username"

    # The unique username hash identifier for the bot.
    member uname : ::String, "uname"

    # The public key of the bot used for encryption.
    member pubkey : ::String, "pubkey"

    # The current status of the bot (1 for pending, 2 for active).
    member status : ::Int32, "status"

    # The ID of the security group to which the bot belongs.
    member group_id : ::String, "groupId"

    # Indicates whether the bot has a password set.
    member has_challenge : ::Bool, "hasChallenge"

    # Indicates whether the bot is currently suspended.
    member suspended : ::Bool, "suspended"

    # The timestamp of the bot's last login.
    member last_login : ::String, "lastLogin"

    define_shape_methods
  end

  class GetBotsCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which to retrieve bot counts.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class GetBotsCountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of bots with pending status (invited but not yet
    # activated).
    member pending : ::Int32, "pending", required: true

    # **Required.**
    # The number of bots with active status.
    member active : ::Int32, "active", required: true

    # **Required.**
    # The total number of bots in the network (active and pending).
    member total : ::Int32, "total", required: true

    define_shape_methods
  end

  class GetDataRetentionBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the data retention bot.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class GetDataRetentionBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data retention bot.
    member bot_name : ::String, "botName"

    # Indicates whether a data retention bot exists in the network.
    member bot_exists : ::Bool, "botExists"

    # Indicates whether the data retention bot is active and operational.
    member is_bot_active : ::Bool, "isBotActive"

    # Indicates whether the data retention bot has been registered with the
    # network.
    member is_data_retention_bot_registered : ::Bool, "isDataRetentionBotRegistered"

    # Indicates whether the data retention service is enabled for the
    # network.
    member is_data_retention_service_enabled : ::Bool, "isDataRetentionServiceEnabled"

    # Indicates whether the public key message has been acknowledged by the
    # bot.
    member is_pubkey_msg_acked : ::Bool, "isPubkeyMsgAcked"

    define_shape_methods
  end

  class GetGuestUserHistoryCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which to retrieve guest user history.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class GetGuestUserHistoryCountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of historical guest user counts, organized by month and billing
    # period.
    member history : ::Array(AWS::Wickr::GuestUserHistoryCount), "history", required: true

    define_shape_methods
  end

  class GetNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network to retrieve.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class GetNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the network.
    member network_id : ::String, "networkId", required: true

    # **Required.**
    # The name of the network.
    member network_name : ::String, "networkName", required: true

    # **Required.**
    # The access level of the network (STANDARD or PREMIUM), which
    # determines available features and capabilities.
    member access_level : (AWS::Wickr::AccessLevel | ::String), "accessLevel", converter: AWS::Wickr::Converters::AccessLevel, required: true

    # **Required.**
    # The Amazon Web Services account ID that owns the network.
    member aws_account_id : ::String, "awsAccountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the network.
    member network_arn : ::String, "networkArn", required: true

    # The current standing or status of the network.
    member standing : ::Int32, "standing"

    # The expiration date and time for the network's free trial period, if
    # applicable.
    member free_trial_expiration : ::String, "freeTrialExpiration"

    # The SSO redirect URI migration state, managed by the SSO redirect
    # migration wizard. Values: 0 (not started), 1 (in progress), or 2
    # (completed).
    member migration_state : ::Int32, "migrationState"

    # The ARN of the Amazon Web Services KMS customer managed key used for
    # encrypting sensitive data in the network.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    # The tag key-value pairs associated with the network.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network whose settings will be retrieved.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class GetNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of network settings, where each setting includes a name, value,
    # and type.
    member settings : ::Array(AWS::Wickr::Setting), "settings", required: true

    define_shape_methods
  end

  class GetOidcInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network whose OIDC configuration will be
    # retrieved.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Deprecated since 2026-10-05.** Do not send OIDC token exchange data
    # through GetOidcInfo query parameters. This member is retained only for
    # backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not send OIDC token exchange data through `GetOidcInfo` query
    # parameters. The OAuth client ID for retrieving access tokens
    # (optional).
    member client_id : ::String, "clientId", ignore_serialize: true, http: {location: :query, wire: "clientId"}

    # **Deprecated since 2026-10-05.** Do not send OIDC token exchange data
    # through GetOidcInfo query parameters. This member is retained only for
    # backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not send OIDC token exchange data through `GetOidcInfo` query
    # parameters. The authorization code for retrieving access tokens
    # (optional).
    member code : ::String, "code", ignore_serialize: true, http: {location: :query, wire: "code"}

    # **Deprecated since 2026-10-05.** Do not send OIDC token exchange data
    # through GetOidcInfo query parameters. This member is retained only for
    # backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not send OIDC token exchange data through `GetOidcInfo` query
    # parameters. The OAuth grant type for retrieving access tokens
    # (optional).
    member grant_type : ::String, "grantType", ignore_serialize: true, http: {location: :query, wire: "grantType"}

    # **Deprecated since 2026-10-05.** Do not send OIDC token exchange data
    # through GetOidcInfo query parameters. This member is retained only for
    # backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not send OIDC token exchange data through `GetOidcInfo` query
    # parameters. The redirect URI for the OAuth flow (optional).
    member redirect_uri : ::String, "redirectUri", ignore_serialize: true, http: {location: :query, wire: "redirectUri"}

    # **Deprecated since 2026-10-05.** Do not send OIDC token exchange data
    # through GetOidcInfo query parameters. This member is retained only for
    # backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not send OIDC token exchange data through `GetOidcInfo` query
    # parameters. The URL for the OIDC provider (optional).
    member url : ::String, "url", ignore_serialize: true, http: {location: :query, wire: "url"}

    # **Deprecated since 2026-10-05.** Do not send OIDC token exchange data
    # through GetOidcInfo query parameters. This member is retained only for
    # backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not send OIDC token exchange data through `GetOidcInfo` query
    # parameters. The OAuth client secret for retrieving access tokens
    # (optional).
    member client_secret : ::String, "clientSecret", ignore_serialize: true, http: {location: :query, wire: "clientSecret"}

    # **Deprecated since 2026-10-05.** Do not send OIDC token exchange data
    # through GetOidcInfo query parameters. This member is retained only for
    # backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not send OIDC token exchange data through `GetOidcInfo` query
    # parameters. The PKCE code verifier for enhanced security in the OAuth
    # flow (optional).
    member code_verifier : ::String, "codeVerifier", ignore_serialize: true, http: {location: :query, wire: "codeVerifier"}

    # **Deprecated since 2026-10-05.** Do not send OIDC token exchange data
    # through GetOidcInfo query parameters. This member is retained only for
    # backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not send OIDC token exchange data through `GetOidcInfo` query
    # parameters. The CA certificate for secure communication with the OIDC
    # provider (optional).
    member certificate : ::String, "certificate", ignore_serialize: true, http: {location: :query, wire: "certificate"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", client_id="
      @client_id.inspect(io)
      io << ", code="
      @code.inspect(io)
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", redirect_uri="
      @redirect_uri.inspect(io)
      io << ", url="
      @url.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", code_verifier="
      @code_verifier.inspect(io)
      io << ", certificate="
      @certificate.inspect(io)
      io << ">"
    end
  end

  class GetOidcInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OpenID Connect configuration information for the network,
    # including issuer, client ID, scopes, and other SSO settings.
    member openid_connect_info : AWS::Wickr::OidcConfigInfo, "openidConnectInfo"

    # **Deprecated since 2026-10-05.** Do not use GetOidcInfo for OIDC token
    # exchange. This member is retained only for backward compatibility.
    #
    # Deprecated. This member is retained only for backward compatibility.
    # Do not use `GetOidcInfo` for OIDC token exchange. OAuth token
    # information including access token, refresh token, and expiration
    # details (only present if token parameters were provided in the
    # request).
    member token_info : AWS::Wickr::OidcTokenInfo, "tokenInfo"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " openid_connect_info="
      io << "[REDACTED]"
      io << ", token_info="
      @token_info.inspect(io)
      io << ">"
    end
  end

  class GetOpentdfConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which OpenTDF integration will be
    # retrieved.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class GetOpentdfConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The OIDC client ID used for authenticating with the OpenTDF provider.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The domain of the OpenTDF server.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The OIDC client secret used for authenticating with the OpenTDF
    # provider.
    member client_secret : ::String, "clientSecret", required: true

    # **Required.**
    # The provider of the OpenTDF platform.
    member provider : ::String, "provider", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", provider="
      @provider.inspect(io)
      io << ">"
    end
  end

  class GetSecurityGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the security group.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the security group to retrieve.
    member group_id : ::String, "groupId", ignore_serialize: true, required: true, http: {location: :label, wire: "groupId"}

    define_shape_methods
  end

  class GetSecurityGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed information about the security group, including all its
    # settings and member counts.
    member security_group : AWS::Wickr::SecurityGroup, "securityGroup", required: true

    define_shape_methods
  end

  class GetServerlessDataRetentionResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which to retrieve serverless data
    # retention resources.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class GetServerlessDataRetentionResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon S3 bucket where retained data is stored.
    member s3_bucket_name : ::String, "s3BucketName"

    # The ARN of the Amazon Web Services KMS key used to encrypt retained
    # data.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The ARN of the Amazon Web Services KMS key used for password recovery.
    member password_recovery_kms_key_arn : ::String, "passwordRecoveryKmsKeyArn"

    define_shape_methods
  end

  class GetUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the user.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the user to retrieve.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # The start time for filtering the user's last activity. Only activity
    # after this timestamp will be considered. Time is specified in epoch
    # seconds.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTime", format: "epoch-seconds"}

    # The end time for filtering the user's last activity. Only activity
    # before this timestamp will be considered. Time is specified in epoch
    # seconds.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTime", format: "epoch-seconds"}

    define_shape_methods
  end

  class GetUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the user.
    member user_id : ::String, "userId", required: true

    # The first name of the user.
    member first_name : ::String, "firstName"

    # The last name of the user.
    member last_name : ::String, "lastName"

    # The email address or username of the user.
    member username : ::String, "username"

    # Indicates whether the user has administrator privileges in the
    # network.
    member is_admin : ::Bool, "isAdmin"

    # Indicates whether the user is currently suspended.
    member suspended : ::Bool, "suspended"

    # The current status of the user (1 for pending, 2 for active).
    member status : ::Int32, "status"

    # The timestamp of the user's last activity in the network, specified in
    # epoch seconds.
    member last_activity : ::Int32, "lastActivity"

    # The timestamp of the user's last login to the network, specified in
    # epoch seconds.
    member last_login : ::Int32, "lastLogin"

    # A list of security group IDs to which the user belongs.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", username="
      @username.inspect(io)
      io << ", is_admin="
      @is_admin.inspect(io)
      io << ", suspended="
      @suspended.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", last_activity="
      @last_activity.inspect(io)
      io << ", last_login="
      @last_login.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ">"
    end
  end

  class GetUsersCountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which to retrieve user counts.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class GetUsersCountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of users with pending status (invited but not yet
    # accepted).
    member pending : ::Int32, "pending", required: true

    # **Required.**
    # The number of users with active status in the network.
    member active : ::Int32, "active", required: true

    # **Required.**
    # The number of users who have rejected network invitations.
    member rejected : ::Int32, "rejected", required: true

    # **Required.**
    # The number of additional users that can be added to the network while
    # maintaining premium free trial eligibility.
    member remaining : ::Int32, "remaining", required: true

    # **Required.**
    # The total number of users in the network (active and pending
    # combined).
    member total : ::Int32, "total", required: true

    define_shape_methods
  end

  # Represents a guest user who has accessed the network from a federated
  # Wickr network.
  class GuestUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing period when this guest user accessed the network (e.g.,
    # '2024-01').
    member billing_period : ::String, "billingPeriod", required: true

    # **Required.**
    # The username of the guest user.
    member username : ::String, "username", required: true

    # **Required.**
    # The unique username hash identifier for the guest user.
    member username_hash : ::String, "usernameHash", required: true

    define_shape_methods
  end

  # Contains the count of guest users for a specific billing period, used
  # for tracking historical guest user activity.
  class GuestUserHistoryCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The month and billing period in YYYY_MM format (e.g., '2024_01').
    member month : ::String, "month", required: true

    # **Required.**
    # The number of guest users who have communicated with your Wickr
    # network during this billing period.
    member count : ::String, "count", required: true

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message describing the internal server error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred on the server while processing the request.
  # This indicates a problem with the Wickr service itself rather than with
  # the request. If this error persists, contact Amazon Web Services
  # Support.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "message"
  end

  class ListBlockedGuestUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which to list blocked guest users.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # The maximum number of blocked guest users to return in a single page.
    # Valid range is 1-100. Default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The direction to sort results. Valid values are 'ASC' (ascending) or
    # 'DESC' (descending). Default is 'DESC'.
    member sort_direction : (AWS::Wickr::SortDirection | ::String), "sortDirection", converter: AWS::Wickr::Converters::SortDirection, ignore_serialize: true, http: {location: :query, wire: "sortDirection"}

    # The field to sort blocked guest users by. Accepted values include
    # 'username', 'admin', and 'modified'.
    member sort_fields : ::String, "sortFields", ignore_serialize: true, http: {location: :query, wire: "sortFields"}

    # Filter results to only include blocked guest users with usernames
    # matching this value.
    member username : ::String, "username", ignore_serialize: true, http: {location: :query, wire: "username"}

    # Filter results to only include blocked guest users that were blocked
    # by this administrator.
    member admin : ::String, "admin", ignore_serialize: true, http: {location: :query, wire: "admin"}

    # The token for retrieving the next page of results. This is returned
    # from a previous request when there are more results available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListBlockedGuestUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of blocked guest user objects within the current page.
    member blocklist : ::Array(AWS::Wickr::BlockedGuestUser), "blocklist", required: true

    # The token to use for retrieving the next page of results. If this is
    # not present, there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which to list bots.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # The token for retrieving the next page of results. This is returned
    # from a previous request when there are more results available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of bots to return in a single page. Valid range is
    # 1-100. Default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The fields to sort bots by. Multiple fields can be specified by
    # separating them with '+'. Accepted values include 'username',
    # 'firstName', 'displayName', 'status', and 'groupId'.
    member sort_fields : ::String, "sortFields", ignore_serialize: true, http: {location: :query, wire: "sortFields"}

    # The direction to sort results. Valid values are 'ASC' (ascending) or
    # 'DESC' (descending). Default is 'DESC'.
    member sort_direction : (AWS::Wickr::SortDirection | ::String), "sortDirection", converter: AWS::Wickr::Converters::SortDirection, ignore_serialize: true, http: {location: :query, wire: "sortDirection"}

    # Filter results to only include bots with display names matching this
    # value.
    member display_name : ::String, "displayName", ignore_serialize: true, http: {location: :query, wire: "displayName"}

    # Filter results to only include bots with usernames matching this
    # value.
    member username : ::String, "username", ignore_serialize: true, http: {location: :query, wire: "username"}

    # Filter results to only include bots with this status (1 for pending, 2
    # for active).
    member status : ::Int32, "status", ignore_serialize: true, http: {location: :query, wire: "status"}

    # Filter results to only include bots belonging to this security group.
    member group_id : ::String, "groupId", ignore_serialize: true, http: {location: :query, wire: "groupId"}

    define_shape_methods
  end

  class ListBotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of bot objects matching the specified filters and within the
    # current page.
    member bots : ::Array(AWS::Wickr::Bot), "bots", required: true

    # The token to use for retrieving the next page of results. If this is
    # not present, there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDevicesForUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the user.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the user whose devices will be listed.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # The token for retrieving the next page of results. This is returned
    # from a previous request when there are more results available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of devices to return in a single page. Valid range
    # is 1-100. Default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The fields to sort devices by. Multiple fields can be specified by
    # separating them with '+'. Accepted values include 'lastlogin', 'type',
    # 'suspend', and 'created'.
    member sort_fields : ::String, "sortFields", ignore_serialize: true, http: {location: :query, wire: "sortFields"}

    # The direction to sort results. Valid values are 'ASC' (ascending) or
    # 'DESC' (descending). Default is 'DESC'.
    member sort_direction : (AWS::Wickr::SortDirection | ::String), "sortDirection", converter: AWS::Wickr::Converters::SortDirection, ignore_serialize: true, http: {location: :query, wire: "sortDirection"}

    define_shape_methods
  end

  class ListDevicesForUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of device objects associated with the user within the current
    # page.
    member devices : ::Array(AWS::Wickr::BasicDeviceObject), "devices", required: true

    # The token to use for retrieving the next page of results. If this is
    # not present, there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListGuestUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which to list guest users.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # The maximum number of guest users to return in a single page. Valid
    # range is 1-100. Default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The direction to sort results. Valid values are 'ASC' (ascending) or
    # 'DESC' (descending). Default is 'DESC'.
    member sort_direction : (AWS::Wickr::SortDirection | ::String), "sortDirection", converter: AWS::Wickr::Converters::SortDirection, ignore_serialize: true, http: {location: :query, wire: "sortDirection"}

    # The field to sort guest users by. Accepted values include 'username'
    # and 'billingPeriod'.
    member sort_fields : ::String, "sortFields", ignore_serialize: true, http: {location: :query, wire: "sortFields"}

    # Filter results to only include guest users with usernames matching
    # this value.
    member username : ::String, "username", ignore_serialize: true, http: {location: :query, wire: "username"}

    # Filter results to only include guest users from this billing period
    # (e.g., '2024-01').
    member billing_period : ::String, "billingPeriod", ignore_serialize: true, http: {location: :query, wire: "billingPeriod"}

    # The token for retrieving the next page of results. This is returned
    # from a previous request when there are more results available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListGuestUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of guest user objects within the current page.
    member guestlist : ::Array(AWS::Wickr::GuestUser), "guestlist", required: true

    # The token to use for retrieving the next page of results. If this is
    # not present, there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNetworksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of networks to return in a single page. Valid range
    # is 1-100. Default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The field to sort networks by. Accepted values are 'networkId' and
    # 'networkName'. Default is 'networkId'.
    member sort_fields : ::String, "sortFields", ignore_serialize: true, http: {location: :query, wire: "sortFields"}

    # The direction to sort results. Valid values are 'ASC' (ascending) or
    # 'DESC' (descending). Default is 'DESC'.
    member sort_direction : (AWS::Wickr::SortDirection | ::String), "sortDirection", converter: AWS::Wickr::Converters::SortDirection, ignore_serialize: true, http: {location: :query, wire: "sortDirection"}

    # The token for retrieving the next page of results. This is returned
    # from a previous request when there are more results available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNetworksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of network objects for the Amazon Web Services account.
    member networks : ::Array(AWS::Wickr::Network), "networks", required: true

    # The token to use for retrieving the next page of results. If this is
    # not present, there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSecurityGroupUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the security group.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the security group whose users will be
    # listed.
    member group_id : ::String, "groupId", ignore_serialize: true, required: true, http: {location: :label, wire: "groupId"}

    # The token for retrieving the next page of results. This is returned
    # from a previous request when there are more results available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of users to return in a single page. Valid range is
    # 1-100. Default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The field to sort users by. Multiple fields can be specified by
    # separating them with '+'. Accepted values include 'username',
    # 'firstName', and 'lastName'.
    member sort_fields : ::String, "sortFields", ignore_serialize: true, http: {location: :query, wire: "sortFields"}

    # The direction to sort results. Valid values are 'ASC' (ascending) or
    # 'DESC' (descending). Default is 'DESC'.
    member sort_direction : (AWS::Wickr::SortDirection | ::String), "sortDirection", converter: AWS::Wickr::Converters::SortDirection, ignore_serialize: true, http: {location: :query, wire: "sortDirection"}

    define_shape_methods
  end

  class ListSecurityGroupUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of user objects belonging to the security group within the
    # current page.
    member users : ::Array(AWS::Wickr::User), "users", required: true

    # The token to use for retrieving the next page of results. If this is
    # not present, there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " users="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSecurityGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which to list security groups.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # The token for retrieving the next page of results. This is returned
    # from a previous request when there are more results available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of security groups to return in a single page.
    # Valid range is 1-100. Default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The field to sort security groups by. Accepted values include 'id' and
    # 'name'.
    member sort_fields : ::String, "sortFields", ignore_serialize: true, http: {location: :query, wire: "sortFields"}

    # The direction to sort results. Valid values are 'ASC' (ascending) or
    # 'DESC' (descending). Default is 'DESC'.
    member sort_direction : (AWS::Wickr::SortDirection | ::String), "sortDirection", converter: AWS::Wickr::Converters::SortDirection, ignore_serialize: true, http: {location: :query, wire: "sortDirection"}

    define_shape_methods
  end

  class ListSecurityGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of security group objects in the current page.
    member security_groups : ::Array(AWS::Wickr::SecurityGroup), "securityGroups"

    # The token to use for retrieving the next page of results. If this is
    # not present, there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the network whose tags you want to
    # list. For example,
    # `arn:aws:wickr:us-east-1:123456789012:network/12345678`.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag key-value pairs associated with the network.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network from which to list users.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # The token for retrieving the next page of results. This is returned
    # from a previous request when there are more results available.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of users to return in a single page. Valid range is
    # 1-100. Default is 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The fields to sort users by. Multiple fields can be specified by
    # separating them with '+'. Accepted values include 'username',
    # 'firstName', 'lastName', 'status', and 'groupId'.
    member sort_fields : ::String, "sortFields", ignore_serialize: true, http: {location: :query, wire: "sortFields"}

    # The direction to sort results. Valid values are 'ASC' (ascending) or
    # 'DESC' (descending). Default is 'DESC'.
    member sort_direction : (AWS::Wickr::SortDirection | ::String), "sortDirection", converter: AWS::Wickr::Converters::SortDirection, ignore_serialize: true, http: {location: :query, wire: "sortDirection"}

    # Filter results to only include users with first names matching this
    # value.
    member first_name : ::String, "firstName", ignore_serialize: true, http: {location: :query, wire: "firstName"}

    # Filter results to only include users with last names matching this
    # value.
    member last_name : ::String, "lastName", ignore_serialize: true, http: {location: :query, wire: "lastName"}

    # Filter results to only include users with usernames matching this
    # value.
    member username : ::String, "username", ignore_serialize: true, http: {location: :query, wire: "username"}

    # Filter results to only include users with this status (1 for pending,
    # 2 for active).
    member status : ::Int32, "status", ignore_serialize: true, http: {location: :query, wire: "status"}

    # Filter results to only include users belonging to this security group.
    member group_id : ::String, "groupId", ignore_serialize: true, http: {location: :query, wire: "groupId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", sort_fields="
      @sort_fields.inspect(io)
      io << ", sort_direction="
      @sort_direction.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", username="
      @username.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", group_id="
      @group_id.inspect(io)
      io << ">"
    end
  end

  class ListUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use for retrieving the next page of results. If this is
    # not present, there are no more results.
    member next_token : ::String, "nextToken"

    # A list of user objects matching the specified filters and within the
    # current page.
    member users : ::Array(AWS::Wickr::User), "users"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", users="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a Wickr network with all its configuration and status
  # information.
  class Network
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the network.
    member network_id : ::String, "networkId", required: true

    # **Required.**
    # The name of the network.
    member network_name : ::String, "networkName", required: true

    # **Required.**
    # The access level of the network (STANDARD or PREMIUM), which
    # determines available features and capabilities.
    member access_level : (AWS::Wickr::AccessLevel | ::String), "accessLevel", converter: AWS::Wickr::Converters::AccessLevel, required: true

    # **Required.**
    # The Amazon Web Services account ID that owns the network.
    member aws_account_id : ::String, "awsAccountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the network.
    member network_arn : ::String, "networkArn", required: true

    # The current standing or status of the network.
    member standing : ::Int32, "standing"

    # The expiration date and time for the network's free trial period, if
    # applicable.
    member free_trial_expiration : ::String, "freeTrialExpiration"

    # The SSO redirect URI migration state, managed by the SSO redirect
    # migration wizard. Values: 0 (not started), 1 (in progress), or 2
    # (completed).
    member migration_state : ::Int32, "migrationState"

    # The ARN of the Amazon Web Services KMS customer managed key used for
    # encrypting sensitive data in the network.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    # The tag key-value pairs associated with the network.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains network-level configuration settings that apply to all users
  # and security groups within a Wickr network.
  class NetworkSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Allows Wickr clients to send anonymized performance and usage metrics
    # to the Wickr backend server for service improvement and
    # troubleshooting.
    member enable_client_metrics : ::Bool, "enableClientMetrics"

    # Configuration for read receipts at the network level, controlling the
    # default behavior for whether senders can see when their messages have
    # been read.
    member read_receipt_config : AWS::Wickr::ReadReceiptConfig, "readReceiptConfig"

    # Indicates whether the data retention feature is enabled for the
    # network. When true, messages are captured by the data retention bot
    # for compliance and archiving purposes.
    member data_retention : ::Bool, "dataRetention"

    # Configuration for OpenTDF integration at the network level, enforcing
    # ABAC decision making when operating in TDF enabled rooms.
    member enable_trusted_data_format : ::Bool, "enableTrustedDataFormat"

    # Consent popup configuration for the network, displayed to users on
    # login.
    member consent_popup : AWS::Wickr::ConsentPopupConfig, "consentPopup"

    define_shape_methods
  end

  # Contains the OpenID Connect (OIDC) configuration information for Single
  # Sign-On (SSO) authentication, including identity provider settings and
  # client credentials.
  class OidcConfigInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Custom identifier your end users will use to sign in with SSO.
    member company_id : ::String, "companyId", required: true

    # **Required.**
    # The OAuth scopes requested from the identity provider, which determine
    # what user information is accessible (e.g., 'openid profile email').
    member scopes : ::String, "scopes", required: true

    # **Required.**
    # The issuer URL of the identity provider, which serves as the base URL
    # for OIDC endpoints and configuration discovery.
    member issuer : ::String, "issuer", required: true

    # The name of the OIDC application as registered with the identity
    # provider.
    member application_name : ::String, "applicationName"

    # The OAuth client ID assigned by the identity provider for
    # authentication requests.
    member client_id : ::String, "clientId"

    # The OAuth client secret used to authenticate the application with the
    # identity provider.
    member client_secret : ::String, "clientSecret"

    # An additional secret credential used by the identity provider for
    # authentication.
    member secret : ::String, "secret"

    # The callback URL where the identity provider redirects users after
    # successful authentication. This URL must be registered with the
    # identity provider.
    member redirect_url : ::String, "redirectUrl"

    # The claim field from the OIDC token to use as the unique user
    # identifier (e.g., 'email', 'sub', or a custom claim).
    member user_id : ::String, "userId"

    # A custom field mapping to extract the username from the OIDC token
    # when the standard username claim is insufficient.
    member custom_username : ::String, "customUsername"

    # The X.509 CA certificate for validating SSL/TLS connections to the
    # identity provider when using self-signed or enterprise certificates.
    member ca_certificate : ::String, "caCertificate"

    # The unique identifier for the registered OIDC application. Valid range
    # is 1-10.
    member application_id : ::Int32, "applicationId"

    # The grace period in minutes before the SSO token expires when the
    # system should proactively refresh the token to maintain seamless user
    # access.
    member sso_token_buffer_minutes : ::Int32, "ssoTokenBufferMinutes"

    # Additional authentication parameters to include in the OIDC
    # authorization request as a query string. Useful for provider-specific
    # extensions.
    member extra_auth_params : ::String, "extraAuthParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_id="
      @company_id.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", issuer="
      @issuer.inspect(io)
      io << ", application_name="
      @application_name.inspect(io)
      io << ", client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", secret="
      io << "[REDACTED]"
      io << ", redirect_url="
      @redirect_url.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", custom_username="
      @custom_username.inspect(io)
      io << ", ca_certificate="
      @ca_certificate.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", sso_token_buffer_minutes="
      @sso_token_buffer_minutes.inspect(io)
      io << ", extra_auth_params="
      @extra_auth_params.inspect(io)
      io << ">"
    end
  end

  # **Deprecated since 2026-10-05.** Do not use GetOidcInfo for OIDC token
  # exchange. This shape is retained only for backward compatibility.
  #
  # Deprecated. This shape is retained only for backward compatibility. Do
  # not use `GetOidcInfo` for OIDC token exchange. Contains OAuth token
  # information returned from the identity provider, including access
  # tokens, ID tokens, and PKCE parameters used for secure authentication.
  class OidcTokenInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Deprecated as part of `OidcTokenInfo`, which is retained only for
    # backward compatibility. Do not use `GetOidcInfo` for OIDC token
    # exchange. The PKCE (Proof Key for Code Exchange) code verifier, a
    # cryptographically random string used to enhance security in the OAuth
    # flow.
    member code_verifier : ::String, "codeVerifier"

    # Deprecated as part of `OidcTokenInfo`, which is retained only for
    # backward compatibility. Do not use `GetOidcInfo` for OIDC token
    # exchange. The PKCE code challenge, a transformed version of the code
    # verifier sent during the authorization request for verification.
    member code_challenge : ::String, "codeChallenge"

    # Deprecated as part of `OidcTokenInfo`, which is retained only for
    # backward compatibility. Do not use `GetOidcInfo` for OIDC token
    # exchange. The OAuth access token that can be used to access protected
    # resources on behalf of the authenticated user.
    member access_token : ::String, "accessToken"

    # Deprecated as part of `OidcTokenInfo`, which is retained only for
    # backward compatibility. Do not use `GetOidcInfo` for OIDC token
    # exchange. The OpenID Connect ID token containing user identity
    # information and authentication context as a signed JWT.
    member id_token : ::String, "idToken"

    # Deprecated as part of `OidcTokenInfo`, which is retained only for
    # backward compatibility. Do not use `GetOidcInfo` for OIDC token
    # exchange. The OAuth refresh token that can be used to obtain new
    # access tokens without requiring the user to re-authenticate.
    member refresh_token : ::String, "refreshToken"

    # Deprecated as part of `OidcTokenInfo`, which is retained only for
    # backward compatibility. Do not use `GetOidcInfo` for OIDC token
    # exchange. The type of access token issued, typically 'Bearer', which
    # indicates how the token should be used in API requests.
    member token_type : ::String, "tokenType"

    # Deprecated as part of `OidcTokenInfo`, which is retained only for
    # backward compatibility. Do not use `GetOidcInfo` for OIDC token
    # exchange. The lifetime of the access token in seconds, indicating when
    # the token will expire and need to be refreshed.
    member expires_in : ::Int64, "expiresIn"

    define_shape_methods
  end

  # Defines password complexity requirements for users in a security group,
  # including minimum length and character type requirements.
  class PasswordRequirements
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The minimum number of lowercase letters required in passwords.
    member lowercase : ::Int32, "lowercase"

    # The minimum password length in characters.
    member min_length : ::Int32, "minLength"

    # The minimum number of numeric characters required in passwords.
    member numbers : ::Int32, "numbers"

    # The minimum number of special symbol characters required in passwords.
    member symbols : ::Int32, "symbols"

    # The minimum number of uppercase letters required in passwords.
    member uppercase : ::Int32, "uppercase"

    define_shape_methods
  end

  # Identifies a Wickr enterprise network that is permitted for global
  # federation, allowing users to communicate with members of the specified
  # network.
  class PermittedWickrEnterpriseNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain identifier for the permitted Wickr enterprise network.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The network ID of the permitted Wickr enterprise network.
    member network_id : ::String, "networkId", required: true

    define_shape_methods
  end

  class PutServerlessDataRetentionResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which to configure serverless data
    # retention resources.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The name of the Amazon S3 bucket where retained data is stored.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # **Required.**
    # The ARN of the Amazon Web Services KMS key used to encrypt retained
    # data.
    member kms_key_arn : ::String, "kmsKeyArn", required: true

    # The optional ARN of the Amazon Web Services KMS key used for password
    # recovery of serverless data retention resources.
    member password_recovery_kms_key_arn : ::String, "passwordRecoveryKmsKeyArn"

    define_shape_methods
  end

  class PutServerlessDataRetentionResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the result of the operation.
    member message : ::String, "message"

    define_shape_methods
  end

  struct RateLimitErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating that the rate limit was exceeded and suggesting
    # when to retry.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled because too many requests were sent in a short
  # period of time. Wait a moment and retry the request. Consider
  # implementing exponential backoff in your application.
  class RateLimitError < ServiceError
    json_error RateLimitErrorPayload, message: message, message_key: "message"
  end

  # Configuration for read receipts at the network level, controlling
  # whether senders can see when their messages have been read.
  class ReadReceiptConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The read receipt status mode for the network.
    member status : (AWS::Wickr::Status | ::String), "status", converter: AWS::Wickr::Converters::Status

    define_shape_methods
  end

  class RegisterOidcConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which OIDC will be configured.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # Custom identifier your end users will use to sign in with SSO.
    member company_id : ::String, "companyId", required: true

    # A custom field mapping to extract the username from the OIDC token
    # (optional).
    #
    # **Note:**
    #
    # The customUsername is only required if you use something other than
    # email as the username field.
    member custom_username : ::String, "customUsername"

    # Additional authentication parameters to include in the OIDC flow
    # (optional).
    member extra_auth_params : ::String, "extraAuthParams"

    # **Required.**
    # The issuer URL of the OIDC provider (e.g.,
    # 'https://login.example.com').
    member issuer : ::String, "issuer", required: true

    # **Required.**
    # The OAuth scopes to request from the OIDC provider (e.g., 'openid
    # profile email').
    member scopes : ::String, "scopes", required: true

    # The client secret for authenticating with the OIDC provider
    # (optional).
    member secret : ::String, "secret"

    # The buffer time in minutes before the SSO token expires to refresh it
    # (optional).
    member sso_token_buffer_minutes : ::Int32, "ssoTokenBufferMinutes"

    # Unique identifier provided by your identity provider to authenticate
    # the access request. Also referred to as clientID.
    member user_id : ::String, "userId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", company_id="
      @company_id.inspect(io)
      io << ", custom_username="
      @custom_username.inspect(io)
      io << ", extra_auth_params="
      @extra_auth_params.inspect(io)
      io << ", issuer="
      @issuer.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", secret="
      io << "[REDACTED]"
      io << ", sso_token_buffer_minutes="
      @sso_token_buffer_minutes.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ">"
    end
  end

  class RegisterOidcConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Custom identifier your end users will use to sign in with SSO.
    member company_id : ::String, "companyId", required: true

    # **Required.**
    # The OAuth scopes configured for the application.
    member scopes : ::String, "scopes", required: true

    # **Required.**
    # The issuer URL of the OIDC provider.
    member issuer : ::String, "issuer", required: true

    # The name of the registered OIDC application.
    member application_name : ::String, "applicationName"

    # The OAuth client ID assigned to the application.
    member client_id : ::String, "clientId"

    # The OAuth client secret for the application.
    member client_secret : ::String, "clientSecret"

    # The client secret for authenticating with the OIDC provider.
    member secret : ::String, "secret"

    # The redirect URL configured for the OAuth flow.
    member redirect_url : ::String, "redirectUrl"

    # The claim field being used as the user identifier.
    member user_id : ::String, "userId"

    # The custom field mapping used for extracting the username.
    member custom_username : ::String, "customUsername"

    # The CA certificate used for secure communication with the OIDC
    # provider.
    member ca_certificate : ::String, "caCertificate"

    # The unique identifier for the registered OIDC application.
    member application_id : ::Int32, "applicationId"

    # The buffer time in minutes before the SSO token expires.
    member sso_token_buffer_minutes : ::Int32, "ssoTokenBufferMinutes"

    # The additional authentication parameters configured for the OIDC flow.
    member extra_auth_params : ::String, "extraAuthParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_id="
      @company_id.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", issuer="
      @issuer.inspect(io)
      io << ", application_name="
      @application_name.inspect(io)
      io << ", client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", secret="
      io << "[REDACTED]"
      io << ", redirect_url="
      @redirect_url.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", custom_username="
      @custom_username.inspect(io)
      io << ", ca_certificate="
      @ca_certificate.inspect(io)
      io << ", application_id="
      @application_id.inspect(io)
      io << ", sso_token_buffer_minutes="
      @sso_token_buffer_minutes.inspect(io)
      io << ", extra_auth_params="
      @extra_auth_params.inspect(io)
      io << ">"
    end
  end

  class RegisterOidcConfigTestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which the OIDC configuration will be
    # tested.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # Additional authentication parameters to include in the test
    # (optional).
    member extra_auth_params : ::String, "extraAuthParams"

    # **Required.**
    # The issuer URL of the OIDC provider to test.
    member issuer : ::String, "issuer", required: true

    # **Required.**
    # The OAuth scopes to test with the OIDC provider.
    member scopes : ::String, "scopes", required: true

    # The CA certificate for secure communication with the OIDC provider
    # (optional).
    member certificate : ::String, "certificate"

    define_shape_methods
  end

  class RegisterOidcConfigTestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token endpoint URL discovered from the OIDC provider.
    member token_endpoint : ::String, "tokenEndpoint"

    # The user info endpoint URL discovered from the OIDC provider.
    member userinfo_endpoint : ::String, "userinfoEndpoint"

    # The OAuth response types supported by the OIDC provider.
    member response_types_supported : ::Array(::String), "responseTypesSupported"

    # The OAuth scopes supported by the OIDC provider.
    member scopes_supported : ::Array(::String), "scopesSupported"

    # The issuer URL confirmed by the OIDC provider.
    member issuer : ::String, "issuer"

    # The authorization endpoint URL discovered from the OIDC provider.
    member authorization_endpoint : ::String, "authorizationEndpoint"

    # The end session endpoint URL for logging out users from the OIDC
    # provider.
    member end_session_endpoint : ::String, "endSessionEndpoint"

    # The logout endpoint URL for terminating user sessions.
    member logout_endpoint : ::String, "logoutEndpoint"

    # The OAuth grant types supported by the OIDC provider.
    member grant_types_supported : ::Array(::String), "grantTypesSupported"

    # The token revocation endpoint URL for invalidating tokens.
    member revocation_endpoint : ::String, "revocationEndpoint"

    # The authentication methods supported by the token endpoint.
    member token_endpoint_auth_methods_supported : ::Array(::String), "tokenEndpointAuthMethodsSupported"

    # Indicates whether the provider supports Microsoft multi-refresh
    # tokens.
    member microsoft_multi_refresh_token : ::Bool, "microsoftMultiRefreshToken"

    define_shape_methods
  end

  class RegisterOpentdfConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which OpenTDF integration will be
    # configured.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The OIDC client ID used for authenticating with the OpenTDF provider.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The OIDC client secret used for authenticating with the OpenTDF
    # provider
    member client_secret : ::String, "clientSecret", required: true

    # **Required.**
    # The domain of the OpenTDF server.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The provider of the OpenTDF platform.
    #
    # **Note:**
    #
    # Currently only Virtru is supported as the OpenTDF provider.
    member provider : ::String, "provider", required: true

    # Perform dry-run test connection of OpenTDF configuration (optional).
    member dry_run : ::Bool, "dryRun", ignore_serialize: true, http: {location: :query, wire: "dryRun"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", domain="
      @domain.inspect(io)
      io << ", provider="
      @provider.inspect(io)
      io << ", dry_run="
      @dry_run.inspect(io)
      io << ">"
    end
  end

  class RegisterOpentdfConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The OIDC client ID used for authenticating with the OpenTDF provider.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The domain of the OpenTDF server.
    member domain : ::String, "domain", required: true

    # **Required.**
    # The OIDC client secret used for authenticating with the OpenTDF
    # provider.
    member client_secret : ::String, "clientSecret", required: true

    # **Required.**
    # The provider of the OpenTDF platform.
    member provider : ::String, "provider", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", domain="
      @domain.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", provider="
      @provider.inspect(io)
      io << ">"
    end
  end

  class RegisterServerlessDataRetentionPortfolioRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network to register for serverless data retention.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class RegisterServerlessDataRetentionPortfolioResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Service Catalog portfolio associated with the network.
    member portfolio_id : ::String, "portfolioId", required: true

    define_shape_methods
  end

  struct ResourceNotFoundErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message identifying which resource was not found.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource could not be found. This error occurs when you
  # try to access or modify a network, user, bot, security group, or other
  # resource that doesn't exist or has been deleted.
  class ResourceNotFoundError < ServiceError
    json_error ResourceNotFoundErrorPayload, message: message, message_key: "message"
  end

  # Represents a security group in a Wickr network, containing membership
  # statistics, configuration, and all permission settings that apply to its
  # members.
  class SecurityGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of active user members currently in the security group.
    member active_members : ::Int32, "activeMembers", required: true

    # **Required.**
    # The number of bot members currently in the security group.
    member bot_members : ::Int32, "botMembers", required: true

    # **Required.**
    # The unique identifier of the security group.
    member id : ::String, "id", required: true

    # **Required.**
    # Indicates whether this is the default security group for the network.
    # Each network has only one default group.
    member is_default : ::Bool, "isDefault", required: true

    # **Required.**
    # The human-readable name of the security group.
    member name : ::String, "name", required: true

    # **Required.**
    # The timestamp when the security group was last modified, specified in
    # epoch seconds.
    member modified : ::Int32, "modified", required: true

    # **Required.**
    # The comprehensive configuration settings that define capabilities and
    # restrictions for members of this security group.
    member security_group_settings : AWS::Wickr::SecurityGroupSettings, "securityGroupSettings", required: true

    # The GUID of the Active Directory group associated with this security
    # group, if synchronized with LDAP.
    member active_directory_guid : ::String, "activeDirectoryGuid"

    define_shape_methods
  end

  # Comprehensive configuration settings that define all user capabilities,
  # restrictions, and features for members of a security group. These
  # settings control everything from calling permissions to federation
  # settings to security policies.
  class SecurityGroupSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Requires users to reauthenticate every time they return to the
    # application, providing an additional layer of security.
    member always_reauthenticate : ::Bool, "alwaysReauthenticate"

    # Configuration values for ATAK (Android Team Awareness Kit) package
    # integration, when ATAK is enabled.
    member atak_package_values : ::Array(::String), "atakPackageValues"

    # The calling feature permissions and settings that control what types
    # of calls users can initiate and participate in.
    member calling : AWS::Wickr::CallingSettings, "calling"

    # Enables automatic checking for Wickr client updates to ensure users
    # stay current with the latest version.
    member check_for_updates : ::Bool, "checkForUpdates"

    # Enables ATAK (Android Team Awareness Kit) integration for tactical
    # communication and situational awareness.
    member enable_atak : ::Bool, "enableAtak"

    # Allow users to report crashes.
    member enable_crash_reports : ::Bool, "enableCrashReports"

    # Specifies whether users can download files from messages to their
    # devices.
    member enable_file_download : ::Bool, "enableFileDownload"

    # Allows users to communicate with guest users from other Wickr networks
    # and federated external networks.
    member enable_guest_federation : ::Bool, "enableGuestFederation"

    # Enables message preview text in push notifications, allowing users to
    # see message content before opening the app.
    member enable_notification_preview : ::Bool, "enableNotificationPreview"

    # Allow users to avoid censorship when they are geo-blocked or have
    # network limitations.
    member enable_open_access_option : ::Bool, "enableOpenAccessOption"

    # Enables restricted global federation, limiting external communication
    # to only specified permitted networks.
    member enable_restricted_global_federation : ::Bool, "enableRestrictedGlobalFederation"

    # Enables file sharing capabilities, allowing users to send and receive
    # files in conversations.
    member files_enabled : ::Bool, "filesEnabled"

    # Defines the number of failed login attempts before data stored on the
    # device is reset. Should be less than lockoutThreshold.
    member force_device_lockout : ::Int32, "forceDeviceLockout"

    # Automatically enable and enforce Wickr open access on all devices.
    # Valid only if enableOpenAccessOption settings is enabled.
    member force_open_access : ::Bool, "forceOpenAccess"

    # Allow user approved bots to read messages in rooms without using a
    # slash command.
    member force_read_receipts : ::Bool, "forceReadReceipts"

    # Allows users to communicate with users on other Wickr instances (Wickr
    # Enterprise) outside the current network.
    member global_federation : ::Bool, "globalFederation"

    # Enforces a two-factor authentication when a user adds a new device to
    # their account.
    member is_ato_enabled : ::Bool, "isAtoEnabled"

    # Enables automatic preview of links shared in messages, showing webpage
    # thumbnails and descriptions.
    member is_link_preview_enabled : ::Bool, "isLinkPreviewEnabled"

    # Allows map integration in location sharing, enabling users to view
    # shared locations on interactive maps. Only allowed when location
    # setting is enabled.
    member location_allow_maps : ::Bool, "locationAllowMaps"

    # Enables location sharing features, allowing users to share their
    # current location with others.
    member location_enabled : ::Bool, "locationEnabled"

    # The maximum file size in bytes that will be automatically downloaded
    # without user confirmation. Only allowed if fileDownload is enabled.
    # Valid Values [512000 (low_quality), 7340032 (high_quality) ]
    member max_auto_download_size : ::Int64, "maxAutoDownloadSize"

    # The maximum burn-on-read (BOR) time in seconds, which determines how
    # long messages remain visible before auto-deletion after being read.
    member max_bor : ::Int32, "maxBor"

    # The maximum time-to-live (TTL) in seconds for messages, after which
    # they will be automatically deleted from all devices.
    member max_ttl : ::Int64, "maxTtl"

    # Enables message forwarding, allowing users to forward messages from
    # one conversation to another.
    member message_forwarding_enabled : ::Bool, "messageForwardingEnabled"

    # The password complexity requirements that users must follow when
    # creating or changing passwords.
    member password_requirements : AWS::Wickr::PasswordRequirements, "passwordRequirements"

    # Enables presence indicators that show whether users are online, away,
    # or offline.
    member presence_enabled : ::Bool, "presenceEnabled"

    # A list of pre-defined quick response message templates that users can
    # send with a single tap.
    member quick_responses : ::Array(::String), "quickResponses"

    # Users will get a master recovery key that can be used to securely sign
    # in to their Wickr account without having access to their primary
    # device for authentication. Available in SSO enabled network.
    member show_master_recovery_key : ::Bool, "showMasterRecoveryKey"

    # The message shredder configuration that controls secure deletion of
    # messages and files from devices.
    member shredder : AWS::Wickr::ShredderSettings, "shredder"

    # The duration for which users SSO session remains inactive before
    # automatically logging them out for security. Available in SSO enabled
    # network.
    member sso_max_idle_minutes : ::Int32, "ssoMaxIdleMinutes"

    # Maximum session duration in minutes for non-SSO users. Set to 0 to
    # disable. Valid range is 60 to 525600 (1 hour to 365 days).
    member max_non_sso_session_minutes : ::Int32, "maxNonSsoSessionMinutes"

    # The local federation mode controlling how users can communicate with
    # other networks. Values: 0 (none), 1 (federated), 2 (restricted).
    member federation_mode : ::Int32, "federationMode"

    # The number of failed password attempts before a user account is locked
    # out.
    member lockout_threshold : ::Int32, "lockoutThreshold"

    # A list of network IDs that are permitted for local federation when
    # federation mode is set to restricted.
    member permitted_networks : ::Array(::String), "permittedNetworks"

    # A list of permitted Wickr networks for global federation, restricting
    # communication to specific approved networks.
    member permitted_wickr_aws_networks : ::Array(AWS::Wickr::WickrAwsNetworks), "permittedWickrAwsNetworks"

    # A list of permitted Wickr Enterprise networks for global federation,
    # restricting communication to specific approved networks.
    member permitted_wickr_enterprise_networks : ::Array(AWS::Wickr::PermittedWickrEnterpriseNetwork), "permittedWickrEnterpriseNetworks"

    define_shape_methods
  end

  # Contains the security group configuration settings that can be specified
  # when creating or updating a security group. This is a subset of
  # SecurityGroupSettings containing only the modifiable federation and
  # security settings.
  class SecurityGroupSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of failed password attempts before a user account is locked
    # out.
    member lockout_threshold : ::Int32, "lockoutThreshold"

    # A list of network IDs that are permitted for local federation when
    # federation mode is set to restricted.
    member permitted_networks : ::Array(::String), "permittedNetworks"

    # Guest users let you work with people outside your organization that
    # only have limited access to Wickr. Only valid when federationMode is
    # set to Global.
    member enable_guest_federation : ::Bool, "enableGuestFederation"

    # Allow users to securely federate with all Amazon Web Services Wickr
    # networks and Amazon Web Services Enterprise networks.
    member global_federation : ::Bool, "globalFederation"

    # The local federation mode. Values: 0 (none), 1 (federated - all
    # networks), 2 (restricted - only permitted networks).
    member federation_mode : ::Int32, "federationMode"

    # Enables restricted global federation to limit communication to
    # specific permitted networks only. Requires globalFederation to be
    # enabled.
    member enable_restricted_global_federation : ::Bool, "enableRestrictedGlobalFederation"

    # A list of permitted Amazon Web Services Wickr networks for restricted
    # global federation.
    member permitted_wickr_aws_networks : ::Array(AWS::Wickr::WickrAwsNetworks), "permittedWickrAwsNetworks"

    # A list of permitted Wickr Enterprise networks for restricted global
    # federation.
    member permitted_wickr_enterprise_networks : ::Array(AWS::Wickr::PermittedWickrEnterpriseNetwork), "permittedWickrEnterpriseNetworks"

    define_shape_methods
  end

  # Represents a single network-level configuration setting with its name,
  # value, and data type. Settings control network-wide behaviors and
  # features.
  class Setting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the network setting (e.g., 'enableClientMetrics',
    # 'dataRetention').
    member option_name : ::String, "optionName", required: true

    # **Required.**
    # The current value of the setting as a string. Boolean values are
    # represented as 'true' or 'false'.
    member value : ::String, "value", required: true

    # **Required.**
    # The data type of the setting value (e.g., 'boolean', 'string',
    # 'number').
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  # Configuration for the Wickr shredder feature, which writes random data
  # over free memory and disk space on client devices. You can configure
  # your Wickr shredder intensity using the parameters below.
  #
  # **Note:**
  #
  # Secure Shredder will not write over files that are permanently stored on
  # the device or saved outside of the Wickr client. Wickr Network
  # Administrators are able to disable file downloads within Security Group
  # Settings.
  class ShredderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether users can manually trigger the shredder to delete
    # content.
    member can_process_manually : ::Bool, "canProcessManually"

    # Controls the rate (MB/minute) at which the shredder function runs on
    # clients. Valid Values: Must be one of [0, 20, 60, 100].
    #
    # **Note:**
    #
    # A higher intensity setting could lead to higher battery usage on
    # mobile devices.
    member intensity : ::Int32, "intensity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wickr::SortDirection, SortDirection,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  class StartServerlessDataRetentionBotDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which to start the serverless data
    # retention bot device.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    define_shape_methods
  end

  class StartServerlessDataRetentionBotDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the result of the start operation.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Wickr::Status, Status,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {ForceEnabled, "FORCE_ENABLED", ""},
  )

  class StopDataRetentionBotDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network for which to stop the data retention bot
    # device.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The type of data retention bot device to stop. Valid values are
    # serverless or dockerimage.
    member data_retention_type : ::String, "dataRetentionType", required: true

    define_shape_methods
  end

  class StopDataRetentionBotDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the result of the stop operation.
    member message : ::String, "message"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the network to tag. For example,
    # `arn:aws:wickr:us-east-1:123456789012:network/12345678`.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # The tag key-value pairs to add or update.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct UnauthorizedErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message explaining why the authentication failed.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was not authenticated or the authentication credentials were
  # invalid. This error occurs when the request lacks valid authentication
  # credentials or the credentials have expired.
  class UnauthorizedError < ServiceError
    json_error UnauthorizedErrorPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the network from which to remove
    # tags. For example,
    # `arn:aws:wickr:us-east-1:123456789012:network/12345678`.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # The tag keys to remove from the network.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the bot to update.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the bot to update.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # The new display name for the bot.
    member display_name : ::String, "displayName"

    # The ID of the new security group to assign the bot to.
    member group_id : ::String, "groupId"

    # The new password for the bot account.
    member challenge : ::String, "challenge"

    # Set to true to suspend the bot or false to unsuspend it. Omit this
    # field for standard updates that don't affect suspension status.
    member suspend : ::Bool, "suspend"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", bot_id="
      @bot_id.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", group_id="
      @group_id.inspect(io)
      io << ", challenge="
      io << "[REDACTED]"
      io << ", suspend="
      @suspend.inspect(io)
      io << ">"
    end
  end

  class UpdateBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the result of the bot update operation.
    member message : ::String, "message"

    define_shape_methods
  end

  class UpdateDataRetentionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the data retention bot.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The action to perform. Valid values are 'ENABLE' (to enable the data
    # retention service), 'DISABLE' (to disable the service), or
    # 'PUBKEY_MSG_ACK' (to acknowledge the public key message).
    member action_type : (AWS::Wickr::DataRetentionActionType | ::String), "actionType", converter: AWS::Wickr::Converters::DataRetentionActionType, required: true

    define_shape_methods
  end

  class UpdateDataRetentionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the result of the update operation.
    member message : ::String, "message"

    define_shape_methods
  end

  class UpdateGuestUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network where the guest user's status will be
    # updated.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The username hash (unique identifier) of the guest user to update.
    member username_hash : ::String, "usernameHash", ignore_serialize: true, required: true, http: {location: :label, wire: "usernameHash"}

    # **Required.**
    # Set to true to block the guest user or false to unblock them.
    member block : ::Bool, "block", required: true

    define_shape_methods
  end

  class UpdateGuestUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating the result of the update operation.
    member message : ::String, "message"

    define_shape_methods
  end

  class UpdateNetworkRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network to update.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The new name for the network. Must be between 1 and 20 characters.
    member network_name : ::String, "networkName", required: true

    # A unique identifier for this request to ensure idempotency.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :header, wire: "X-Client-Token"}

    # The ARN of the Amazon Web Services KMS customer managed key to use for
    # encrypting sensitive data in the network.
    member encryption_key_arn : ::String, "encryptionKeyArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", network_name="
      @network_name.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ", encryption_key_arn="
      @encryption_key_arn.inspect(io)
      io << ">"
    end
  end

  class UpdateNetworkResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message indicating that the network was updated successfully.
    member message : ::String, "message"

    define_shape_methods
  end

  class UpdateNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network whose settings will be updated.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # A map of setting names to their new values. Each setting should be
    # provided with its appropriate type (boolean, string, number, etc.).
    member settings : AWS::Wickr::NetworkSettings, "settings", required: true

    define_shape_methods
  end

  class UpdateNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the updated network settings, showing the new values for
    # each modified setting.
    member settings : ::Array(AWS::Wickr::Setting), "settings", required: true

    define_shape_methods
  end

  class UpdateSecurityGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the security group to update.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the security group to update.
    member group_id : ::String, "groupId", ignore_serialize: true, required: true, http: {location: :label, wire: "groupId"}

    # The new name for the security group.
    member name : ::String, "name"

    # The updated configuration settings for the security group.
    #
    # Federation mode - 0 (Local federation), 1 (Restricted federation), 2
    # (Global federation)
    member security_group_settings : AWS::Wickr::SecurityGroupSettings, "securityGroupSettings"

    define_shape_methods
  end

  class UpdateSecurityGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated security group details, including the new settings.
    member security_group : AWS::Wickr::SecurityGroup, "securityGroup", required: true

    define_shape_methods
  end

  # Contains the modifiable details for updating an existing user, including
  # name, password, security group membership, and invitation settings.
  #
  # **Note:**
  #
  # A user can only be assigned to a single security group. Attempting to
  # add a user to multiple security groups is not supported and will result
  # in an error.
  class UpdateUserDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The new first name for the user.
    member first_name : ::String, "firstName"

    # The new last name for the user.
    member last_name : ::String, "lastName"

    # The new username or email address for the user.
    member username : ::String, "username"

    # The updated list of security group IDs to which the user should
    # belong.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # A new custom invite code for the user.
    member invite_code : ::String, "inviteCode"

    # The new time-to-live for the invite code in days.
    member invite_code_ttl : ::Int32, "inviteCodeTtl"

    # Indicates whether the user can be verified through a custom invite
    # code.
    member code_validation : ::Bool, "codeValidation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", username="
      @username.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", invite_code="
      @invite_code.inspect(io)
      io << ", invite_code_ttl="
      @invite_code_ttl.inspect(io)
      io << ", code_validation="
      @code_validation.inspect(io)
      io << ">"
    end
  end

  class UpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Wickr network containing the user to update.
    member network_id : ::String, "networkId", ignore_serialize: true, required: true, http: {location: :label, wire: "networkId"}

    # **Required.**
    # The unique identifier of the user to update.
    member user_id : ::String, "userId", required: true

    # An object containing the user details to be updated, such as name,
    # password, security groups, and invite code settings.
    member user_details : AWS::Wickr::UpdateUserDetails, "userDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " network_id="
      @network_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", user_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated user.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The ID of the network where the user was updated.
    member network_id : ::String, "networkId", required: true

    # **Required.**
    # Indicates whether the user is suspended after the update.
    member suspended : ::Bool, "suspended", required: true

    # The list of security group IDs to which the user now belongs after the
    # update.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The updated first name of the user.
    member first_name : ::String, "firstName"

    # The updated last name of the user.
    member last_name : ::String, "lastName"

    # The middle name of the user (currently not used).
    member middle_name : ::String, "middleName"

    # The timestamp when the user was last modified, specified in epoch
    # seconds.
    member modified : ::Int32, "modified"

    # The user's status after the update.
    member status : ::Int32, "status"

    # **Deprecated since 2026-07-30.** Invite code fields are no longer
    # returned in UpdateUser responses. Use BatchCreateUser for invite code
    # functionality.
    #
    # The updated invite code for the user, if applicable.
    member invite_code : ::String, "inviteCode"

    # **Deprecated since 2026-07-30.** Invite code fields are no longer
    # returned in UpdateUser responses.
    #
    # The expiration time of the user's invite code, specified in epoch
    # seconds.
    member invite_expiration : ::Int32, "inviteExpiration"

    # **Deprecated since 2026-07-30.** Invite code fields are no longer
    # returned in UpdateUser responses.
    #
    # Indicates whether the user can be verified through a custom invite
    # code.
    member code_validation : ::Bool, "codeValidation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", network_id="
      @network_id.inspect(io)
      io << ", suspended="
      @suspended.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", middle_name="
      @middle_name.inspect(io)
      io << ", modified="
      @modified.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", invite_code="
      @invite_code.inspect(io)
      io << ", invite_expiration="
      @invite_expiration.inspect(io)
      io << ", code_validation="
      @code_validation.inspect(io)
      io << ">"
    end
  end

  # Represents a user account in a Wickr network with detailed profile
  # information, status, security settings, and authentication details.
  #
  # **Note:**
  #
  # codeValidation, inviteCode and inviteCodeTtl are restricted to networks
  # under preview only.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the user within the network.
    member user_id : ::String, "userId"

    # The first name of the user.
    member first_name : ::String, "firstName"

    # The last name of the user.
    member last_name : ::String, "lastName"

    # The email address or username of the user. For bots, this must end in
    # 'bot'.
    member username : ::String, "username"

    # A list of security group IDs to which the user is assigned,
    # determining their permissions and feature access.
    member security_groups : ::Array(::String), "securityGroups"

    # Indicates whether the user has administrator privileges in the
    # network.
    member is_admin : ::Bool, "isAdmin"

    # Indicates whether the user is currently suspended and unable to access
    # the network.
    member suspended : ::Bool, "suspended"

    # The current status of the user (1 for pending invitation, 2 for
    # active).
    member status : ::Int32, "status"

    # Indicates whether one-time password (OTP) authentication is enabled
    # for the user.
    member otp_enabled : ::Bool, "otpEnabled"

    # The SCIM (System for Cross-domain Identity Management) identifier for
    # the user, used for identity synchronization. Currently not used.
    member scim_id : ::String, "scimId"

    # The descriptive type of the user account (e.g., 'user').
    member type_ : ::String, "type"

    # The phone number minus country code, used for cloud deployments.
    member cell : ::String, "cell"

    # The country code for the user's phone number, used for cloud
    # deployments.
    member country_code : ::String, "countryCode"

    # The number of failed password attempts for enterprise deployments,
    # used for account lockout policies.
    member challenge_failures : ::Int32, "challengeFailures"

    # Indicates whether the user's email invitation code has expired,
    # applicable to cloud deployments.
    member is_invite_expired : ::Bool, "isInviteExpired"

    # Indicates whether this account is a user (as opposed to a bot or other
    # account type).
    member is_user : ::Bool, "isUser"

    # The invitation code for this user, used during registration to join
    # the network.
    member invite_code : ::String, "inviteCode"

    # Indicates whether the user can be verified through a custom invite
    # code.
    member code_validation : ::Bool, "codeValidation"

    # The unique identifier for the user.
    member uname : ::String, "uname"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", username="
      @username.inspect(io)
      io << ", security_groups="
      @security_groups.inspect(io)
      io << ", is_admin="
      @is_admin.inspect(io)
      io << ", suspended="
      @suspended.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", otp_enabled="
      @otp_enabled.inspect(io)
      io << ", scim_id="
      @scim_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", cell="
      @cell.inspect(io)
      io << ", country_code="
      @country_code.inspect(io)
      io << ", challenge_failures="
      @challenge_failures.inspect(io)
      io << ", is_invite_expired="
      @is_invite_expired.inspect(io)
      io << ", is_user="
      @is_user.inspect(io)
      io << ", invite_code="
      @invite_code.inspect(io)
      io << ", code_validation="
      @code_validation.inspect(io)
      io << ", uname="
      @uname.inspect(io)
      io << ">"
    end
  end

  struct ValidationErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of validation error details, where each item identifies a
    # specific field that failed validation and explains the reason for the
    # failure.
    member reasons : ::Array(AWS::Wickr::ErrorDetail), "reasons"

    # A message describing the validation error error that occurred.
    member message : ::String, "message"

    define_shape_methods
  end

  # One or more fields in the request failed validation. This error provides
  # detailed information about which fields were invalid and why, allowing
  # you to correct the request and retry.
  class ValidationError < ServiceError
    json_error ValidationErrorPayload, message: message, message_key: "message"
  end

  # Identifies a Amazon Web Services Wickr network by region and network ID,
  # used for configuring permitted networks for global federation.
  class WickrAwsNetworks
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Web Services region identifier where the network is hosted
    # (e.g., 'us-east-1').
    member region : ::String, "region", required: true

    # **Required.**
    # The network ID of the Wickr Amazon Web Services network.
    member network_id : ::String, "networkId", required: true

    define_shape_methods
  end
end
