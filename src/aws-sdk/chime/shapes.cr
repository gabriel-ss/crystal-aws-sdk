require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Chime
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have permissions to perform the requested operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The Amazon Chime account details. An AWS account can have multiple
  # Amazon Chime accounts.
  class Account
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS account ID.
    member aws_account_id : ::String, "AwsAccountId", required: true

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The Amazon Chime account name.
    member name : ::String, "Name", required: true

    # The Amazon Chime account type. For more information about different
    # account types, see [Managing Your Amazon Chime
    # Accounts](https://docs.aws.amazon.com/chime/latest/ag/manage-chime-account.html)
    # in the *Amazon Chime Administration Guide*.
    member account_type : (AWS::Chime::AccountType | ::String), "AccountType", converter: AWS::Chime::Converters::AccountType

    # The Amazon Chime account creation timestamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The default license for the Amazon Chime account.
    member default_license : (AWS::Chime::License | ::String), "DefaultLicense", converter: AWS::Chime::Converters::License

    # Supported licenses for the Amazon Chime account.
    member supported_licenses : ::Array((AWS::Chime::License | ::String)), "SupportedLicenses", converter: ::JSON::ArrayConverter(AWS::Chime::Converters::License)

    # The status of the account.
    member account_status : (AWS::Chime::AccountStatus | ::String), "AccountStatus", converter: AWS::Chime::Converters::AccountStatus

    # The sign-in delegate groups associated with the account.
    member signin_delegate_groups : ::Array(AWS::Chime::SigninDelegateGroup), "SigninDelegateGroups"

    define_shape_methods
  end

  # Settings related to the Amazon Chime account. This includes settings
  # that start or stop remote control of shared screens, or start or stop
  # the dial-out option in the Amazon Chime web application. For more
  # information about these settings, see [Use the Policies
  # Page](https://docs.aws.amazon.com/chime/latest/ag/policies.html) in the
  # *Amazon Chime Administration Guide*.
  class AccountSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Setting that stops or starts remote control of shared screens during
    # meetings.
    member disable_remote_control : ::Bool, "DisableRemoteControl"

    # Setting that allows meeting participants to choose the **Call me at a
    # phone number** option. For more information, see [Join a Meeting
    # without the Amazon Chime
    # App](https://docs.aws.amazon.com/chime/latest/ug/chime-join-meeting.html).
    member enable_dial_out : ::Bool, "EnableDialOut"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::AccountStatus, AccountStatus,
    {Suspended, "Suspended", ""},
    {Active, "Active", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Chime::AccountType, AccountType,
    {Team, "Team", ""},
    {EnterpriseDirectory, "EnterpriseDirectory", ""},
    {Enterpriselwa, "EnterpriseLWA", ""},
    {Enterpriseoidc, "EnterpriseOIDC", ""},
  )

  # The Alexa for Business metadata associated with an Amazon Chime user,
  # used to integrate Alexa for Business with a device.
  class AlexaForBusinessMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Starts or stops Alexa for Business.
    member is_alexa_for_business_enabled : ::Bool, "IsAlexaForBusinessEnabled"

    # The ARN of the room resource.
    member alexa_for_business_room_arn : ::String, "AlexaForBusinessRoomArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " is_alexa_for_business_enabled="
      @is_alexa_for_business_enabled.inspect(io)
      io << ", alexa_for_business_room_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociatePhoneNumberWithUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # **Required.**
    # The phone number, in E.164 format.
    member e164_phone_number : ::String, "E164PhoneNumber", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", e164_phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociatePhoneNumberWithUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateSigninDelegateGroupsWithAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The sign-in delegate groups.
    member signin_delegate_groups : ::Array(AWS::Chime::SigninDelegateGroup), "SigninDelegateGroups", required: true

    define_shape_methods
  end

  class AssociateSigninDelegateGroupsWithAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input parameters don't match the service's restrictions.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  class BatchCreateRoomMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    # **Required.**
    # The list of membership items.
    member membership_item_list : ::Array(AWS::Chime::MembershipItem), "MembershipItemList", required: true

    define_shape_methods
  end

  class BatchCreateRoomMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action fails for one or more of the member IDs in the request,
    # a list of the member IDs is returned, along with error codes and error
    # messages.
    member errors : ::Array(AWS::Chime::MemberError), "Errors"

    define_shape_methods
  end

  class BatchDeletePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of phone number IDs.
    member phone_number_ids : ::Array(::String), "PhoneNumberIds", required: true

    define_shape_methods
  end

  class BatchDeletePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action fails for one or more of the phone numbers in the
    # request, a list of the phone numbers is returned, along with error
    # codes and error messages.
    member phone_number_errors : ::Array(AWS::Chime::PhoneNumberError), "PhoneNumberErrors"

    define_shape_methods
  end

  class BatchSuspendUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The request containing the user IDs to suspend.
    member user_id_list : ::Array(::String), "UserIdList", required: true

    define_shape_methods
  end

  class BatchSuspendUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the BatchSuspendUser action fails for one or more of the user IDs
    # in the request, a list of the user IDs is returned, along with error
    # codes and error messages.
    member user_errors : ::Array(AWS::Chime::UserError), "UserErrors"

    define_shape_methods
  end

  class BatchUnsuspendUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The request containing the user IDs to unsuspend.
    member user_id_list : ::Array(::String), "UserIdList", required: true

    define_shape_methods
  end

  class BatchUnsuspendUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the BatchUnsuspendUser action fails for one or more of the user IDs
    # in the request, a list of the user IDs is returned, along with error
    # codes and error messages.
    member user_errors : ::Array(AWS::Chime::UserError), "UserErrors"

    define_shape_methods
  end

  class BatchUpdatePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request containing the phone number IDs and product types or
    # calling names to update.
    member update_phone_number_request_items : ::Array(AWS::Chime::UpdatePhoneNumberRequestItem), "UpdatePhoneNumberRequestItems", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " update_phone_number_request_items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchUpdatePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action fails for one or more of the phone numbers in the
    # request, a list of the phone numbers is returned, along with error
    # codes and error messages.
    member phone_number_errors : ::Array(AWS::Chime::PhoneNumberError), "PhoneNumberErrors"

    define_shape_methods
  end

  class BatchUpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The request containing the user IDs and details to update.
    member update_user_request_items : ::Array(AWS::Chime::UpdateUserRequestItem), "UpdateUserRequestItems", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", update_user_request_items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchUpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the BatchUpdateUser action fails for one or more of the user IDs in
    # the request, a list of the user IDs is returned, along with error
    # codes and error messages.
    member user_errors : ::Array(AWS::Chime::UserError), "UserErrors"

    define_shape_methods
  end

  # A resource that allows Enterprise account administrators to configure an
  # interface to receive events from Amazon Chime.
  class Bot
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bot ID.
    member bot_id : ::String, "BotId"

    # The unique ID for the bot user.
    member user_id : ::String, "UserId"

    # The bot display name.
    member display_name : ::String, "DisplayName"

    # The bot type.
    member bot_type : (AWS::Chime::BotType | ::String), "BotType", converter: AWS::Chime::Converters::BotType

    # When true, the bot is stopped from running in your account.
    member disabled : ::Bool, "Disabled"

    # The bot creation timestamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The updated bot timestamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The bot email address.
    member bot_email : ::String, "BotEmail"

    # The security token used to authenticate Amazon Chime with the outgoing
    # event endpoint.
    member security_token : ::String, "SecurityToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", bot_type="
      @bot_type.inspect(io)
      io << ", disabled="
      @disabled.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", bot_email="
      io << "[REDACTED]"
      io << ", security_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::BotType, BotType,
    {ChatBot, "ChatBot", ""},
  )

  # The Amazon Chime Business Calling settings for the administrator's AWS
  # account. Includes any Amazon S3 buckets designated for storing call
  # detail records.
  class BusinessCallingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 bucket designated for call detail record storage.
    member cdr_bucket : ::String, "CdrBucket"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::CallingNameStatus, CallingNameStatus,
    {Unassigned, "Unassigned", ""},
    {UpdateInProgress, "UpdateInProgress", ""},
    {UpdateSucceeded, "UpdateSucceeded", ""},
    {UpdateFailed, "UpdateFailed", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # The retention settings that determine how long to retain conversation
  # messages for an Amazon Chime Enterprise account.
  class ConversationRetentionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of days for which to retain conversation messages.
    member retention_days : ::Int32, "RetentionDays"

    define_shape_methods
  end

  class CreateAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Chime account.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime account details.
    member account : AWS::Chime::Account, "Account"

    define_shape_methods
  end

  class CreateBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The bot display name.
    member display_name : ::String, "DisplayName", required: true

    # The domain of the Amazon Chime Enterprise account.
    member domain : ::String, "Domain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", domain="
      @domain.inspect(io)
      io << ">"
    end
  end

  class CreateBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bot details.
    member bot : AWS::Chime::Bot, "Bot"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMeetingDialOutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK meeting ID.
    member meeting_id : ::String, "MeetingId", ignore_serialize: true, required: true, http: {location: :label, wire: "MeetingId"}

    # **Required.**
    # Phone number used as the caller ID when the remote party receives a
    # call.
    member from_phone_number : ::String, "FromPhoneNumber", required: true

    # **Required.**
    # Phone number called when inviting someone to a meeting.
    member to_phone_number : ::String, "ToPhoneNumber", required: true

    # **Required.**
    # Token used by the Amazon Chime SDK attendee. Call the
    # [CreateAttendee](https://docs.aws.amazon.com/chime/latest/APIReference/API_CreateAttendee.html)
    # action to get a join token.
    member join_token : ::String, "JoinToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " meeting_id="
      @meeting_id.inspect(io)
      io << ", from_phone_number="
      io << "[REDACTED]"
      io << ", to_phone_number="
      io << "[REDACTED]"
      io << ", join_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMeetingDialOutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique ID that tracks API calls.
    member transaction_id : ::String, "TransactionId"

    define_shape_methods
  end

  class CreatePhoneNumberOrderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number product type.
    member product_type : (AWS::Chime::PhoneNumberProductType | ::String), "ProductType", converter: AWS::Chime::Converters::PhoneNumberProductType, required: true

    # **Required.**
    # List of phone numbers, in E.164 format.
    member e164_phone_numbers : ::Array(::String), "E164PhoneNumbers", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " product_type="
      @product_type.inspect(io)
      io << ", e164_phone_numbers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePhoneNumberOrderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number order details.
    member phone_number_order : AWS::Chime::PhoneNumberOrder, "PhoneNumberOrder"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_order="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRoomMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    # **Required.**
    # The Amazon Chime member ID (user ID or bot ID).
    member member_id : ::String, "MemberId", required: true

    # The role of the member.
    member role : (AWS::Chime::RoomMembershipRole | ::String), "Role", converter: AWS::Chime::Converters::RoomMembershipRole

    define_shape_methods
  end

  class CreateRoomMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room membership details.
    member room_membership : AWS::Chime::RoomMembership, "RoomMembership"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room_membership="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRoomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room name.
    member name : ::String, "Name", required: true

    # The idempotency token for the request.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", client_request_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRoomResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room details.
    member room : AWS::Chime::Room, "Room"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # The user name.
    member username : ::String, "Username"

    # The user's email address.
    member email : ::String, "Email"

    # The user type.
    member user_type : (AWS::Chime::UserType | ::String), "UserType", converter: AWS::Chime::Converters::UserType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", username="
      @username.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", user_type="
      @user_type.inspect(io)
      io << ">"
    end
  end

  class CreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user on the Amazon Chime account.
    member user : AWS::Chime::User, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    define_shape_methods
  end

  class DeleteAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEventsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The bot ID.
    member bot_id : ::String, "BotId", ignore_serialize: true, required: true, http: {location: :label, wire: "BotId"}

    define_shape_methods
  end

  class DeletePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number ID.
    member phone_number_id : ::String, "PhoneNumberId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberId"}

    define_shape_methods
  end

  class DeleteRoomMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    # **Required.**
    # The member ID (user ID or bot ID).
    member member_id : ::String, "MemberId", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberId"}

    define_shape_methods
  end

  class DeleteRoomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The chat room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    define_shape_methods
  end

  class DisassociatePhoneNumberFromUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    define_shape_methods
  end

  class DisassociatePhoneNumberFromUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateSigninDelegateGroupsFromAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The sign-in delegate group names.
    member group_names : ::Array(::String), "GroupNames", required: true

    define_shape_methods
  end

  class DisassociateSigninDelegateGroupsFromAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::EmailStatus, EmailStatus,
    {NotSent, "NotSent", ""},
    {Sent, "Sent", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Chime::ErrorCode, ErrorCode,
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

  # The configuration that allows a bot to receive outgoing events. Can be
  # either an HTTPS endpoint or a Lambda function ARN.
  class EventsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bot ID.
    member bot_id : ::String, "BotId"

    # HTTPS endpoint that allows a bot to receive outgoing events.
    member outbound_events_https_endpoint : ::String, "OutboundEventsHTTPSEndpoint"

    # Lambda function ARN that allows a bot to receive outgoing events.
    member lambda_function_arn : ::String, "LambdaFunctionArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", outbound_events_https_endpoint="
      io << "[REDACTED]"
      io << ", lambda_function_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client is permanently forbidden from making the request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  class GetAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    define_shape_methods
  end

  class GetAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime account details.
    member account : AWS::Chime::Account, "Account"

    define_shape_methods
  end

  class GetAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    define_shape_methods
  end

  class GetAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime account settings.
    member account_settings : AWS::Chime::AccountSettings, "AccountSettings"

    define_shape_methods
  end

  class GetBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The bot ID.
    member bot_id : ::String, "BotId", ignore_serialize: true, required: true, http: {location: :label, wire: "BotId"}

    define_shape_methods
  end

  class GetBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The chat bot details.
    member bot : AWS::Chime::Bot, "Bot"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEventsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The bot ID.
    member bot_id : ::String, "BotId", ignore_serialize: true, required: true, http: {location: :label, wire: "BotId"}

    define_shape_methods
  end

  class GetEventsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The events configuration details.
    member events_configuration : AWS::Chime::EventsConfiguration, "EventsConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetGlobalSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Chime Business Calling settings.
    member business_calling : AWS::Chime::BusinessCallingSettings, "BusinessCalling"

    # The Amazon Chime Voice Connector settings.
    member voice_connector : AWS::Chime::VoiceConnectorSettings, "VoiceConnector"

    define_shape_methods
  end

  class GetPhoneNumberOrderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID for the phone number order.
    member phone_number_order_id : ::String, "PhoneNumberOrderId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberOrderId"}

    define_shape_methods
  end

  class GetPhoneNumberOrderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number order details.
    member phone_number_order : AWS::Chime::PhoneNumberOrder, "PhoneNumberOrder"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_order="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number ID.
    member phone_number_id : ::String, "PhoneNumberId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberId"}

    define_shape_methods
  end

  class GetPhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number details.
    member phone_number : AWS::Chime::PhoneNumber, "PhoneNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPhoneNumberSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default outbound calling name for the account.
    member calling_name : ::String, "CallingName"

    # The updated outbound calling name timestamp, in ISO 8601 format.
    member calling_name_updated_timestamp : ::Time, "CallingNameUpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calling_name="
      io << "[REDACTED]"
      io << ", calling_name_updated_timestamp="
      @calling_name_updated_timestamp.inspect(io)
      io << ">"
    end
  end

  class GetRetentionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    define_shape_methods
  end

  class GetRetentionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retention settings.
    member retention_settings : AWS::Chime::RetentionSettings, "RetentionSettings"

    # The timestamp representing the time at which the specified items are
    # permanently deleted, in ISO 8601 format.
    member initiate_deletion_timestamp : ::Time, "InitiateDeletionTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetRoomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    define_shape_methods
  end

  class GetRoomResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room details.
    member room : AWS::Chime::Room, "Room"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    define_shape_methods
  end

  class GetUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user details.
    member user : AWS::Chime::User, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    define_shape_methods
  end

  class GetUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user settings.
    member user_settings : AWS::Chime::UserSettings, "UserSettings"

    define_shape_methods
  end

  # Invitation object returned after emailing users to invite them to join
  # the Amazon Chime `Team` account.
  class Invite
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The invite ID.
    member invite_id : ::String, "InviteId"

    # The status of the invite.
    member status : (AWS::Chime::InviteStatus | ::String), "Status", converter: AWS::Chime::Converters::InviteStatus

    # The email address to which the invite is sent.
    member email_address : ::String, "EmailAddress"

    # The status of the invite email.
    member email_status : (AWS::Chime::EmailStatus | ::String), "EmailStatus", converter: AWS::Chime::Converters::EmailStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invite_id="
      @invite_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ", email_status="
      @email_status.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::InviteStatus, InviteStatus,
    {Pending, "Pending", ""},
    {Accepted, "Accepted", ""},
    {Failed, "Failed", ""},
  )

  class InviteUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user email addresses to which to send the email invitation.
    member user_email_list : ::Array(::String), "UserEmailList", required: true

    # The user type.
    member user_type : (AWS::Chime::UserType | ::String), "UserType", converter: AWS::Chime::Converters::UserType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", user_email_list="
      io << "[REDACTED]"
      io << ", user_type="
      @user_type.inspect(io)
      io << ">"
    end
  end

  class InviteUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email invitation details.
    member invites : ::Array(AWS::Chime::Invite), "Invites"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " invites="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::License, License,
    {Basic, "Basic", ""},
    {Plus, "Plus", ""},
    {Pro, "Pro", ""},
    {ProTrial, "ProTrial", ""},
  )

  class ListAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Chime account name prefix with which to filter results.
    member name : ::String, "Name", ignore_serialize: true, http: {location: :query, wire: "name"}

    # User email address with which to filter results.
    member user_email : ::String, "UserEmail", ignore_serialize: true, http: {location: :query, wire: "user-email"}

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call. Defaults to
    # 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", user_email="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of Amazon Chime accounts and account details.
    member accounts : ::Array(AWS::Chime::Account), "Accounts"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # The maximum number of results to return in a single call. The default
    # is 10.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListBotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of bots and bot details.
    member bots : ::Array(AWS::Chime::Bot), "Bots"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bots="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPhoneNumberOrdersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListPhoneNumberOrdersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number order details.
    member phone_number_orders : ::Array(AWS::Chime::PhoneNumberOrder), "PhoneNumberOrders"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_orders="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPhoneNumbersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The phone number status.
    member status : (AWS::Chime::PhoneNumberStatus | ::String), "Status", converter: AWS::Chime::Converters::PhoneNumberStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The phone number product type.
    member product_type : (AWS::Chime::PhoneNumberProductType | ::String), "ProductType", converter: AWS::Chime::Converters::PhoneNumberProductType, ignore_serialize: true, http: {location: :query, wire: "product-type"}

    # The filter to use to limit the number of results.
    member filter_name : (AWS::Chime::PhoneNumberAssociationName | ::String), "FilterName", converter: AWS::Chime::Converters::PhoneNumberAssociationName, ignore_serialize: true, http: {location: :query, wire: "filter-name"}

    # The value to use for the filter.
    member filter_value : ::String, "FilterValue", ignore_serialize: true, http: {location: :query, wire: "filter-value"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListPhoneNumbersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number details.
    member phone_numbers : ::Array(AWS::Chime::PhoneNumber), "PhoneNumbers"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_numbers="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRoomMembershipsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListRoomMembershipsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room membership details.
    member room_memberships : ::Array(AWS::Chime::RoomMembership), "RoomMemberships"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room_memberships="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRoomsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # The member ID (user ID or bot ID).
    member member_id : ::String, "MemberId", ignore_serialize: true, http: {location: :query, wire: "member-id"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListRoomsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room details.
    member rooms : ::Array(AWS::Chime::Room), "Rooms"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " rooms="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSupportedPhoneNumberCountriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number product type.
    member product_type : (AWS::Chime::PhoneNumberProductType | ::String), "ProductType", converter: AWS::Chime::Converters::PhoneNumberProductType, ignore_serialize: true, required: true, http: {location: :query, wire: "product-type"}

    define_shape_methods
  end

  class ListSupportedPhoneNumberCountriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The supported phone number countries.
    member phone_number_countries : ::Array(AWS::Chime::PhoneNumberCountry), "PhoneNumberCountries"

    define_shape_methods
  end

  class ListUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # Optional. The user email address used to filter results. Maximum 1.
    member user_email : ::String, "UserEmail", ignore_serialize: true, http: {location: :query, wire: "user-email"}

    # The user type.
    member user_type : (AWS::Chime::UserType | ::String), "UserType", converter: AWS::Chime::Converters::UserType, ignore_serialize: true, http: {location: :query, wire: "user-type"}

    # The maximum number of results to return in a single call. Defaults to
    # 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", user_email="
      io << "[REDACTED]"
      io << ", user_type="
      @user_type.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of users and user details.
    member users : ::Array(AWS::Chime::User), "Users"

    # The token to use to retrieve the next page of results.
    member next_token : ::String, "NextToken"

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

  class LogoutUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    define_shape_methods
  end

  class LogoutUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The member details, such as email address, name, member ID, and member
  # type.
  class Member
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The member ID (user ID or bot ID).
    member member_id : ::String, "MemberId"

    # The member type.
    member member_type : (AWS::Chime::MemberType | ::String), "MemberType", converter: AWS::Chime::Converters::MemberType

    # The member email address.
    member email : ::String, "Email"

    # The member name.
    member full_name : ::String, "FullName"

    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " member_id="
      @member_id.inspect(io)
      io << ", member_type="
      @member_type.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", full_name="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ">"
    end
  end

  # The list of errors returned when a member action results in an error.
  class MemberError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The member ID.
    member member_id : ::String, "MemberId"

    # The error code.
    member error_code : (AWS::Chime::ErrorCode | ::String), "ErrorCode", converter: AWS::Chime::Converters::ErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::MemberType, MemberType,
    {User, "User", ""},
    {Bot, "Bot", ""},
    {Webhook, "Webhook", ""},
  )

  # Membership details, such as member ID and member role.
  class MembershipItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The member ID.
    member member_id : ::String, "MemberId"

    # The member role.
    member role : (AWS::Chime::RoomMembershipRole | ::String), "Role", converter: AWS::Chime::Converters::RoomMembershipRole

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more of the resources in the request does not exist in the
  # system.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A phone number for which an order has been placed.
  class OrderedPhoneNumber
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number, in E.164 format.
    member e164_phone_number : ::String, "E164PhoneNumber"

    # The phone number status.
    member status : (AWS::Chime::OrderedPhoneNumberStatus | ::String), "Status", converter: AWS::Chime::Converters::OrderedPhoneNumberStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " e164_phone_number="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::OrderedPhoneNumberStatus, OrderedPhoneNumberStatus,
    {Processing, "Processing", ""},
    {Acquired, "Acquired", ""},
    {Failed, "Failed", ""},
  )

  # A phone number used for Amazon Chime Business Calling or an Amazon Chime
  # Voice Connector.
  class PhoneNumber
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number ID.
    member phone_number_id : ::String, "PhoneNumberId"

    # The phone number, in E.164 format.
    member e164_phone_number : ::String, "E164PhoneNumber"

    # The phone number country. Format: ISO 3166-1 alpha-2.
    member country : ::String, "Country"

    # The phone number type.
    member type_ : (AWS::Chime::PhoneNumberType | ::String), "Type", converter: AWS::Chime::Converters::PhoneNumberType

    # The phone number product type.
    member product_type : (AWS::Chime::PhoneNumberProductType | ::String), "ProductType", converter: AWS::Chime::Converters::PhoneNumberProductType

    # The phone number status.
    member status : (AWS::Chime::PhoneNumberStatus | ::String), "Status", converter: AWS::Chime::Converters::PhoneNumberStatus

    # The phone number capabilities.
    member capabilities : AWS::Chime::PhoneNumberCapabilities, "Capabilities"

    # The phone number associations.
    member associations : ::Array(AWS::Chime::PhoneNumberAssociation), "Associations"

    # The outbound calling name associated with the phone number.
    member calling_name : ::String, "CallingName"

    # The outbound calling name status.
    member calling_name_status : (AWS::Chime::CallingNameStatus | ::String), "CallingNameStatus", converter: AWS::Chime::Converters::CallingNameStatus

    # The phone number creation timestamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The updated phone number timestamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The deleted phone number timestamp, in ISO 8601 format.
    member deletion_timestamp : ::Time, "DeletionTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      @phone_number_id.inspect(io)
      io << ", e164_phone_number="
      io << "[REDACTED]"
      io << ", country="
      @country.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", product_type="
      @product_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", associations="
      @associations.inspect(io)
      io << ", calling_name="
      io << "[REDACTED]"
      io << ", calling_name_status="
      @calling_name_status.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", deletion_timestamp="
      @deletion_timestamp.inspect(io)
      io << ">"
    end
  end

  # The phone number associations, such as Amazon Chime account ID, Amazon
  # Chime user ID, Amazon Chime Voice Connector ID, or Amazon Chime Voice
  # Connector group ID.
  class PhoneNumberAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the ID for the entity specified in Name.
    member value : ::String, "Value"

    # Defines the association with an Amazon Chime account ID, user ID,
    # Amazon Chime Voice Connector ID, or Amazon Chime Voice Connector group
    # ID.
    member name : (AWS::Chime::PhoneNumberAssociationName | ::String), "Name", converter: AWS::Chime::Converters::PhoneNumberAssociationName

    # The timestamp of the phone number association, in ISO 8601 format.
    member associated_timestamp : ::Time, "AssociatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::PhoneNumberAssociationName, PhoneNumberAssociationName,
    {AccountId, "AccountId", ""},
    {UserId, "UserId", ""},
    {VoiceConnectorId, "VoiceConnectorId", ""},
    {VoiceConnectorGroupId, "VoiceConnectorGroupId", ""},
    {SipRuleId, "SipRuleId", ""},
  )

  # The phone number capabilities for Amazon Chime Business Calling phone
  # numbers, such as enabled inbound and outbound calling and text
  # messaging.
  class PhoneNumberCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Allows or denies inbound calling for the specified phone number.
    member inbound_call : ::Bool, "InboundCall"

    # Allows or denies outbound calling for the specified phone number.
    member outbound_call : ::Bool, "OutboundCall"

    # Allows or denies inbound SMS messaging for the specified phone number.
    member inbound_sms : ::Bool, "InboundSMS"

    # Allows or denies outbound SMS messaging for the specified phone
    # number.
    member outbound_sms : ::Bool, "OutboundSMS"

    # Allows or denies inbound MMS messaging for the specified phone number.
    member inbound_mms : ::Bool, "InboundMMS"

    # Allows or denies outbound MMS messaging for the specified phone
    # number.
    member outbound_mms : ::Bool, "OutboundMMS"

    define_shape_methods
  end

  # The phone number country.
  class PhoneNumberCountry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number country code. Format: ISO 3166-1 alpha-2.
    member country_code : ::String, "CountryCode"

    # The supported phone number types.
    member supported_phone_number_types : ::Array((AWS::Chime::PhoneNumberType | ::String)), "SupportedPhoneNumberTypes", converter: ::JSON::ArrayConverter(AWS::Chime::Converters::PhoneNumberType)

    define_shape_methods
  end

  # If the phone number action fails for one or more of the phone numbers in
  # the request, a list of the phone numbers is returned, along with error
  # codes and error messages.
  class PhoneNumberError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number ID for which the action failed.
    member phone_number_id : ::String, "PhoneNumberId"

    # The error code.
    member error_code : (AWS::Chime::ErrorCode | ::String), "ErrorCode", converter: AWS::Chime::Converters::ErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # The details of a phone number order created for Amazon Chime.
  class PhoneNumberOrder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number order ID.
    member phone_number_order_id : ::String, "PhoneNumberOrderId"

    # The phone number order product type.
    member product_type : (AWS::Chime::PhoneNumberProductType | ::String), "ProductType", converter: AWS::Chime::Converters::PhoneNumberProductType

    # The status of the phone number order.
    member status : (AWS::Chime::PhoneNumberOrderStatus | ::String), "Status", converter: AWS::Chime::Converters::PhoneNumberOrderStatus

    # The ordered phone number details, such as the phone number in E.164
    # format and the phone number status.
    member ordered_phone_numbers : ::Array(AWS::Chime::OrderedPhoneNumber), "OrderedPhoneNumbers"

    # The phone number order creation time stamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The updated phone number order time stamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_order_id="
      @phone_number_order_id.inspect(io)
      io << ", product_type="
      @product_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", ordered_phone_numbers="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::PhoneNumberOrderStatus, PhoneNumberOrderStatus,
    {Processing, "Processing", ""},
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {Partial, "Partial", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Chime::PhoneNumberProductType, PhoneNumberProductType,
    {BusinessCalling, "BusinessCalling", ""},
    {VoiceConnector, "VoiceConnector", ""},
    {SipMediaApplicationDialIn, "SipMediaApplicationDialIn", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Chime::PhoneNumberStatus, PhoneNumberStatus,
    {AcquireInProgress, "AcquireInProgress", ""},
    {AcquireFailed, "AcquireFailed", ""},
    {Unassigned, "Unassigned", ""},
    {Assigned, "Assigned", ""},
    {ReleaseInProgress, "ReleaseInProgress", ""},
    {DeleteInProgress, "DeleteInProgress", ""},
    {ReleaseFailed, "ReleaseFailed", ""},
    {DeleteFailed, "DeleteFailed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Chime::PhoneNumberType, PhoneNumberType,
    {Local, "Local", ""},
    {TollFree, "TollFree", ""},
  )

  class PutEventsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The bot ID.
    member bot_id : ::String, "BotId", ignore_serialize: true, required: true, http: {location: :label, wire: "BotId"}

    # HTTPS endpoint that allows the bot to receive outgoing events.
    member outbound_events_https_endpoint : ::String, "OutboundEventsHTTPSEndpoint"

    # Lambda function ARN that allows the bot to receive outgoing events.
    member lambda_function_arn : ::String, "LambdaFunctionArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", bot_id="
      @bot_id.inspect(io)
      io << ", outbound_events_https_endpoint="
      io << "[REDACTED]"
      io << ", lambda_function_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutEventsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration that allows a bot to receive outgoing events. Can be
    # an HTTPS endpoint or an AWS Lambda function ARN.
    member events_configuration : AWS::Chime::EventsConfiguration, "EventsConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " events_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutRetentionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The retention settings.
    member retention_settings : AWS::Chime::RetentionSettings, "RetentionSettings", required: true

    define_shape_methods
  end

  class PutRetentionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retention settings.
    member retention_settings : AWS::Chime::RetentionSettings, "RetentionSettings"

    # The timestamp representing the time at which the specified items are
    # permanently deleted, in ISO 8601 format.
    member initiate_deletion_timestamp : ::Time, "InitiateDeletionTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class RedactConversationMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The conversation ID.
    member conversation_id : ::String, "ConversationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConversationId"}

    # **Required.**
    # The message ID.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :label, wire: "MessageId"}

    define_shape_methods
  end

  class RedactConversationMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RedactRoomMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    # **Required.**
    # The message ID.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :label, wire: "MessageId"}

    define_shape_methods
  end

  class RedactRoomMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RegenerateSecurityTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The bot ID.
    member bot_id : ::String, "BotId", ignore_serialize: true, required: true, http: {location: :label, wire: "BotId"}

    define_shape_methods
  end

  class RegenerateSecurityTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A resource that allows Enterprise account administrators to configure
    # an interface that receives events from Amazon Chime.
    member bot : AWS::Chime::Bot, "Bot"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::RegistrationStatus, RegistrationStatus,
    {Unregistered, "Unregistered", ""},
    {Registered, "Registered", ""},
    {Suspended, "Suspended", ""},
  )

  class ResetPersonalPINRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    define_shape_methods
  end

  class ResetPersonalPINResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user details and new personal meeting PIN.
    member user : AWS::Chime::User, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds the resource limit.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class RestorePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number.
    member phone_number_id : ::String, "PhoneNumberId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberId"}

    define_shape_methods
  end

  class RestorePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number details.
    member phone_number : AWS::Chime::PhoneNumber, "PhoneNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The retention settings for an Amazon Chime Enterprise account that
  # determine how long to retain items such as chat-room messages and
  # chat-conversation messages.
  class RetentionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The chat room retention settings.
    member room_retention_settings : AWS::Chime::RoomRetentionSettings, "RoomRetentionSettings"

    # The chat conversation retention settings.
    member conversation_retention_settings : AWS::Chime::ConversationRetentionSettings, "ConversationRetentionSettings"

    define_shape_methods
  end

  # The Amazon Chime chat room details.
  class Room
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room ID.
    member room_id : ::String, "RoomId"

    # The room name.
    member name : ::String, "Name"

    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId"

    # The identifier of the room creator.
    member created_by : ::String, "CreatedBy"

    # The room creation timestamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The room update timestamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room_id="
      @room_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  # The room membership details.
  class RoomMembership
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room ID.
    member room_id : ::String, "RoomId"

    # The member details, such as email address, name, member ID, and member
    # type.
    member member : AWS::Chime::Member, "Member"

    # The membership role.
    member role : (AWS::Chime::RoomMembershipRole | ::String), "Role", converter: AWS::Chime::Converters::RoomMembershipRole

    # The identifier of the user that invited the room member.
    member invited_by : ::String, "InvitedBy"

    # The room membership update timestamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room_id="
      @room_id.inspect(io)
      io << ", member="
      io << "[REDACTED]"
      io << ", role="
      @role.inspect(io)
      io << ", invited_by="
      @invited_by.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::RoomMembershipRole, RoomMembershipRole,
    {Administrator, "Administrator", ""},
    {Member, "Member", ""},
  )

  # The retention settings that determine how long to retain chat-room
  # messages for an Amazon Chime Enterprise account.
  class RoomRetentionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of days for which to retain chat-room messages.
    member retention_days : ::Int32, "RetentionDays"

    define_shape_methods
  end

  class SearchAvailablePhoneNumbersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The area code used to filter results. Only applies to the US.
    member area_code : ::String, "AreaCode", ignore_serialize: true, http: {location: :query, wire: "area-code"}

    # The city used to filter results. Only applies to the US.
    member city : ::String, "City", ignore_serialize: true, http: {location: :query, wire: "city"}

    # The country used to filter results. Defaults to the US Format: ISO
    # 3166-1 alpha-2.
    member country : ::String, "Country", ignore_serialize: true, http: {location: :query, wire: "country"}

    # The state used to filter results. Required only if you provide `City`.
    # Only applies to the US.
    member state : ::String, "State", ignore_serialize: true, http: {location: :query, wire: "state"}

    # The toll-free prefix that you use to filter results. Only applies to
    # the US.
    member toll_free_prefix : ::String, "TollFreePrefix", ignore_serialize: true, http: {location: :query, wire: "toll-free-prefix"}

    # The phone number type used to filter results. Required for non-US
    # numbers.
    member phone_number_type : (AWS::Chime::PhoneNumberType | ::String), "PhoneNumberType", converter: AWS::Chime::Converters::PhoneNumberType, ignore_serialize: true, http: {location: :query, wire: "phone-number-type"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class SearchAvailablePhoneNumbersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of phone numbers, in E.164 format.
    member e164_phone_numbers : ::Array(::String), "E164PhoneNumbers"

    # The token used to retrieve the next page of search results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " e164_phone_numbers="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  struct ServiceFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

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

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is currently unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  # An Active Directory (AD) group whose members are granted permission to
  # act as delegates.
  class SigninDelegateGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The group name.
    member group_name : ::String, "GroupName"

    define_shape_methods
  end

  # Settings that allow management of telephony permissions for an Amazon
  # Chime user, such as inbound and outbound calling and text messaging.
  class TelephonySettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Allows or denies inbound calling.
    member inbound_calling : ::Bool, "InboundCalling", required: true

    # **Required.**
    # Allows or denies outbound calling.
    member outbound_calling : ::Bool, "OutboundCalling", required: true

    # **Required.**
    # Allows or denies SMS messaging.
    member sms : ::Bool, "SMS", required: true

    define_shape_methods
  end

  struct ThrottledClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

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

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client is not currently authorized to make the request.
  class UnauthorizedClientException < ServiceError
    json_error UnauthorizedClientExceptionPayload, message: message, message_key: "Message"
  end

  struct UnprocessableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::Chime::ErrorCode | ::String), "Code", converter: AWS::Chime::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was well-formed but was unable to be followed due to
  # semantic errors.
  class UnprocessableEntityException < ServiceError
    json_error UnprocessableEntityExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # The new name for the specified Amazon Chime account.
    member name : ::String, "Name"

    # The default license applied when you add users to an Amazon Chime
    # account.
    member default_license : (AWS::Chime::License | ::String), "DefaultLicense", converter: AWS::Chime::Converters::License

    define_shape_methods
  end

  class UpdateAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated Amazon Chime account details.
    member account : AWS::Chime::Account, "Account"

    define_shape_methods
  end

  class UpdateAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The Amazon Chime account settings to update.
    member account_settings : AWS::Chime::AccountSettings, "AccountSettings", required: true

    define_shape_methods
  end

  class UpdateAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The bot ID.
    member bot_id : ::String, "BotId", ignore_serialize: true, required: true, http: {location: :label, wire: "BotId"}

    # When true, stops the specified bot from running in your account.
    member disabled : ::Bool, "Disabled"

    define_shape_methods
  end

  class UpdateBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated bot details.
    member bot : AWS::Chime::Bot, "Bot"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateGlobalSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Chime Business Calling settings.
    member business_calling : AWS::Chime::BusinessCallingSettings, "BusinessCalling"

    # The Amazon Chime Voice Connector settings.
    member voice_connector : AWS::Chime::VoiceConnectorSettings, "VoiceConnector"

    define_shape_methods
  end

  class UpdatePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number ID.
    member phone_number_id : ::String, "PhoneNumberId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberId"}

    # The product type.
    member product_type : (AWS::Chime::PhoneNumberProductType | ::String), "ProductType", converter: AWS::Chime::Converters::PhoneNumberProductType

    # The outbound calling name associated with the phone number.
    member calling_name : ::String, "CallingName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      @phone_number_id.inspect(io)
      io << ", product_type="
      @product_type.inspect(io)
      io << ", calling_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The phone number ID, product type, or calling name fields to update,
  # used with the BatchUpdatePhoneNumber and UpdatePhoneNumber actions.
  class UpdatePhoneNumberRequestItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number ID to update.
    member phone_number_id : ::String, "PhoneNumberId", required: true

    # The product type to update.
    member product_type : (AWS::Chime::PhoneNumberProductType | ::String), "ProductType", converter: AWS::Chime::Converters::PhoneNumberProductType

    # The outbound calling name to update.
    member calling_name : ::String, "CallingName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      @phone_number_id.inspect(io)
      io << ", product_type="
      @product_type.inspect(io)
      io << ", calling_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated phone number details.
    member phone_number : AWS::Chime::PhoneNumber, "PhoneNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePhoneNumberSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The default outbound calling name for the account.
    member calling_name : ::String, "CallingName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calling_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRoomMembershipRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    # **Required.**
    # The member ID.
    member member_id : ::String, "MemberId", ignore_serialize: true, required: true, http: {location: :label, wire: "MemberId"}

    # The role of the member.
    member role : (AWS::Chime::RoomMembershipRole | ::String), "Role", converter: AWS::Chime::Converters::RoomMembershipRole

    define_shape_methods
  end

  class UpdateRoomMembershipResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room membership details.
    member room_membership : AWS::Chime::RoomMembership, "RoomMembership"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room_membership="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRoomRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The room ID.
    member room_id : ::String, "RoomId", ignore_serialize: true, required: true, http: {location: :label, wire: "RoomId"}

    # The room name.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", room_id="
      @room_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRoomResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The room details.
    member room : AWS::Chime::Room, "Room"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " room="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # The user license type to update. This must be a supported license type
    # for the Amazon Chime account that the user belongs to.
    member license_type : (AWS::Chime::License | ::String), "LicenseType", converter: AWS::Chime::Converters::License

    # The user type.
    member user_type : (AWS::Chime::UserType | ::String), "UserType", converter: AWS::Chime::Converters::UserType

    # The Alexa for Business metadata.
    member alexa_for_business_metadata : AWS::Chime::AlexaForBusinessMetadata, "AlexaForBusinessMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", user_id="
      @user_id.inspect(io)
      io << ", license_type="
      @license_type.inspect(io)
      io << ", user_type="
      @user_type.inspect(io)
      io << ", alexa_for_business_metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The user ID and user fields to update, used with the BatchUpdateUser
  # action.
  class UpdateUserRequestItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", required: true

    # The user license type.
    member license_type : (AWS::Chime::License | ::String), "LicenseType", converter: AWS::Chime::Converters::License

    # The user type.
    member user_type : (AWS::Chime::UserType | ::String), "UserType", converter: AWS::Chime::Converters::UserType

    # The Alexa for Business metadata.
    member alexa_for_business_metadata : AWS::Chime::AlexaForBusinessMetadata, "AlexaForBusinessMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", license_type="
      @license_type.inspect(io)
      io << ", user_type="
      @user_type.inspect(io)
      io << ", alexa_for_business_metadata="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated user details.
    member user : AWS::Chime::User, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountId"}

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    # **Required.**
    # The user settings to update.
    member user_settings : AWS::Chime::UserSettings, "UserSettings", required: true

    define_shape_methods
  end

  # The user on the Amazon Chime account.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user ID.
    member user_id : ::String, "UserId", required: true

    # The Amazon Chime account ID.
    member account_id : ::String, "AccountId"

    # The primary email address of the user.
    member primary_email : ::String, "PrimaryEmail"

    # The primary phone number associated with the user.
    member primary_provisioned_number : ::String, "PrimaryProvisionedNumber"

    # The display name of the user.
    member display_name : ::String, "DisplayName"

    # The license type for the user.
    member license_type : (AWS::Chime::License | ::String), "LicenseType", converter: AWS::Chime::Converters::License

    # The user type.
    member user_type : (AWS::Chime::UserType | ::String), "UserType", converter: AWS::Chime::Converters::UserType

    # The user registration status.
    member user_registration_status : (AWS::Chime::RegistrationStatus | ::String), "UserRegistrationStatus", converter: AWS::Chime::Converters::RegistrationStatus

    # The user invite status.
    member user_invitation_status : (AWS::Chime::InviteStatus | ::String), "UserInvitationStatus", converter: AWS::Chime::Converters::InviteStatus

    # Date and time when the user is registered, in ISO 8601 format.
    member registered_on : ::Time, "RegisteredOn", converter: AWS::JSON::DateTimeStringConverter

    # Date and time when the user is invited to the Amazon Chime account, in
    # ISO 8601 format.
    member invited_on : ::Time, "InvitedOn", converter: AWS::JSON::DateTimeStringConverter

    # The Alexa for Business metadata.
    member alexa_for_business_metadata : AWS::Chime::AlexaForBusinessMetadata, "AlexaForBusinessMetadata"

    # The user's personal meeting PIN.
    member personal_pin : ::String, "PersonalPIN"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_id="
      @user_id.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", primary_email="
      io << "[REDACTED]"
      io << ", primary_provisioned_number="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", license_type="
      @license_type.inspect(io)
      io << ", user_type="
      @user_type.inspect(io)
      io << ", user_registration_status="
      @user_registration_status.inspect(io)
      io << ", user_invitation_status="
      @user_invitation_status.inspect(io)
      io << ", registered_on="
      @registered_on.inspect(io)
      io << ", invited_on="
      @invited_on.inspect(io)
      io << ", alexa_for_business_metadata="
      io << "[REDACTED]"
      io << ", personal_pin="
      @personal_pin.inspect(io)
      io << ">"
    end
  end

  # The list of errors returned when errors are encountered during the
  # BatchSuspendUser, BatchUnsuspendUser, or BatchUpdateUser actions. This
  # includes user IDs, error codes, and error messages.
  class UserError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user ID for which the action failed.
    member user_id : ::String, "UserId"

    # The error code.
    member error_code : (AWS::Chime::ErrorCode | ::String), "ErrorCode", converter: AWS::Chime::Converters::ErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Settings associated with an Amazon Chime user, including inbound and
  # outbound calling and text messaging.
  class UserSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The telephony settings associated with the user.
    member telephony : AWS::Chime::TelephonySettings, "Telephony", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Chime::UserType, UserType,
    {PrivateUser, "PrivateUser", ""},
    {SharedDevice, "SharedDevice", ""},
  )

  # The Amazon Chime Voice Connector settings. Includes any Amazon S3
  # buckets designated for storing call detail records.
  class VoiceConnectorSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 bucket designated for call detail record storage.
    member cdr_bucket : ::String, "CdrBucket"

    define_shape_methods
  end
end
