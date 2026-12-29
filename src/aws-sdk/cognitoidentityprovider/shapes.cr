require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CognitoIdentityProvider
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when you don't have sufficient permissions to
  # perform the requested operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The settings for user message delivery in forgot-password operations.
  # Contains preference for email or SMS message delivery of password reset
  # codes, or for admin-only password reset.
  class AccountRecoverySettingType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of options and priorities for user message delivery in
    # forgot-password operations. Sets or displays user pool preferences for
    # email or SMS message priority, whether users should fall back to a
    # second delivery method, and whether passwords should only be reset by
    # administrators.
    member recovery_mechanisms : ::Array(AWS::CognitoIdentityProvider::RecoveryOptionType), "RecoveryMechanisms"

    define_shape_methods
  end

  # The automated response to a risk level for adaptive authentication in
  # full-function, or `ENFORCED`, mode. You can assign an action to each
  # risk level that threat protection evaluates.
  class AccountTakeoverActionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Determines whether Amazon Cognito sends a user a notification message
    # when your user pools assesses a user's session at the associated risk
    # level.
    member notify : ::Bool, "Notify", default: false, required: true

    # **Required.**
    # The action to take for the attempted account takeover action for the
    # associated risk level. Valid values are as follows:
    #
    # - `BLOCK`: Block the request.
    # - `MFA_IF_CONFIGURED`: Present an MFA challenge if possible. MFA is
    #   possible if the user pool has active MFA methods that the user can
    #   set up. For example, if the user pool only supports SMS message MFA
    #   but the user doesn't have a phone number attribute, MFA setup isn't
    #   possible. If MFA setup isn't possible, allow the request.
    # - `MFA_REQUIRED`: Present an MFA challenge if possible. Block the
    #   request if a user hasn't set up MFA. To sign in with required MFA,
    #   users must have an email address or phone number attribute, or a
    #   registered TOTP factor.
    # - `NO_ACTION`: Take no action. Permit sign-in.
    member event_action : (AWS::CognitoIdentityProvider::AccountTakeoverEventActionType | ::String), "EventAction", converter: AWS::CognitoIdentityProvider::Converters::AccountTakeoverEventActionType, required: true

    define_shape_methods
  end

  # A list of account-takeover actions for each level of risk that Amazon
  # Cognito might assess with threat protection features.
  class AccountTakeoverActionsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action that you assign to a low-risk assessment by threat
    # protection.
    member low_action : AWS::CognitoIdentityProvider::AccountTakeoverActionType, "LowAction"

    # The action that you assign to a medium-risk assessment by threat
    # protection.
    member medium_action : AWS::CognitoIdentityProvider::AccountTakeoverActionType, "MediumAction"

    # The action that you assign to a high-risk assessment by threat
    # protection.
    member high_action : AWS::CognitoIdentityProvider::AccountTakeoverActionType, "HighAction"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AccountTakeoverEventActionType, AccountTakeoverEventActionType,
    {Block, "BLOCK", ""},
    {MfaIfConfigured, "MFA_IF_CONFIGURED", ""},
    {MfaRequired, "MFA_REQUIRED", ""},
    {NoAction, "NO_ACTION", ""},
  )

  # The settings for automated responses and notification templates for
  # adaptive authentication with threat protection features.
  class AccountTakeoverRiskConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of account-takeover actions for each level of risk that Amazon
    # Cognito might assess with threat protection.
    member actions : AWS::CognitoIdentityProvider::AccountTakeoverActionsType, "Actions", required: true

    # The settings for composing and sending an email message when threat
    # protection assesses a risk level with adaptive authentication. When
    # you choose to notify users in `AccountTakeoverRiskConfiguration`,
    # Amazon Cognito sends an email message using the method and template
    # that you set with this data type.
    member notify_configuration : AWS::CognitoIdentityProvider::NotifyConfigurationType, "NotifyConfiguration"

    define_shape_methods
  end

  # The configuration for a single authentication context class reference
  # (ACR) level in a user pool. Each entry in an `AcrConfiguration` map
  # associates a level (`Level1` through `Level4`) with this configuration,
  # which provides the custom name that Amazon Cognito reports for that
  # level in the `acr` token claim.
  class AcrLevelConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The custom name for this authentication context class reference (ACR)
    # level. This value is the URI that Amazon Cognito reports in the `acr`
    # token claim when a user meets this level. The name must be unique
    # across all levels in the user pool, including default names.
    member acr_value : ::String, "AcrValue", required: true

    define_shape_methods
  end

  # Represents the request to add custom attributes.
  class AddCustomAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to add custom attributes.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # An array of custom attribute names and other properties. Sets the
    # following characteristics:
    #
    # AttributeDataType
    #
    # The expected data type. Can be a string, a number, a date and time, or
    # a boolean.
    #
    # Mutable
    #
    # If true, you can grant app clients write access to the attribute
    # value. If false, the attribute value can only be set up on sign-up or
    # administrator creation of users.
    #
    # Name
    #
    # The attribute name. For an attribute like `custom:myAttribute`, enter
    # `myAttribute` for this field.
    #
    # Required
    #
    # When true, users who sign up or are created must set a value for the
    # attribute.
    #
    # NumberAttributeConstraints
    #
    # The minimum and maximum length of accepted values for a `Number`-type
    # attribute.
    #
    # StringAttributeConstraints
    #
    # The minimum and maximum length of accepted values for a `String`-type
    # attribute.
    #
    # DeveloperOnlyAttribute
    #
    # This legacy option creates an attribute with a `dev:` prefix. You can
    # only set the value of a developer-only attribute with administrative
    # IAM credentials.
    member custom_attributes : ::Array(AWS::CognitoIdentityProvider::SchemaAttributeType), "CustomAttributes", required: true

    define_shape_methods
  end

  # Represents the response from the server for the request to add custom
  # attributes.
  class AddCustomAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request to create a new client secret for a user pool app client.
  class AddUserPoolClientSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the app client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client for which you want to create a new secret.
    member client_id : ::String, "ClientId", required: true

    # The client secret value you want to use. If you don't provide this
    # parameter, Amazon Cognito generates a secure secret for you.
    member client_secret : ::String, "ClientSecret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response from creating a new client secret.
  class AddUserPoolClientSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the newly created client secret, including its unique
    # identifier and creation timestamp. The ClientSecretValue is only
    # returned when Amazon Cognito generates the secret. For custom secrets
    # that you provide, the ClientSecretValue is not included in the
    # response.
    member client_secret_descriptor : AWS::CognitoIdentityProvider::ClientSecretDescriptorType, "ClientSecretDescriptor"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_secret_descriptor="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AdminAddUserToGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the group that you want to add
    # the user to.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The name of the group that you want to add your user to.
    member group_name : ::String, "GroupName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", group_name="
      @group_name.inspect(io)
      io << ">"
    end
  end

  # Confirm a user's registration as a user pool administrator.
  class AdminConfirmSignUpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to confirm a user's sign-up
    # request.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # Represents the response from the server for the request to confirm
  # registration.
  class AdminConfirmSignUpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The settings for administrator creation of users in a user pool.
  # Contains settings for allowing user sign-up, customizing invitation
  # messages to new users, and the amount of time before temporary passwords
  # expire.
  class AdminCreateUserConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The setting for allowing self-service sign-up. When `true`, only
    # administrators can create new user profiles. When `false`, users can
    # register themselves and create a new user profile with the `SignUp`
    # operation.
    member allow_admin_create_user_only : ::Bool, "AllowAdminCreateUserOnly", default: false

    # This parameter is no longer in use.
    #
    # The password expiration limit in days for administrator-created users.
    # When this time expires, the user can't sign in with their temporary
    # password. To reset the account after that time limit, you must call
    # `AdminCreateUser` again, specifying `RESEND` for the `MessageAction`
    # parameter.
    #
    # The default value for this parameter is 7.
    member unused_account_validity_days : ::Int32, "UnusedAccountValidityDays", default: 0

    # The template for the welcome message to new users. This template must
    # include the `{####}` temporary password placeholder if you are
    # creating users with passwords. If your users don't have passwords, you
    # can omit the placeholder.
    #
    # See also [Customizing User Invitation
    # Messages](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-message-customizations.html#cognito-user-pool-settings-user-invitation-message-customization).
    member invite_message_template : AWS::CognitoIdentityProvider::MessageTemplateType, "InviteMessageTemplate"

    define_shape_methods
  end

  # Creates a new user in the specified user pool.
  class AdminCreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to create a user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The value that you want to set as the username sign-in attribute. The
    # following conditions apply to the username parameter.
    #
    # - The username can't be a duplicate of another username in the same
    #   user pool.
    # - You can't change the value of a username after you create it.
    # - You can only provide a value if usernames are a valid sign-in
    #   attribute for your user pool. If your user pool only supports phone
    #   numbers or email addresses as sign-in attributes, Amazon Cognito
    #   automatically generates a username value. For more information, see
    #   [Customizing sign-in
    #   attributes](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html#user-pool-settings-aliases).
    member username : ::String, "Username", required: true

    # An array of name-value pairs that contain user attributes and
    # attribute values to be set for the user to be created. You can create
    # a user without specifying any attributes other than `Username`.
    # However, any attributes that you specify as required (when creating a
    # user pool or in the **Attributes** tab of the console) either you
    # should supply (in your call to `AdminCreateUser`) or the user should
    # supply (when they sign up in response to your welcome message).
    #
    # For custom attributes, you must prepend the `custom:` prefix to the
    # attribute name.
    #
    # To send a message inviting the user to sign up, you must specify the
    # user's email address or phone number. You can do this in your call to
    # AdminCreateUser or in the **Users** tab of the Amazon Cognito console
    # for managing your user pools.
    #
    # You must also provide an email address or phone number when you expect
    # the user to do passwordless sign-in with an email or SMS OTP. These
    # attributes must be provided when passwordless options are the only
    # available, or when you don't submit a `TemporaryPassword`.
    #
    # In your `AdminCreateUser` request, you can set the `email_verified`
    # and `phone_number_verified` attributes to `true`. The following
    # conditions apply:
    #
    # email
    #
    # The email address where you want the user to receive their
    # confirmation code and username. You must provide a value for `email`
    # when you want to set `email_verified` to `true`, or if you set `EMAIL`
    # in the `DesiredDeliveryMediums` parameter.
    #
    # phone_number
    #
    # The phone number where you want the user to receive their confirmation
    # code and username. You must provide a value for `phone_number` when
    # you want to set `phone_number_verified` to `true`, or if you set `SMS`
    # in the `DesiredDeliveryMediums` parameter.
    member user_attributes : ::Array(AWS::CognitoIdentityProvider::AttributeType), "UserAttributes"

    # Temporary user attributes that contribute to the outcomes of your pre
    # sign-up Lambda trigger. This set of key-value pairs are for custom
    # validation of information that you collect from your users but don't
    # need to retain.
    #
    # Your Lambda function can analyze this additional data and act on it.
    # Your function can automatically confirm and verify select users or
    # perform external API operations like logging user attributes and
    # validation data to Amazon CloudWatch Logs.
    #
    # For more information about the pre sign-up Lambda trigger, see [Pre
    # sign-up Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-pre-sign-up.html).
    member validation_data : ::Array(AWS::CognitoIdentityProvider::AttributeType), "ValidationData"

    # The user's temporary password. This password must conform to the
    # password policy that you specified when you created the user pool.
    #
    # The exception to the requirement for a password is when your user pool
    # supports passwordless sign-in with email or SMS OTPs. To create a user
    # with no password, omit this parameter or submit a blank value. You can
    # only create a passwordless user when passwordless sign-in is
    # available.
    #
    # The temporary password is valid only once. To complete the Admin
    # Create User flow, the user must enter the temporary password in the
    # sign-in page, along with a new password to be used in all future
    # sign-ins.
    #
    # If you don't specify a value, Amazon Cognito generates one for you
    # unless you have passwordless options active for your user pool.
    #
    # The temporary password can only be used until the user account
    # expiration limit that you set for your user pool. To reset the account
    # after that time limit, you must call `AdminCreateUser` again and
    # specify `RESEND` for the `MessageAction` parameter.
    member temporary_password : ::String, "TemporaryPassword"

    # This parameter is used only if the `phone_number_verified` or
    # `email_verified` attribute is set to `True`. Otherwise, it is ignored.
    #
    # If this parameter is set to `True` and the phone number or email
    # address specified in the `UserAttributes` parameter already exists as
    # an alias with a different user, this request migrates the alias from
    # the previous user to the newly-created user. The previous user will no
    # longer be able to log in using that alias.
    #
    # If this parameter is set to `False`, the API throws an
    # `AliasExistsException` error if the alias already exists. The default
    # value is `False`.
    member force_alias_creation : ::Bool, "ForceAliasCreation"

    # Set to `RESEND` to resend the invitation message to a user that
    # already exists, and to reset the temporary-password duration with a
    # new temporary password. Set to `SUPPRESS` to suppress sending the
    # message. You can specify only one value.
    member message_action : (AWS::CognitoIdentityProvider::MessageActionType | ::String), "MessageAction", converter: AWS::CognitoIdentityProvider::Converters::MessageActionType

    # Specify `EMAIL` if email will be used to send the welcome message.
    # Specify `SMS` if the phone number will be used. The default value is
    # `SMS`. You can specify more than one value.
    member desired_delivery_mediums : ::Array((AWS::CognitoIdentityProvider::DeliveryMediumType | ::String)), "DesiredDeliveryMediums", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::DeliveryMediumType)

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", user_attributes="
      io << "[REDACTED]"
      io << ", validation_data="
      io << "[REDACTED]"
      io << ", temporary_password="
      io << "[REDACTED]"
      io << ", force_alias_creation="
      @force_alias_creation.inspect(io)
      io << ", message_action="
      @message_action.inspect(io)
      io << ", desired_delivery_mediums="
      @desired_delivery_mediums.inspect(io)
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # Represents the response from the server to the request to create the
  # user.
  class AdminCreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new user's profile details.
    member user : AWS::CognitoIdentityProvider::UserType, "User"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AdminDeleteSoftwareTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to delete the user's software
    # token.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AdminDeleteSoftwareTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request to delete user attributes as an administrator.
  class AdminDeleteUserAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to delete user attributes.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # An array of strings representing the user attribute names you want to
    # delete.
    #
    # For custom attributes, you must prepend the `custom:` prefix to the
    # attribute name.
    member user_attribute_names : ::Array(::String), "UserAttributeNames", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", user_attribute_names="
      @user_attribute_names.inspect(io)
      io << ">"
    end
  end

  # Represents the response received from the server for a request to delete
  # user attributes.
  class AdminDeleteUserAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request to delete a user as an administrator.
  class AdminDeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to delete the user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AdminDisableProviderForUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to delete the user's linked
    # identities.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The user profile that you want to delete a linked identity from.
    member user : AWS::CognitoIdentityProvider::ProviderUserIdentifierType, "User", required: true

    define_shape_methods
  end

  class AdminDisableProviderForUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request to disable the user as an administrator.
  class AdminDisableUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to disable the user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the response received from the server to disable the user as
  # an administrator.
  class AdminDisableUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request that enables the user as an administrator.
  class AdminEnableUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to activate sign-in for the
    # user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the response from the server for the request to enable a user
  # as an administrator.
  class AdminEnableUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Sends the forgot device request, as an administrator.
  class AdminForgetDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where the device owner is a user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The key ID of the device that you want to delete.
    member device_key : ::String, "DeviceKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", device_key="
      @device_key.inspect(io)
      io << ">"
    end
  end

  # Represents the request to get the device, as an administrator.
  class AdminGetDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the device that you want to delete.
    member device_key : ::String, "DeviceKey", required: true

    # **Required.**
    # The ID of the user pool where the device owner is a user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_key="
      @device_key.inspect(io)
      io << ", user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Gets the device response, as an administrator.
  class AdminGetDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the requested device. Includes device information,
    # last-accessed and created dates, and the device key.
    member device : AWS::CognitoIdentityProvider::DeviceType, "Device", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AdminGetUserAuthFactorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to get information about the
    # user's authentication factors.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AdminGetUserAuthFactorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the user who is eligible for the authentication factors in
    # the response.
    member username : ::String, "Username", required: true

    # The challenge method that Amazon Cognito returns to the user in
    # response to sign-in requests. Users can prefer SMS message, email
    # message, or TOTP MFA.
    member preferred_mfa_setting : ::String, "PreferredMfaSetting"

    # The MFA options that are activated for the user. The possible values
    # in this list are `SMS_MFA`, `EMAIL_OTP`, and `SOFTWARE_TOKEN_MFA`.
    member user_mfa_setting_list : ::Array(::String), "UserMFASettingList"

    # The authentication types that are available to the user with
    # `USER_AUTH` sign-in, for example `["PASSWORD", "WEB_AUTHN"]`.
    #
    # `PASSWORD` can only be used as a first authentication factor.
    # `SOFTWARE_TOKEN` can only be used as an MFA factor. `EMAIL_OTP`,
    # `SMS_OTP`, and `WEB_AUTHN` can be used as either a first
    # authentication factor or an MFA factor. `WEB_AUTHN` is available as an
    # MFA factor only when passkey MFA is enabled at the user pool level.
    member configured_user_auth_factors : ::Array((AWS::CognitoIdentityProvider::AuthFactorType | ::String)), "ConfiguredUserAuthFactors", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::AuthFactorType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      io << "[REDACTED]"
      io << ", preferred_mfa_setting="
      @preferred_mfa_setting.inspect(io)
      io << ", user_mfa_setting_list="
      @user_mfa_setting_list.inspect(io)
      io << ", configured_user_auth_factors="
      @configured_user_auth_factors.inspect(io)
      io << ">"
    end
  end

  # Represents the request to get the specified user as an administrator.
  class AdminGetUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to get information about the
    # user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the response from the server from the request to get the
  # specified user as an administrator.
  class AdminGetUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The username of the user that you requested.
    member username : ::String, "Username", required: true

    # An array of name-value pairs of user attributes and their values, for
    # example `"email": "testuser@example.com"`.
    member user_attributes : ::Array(AWS::CognitoIdentityProvider::AttributeType), "UserAttributes"

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member user_create_date : ::Time, "UserCreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member user_last_modified_date : ::Time, "UserLastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the user is activated for sign-in.
    member enabled : ::Bool, "Enabled", default: false

    # The user's status. Can be one of the following:
    #
    # - UNCONFIRMED - User has been created but not confirmed.
    # - CONFIRMED - User has been confirmed.
    # - UNKNOWN - User status isn't known.
    # - RESET_REQUIRED - User is confirmed, but the user must request a code
    #   and reset their password before they can sign in.
    # - FORCE_CHANGE_PASSWORD - The user is confirmed and the user can sign
    #   in using a temporary password, but on first sign-in, the user must
    #   change their password to a new value before doing anything else.
    # - EXTERNAL_PROVIDER - The user signed in with a third-party identity
    #   provider.
    member user_status : (AWS::CognitoIdentityProvider::UserStatusType | ::String), "UserStatus", converter: AWS::CognitoIdentityProvider::Converters::UserStatusType

    # *This response parameter is no longer supported.* It provides
    # information only about SMS MFA configurations. It doesn't provide
    # information about time-based one-time password (TOTP) software token
    # MFA configurations. To look up information about either type of MFA
    # configuration, use UserMFASettingList instead.
    member mfa_options : ::Array(AWS::CognitoIdentityProvider::MFAOptionType), "MFAOptions"

    # The user's preferred MFA. Users can prefer SMS message, email message,
    # or TOTP MFA.
    member preferred_mfa_setting : ::String, "PreferredMfaSetting"

    # The MFA options that are activated for the user. The possible values
    # in this list are `SMS_MFA`, `EMAIL_OTP`, and `SOFTWARE_TOKEN_MFA`.
    member user_mfa_setting_list : ::Array(::String), "UserMFASettingList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      io << "[REDACTED]"
      io << ", user_attributes="
      io << "[REDACTED]"
      io << ", user_create_date="
      @user_create_date.inspect(io)
      io << ", user_last_modified_date="
      @user_last_modified_date.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", user_status="
      @user_status.inspect(io)
      io << ", mfa_options="
      @mfa_options.inspect(io)
      io << ", preferred_mfa_setting="
      @preferred_mfa_setting.inspect(io)
      io << ", user_mfa_setting_list="
      @user_mfa_setting_list.inspect(io)
      io << ">"
    end
  end

  # Initiates the authorization request, as an administrator.
  class AdminInitiateAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where the user wants to sign in.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client where the user wants to sign in.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The authentication flow that you want to initiate. Each `AuthFlow` has
    # linked `AuthParameters` that you must submit. The following are some
    # example flows.
    #
    # USER_AUTH
    #
    # The entry point for [choice-based
    # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-selection-sdk.html#authentication-flows-selection-choice)
    # with passwords, one-time passwords, and WebAuthn authenticators.
    # Request a preferred authentication type or review available
    # authentication types. From the offered authentication types, select
    # one in a challenge response and then authenticate with that method in
    # an additional challenge response. To activate this setting, your user
    # pool must be in the [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    #
    # USER_SRP_AUTH
    #
    # Username-password authentication with the Secure Remote Password (SRP)
    # protocol. For more information, see [Use SRP password verification in
    # custom authentication
    # flow](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-authentication-flow.html#Using-SRP-password-verification-in-custom-authentication-flow).
    #
    # REFRESH_TOKEN_AUTH and REFRESH_TOKEN
    #
    # Receive new ID and access tokens when you pass a `REFRESH_TOKEN`
    # parameter with a valid refresh token as the value. For more
    # information, see [Using the refresh
    # token](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-using-the-refresh-token.html).
    #
    # CUSTOM_AUTH
    #
    # Custom authentication with Lambda triggers. For more information, see
    # [Custom authentication challenge Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-challenge.html).
    #
    # ADMIN_USER_PASSWORD_AUTH
    #
    # Server-side username-password authentication with the password sent
    # directly in the request. For more information about client-side and
    # server-side authentication, see [SDK authorization
    # models](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-public-server-side.html).
    member auth_flow : (AWS::CognitoIdentityProvider::AuthFlowType | ::String), "AuthFlow", converter: AWS::CognitoIdentityProvider::Converters::AuthFlowType, required: true

    # The authentication parameters. These are inputs corresponding to the
    # `AuthFlow` that you're invoking.
    #
    # The following are some authentication flows and their parameters. Add
    # a `SECRET_HASH` parameter if your app client has a client secret. Add
    # `DEVICE_KEY` if you want to bypass multi-factor authentication with a
    # remembered device.
    #
    # USER_AUTH
    #
    # - `USERNAME` (required)
    # - `PREFERRED_CHALLENGE`. If you don't provide a value for
    #   `PREFERRED_CHALLENGE`, Amazon Cognito responds with the
    #   `AvailableChallenges` parameter that specifies the available sign-in
    #   methods.
    # - `TARGET_ACR_VALUES`. An optional, space-separated list of the
    #   authentication context class reference (ACR) level URIs that you
    #   want the user to reach. List the levels in priority order, from
    #   highest to lowest. Amazon Cognito attempts the highest-priority
    #   level that the user can satisfy, and falls back through the list.
    #   Amazon Cognito ignores any value that it doesn't recognize. If none
    #   of the requested values are valid, Amazon Cognito returns an error.
    #   Requesting step-up authentication with this parameter requires the
    #   Essentials or Plus feature plan. On a lower feature plan,
    #   AdminInitiateAuth returns a FeatureUnavailableInTierException.
    #   `USERNAME` is required. When you provide an `ACCESS_TOKEN`, you must
    #   also provide `TARGET_ACR_VALUES`. Amazon Cognito returns an error if
    #   you provide an `ACCESS_TOKEN` without `TARGET_ACR_VALUES`. The
    #   `USERNAME` that you provide must match the user that the
    #   `ACCESS_TOKEN` was issued for. For more information about step-up
    #   authentication and how Amazon Cognito handles multi-factor
    #   authentication requirements, see [Step-up authentication with ACR
    #   and
    #   AMR](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-step-up-authentication.html)
    #   in the *Amazon Cognito Developer Guide*.
    # - `MAX_AGE`. An optional integer that sets the maximum number of
    #   seconds allowed since the user last authenticated. If the user's
    #   most recent authentication is older than this value, Amazon Cognito
    #   discards the authentication-methods credit from any access token
    #   that you provide and processes the request as a fresh authentication
    #   toward the target level. The access token itself remains valid.
    #
    # USER_SRP_AUTH
    #
    # - `USERNAME` (required)
    # - `SRP_A` (required)
    #
    # ADMIN_USER_PASSWORD_AUTH
    #
    # - `USERNAME` (required)
    # - `PASSWORD` (required)
    #
    # REFRESH_TOKEN_AUTH/REFRESH_TOKEN
    #
    # - `REFRESH_TOKEN`(required)
    #
    # CUSTOM_AUTH
    #
    # - `USERNAME` (required)
    # - `ChallengeName: SRP_A` (when preceding custom authentication with
    #   SRP authentication)
    # - `SRP_A: (An SRP_A value)` (when preceding custom authentication with
    #   SRP authentication)
    #
    # For more information about `SECRET_HASH`, see [Computing secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    # For information about `DEVICE_KEY`, see [Working with user devices in
    # your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    member auth_parameters : ::Hash(::String, ::String), "AuthParameters"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # The `ClientMetadata` value is passed as input to the functions for
    # only the following triggers:
    #
    # - Pre signup
    # - Pre authentication
    # - User migration
    #
    # This request also invokes the functions for the following triggers,
    # but doesn't pass `ClientMetadata`:
    #
    # - Post authentication
    # - Custom message
    # - Pre token generation
    # - Create auth challenge
    # - Define auth challenge
    # - Custom email sender
    # - Custom SMS sender
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member context_data : AWS::CognitoIdentityProvider::ContextDataType, "ContextData"

    # The optional session ID from a `ConfirmSignUp` API request. You can
    # sign in a user directly from the sign-up process with an `AuthFlow` of
    # `USER_AUTH` and `AuthParameters` of `EMAIL_OTP` or `SMS_OTP`,
    # depending on how your user pool sent the confirmation-code message.
    member session : ::String, "Session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", auth_flow="
      @auth_flow.inspect(io)
      io << ", auth_parameters="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", context_data="
      @context_data.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Initiates the authentication response, as an administrator.
  class AdminInitiateAuthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the challenge that you're responding to with this call.
    # This is returned in the `AdminInitiateAuth` response if you must pass
    # another challenge.
    #
    # Possible challenges include the following:
    #
    # **Note:**
    #
    # All of the following challenges require `USERNAME` and, when the app
    # client has a client secret, `SECRET_HASH` in the parameters. Include a
    # `DEVICE_KEY` for device authentication.
    #
    # - `WEB_AUTHN`: Respond to the challenge with the results of a
    #   successful authentication with a WebAuthn authenticator, or passkey,
    #   as `CREDENTIAL`. Examples of WebAuthn authenticators include
    #   biometric devices and security keys.
    # - `PASSWORD`: Respond with the user's password as `PASSWORD`.
    # - `PASSWORD_SRP`: Respond with the initial SRP secret as `SRP_A`.
    # - `SELECT_CHALLENGE`: Respond with a challenge selection as `ANSWER`.
    #   It must be one of the challenge types in the `AvailableChallenges`
    #   response parameter. Add the parameters of the selected challenge,
    #   for example `USERNAME` and `SMS_OTP`.
    # - `SMS_MFA`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_MFA_CODE`
    # - `EMAIL_MFA`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_MFA_CODE`
    # - `EMAIL_OTP`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_OTP_CODE` .
    # - `SMS_OTP`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_OTP_CODE`.
    # - `PASSWORD_VERIFIER`: Respond with the second stage of SRP secrets as
    #   `PASSWORD_CLAIM_SIGNATURE`, `PASSWORD_CLAIM_SECRET_BLOCK`, and
    #   `TIMESTAMP`.
    # - `CUSTOM_CHALLENGE`: This is returned if your custom authentication
    #   flow determines that the user should pass another challenge before
    #   tokens are issued. The parameters of the challenge are determined by
    #   your Lambda function and issued in the `ChallengeParameters` of a
    #   challenge response.
    # - `DEVICE_SRP_AUTH`: Respond with the initial parameters of device SRP
    #   authentication. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `DEVICE_PASSWORD_VERIFIER`: Respond with `PASSWORD_CLAIM_SIGNATURE`,
    #   `PASSWORD_CLAIM_SECRET_BLOCK`, and `TIMESTAMP` after client-side SRP
    #   calculations. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `NEW_PASSWORD_REQUIRED`: For users who are required to change their
    #   passwords after successful first login. Respond to this challenge
    #   with `NEW_PASSWORD` and any required attributes that Amazon Cognito
    #   returned in the `requiredAttributes` parameter. You can also set
    #   values for attributes that aren't required by your user pool and
    #   that your app client can write. Amazon Cognito only returns this
    #   challenge for users who have temporary passwords. When you create
    #   passwordless users, you must provide values for all required
    #   attributes. In a `NEW_PASSWORD_REQUIRED` challenge response, you
    #   can't modify a required attribute that already has a value. In
    #   `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a
    #   value for any keys that Amazon Cognito returned in the
    #   `requiredAttributes` parameter, then use the
    #   `AdminUpdateUserAttributes` or `UpdateUserAttributes` API operation
    #   to modify the value of any additional attributes.
    # - `MFA_SETUP`: For users who are required to setup an MFA factor
    #   before they can sign in. The MFA types activated for the user pool
    #   will be listed in the challenge parameters `MFAS_CAN_SETUP` value.
    #   To set up time-based one-time password (TOTP) MFA, use the session
    #   returned in this challenge from `InitiateAuth` or
    #   `AdminInitiateAuth` as an input to `AssociateSoftwareToken`. Then,
    #   use the session returned by `VerifySoftwareToken` as an input to
    #   `RespondToAuthChallenge` or `AdminRespondToAuthChallenge` with
    #   challenge name `MFA_SETUP` to complete sign-in. To set up SMS or
    #   email MFA, collect a `phone_number` or `email` attribute for the
    #   user. Then restart the authentication flow with an `InitiateAuth` or
    #   `AdminInitiateAuth` request.
    member challenge_name : (AWS::CognitoIdentityProvider::ChallengeNameType | ::String), "ChallengeName", converter: AWS::CognitoIdentityProvider::Converters::ChallengeNameType

    # The session that must be passed to challenge-response requests. If an
    # `AdminInitiateAuth` or `AdminRespondToAuthChallenge` API request
    # results in another authentication challenge, Amazon Cognito returns a
    # session ID and the parameters of the next challenge. Pass this session
    # ID in the `Session` parameter of `AdminRespondToAuthChallenge`.
    member session : ::String, "Session"

    # The parameters of an authentication challenge. Amazon Cognito returns
    # challenge parameters as a guide to the responses your user or
    # application must provide for the returned `ChallengeName`. Calculate
    # responses to the challenge parameters and pass them in the
    # `ChallengeParameters` of `AdminRespondToAuthChallenge`.
    #
    # All challenges require `USERNAME` and, when the app client has a
    # client secret, `SECRET_HASH`.
    #
    # In SRP challenges, Amazon Cognito returns the `username` attribute in
    # `USER_ID_FOR_SRP` instead of any email address, preferred username, or
    # phone number alias that you might have specified in your
    # `AdminInitiateAuth` request. You must use the username and not an
    # alias in the `ChallengeResponses` of your challenge response.
    member challenge_parameters : ::Hash(::String, ::String), "ChallengeParameters"

    # The outcome of successful authentication. This is only returned if the
    # user pool has no additional challenges to return. If Amazon Cognito
    # returns another challenge, the response includes `ChallengeName`,
    # `ChallengeParameters`, and `Session` so that your user can answer the
    # challenge.
    member authentication_result : AWS::CognitoIdentityProvider::AuthenticationResultType, "AuthenticationResult"

    # This response parameter lists the available authentication challenges
    # that users can select from in [choice-based
    # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-selection-sdk.html#authentication-flows-selection-choice).
    # For example, they might be able to choose between passkey
    # authentication, a one-time password from an SMS message, and a
    # traditional password.
    member available_challenges : ::Array((AWS::CognitoIdentityProvider::ChallengeNameType | ::String)), "AvailableChallenges", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::ChallengeNameType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " challenge_name="
      @challenge_name.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ", challenge_parameters="
      @challenge_parameters.inspect(io)
      io << ", authentication_result="
      io << "[REDACTED]"
      io << ", available_challenges="
      @available_challenges.inspect(io)
      io << ">"
    end
  end

  class AdminLinkProviderForUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to link a federated identity.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The existing user in the user pool that you want to assign to the
    # external IdP user account. This user can be a local (Username +
    # Password) Amazon Cognito user pools user or a federated user (for
    # example, a SAML or Facebook user). If the user doesn't exist, Amazon
    # Cognito generates an exception. Amazon Cognito returns this user when
    # the new user (with the linked IdP attribute) signs in.
    #
    # For a native username + password user, the `ProviderAttributeValue`
    # for the `DestinationUser` should be the username in the user pool. For
    # a federated user, it should be the provider-specific `user_id`.
    #
    # The `ProviderAttributeName` of the `DestinationUser` is ignored.
    #
    # The `ProviderName` should be set to `Cognito` for users in Cognito
    # user pools.
    member destination_user : AWS::CognitoIdentityProvider::ProviderUserIdentifierType, "DestinationUser", required: true

    # **Required.**
    # An external IdP account for a user who doesn't exist yet in the user
    # pool. This user must be a federated user (for example, a SAML or
    # Facebook user), not another native user.
    #
    # If the `SourceUser` is using a federated social IdP, such as Facebook,
    # Google, or Login with Amazon, you must set the `ProviderAttributeName`
    # to `Cognito_Subject`. For social IdPs, the `ProviderName` will be
    # `Facebook`, `Google`, or `LoginWithAmazon`, and Amazon Cognito will
    # automatically parse the Facebook, Google, and Login with Amazon tokens
    # for `id`, `sub`, and `user_id`, respectively. The
    # `ProviderAttributeValue` for the user must be the same value as the
    # `id`, `sub`, or `user_id` value found in the social IdP token.
    #
    # For OIDC, the `ProviderAttributeName` can be any mapped value from a
    # claim in the ID token, or that your app retrieves from the `userInfo`
    # endpoint. For SAML, the `ProviderAttributeName` can be any mapped
    # value from a claim in the SAML assertion.
    #
    # The following additional considerations apply to `SourceUser` for OIDC
    # and SAML providers.
    #
    # - You must map the claim to a user pool attribute in your IdP
    #   configuration, and set the user pool attribute name as the value of
    #   `ProviderAttributeName` in your `AdminLinkProviderForUser` request.
    #   For example, `email`.
    # - When you set `ProviderAttributeName` to `Cognito_Subject`, Amazon
    #   Cognito will automatically parse the default unique identifier found
    #   in the subject from the IdP token.
    member source_user : AWS::CognitoIdentityProvider::ProviderUserIdentifierType, "SourceUser", required: true

    define_shape_methods
  end

  class AdminLinkProviderForUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request to list devices, as an administrator.
  class AdminListDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where the device owner is a user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # The maximum number of devices that you want Amazon Cognito to return
    # in the response.
    member limit : ::Int32, "Limit"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", limit="
      @limit.inspect(io)
      io << ", pagination_token="
      @pagination_token.inspect(io)
      io << ">"
    end
  end

  # Lists the device's response, as an administrator.
  class AdminListDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of devices and their information. Each entry that's returned
    # includes device information, last-accessed and created dates, and the
    # device key.
    member devices : ::Array(AWS::CognitoIdentityProvider::DeviceType), "Devices"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " devices="
      io << "[REDACTED]"
      io << ", pagination_token="
      @pagination_token.inspect(io)
      io << ">"
    end
  end

  class AdminListGroupsForUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The ID of the user pool where you want to view a user's groups.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The maximum number of groups that you want Amazon Cognito to return in
    # the response.
    member limit : ::Int32, "Limit"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      io << "[REDACTED]"
      io << ", user_pool_id="
      @user_pool_id.inspect(io)
      io << ", limit="
      @limit.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class AdminListGroupsForUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of groups and information about them.
    member groups : ::Array(AWS::CognitoIdentityProvider::GroupType), "Groups"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class AdminListUserAuthEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Id of the user pool that contains the user profile with the logged
    # events.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # The maximum number of authentication events to return. Returns 60
    # events if you set `MaxResults` to 0, or if you don't include a
    # `MaxResults` parameter.
    member max_results : ::Int32, "MaxResults"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class AdminListUserAuthEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response object. It includes the `EventID`, `EventType`,
    # `CreationDate`, `EventRisk`, and `EventResponse`.
    member auth_events : ::Array(AWS::CognitoIdentityProvider::AuthEventType), "AuthEvents"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class AdminListUserSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The username of the user whose sessions you want to list.
    member username : ::String, "Username", required: true

    # A pagination token that Amazon Cognito returned in a previous
    # response. Use this value to retrieve the next page of results if a
    # `NextToken` was included in a prior response.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class AdminListUserSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the user's active sessions. Each element describes one token
    # session or SSO session.
    member sessions : ::Array(AWS::CognitoIdentityProvider::SessionDescriptionType), "Sessions"

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sessions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class AdminRemoveUserFromGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the group and the user that you
    # want to remove.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The name of the group that you want to remove the user from, for
    # example `MyTestGroup`.
    member group_name : ::String, "GroupName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", group_name="
      @group_name.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AdminResetUserPasswordMessageActionType, AdminResetUserPasswordMessageActionType,
    {Send, "SEND", ""},
    {Suppress, "SUPPRESS", ""},
  )

  # Represents the request to reset a user's password as an administrator.
  class AdminResetUserPasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to reset the user's password.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    # Set to `SUPPRESS` to suppress sending the password-reset message. Set
    # to `SEND`, or omit this parameter, to send the user a message with a
    # password-reset code. You can specify only one value.
    member message_action : (AWS::CognitoIdentityProvider::AdminResetUserPasswordMessageActionType | ::String), "MessageAction", converter: AWS::CognitoIdentityProvider::Converters::AdminResetUserPasswordMessageActionType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ", message_action="
      @message_action.inspect(io)
      io << ">"
    end
  end

  # Represents the response from the server to reset a user password as an
  # administrator.
  class AdminResetUserPasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request to respond to the authentication challenge, as an
  # administrator.
  class AdminRespondToAuthChallengeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to respond to an authentication
    # challenge.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client where you initiated sign-in.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The name of the challenge that you are responding to.
    #
    # Possible challenges include the following:
    #
    # **Note:**
    #
    # All of the following challenges require `USERNAME` and, when the app
    # client has a client secret, `SECRET_HASH` in the parameters. Include a
    # `DEVICE_KEY` for device authentication.
    #
    # - `WEB_AUTHN`: Respond to the challenge with the results of a
    #   successful authentication with a WebAuthn authenticator, or passkey,
    #   as `CREDENTIAL`. Examples of WebAuthn authenticators include
    #   biometric devices and security keys.
    # - `PASSWORD`: Respond with the user's password as `PASSWORD`.
    # - `PASSWORD_SRP`: Respond with the initial SRP secret as `SRP_A`.
    # - `SELECT_CHALLENGE`: Respond with a challenge selection as `ANSWER`.
    #   It must be one of the challenge types in the `AvailableChallenges`
    #   response parameter. Add the parameters of the selected challenge,
    #   for example `USERNAME` and `SMS_OTP`.
    # - `SMS_MFA`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_MFA_CODE`
    # - `EMAIL_MFA`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_MFA_CODE`
    # - `EMAIL_OTP`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_OTP_CODE` .
    # - `SMS_OTP`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_OTP_CODE`.
    # - `PASSWORD_VERIFIER`: Respond with the second stage of SRP secrets as
    #   `PASSWORD_CLAIM_SIGNATURE`, `PASSWORD_CLAIM_SECRET_BLOCK`, and
    #   `TIMESTAMP`.
    # - `CUSTOM_CHALLENGE`: This is returned if your custom authentication
    #   flow determines that the user should pass another challenge before
    #   tokens are issued. The parameters of the challenge are determined by
    #   your Lambda function and issued in the `ChallengeParameters` of a
    #   challenge response.
    # - `DEVICE_SRP_AUTH`: Respond with the initial parameters of device SRP
    #   authentication. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `DEVICE_PASSWORD_VERIFIER`: Respond with `PASSWORD_CLAIM_SIGNATURE`,
    #   `PASSWORD_CLAIM_SECRET_BLOCK`, and `TIMESTAMP` after client-side SRP
    #   calculations. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `NEW_PASSWORD_REQUIRED`: For users who are required to change their
    #   passwords after successful first login. Respond to this challenge
    #   with `NEW_PASSWORD` and any required attributes that Amazon Cognito
    #   returned in the `requiredAttributes` parameter. You can also set
    #   values for attributes that aren't required by your user pool and
    #   that your app client can write. Amazon Cognito only returns this
    #   challenge for users who have temporary passwords. When you create
    #   passwordless users, you must provide values for all required
    #   attributes. In a `NEW_PASSWORD_REQUIRED` challenge response, you
    #   can't modify a required attribute that already has a value. In
    #   `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a
    #   value for any keys that Amazon Cognito returned in the
    #   `requiredAttributes` parameter, then use the
    #   `AdminUpdateUserAttributes` or `UpdateUserAttributes` API operation
    #   to modify the value of any additional attributes.
    # - `MFA_SETUP`: For users who are required to setup an MFA factor
    #   before they can sign in. The MFA types activated for the user pool
    #   will be listed in the challenge parameters `MFAS_CAN_SETUP` value.
    #   To set up time-based one-time password (TOTP) MFA, use the session
    #   returned in this challenge from `InitiateAuth` or
    #   `AdminInitiateAuth` as an input to `AssociateSoftwareToken`. Then,
    #   use the session returned by `VerifySoftwareToken` as an input to
    #   `RespondToAuthChallenge` or `AdminRespondToAuthChallenge` with
    #   challenge name `MFA_SETUP` to complete sign-in. To set up SMS or
    #   email MFA, collect a `phone_number` or `email` attribute for the
    #   user. Then restart the authentication flow with an `InitiateAuth` or
    #   `AdminInitiateAuth` request.
    member challenge_name : (AWS::CognitoIdentityProvider::ChallengeNameType | ::String), "ChallengeName", converter: AWS::CognitoIdentityProvider::Converters::ChallengeNameType, required: true

    # The responses to the challenge that you received in the previous
    # request. Each challenge has its own required response parameters. The
    # following examples are partial JSON request bodies that highlight
    # challenge-response parameters.
    #
    # **Important:**
    #
    # You must provide a SECRET_HASH parameter in all challenge responses to
    # an app client that has a client secret. Include a `DEVICE_KEY` for
    # device authentication.
    #
    # SELECT_CHALLENGE
    #
    # `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    # "USERNAME": "[username]", "ANSWER": "[Challenge name]"}`
    #
    # Available challenges are `PASSWORD`, `PASSWORD_SRP`, `EMAIL_OTP`,
    # `SMS_OTP`, and `WEB_AUTHN`.
    #
    # Complete authentication in the `SELECT_CHALLENGE` response for
    # `PASSWORD`, `PASSWORD_SRP`, and `WEB_AUTHN`:
    #
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "WEB_AUTHN", "USERNAME": "[username]", "CREDENTIAL":
    #   "[AuthenticationResponseJSON]"}` See
    #   [AuthenticationResponseJSON](https://www.w3.org/TR/WebAuthn-3/#dictdef-authenticationresponsejson).
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "PASSWORD", "USERNAME": "[username]", "PASSWORD":
    #   "[password]"}`
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "PASSWORD_SRP", "USERNAME": "[username]", "SRP_A":
    #   "[SRP_A]"}`
    #
    # For `SMS_OTP` and `EMAIL_OTP`, respond with the username and answer.
    # Your user pool will send a code for the user to submit in the next
    # challenge response.
    #
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "SMS_OTP", "USERNAME": "[username]"}`
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "EMAIL_OTP", "USERNAME": "[username]"}`
    #
    # WEB_AUTHN
    #
    # `"ChallengeName": "WEB_AUTHN", "ChallengeResponses": { "USERNAME":
    # "[username]", "CREDENTIAL": "[AuthenticationResponseJSON]"}`
    #
    # See
    # [AuthenticationResponseJSON](https://www.w3.org/TR/WebAuthn-3/#dictdef-authenticationresponsejson).
    #
    # PASSWORD
    #
    # `"ChallengeName": "PASSWORD", "ChallengeResponses": { "USERNAME":
    # "[username]", "PASSWORD": "[password]"}`
    #
    # PASSWORD_SRP
    #
    # `"ChallengeName": "PASSWORD_SRP", "ChallengeResponses": { "USERNAME":
    # "[username]", "SRP_A": "[SRP_A]"}`
    #
    # SMS_OTP
    #
    # `"ChallengeName": "SMS_OTP", "ChallengeResponses": {"SMS_OTP_CODE":
    # "[code]", "USERNAME": "[username]"}`
    #
    # EMAIL_OTP
    #
    # `"ChallengeName": "EMAIL_OTP", "ChallengeResponses":
    # {"EMAIL_OTP_CODE": "[code]", "USERNAME": "[username]"}`
    #
    # SMS_MFA
    #
    # `"ChallengeName": "SMS_MFA", "ChallengeResponses": {"SMS_MFA_CODE":
    # "[code]", "USERNAME": "[username]"}`
    #
    # PASSWORD_VERIFIER
    #
    # This challenge response is part of the SRP flow. Amazon Cognito
    # requires that your application respond to this challenge within a few
    # seconds. When the response time exceeds this period, your user pool
    # returns a `NotAuthorizedException` error.
    #
    # `"ChallengeName": "PASSWORD_VERIFIER", "ChallengeResponses":
    # {"PASSWORD_CLAIM_SIGNATURE": "[claim_signature]",
    # "PASSWORD_CLAIM_SECRET_BLOCK": "[secret_block]", "TIMESTAMP":
    # [timestamp], "USERNAME": "[username]"}`
    #
    # CUSTOM_CHALLENGE
    #
    # `"ChallengeName": "CUSTOM_CHALLENGE", "ChallengeResponses":
    # {"USERNAME": "[username]", "ANSWER": "[challenge_answer]"}`
    #
    # NEW_PASSWORD_REQUIRED
    #
    # `"ChallengeName": "NEW_PASSWORD_REQUIRED", "ChallengeResponses":
    # {"NEW_PASSWORD": "[new_password]", "USERNAME": "[username]"}`
    #
    # To set any required attributes that `InitiateAuth` returned in an
    # `requiredAttributes` parameter, add
    # `"userAttributes.[attribute_name]": "[attribute_value]"`. This
    # parameter can also set values for writable attributes that aren't
    # required by your user pool.
    #
    # **Note:**
    #
    # In a `NEW_PASSWORD_REQUIRED` challenge response, you can't modify a
    # required attribute that already has a value. In
    # `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a value
    # for any keys that Amazon Cognito returned in the `requiredAttributes`
    # parameter, then use the `AdminUpdateUserAttributes` or
    # `UpdateUserAttributes` API operation to modify the value of any
    # additional attributes.
    #
    # SOFTWARE_TOKEN_MFA
    #
    # `"ChallengeName": "SOFTWARE_TOKEN_MFA", "ChallengeResponses":
    # {"USERNAME": "[username]", "SOFTWARE_TOKEN_MFA_CODE":
    # [authenticator_code]}`
    #
    # DEVICE_SRP_AUTH
    #
    # `"ChallengeName": "DEVICE_SRP_AUTH", "ChallengeResponses":
    # {"USERNAME": "[username]", "DEVICE_KEY": "[device_key]", "SRP_A":
    # "[srp_a]"}`
    #
    # DEVICE_PASSWORD_VERIFIER
    #
    # `"ChallengeName": "DEVICE_PASSWORD_VERIFIER", "ChallengeResponses":
    # {"DEVICE_KEY": "[device_key]", "PASSWORD_CLAIM_SIGNATURE":
    # "[claim_signature]", "PASSWORD_CLAIM_SECRET_BLOCK": "[secret_block]",
    # "TIMESTAMP": [timestamp], "USERNAME": "[username]"}`
    #
    # MFA_SETUP
    #
    # `"ChallengeName": "MFA_SETUP", "ChallengeResponses": {"USERNAME":
    # "[username]"}, "SESSION": "[Session ID from VerifySoftwareToken]"`
    #
    # SELECT_MFA_TYPE
    #
    # `"ChallengeName": "SELECT_MFA_TYPE", "ChallengeResponses":
    # {"USERNAME": "[username]", "ANSWER":
    # "[SMS_MFA|EMAIL_MFA|SOFTWARE_TOKEN_MFA]"}`
    #
    # For more information about `SECRET_HASH`, see [Computing secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    # For information about `DEVICE_KEY`, see [Working with user devices in
    # your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    member challenge_responses : ::Hash(::String, ::String), "ChallengeResponses"

    # The session identifier that maintains the state of authentication
    # requests and challenge responses. If an `AdminInitiateAuth` or
    # `AdminRespondToAuthChallenge` API request results in a determination
    # that your application must pass another challenge, Amazon Cognito
    # returns a session with other challenge parameters. Send this session
    # identifier, unmodified, to the next `AdminRespondToAuthChallenge`
    # request.
    member session : ::String, "Session"

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member context_data : AWS::CognitoIdentityProvider::ContextDataType, "ContextData"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", challenge_name="
      @challenge_name.inspect(io)
      io << ", challenge_responses="
      io << "[REDACTED]"
      io << ", session="
      io << "[REDACTED]"
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", context_data="
      @context_data.inspect(io)
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # Responds to the authentication challenge, as an administrator.
  class AdminRespondToAuthChallengeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the next challenge that you must respond to.
    #
    # Possible challenges include the following:
    #
    # **Note:**
    #
    # All of the following challenges require `USERNAME` and, when the app
    # client has a client secret, `SECRET_HASH` in the parameters. Include a
    # `DEVICE_KEY` for device authentication.
    #
    # - `WEB_AUTHN`: Respond to the challenge with the results of a
    #   successful authentication with a WebAuthn authenticator, or passkey,
    #   as `CREDENTIAL`. Examples of WebAuthn authenticators include
    #   biometric devices and security keys.
    # - `PASSWORD`: Respond with the user's password as `PASSWORD`.
    # - `PASSWORD_SRP`: Respond with the initial SRP secret as `SRP_A`.
    # - `SELECT_CHALLENGE`: Respond with a challenge selection as `ANSWER`.
    #   It must be one of the challenge types in the `AvailableChallenges`
    #   response parameter. Add the parameters of the selected challenge,
    #   for example `USERNAME` and `SMS_OTP`.
    # - `SMS_MFA`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_MFA_CODE`
    # - `EMAIL_MFA`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_MFA_CODE`
    # - `EMAIL_OTP`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_OTP_CODE` .
    # - `SMS_OTP`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_OTP_CODE`.
    # - `PASSWORD_VERIFIER`: Respond with the second stage of SRP secrets as
    #   `PASSWORD_CLAIM_SIGNATURE`, `PASSWORD_CLAIM_SECRET_BLOCK`, and
    #   `TIMESTAMP`.
    # - `CUSTOM_CHALLENGE`: This is returned if your custom authentication
    #   flow determines that the user should pass another challenge before
    #   tokens are issued. The parameters of the challenge are determined by
    #   your Lambda function and issued in the `ChallengeParameters` of a
    #   challenge response.
    # - `DEVICE_SRP_AUTH`: Respond with the initial parameters of device SRP
    #   authentication. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `DEVICE_PASSWORD_VERIFIER`: Respond with `PASSWORD_CLAIM_SIGNATURE`,
    #   `PASSWORD_CLAIM_SECRET_BLOCK`, and `TIMESTAMP` after client-side SRP
    #   calculations. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `NEW_PASSWORD_REQUIRED`: For users who are required to change their
    #   passwords after successful first login. Respond to this challenge
    #   with `NEW_PASSWORD` and any required attributes that Amazon Cognito
    #   returned in the `requiredAttributes` parameter. You can also set
    #   values for attributes that aren't required by your user pool and
    #   that your app client can write. Amazon Cognito only returns this
    #   challenge for users who have temporary passwords. When you create
    #   passwordless users, you must provide values for all required
    #   attributes. In a `NEW_PASSWORD_REQUIRED` challenge response, you
    #   can't modify a required attribute that already has a value. In
    #   `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a
    #   value for any keys that Amazon Cognito returned in the
    #   `requiredAttributes` parameter, then use the
    #   `AdminUpdateUserAttributes` or `UpdateUserAttributes` API operation
    #   to modify the value of any additional attributes.
    # - `MFA_SETUP`: For users who are required to setup an MFA factor
    #   before they can sign in. The MFA types activated for the user pool
    #   will be listed in the challenge parameters `MFAS_CAN_SETUP` value.
    #   To set up time-based one-time password (TOTP) MFA, use the session
    #   returned in this challenge from `InitiateAuth` or
    #   `AdminInitiateAuth` as an input to `AssociateSoftwareToken`. Then,
    #   use the session returned by `VerifySoftwareToken` as an input to
    #   `RespondToAuthChallenge` or `AdminRespondToAuthChallenge` with
    #   challenge name `MFA_SETUP` to complete sign-in. To set up SMS or
    #   email MFA, collect a `phone_number` or `email` attribute for the
    #   user. Then restart the authentication flow with an `InitiateAuth` or
    #   `AdminInitiateAuth` request.
    member challenge_name : (AWS::CognitoIdentityProvider::ChallengeNameType | ::String), "ChallengeName", converter: AWS::CognitoIdentityProvider::Converters::ChallengeNameType

    # The session identifier that maintains the state of authentication
    # requests and challenge responses. If an `AdminInitiateAuth` or
    # `AdminRespondToAuthChallenge` API request results in a determination
    # that your application must pass another challenge, Amazon Cognito
    # returns a session with other challenge parameters. Send this session
    # identifier, unmodified, to the next `AdminRespondToAuthChallenge`
    # request.
    member session : ::String, "Session"

    # The parameters that define your response to the next challenge.
    member challenge_parameters : ::Hash(::String, ::String), "ChallengeParameters"

    # The outcome of a successful authentication process. After your
    # application has passed all challenges, Amazon Cognito returns an
    # `AuthenticationResult` with the JSON web tokens (JWTs) that indicate
    # successful sign-in.
    member authentication_result : AWS::CognitoIdentityProvider::AuthenticationResultType, "AuthenticationResult"

    # This response parameter lists the available authentication challenges
    # that users can select from in [choice-based
    # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-selection-sdk.html#authentication-flows-selection-choice).
    # For example, they might be able to choose between passkey
    # authentication, a one-time password from an SMS message, and a
    # traditional password.
    member available_challenges : ::Array((AWS::CognitoIdentityProvider::ChallengeNameType | ::String)), "AvailableChallenges", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::ChallengeNameType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " challenge_name="
      @challenge_name.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ", challenge_parameters="
      @challenge_parameters.inspect(io)
      io << ", authentication_result="
      io << "[REDACTED]"
      io << ", available_challenges="
      @available_challenges.inspect(io)
      io << ">"
    end
  end

  class AdminRevokeUserSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the session.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The username of the user who owns the session. The username must match
    # the user associated with the `SessionId`, to confirm they are the
    # intended target user.
    member username : ::String, "Username", required: true

    # **Required.**
    # The ID of the session to revoke. This is a 28-character string of
    # lowercase letters and digits, prefixed with `tkn` for a token session
    # or `sso` for an SSO session.
    member session_id : ::String, "SessionId", required: true

    # Specifies whether to also revoke the sessions that are linked to the
    # targeted session. `NONE`, the default, revokes only the targeted
    # session. `LINKED` also revokes the directly linked session or
    # sessions, interpreted relative to the type of the targeted session:
    # revoking a token session also revokes the parent SSO session it came
    # through, and revoking an SSO session also revokes the token sessions
    # that came through it. The set of linked sessions is eventually
    # consistent, so associated sessions are typically revoked within a few
    # seconds.
    member revoke_associated_sessions : (AWS::CognitoIdentityProvider::RevokeAssociatedSessionsType | ::String), "RevokeAssociatedSessions", converter: AWS::CognitoIdentityProvider::Converters::RevokeAssociatedSessionsType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", revoke_associated_sessions="
      @revoke_associated_sessions.inspect(io)
      io << ">"
    end
  end

  class AdminRevokeUserSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AdminSetUserMFAPreferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # User preferences for SMS message MFA. Activates or deactivates SMS MFA
    # and sets it as the preferred MFA method when multiple methods are
    # available.
    member sms_mfa_settings : AWS::CognitoIdentityProvider::SMSMfaSettingsType, "SMSMfaSettings"

    # User preferences for time-based one-time password (TOTP) MFA.
    # Activates or deactivates TOTP MFA and sets it as the preferred MFA
    # method when multiple methods are available.
    member software_token_mfa_settings : AWS::CognitoIdentityProvider::SoftwareTokenMfaSettingsType, "SoftwareTokenMfaSettings"

    # User preferences for email message MFA. Activates or deactivates email
    # MFA and sets it as the preferred MFA method when multiple methods are
    # available. To activate this setting, your user pool must be in the
    # [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member email_mfa_settings : AWS::CognitoIdentityProvider::EmailMfaSettingsType, "EmailMfaSettings"

    # User preferences for passkey MFA. Activates or deactivates passkey MFA
    # for the user. When activated, passkey authentication requires user
    # verification, and passkey sign-in is available when MFA is required.
    # To activate this setting, the `FactorConfiguration` of your user pool
    # `WebAuthnConfiguration` must be `MULTI_FACTOR_WITH_USER_VERIFICATION`.
    # To activate this setting, your user pool must be in the [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member web_authn_mfa_settings : AWS::CognitoIdentityProvider::WebAuthnMfaSettingsType, "WebAuthnMfaSettings"

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The ID of the user pool where you want to set a user's MFA
    # preferences.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sms_mfa_settings="
      @sms_mfa_settings.inspect(io)
      io << ", software_token_mfa_settings="
      @software_token_mfa_settings.inspect(io)
      io << ", email_mfa_settings="
      @email_mfa_settings.inspect(io)
      io << ", web_authn_mfa_settings="
      @web_authn_mfa_settings.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", user_pool_id="
      @user_pool_id.inspect(io)
      io << ">"
    end
  end

  class AdminSetUserMFAPreferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AdminSetUserPasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to set the user's password.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The new temporary or permanent password that you want to set for the
    # user. You can't remove the password for a user who already has a
    # password so that they can only sign in with passwordless methods. In
    # this scenario, you must create a new user without a password.
    member password : ::String, "Password", required: true

    # Set to `true` to set a password that the user can immediately sign in
    # with. Set to `false` to set a temporary password that the user must
    # change on their next sign-in.
    member permanent : ::Bool, "Permanent"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", permanent="
      @permanent.inspect(io)
      io << ">"
    end
  end

  class AdminSetUserPasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # You can use this parameter to set an MFA configuration that uses the SMS
  # delivery medium.
  class AdminSetUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the user whose options you're
    # setting.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # You can use this parameter only to set an SMS configuration that uses
    # SMS for delivery.
    member mfa_options : ::Array(AWS::CognitoIdentityProvider::MFAOptionType), "MFAOptions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", mfa_options="
      @mfa_options.inspect(io)
      io << ">"
    end
  end

  # Represents the response from the server to set user settings as an
  # administrator.
  class AdminSetUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AdminUpdateAuthEventFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to submit authentication-event
    # feedback.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The ID of the threat protection authentication event that you want to
    # update.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # Your feedback to the authentication event. When you provide a
    # `FeedbackValue` value of `valid`, you tell Amazon Cognito that you
    # trust a user session where Amazon Cognito has evaluated some level of
    # risk. When you provide a `FeedbackValue` value of `invalid`, you tell
    # Amazon Cognito that you don't trust a user session, or you don't
    # believe that Amazon Cognito evaluated a high-enough risk level.
    member feedback_value : (AWS::CognitoIdentityProvider::FeedbackValueType | ::String), "FeedbackValue", converter: AWS::CognitoIdentityProvider::Converters::FeedbackValueType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", event_id="
      @event_id.inspect(io)
      io << ", feedback_value="
      @feedback_value.inspect(io)
      io << ">"
    end
  end

  class AdminUpdateAuthEventFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request to update the device status, as an administrator.
  class AdminUpdateDeviceStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to change a user's device
    # status.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The unique identifier, or device key, of the device that you want to
    # update the status for.
    member device_key : ::String, "DeviceKey", required: true

    # To enable device authentication with the specified device, set to
    # `remembered`.To disable, set to `not_remembered`.
    member device_remembered_status : (AWS::CognitoIdentityProvider::DeviceRememberedStatusType | ::String), "DeviceRememberedStatus", converter: AWS::CognitoIdentityProvider::Converters::DeviceRememberedStatusType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", device_key="
      @device_key.inspect(io)
      io << ", device_remembered_status="
      @device_remembered_status.inspect(io)
      io << ">"
    end
  end

  # The status response to the request to update the device, as an
  # administrator.
  class AdminUpdateDeviceStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request to update the user's attributes as an
  # administrator.
  class AdminUpdateUserAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to update user attributes.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # An array of name-value pairs representing user attributes.
    #
    # For custom attributes, you must prepend the `custom:` prefix to the
    # attribute name.
    #
    # If your user pool requires verification before Amazon Cognito updates
    # an attribute value that you specify in this request, Amazon Cognito
    # doesn’t immediately update the value of that attribute. After your
    # user receives and responds to a verification message to verify the new
    # value, Amazon Cognito updates the attribute value. Your user can sign
    # in and receive messages with the original attribute value until they
    # verify the new value.
    #
    # To skip the verification message and update the value of an attribute
    # that requires verification in the same API request, include the
    # `email_verified` or `phone_number_verified` attribute, with a value of
    # `true`. If you set the `email_verified` or `phone_number_verified`
    # value for an `email` or `phone_number` attribute that requires
    # verification to `true`, Amazon Cognito doesn’t send a verification
    # message to your user.
    member user_attributes : ::Array(AWS::CognitoIdentityProvider::AttributeType), "UserAttributes", required: true

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", user_attributes="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # Represents the response from the server for the request to update user
  # attributes as an administrator.
  class AdminUpdateUserAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request to sign out of all devices, as an administrator.
  class AdminUserGlobalSignOutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to sign out a user.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The global sign-out response, as an administrator.
  class AdminUserGlobalSignOutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Threat protection configuration options for additional authentication
  # types in your user pool, including custom authentication.
  class AdvancedSecurityAdditionalFlowsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The operating mode of threat protection in custom authentication with
    # [Custom authentication challenge Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-challenge.html).
    member custom_auth_mode : (AWS::CognitoIdentityProvider::AdvancedSecurityEnabledModeType | ::String), "CustomAuthMode", converter: AWS::CognitoIdentityProvider::Converters::AdvancedSecurityEnabledModeType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AdvancedSecurityEnabledModeType, AdvancedSecurityEnabledModeType,
    {Audit, "AUDIT", ""},
    {Enforced, "ENFORCED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AdvancedSecurityModeType, AdvancedSecurityModeType,
    {Off, "OFF", ""},
    {Audit, "AUDIT", ""},
    {Enforced, "ENFORCED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AliasAttributeType, AliasAttributeType,
    {PhoneNumber, "phone_number", ""},
    {Email, "email", ""},
    {PreferredUsername, "preferred_username", ""},
  )

  struct AliasExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that Amazon Cognito sends to the user when the value of an
    # alias attribute is already linked to another user profile.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user tries to confirm the account with
  # an email address or phone number that has already been supplied as an
  # alias for a different user profile. This exception indicates that an
  # account with this email address or phone already exists in a user pool
  # that you've configured to use email address or phone number as a sign-in
  # alias.
  class AliasExistsException < ServiceError
    json_error AliasExistsExceptionPayload, message: message, message_key: "message"
  end

  # The settings for Amazon Pinpoint analytics configuration. With an
  # analytics configuration, your application can collect user-activity
  # metrics for user notifications with a Amazon Pinpoint campaign.
  #
  # Amazon Pinpoint isn't available in all Amazon Web Services Regions. For
  # a list of available Regions, see [Amazon Cognito and Amazon Pinpoint
  # Region
  # availability](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-pinpoint-integration.html#cognito-user-pools-find-region-mappings).
  class AnalyticsConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Your Amazon Pinpoint project ID.
    member application_id : ::String, "ApplicationId"

    # The Amazon Resource Name (ARN) of an Amazon Pinpoint project that you
    # want to connect to your user pool app client. Amazon Cognito publishes
    # events to the Amazon Pinpoint project that `ApplicationArn` declares.
    # You can also configure your application to pass an endpoint ID in the
    # `AnalyticsMetadata` parameter of sign-in operations. The endpoint ID
    # is information about the destination for push notifications
    member application_arn : ::String, "ApplicationArn"

    # The ARN of an Identity and Access Management role that has the
    # permissions required for Amazon Cognito to publish events to Amazon
    # Pinpoint analytics.
    member role_arn : ::String, "RoleArn"

    # The [external
    # ID](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html)
    # of the role that Amazon Cognito assumes to send analytics data to
    # Amazon Pinpoint.
    member external_id : ::String, "ExternalId"

    # If `UserDataShared` is `true`, Amazon Cognito includes user data in
    # the events that it publishes to Amazon Pinpoint analytics.
    member user_data_shared : ::Bool, "UserDataShared", default: false

    define_shape_methods
  end

  # Information that your application adds to authentication requests.
  # Applies an endpoint ID to the analytics data that your user pool sends
  # to Amazon Pinpoint.
  #
  # An endpoint ID uniquely identifies a mobile device, email address or
  # phone number that can receive messages from Amazon Pinpoint analytics.
  # For more information about Amazon Web Services Regions that can contain
  # Amazon Pinpoint resources for use with Amazon Cognito user pools, see
  # [Using Amazon Pinpoint analytics with Amazon Cognito user
  # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-pinpoint-integration.html).
  class AnalyticsMetadataType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint ID. Information that you want to pass to Amazon Pinpoint
    # about where to send notifications.
    member analytics_endpoint_id : ::String, "AnalyticsEndpointId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AssetCategoryType, AssetCategoryType,
    {FaviconIco, "FAVICON_ICO", ""},
    {FaviconSvg, "FAVICON_SVG", ""},
    {EmailGraphic, "EMAIL_GRAPHIC", ""},
    {SmsGraphic, "SMS_GRAPHIC", ""},
    {AuthAppGraphic, "AUTH_APP_GRAPHIC", ""},
    {PasswordGraphic, "PASSWORD_GRAPHIC", ""},
    {PasskeyGraphic, "PASSKEY_GRAPHIC", ""},
    {PageHeaderLogo, "PAGE_HEADER_LOGO", ""},
    {PageHeaderBackground, "PAGE_HEADER_BACKGROUND", ""},
    {PageFooterLogo, "PAGE_FOOTER_LOGO", ""},
    {PageFooterBackground, "PAGE_FOOTER_BACKGROUND", ""},
    {PageBackground, "PAGE_BACKGROUND", ""},
    {FormBackground, "FORM_BACKGROUND", ""},
    {FormLogo, "FORM_LOGO", ""},
    {IdpButtonIcon, "IDP_BUTTON_ICON", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AssetExtensionType, AssetExtensionType,
    {Ico, "ICO", ""},
    {Jpeg, "JPEG", ""},
    {Png, "PNG", ""},
    {Svg, "SVG", ""},
    {Webp, "WEBP", ""},
  )

  # An image file from a managed login branding style in a user pool.
  class AssetType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category that the image corresponds to in your managed login
    # configuration. Managed login has asset categories for different types
    # of logos, backgrounds, and icons.
    member category : (AWS::CognitoIdentityProvider::AssetCategoryType | ::String), "Category", converter: AWS::CognitoIdentityProvider::Converters::AssetCategoryType, required: true

    # **Required.**
    # The display-mode target of the asset: light, dark, or
    # browser-adaptive. For example, Amazon Cognito displays a dark-mode
    # image only when the browser or application is in dark mode, but
    # displays a browser-adaptive file in all contexts.
    member color_mode : (AWS::CognitoIdentityProvider::ColorSchemeModeType | ::String), "ColorMode", converter: AWS::CognitoIdentityProvider::Converters::ColorSchemeModeType, required: true

    # **Required.**
    # The file type of the image file.
    member extension : (AWS::CognitoIdentityProvider::AssetExtensionType | ::String), "Extension", converter: AWS::CognitoIdentityProvider::Converters::AssetExtensionType, required: true

    # The image file, in Base64-encoded binary.
    member bytes : ::Bytes, "Bytes", converter: AWS::JSON::Base64Converter

    # The ID of the asset.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  class AssociateManagedLoginBrandingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the branding style and the app
    # client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the branding style that you want the app client to display.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId", required: true

    # **Required.**
    # The ID of the app client that you want to display the requested
    # branding style. Must be an app client in the requested user pool.
    member client_id : ::String, "ClientId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", managed_login_branding_id="
      @managed_login_branding_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateManagedLoginBrandingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the assignment between the branding style and the app
    # client.
    member managed_login_branding_association : AWS::CognitoIdentityProvider::ManagedLoginBrandingAssociationType, "ManagedLoginBrandingAssociation", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " managed_login_branding_association="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateSoftwareTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    #
    # You can provide either an access token or a session ID in the request.
    member access_token : ::String, "AccessToken"

    # The session identifier that maintains the state of authentication
    # requests and challenge responses. In `AssociateSoftwareToken`, this is
    # the session ID from a successful sign-in. You can provide either an
    # access token or a session ID in the request.
    member session : ::String, "Session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateSoftwareTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique generated shared secret code that is used by the TOTP
    # algorithm to generate a one-time code.
    member secret_code : ::String, "SecretCode"

    # The session identifier that maintains the state of authentication
    # requests and challenge responses.
    member session : ::String, "Session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " secret_code="
      io << "[REDACTED]"
      io << ", session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the terms documents and the app
    # client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the terms documents that you want the app client to display.
    member terms_id : ::String, "TermsId", required: true

    # **Required.**
    # The ID of the app client that you want to display the requested terms
    # documents. Must be an app client in the requested user pool.
    member client_id : ::String, "ClientId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", terms_id="
      @terms_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateTermsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the assignment between the terms documents and the app
    # client.
    member terms_association : AWS::CognitoIdentityProvider::TermsAssociationType, "TermsAssociation", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " terms_association="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AttributeDataType, AttributeDataType,
    {String, "String", ""},
    {Number, "Number", ""},
    {Datetime, "DateTime", ""},
    {Boolean, "Boolean", ""},
  )

  # The name and value of a user attribute.
  class AttributeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute, for example `email` or `custom:department`.
    #
    # In some older user pools, the regex pattern for acceptable values of
    # this parameter is `[\p{L}\p{M}\p{S}\p{N}\p{P}]+`. Older pools will
    # eventually be updated to use the new pattern. Affected user pools are
    # those created before May 2024 in US East (N. Virginia), US East
    # (Ohio), US West (N. California), US West (Oregon), Asia Pacific
    # (Mumbai), Asia Pacific (Tokyo), Asia Pacific (Seoul), Asia Pacific
    # (Singapore), Asia Pacific (Sydney), Canada (Central), Europe
    # (Frankfurt), Europe (Ireland), Europe (London), Europe (Paris), Europe
    # (Stockholm), Middle East (Bahrain), and South America (São Paulo).
    member name : ::String, "Name", required: true

    # The value of the attribute.
    member value : ::String, "Value"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One authentication event that Amazon Cognito logged in a user pool with
  # threat protection active. Contains user and device metadata and a risk
  # assessment from your user pool.
  class AuthEventType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event ID.
    member event_id : ::String, "EventId"

    # The type of authentication event.
    member event_type : (AWS::CognitoIdentityProvider::EventType | ::String), "EventType", converter: AWS::CognitoIdentityProvider::Converters::EventType

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The event response.
    member event_response : (AWS::CognitoIdentityProvider::EventResponseType | ::String), "EventResponse", converter: AWS::CognitoIdentityProvider::Converters::EventResponseType

    # The threat evaluation from your user pool about an event. Contains
    # information about whether your user pool detected compromised
    # credentials, whether the event triggered an automated response, and
    # the level of risk.
    member event_risk : AWS::CognitoIdentityProvider::EventRiskType, "EventRisk"

    # A list of the challenges that the user was requested to answer, for
    # example `Password`, and the result, for example `Success`.
    member challenge_responses : ::Array(AWS::CognitoIdentityProvider::ChallengeResponseType), "ChallengeResponses"

    # The user context data captured at the time of an event request. This
    # value provides additional information about the client from which
    # event the request is received.
    member event_context_data : AWS::CognitoIdentityProvider::EventContextDataType, "EventContextData"

    # The `UpdateAuthEventFeedback` or `AdminUpdateAuthEventFeedback`
    # feedback that you or your user provided in response to the event. A
    # value of `Valid` indicates that you disagreed with the level of risk
    # that your user pool assigned, and evaluated a session to be valid, or
    # likely safe. A value of `Invalid` indicates that you agreed with the
    # user pool risk level and evaluated a session to be invalid, or likely
    # malicious.
    member event_feedback : AWS::CognitoIdentityProvider::EventFeedbackType, "EventFeedback"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AuthFactorType, AuthFactorType,
    {Password, "PASSWORD", ""},
    {EmailOtp, "EMAIL_OTP", ""},
    {SmsOtp, "SMS_OTP", ""},
    {WebAuthn, "WEB_AUTHN", ""},
    {SoftwareToken, "SOFTWARE_TOKEN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::AuthFlowType, AuthFlowType,
    {UserSrpAuth, "USER_SRP_AUTH", ""},
    {RefreshTokenAuth, "REFRESH_TOKEN_AUTH", ""},
    {RefreshToken, "REFRESH_TOKEN", ""},
    {CustomAuth, "CUSTOM_AUTH", ""},
    {AdminNoSrpAuth, "ADMIN_NO_SRP_AUTH", ""},
    {UserPasswordAuth, "USER_PASSWORD_AUTH", ""},
    {AdminUserPasswordAuth, "ADMIN_USER_PASSWORD_AUTH", ""},
    {UserAuth, "USER_AUTH", ""},
  )

  # The object that your application receives after authentication. Contains
  # tokens and information for device authentication.
  class AuthenticationResultType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Your user's access token.
    member access_token : ::String, "AccessToken"

    # The expiration period of the authentication result in seconds.
    member expires_in : ::Int32, "ExpiresIn", default: 0

    # The intended use of the token, for example `Bearer`.
    member token_type : ::String, "TokenType"

    # Your user's refresh token.
    member refresh_token : ::String, "RefreshToken"

    # Your user's ID token.
    member id_token : ::String, "IdToken"

    # The new device metadata from an authentication result.
    member new_device_metadata : AWS::CognitoIdentityProvider::NewDeviceMetadataType, "NewDeviceMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ", token_type="
      @token_type.inspect(io)
      io << ", refresh_token="
      io << "[REDACTED]"
      io << ", id_token="
      io << "[REDACTED]"
      io << ", new_device_metadata="
      @new_device_metadata.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::CIMDCacheActionType, CIMDCacheActionType,
    {Refresh, "REFRESH", ""},
    {Invalidate, "INVALIDATE", ""},
  )

  # A summary of a Client ID Metadata Document (CIMD) policy, returned by .
  class CIMDPolicySummaryType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the CIMD policy.
    member cimd_policy_id : ::String, "CIMDPolicyId", required: true

    # **Required.**
    # The friendly name of the CIMD policy.
    member policy_name : ::String, "PolicyName", required: true

    # The ID of the app client that the CIMD policy is associated with.
    # Amazon Cognito omits this value when the app client no longer exists.
    member client_id : ::String, "ClientId"

    # The length of time, in seconds, that Amazon Cognito caches a client
    # metadata document when the document's `Cache-Control` header doesn't
    # set a `max-age` between one day and one year. When the header sets a
    # `max-age` in that range, Amazon Cognito uses the header value instead.
    member cache_duration : ::Int32, "CacheDuration"

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cimd_policy_id="
      @cimd_policy_id.inspect(io)
      io << ", policy_name="
      @policy_name.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", cache_duration="
      @cache_duration.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ">"
    end
  end

  # The configuration of a Client ID Metadata Document (CIMD) policy,
  # including its app client, name, cache duration, and URL patterns.
  class CIMDPolicyType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the CIMD policy.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the CIMD policy.
    member cimd_policy_id : ::String, "CIMDPolicyId", required: true

    # **Required.**
    # The friendly name of the CIMD policy.
    member policy_name : ::String, "PolicyName", required: true

    # The ID of the app client that the CIMD policy is associated with.
    # Amazon Cognito omits this value when the app client no longer exists.
    member client_id : ::String, "ClientId"

    # The length of time, in seconds, that Amazon Cognito caches a client
    # metadata document when the document's `Cache-Control` header doesn't
    # set a `max-age` between one day and one year. When the header sets a
    # `max-age` in that range, Amazon Cognito uses the header value instead.
    member cache_duration : ::Int32, "CacheDuration"

    # The HTTPS URL patterns that a client ID metadata document URL must
    # match. Each pattern contains at most one `*` wildcard.
    member url_patterns : ::Array(::String), "URLPatterns"

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", cimd_policy_id="
      @cimd_policy_id.inspect(io)
      io << ", policy_name="
      @policy_name.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", cache_duration="
      @cache_duration.inspect(io)
      io << ", url_patterns="
      @url_patterns.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ">"
    end
  end

  struct CachedCIMDURLDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito doesn't have a cached
  # client metadata document for the URL in the request.
  class CachedCIMDURLDoesNotExistException < ServiceError
    json_error CachedCIMDURLDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  class CancelPointInTimeRecoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the recovery that you want to
    # cancel.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the recovery that you want to cancel. Amazon Cognito returns
    # this ID in the response to an `InitiatePointInTimeRecovery` request.
    member restore_id : ::String, "RestoreId", required: true

    define_shape_methods
  end

  class CancelPointInTimeRecoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the canceled recovery, including its status.
    member restoration : AWS::CognitoIdentityProvider::RestorationType, "Restoration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ChallengeName, ChallengeName,
    {Password, "Password", ""},
    {Mfa, "Mfa", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ChallengeNameType, ChallengeNameType,
    {SmsMfa, "SMS_MFA", ""},
    {EmailOtp, "EMAIL_OTP", ""},
    {SoftwareTokenMfa, "SOFTWARE_TOKEN_MFA", ""},
    {SelectMfaType, "SELECT_MFA_TYPE", ""},
    {MfaSetup, "MFA_SETUP", ""},
    {PasswordVerifier, "PASSWORD_VERIFIER", ""},
    {CustomChallenge, "CUSTOM_CHALLENGE", ""},
    {SelectChallenge, "SELECT_CHALLENGE", ""},
    {DeviceSrpAuth, "DEVICE_SRP_AUTH", ""},
    {DevicePasswordVerifier, "DEVICE_PASSWORD_VERIFIER", ""},
    {AdminNoSrpAuth, "ADMIN_NO_SRP_AUTH", ""},
    {NewPasswordRequired, "NEW_PASSWORD_REQUIRED", ""},
    {SmsOtp, "SMS_OTP", ""},
    {Password, "PASSWORD", ""},
    {WebAuthn, "WEB_AUTHN", ""},
    {PasswordSrp, "PASSWORD_SRP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ChallengeResponse, ChallengeResponse,
    {Success, "Success", ""},
    {Failure, "Failure", ""},
  )

  # The responses to the challenge that you received in the previous
  # request. Each challenge has its own required response parameters. The
  # following examples are partial JSON request bodies that highlight
  # challenge-response parameters.
  #
  # **Important:**
  #
  # You must provide a SECRET_HASH parameter in all challenge responses to
  # an app client that has a client secret. Include a `DEVICE_KEY` for
  # device authentication.
  #
  # SELECT_CHALLENGE
  #
  # `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
  # "USERNAME": "[username]", "ANSWER": "[Challenge name]"}`
  #
  # Available challenges are `PASSWORD`, `PASSWORD_SRP`, `EMAIL_OTP`,
  # `SMS_OTP`, and `WEB_AUTHN`.
  #
  # Complete authentication in the `SELECT_CHALLENGE` response for
  # `PASSWORD`, `PASSWORD_SRP`, and `WEB_AUTHN`:
  #
  # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
  #   "ANSWER": "WEB_AUTHN", "USERNAME": "[username]", "CREDENTIAL":
  #   "[AuthenticationResponseJSON]"}` See
  #   [AuthenticationResponseJSON](https://www.w3.org/TR/WebAuthn-3/#dictdef-authenticationresponsejson).
  # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
  #   "ANSWER": "PASSWORD", "USERNAME": "[username]", "PASSWORD":
  #   "[password]"}`
  # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
  #   "ANSWER": "PASSWORD_SRP", "USERNAME": "[username]", "SRP_A":
  #   "[SRP_A]"}`
  #
  # For `SMS_OTP` and `EMAIL_OTP`, respond with the username and answer.
  # Your user pool will send a code for the user to submit in the next
  # challenge response.
  #
  # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
  #   "ANSWER": "SMS_OTP", "USERNAME": "[username]"}`
  # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
  #   "ANSWER": "EMAIL_OTP", "USERNAME": "[username]"}`
  #
  # WEB_AUTHN
  #
  # `"ChallengeName": "WEB_AUTHN", "ChallengeResponses": { "USERNAME":
  # "[username]", "CREDENTIAL": "[AuthenticationResponseJSON]"}`
  #
  # See
  # [AuthenticationResponseJSON](https://www.w3.org/TR/WebAuthn-3/#dictdef-authenticationresponsejson).
  #
  # PASSWORD
  #
  # `"ChallengeName": "PASSWORD", "ChallengeResponses": { "USERNAME":
  # "[username]", "PASSWORD": "[password]"}`
  #
  # PASSWORD_SRP
  #
  # `"ChallengeName": "PASSWORD_SRP", "ChallengeResponses": { "USERNAME":
  # "[username]", "SRP_A": "[SRP_A]"}`
  #
  # SMS_OTP
  #
  # `"ChallengeName": "SMS_OTP", "ChallengeResponses": {"SMS_OTP_CODE":
  # "[code]", "USERNAME": "[username]"}`
  #
  # EMAIL_OTP
  #
  # `"ChallengeName": "EMAIL_OTP", "ChallengeResponses": {"EMAIL_OTP_CODE":
  # "[code]", "USERNAME": "[username]"}`
  #
  # SMS_MFA
  #
  # `"ChallengeName": "SMS_MFA", "ChallengeResponses": {"SMS_MFA_CODE":
  # "[code]", "USERNAME": "[username]"}`
  #
  # PASSWORD_VERIFIER
  #
  # This challenge response is part of the SRP flow. Amazon Cognito requires
  # that your application respond to this challenge within a few seconds.
  # When the response time exceeds this period, your user pool returns a
  # `NotAuthorizedException` error.
  #
  # `"ChallengeName": "PASSWORD_VERIFIER", "ChallengeResponses":
  # {"PASSWORD_CLAIM_SIGNATURE": "[claim_signature]",
  # "PASSWORD_CLAIM_SECRET_BLOCK": "[secret_block]", "TIMESTAMP":
  # [timestamp], "USERNAME": "[username]"}`
  #
  # CUSTOM_CHALLENGE
  #
  # `"ChallengeName": "CUSTOM_CHALLENGE", "ChallengeResponses": {"USERNAME":
  # "[username]", "ANSWER": "[challenge_answer]"}`
  #
  # NEW_PASSWORD_REQUIRED
  #
  # `"ChallengeName": "NEW_PASSWORD_REQUIRED", "ChallengeResponses":
  # {"NEW_PASSWORD": "[new_password]", "USERNAME": "[username]"}`
  #
  # To set any required attributes that `InitiateAuth` returned in an
  # `requiredAttributes` parameter, add `"userAttributes.[attribute_name]":
  # "[attribute_value]"`. This parameter can also set values for writable
  # attributes that aren't required by your user pool.
  #
  # **Note:**
  #
  # In a `NEW_PASSWORD_REQUIRED` challenge response, you can't modify a
  # required attribute that already has a value. In
  # `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a value
  # for any keys that Amazon Cognito returned in the `requiredAttributes`
  # parameter, then use the `AdminUpdateUserAttributes` or
  # `UpdateUserAttributes` API operation to modify the value of any
  # additional attributes.
  #
  # SOFTWARE_TOKEN_MFA
  #
  # `"ChallengeName": "SOFTWARE_TOKEN_MFA", "ChallengeResponses":
  # {"USERNAME": "[username]", "SOFTWARE_TOKEN_MFA_CODE":
  # [authenticator_code]}`
  #
  # DEVICE_SRP_AUTH
  #
  # `"ChallengeName": "DEVICE_SRP_AUTH", "ChallengeResponses": {"USERNAME":
  # "[username]", "DEVICE_KEY": "[device_key]", "SRP_A": "[srp_a]"}`
  #
  # DEVICE_PASSWORD_VERIFIER
  #
  # `"ChallengeName": "DEVICE_PASSWORD_VERIFIER", "ChallengeResponses":
  # {"DEVICE_KEY": "[device_key]", "PASSWORD_CLAIM_SIGNATURE":
  # "[claim_signature]", "PASSWORD_CLAIM_SECRET_BLOCK": "[secret_block]",
  # "TIMESTAMP": [timestamp], "USERNAME": "[username]"}`
  #
  # MFA_SETUP
  #
  # `"ChallengeName": "MFA_SETUP", "ChallengeResponses": {"USERNAME":
  # "[username]"}, "SESSION": "[Session ID from VerifySoftwareToken]"`
  #
  # SELECT_MFA_TYPE
  #
  # `"ChallengeName": "SELECT_MFA_TYPE", "ChallengeResponses": {"USERNAME":
  # "[username]", "ANSWER": "[SMS_MFA|EMAIL_MFA|SOFTWARE_TOKEN_MFA]"}`
  #
  # For more information about `SECRET_HASH`, see [Computing secret hash
  # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
  # For information about `DEVICE_KEY`, see [Working with user devices in
  # your user
  # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
  class ChallengeResponseType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of challenge that your previous authentication request
    # returned in the parameter `ChallengeName`, for example `SMS_MFA`.
    member challenge_name : (AWS::CognitoIdentityProvider::ChallengeName | ::String), "ChallengeName", converter: AWS::CognitoIdentityProvider::Converters::ChallengeName

    # The set of key-value pairs that provides a response to the requested
    # challenge.
    member challenge_response : (AWS::CognitoIdentityProvider::ChallengeResponse | ::String), "ChallengeResponse", converter: AWS::CognitoIdentityProvider::Converters::ChallengeResponse

    define_shape_methods
  end

  # Represents the request to change a user password.
  class ChangePasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user's previous password. Required if the user has a password. If
    # the user has no password and only signs in with passwordless
    # authentication options, you can omit this parameter.
    member previous_password : ::String, "PreviousPassword"

    # **Required.**
    # A new password that you prompted the user to enter in your
    # application.
    member proposed_password : ::String, "ProposedPassword", required: true

    # **Required.**
    # A valid access token that Amazon Cognito issued to the user whose
    # password you want to change.
    member access_token : ::String, "AccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " previous_password="
      io << "[REDACTED]"
      io << ", proposed_password="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response from the server to the change password request.
  class ChangePasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The access token and its metadata from a machine-to-machine (M2M) client
  # credentials grant.
  class ClientAuthenticationResultType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access token for the requested app client. Present this token to a
    # resource server to authorize a request, using the scopes granted in
    # the token.
    member access_token : ::String, "AccessToken"

    # The number of seconds until the access token expires.
    member expires_in : ::Int32, "ExpiresIn", default: 0

    # The type of the token. For example, `Bearer`.
    member token_type : ::String, "TokenType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ", token_type="
      @token_type.inspect(io)
      io << ">"
    end
  end

  # A client metadata document URL that Amazon Cognito has received for a
  # Client ID Metadata Document (CIMD) policy, with its cache state.
  class ClientMetadataURLType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The client metadata document URL.
    member url : ::String, "URL", required: true

    # The date and time when Amazon Cognito cached the client metadata
    # document from this URL. Amazon Cognito returns this timestamp in UNIX
    # epoch time format. Your SDK might render the output in a
    # human-readable format like ISO 8601 or a Java `Date` object.
    member cached_date : ::Time, "CachedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cached client metadata document expires.
    # Amazon Cognito returns this timestamp in UNIX epoch time format. Your
    # SDK might render the output in a human-readable format like ISO 8601
    # or a Java `Date` object.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The SSO session settings for a user pool app client.
  class ClientSSOSessionConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum amount of time, in minutes, that this app client silently
    # reuses an existing SSO session, returning a new set of tokens without
    # requiring the user to re-authenticate, measured from the user's last
    # fresh authentication. The minimum value is `0` and the maximum value
    # is `129600` (90 days). The default is `60`. A value of `0` means that
    # this app client never silently reuses the SSO session and always
    # re-authenticates the user. The SSO session record and its cookie are
    # still created regardless of this value, and other app clients in the
    # same user pool can still reuse the session.
    member max_validity_minutes : ::Int32, "MaxValidityMinutes", required: true

    define_shape_methods
  end

  # Contains information about a client secret, including its unique
  # identifier, value, and creation timestamp.
  class ClientSecretDescriptorType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the client secret. This identifier follows
    # the format --.
    member client_secret_id : ::String, "ClientSecretId"

    # The actual secret value. This is only returned when creating a new
    # secret and only if Amazon Cognito generated the secret. For custom
    # secrets that you provide, this field is not included in the response.
    member client_secret_value : ::String, "ClientSecretValue"

    # The date and time when the client secret was created.
    member client_secret_create_date : ::Time, "ClientSecretCreateDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_secret_id="
      @client_secret_id.inspect(io)
      io << ", client_secret_value="
      io << "[REDACTED]"
      io << ", client_secret_create_date="
      @client_secret_create_date.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ClientTypeType, ClientTypeType,
    {Regular, "REGULAR", ""},
    {Dcr, "DCR", ""},
  )

  # Configuration for the CloudWatch log group destination of user pool
  # detailed activity logging, or of user activity log export with threat
  # protection.
  class CloudWatchLogsConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (arn) of a CloudWatch Logs log group where
    # your user pool sends logs. The log group must not be encrypted with
    # Key Management Service and must be in the same Amazon Web Services
    # account as your user pool.
    #
    # To send logs to log groups with a resource policy of a size greater
    # than 5120 characters, configure a log group with a path that starts
    # with `/aws/vendedlogs`. For more information, see [Enabling logging
    # from certain Amazon Web Services
    # services](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/AWS-logs-and-resource-policy.html).
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods
  end

  # The delivery details for an email or SMS message that Amazon Cognito
  # sent for authentication or verification.
  class CodeDeliveryDetailsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The email address or phone number destination where Amazon Cognito
    # sent the code.
    member destination : ::String, "Destination"

    # The method that Amazon Cognito used to send the code.
    member delivery_medium : (AWS::CognitoIdentityProvider::DeliveryMediumType | ::String), "DeliveryMedium", converter: AWS::CognitoIdentityProvider::Converters::DeliveryMediumType

    # The name of the attribute that Amazon Cognito verifies with the code.
    member attribute_name : ::String, "AttributeName"

    define_shape_methods
  end

  struct CodeDeliveryFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message sent when a verification code fails to deliver
    # successfully.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a verification code fails to deliver
  # successfully.
  class CodeDeliveryFailureException < ServiceError
    json_error CodeDeliveryFailureExceptionPayload, message: message, message_key: "message"
  end

  struct CodeMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message provided when the code mismatch exception is thrown.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown if the provided code doesn't match what the
  # server was expecting.
  class CodeMismatchException < ServiceError
    json_error CodeMismatchExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ColorSchemeModeType, ColorSchemeModeType,
    {Light, "LIGHT", ""},
    {Dark, "DARK", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  class CompleteWebAuthnRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # **Required.**
    # A
    # [RegistrationResponseJSON](https://www.w3.org/TR/WebAuthn-3/#dictdef-registrationresponsejson)
    # public-key credential response from the user's passkey provider.
    member credential : ::AWS::Document, "Credential", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", credential="
      @credential.inspect(io)
      io << ">"
    end
  end

  class CompleteWebAuthnRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Settings for user pool actions when Amazon Cognito detects compromised
  # credentials with threat protection in full-function `ENFORCED` mode.
  class CompromisedCredentialsActionsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action that Amazon Cognito takes when it detects compromised
    # credentials.
    member event_action : (AWS::CognitoIdentityProvider::CompromisedCredentialsEventActionType | ::String), "EventAction", converter: AWS::CognitoIdentityProvider::Converters::CompromisedCredentialsEventActionType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::CompromisedCredentialsEventActionType, CompromisedCredentialsEventActionType,
    {Block, "BLOCK", ""},
    {NoAction, "NO_ACTION", ""},
  )

  # Settings for compromised-credentials actions and authentication-event
  # sources with threat protection in full-function `ENFORCED` mode.
  class CompromisedCredentialsRiskConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Settings for the actions that you want your user pool to take when
    # Amazon Cognito detects compromised credentials.
    member actions : AWS::CognitoIdentityProvider::CompromisedCredentialsActionsType, "Actions", required: true

    # Settings for the sign-in activity where you want to configure
    # compromised-credentials actions. Defaults to all events.
    member event_filter : ::Array((AWS::CognitoIdentityProvider::EventFilterType | ::String)), "EventFilter", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::EventFilterType)

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message provided when the concurrent exception is thrown.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown if two or more modifications are happening
  # concurrently.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  # The confirm-device request.
  class ConfirmDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # **Required.**
    # The unique identifier, or device key, of the device that you want to
    # update the status for.
    member device_key : ::String, "DeviceKey", required: true

    # The configuration of the device secret verifier.
    member device_secret_verifier_config : AWS::CognitoIdentityProvider::DeviceSecretVerifierConfigType, "DeviceSecretVerifierConfig"

    # A friendly name for the device, for example `MyMobilePhone`.
    member device_name : ::String, "DeviceName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", device_key="
      @device_key.inspect(io)
      io << ", device_secret_verifier_config="
      @device_secret_verifier_config.inspect(io)
      io << ", device_name="
      @device_name.inspect(io)
      io << ">"
    end
  end

  # The confirm-device response.
  class ConfirmDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `true`, your user must confirm that they want to remember the
    # device. Prompt the user for an answer.
    #
    # When `false`, immediately sets the device as remembered and eligible
    # for device authentication.
    #
    # You can configure your user pool to always remember devices, in which
    # case this response is `false`, or to allow users to opt in, in which
    # case this response is `true`. Configure this option under *Device
    # tracking* in the *Sign-in* menu of your user pool.
    member user_confirmation_necessary : ::Bool, "UserConfirmationNecessary", default: false

    define_shape_methods
  end

  # The request representing the confirmation for a password reset.
  class ConfirmForgotPasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app client where the user wants to reset their password.
    # This parameter is an identifier of the client application that users
    # are resetting their password from, but this operation resets users'
    # irrespective of the app clients they sign in to.
    member client_id : ::String, "ClientId", required: true

    # A keyed-hash message authentication code (HMAC) calculated using the
    # secret key of a user pool client and username plus the client ID in
    # the message. For more information about `SecretHash`, see [Computing
    # secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    member secret_hash : ::String, "SecretHash"

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The confirmation code that your user pool delivered when your user
    # requested to reset their password.
    member confirmation_code : ::String, "ConfirmationCode", required: true

    # **Required.**
    # The new password that your user wants to set.
    member password : ::String, "Password", required: true

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member user_context_data : AWS::CognitoIdentityProvider::UserContextDataType, "UserContextData"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", secret_hash="
      io << "[REDACTED]"
      io << ", username="
      io << "[REDACTED]"
      io << ", confirmation_code="
      @confirmation_code.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", user_context_data="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # The response from the server that results from a user's request to
  # retrieve a forgotten password.
  class ConfirmForgotPasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request to confirm registration of a user.
  class ConfirmSignUpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app client associated with the user pool.
    member client_id : ::String, "ClientId", required: true

    # A keyed-hash message authentication code (HMAC) calculated using the
    # secret key of a user pool client and username plus the client ID in
    # the message. For more information about `SecretHash`, see [Computing
    # secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    member secret_hash : ::String, "SecretHash"

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The confirmation code that your user pool sent in response to the
    # `SignUp` request.
    member confirmation_code : ::String, "ConfirmationCode", required: true

    # When `true`, forces user confirmation despite any existing aliases.
    # Defaults to `false`. A value of `true` migrates the alias from an
    # existing user to the new user if an existing user already has the
    # phone number or email address as an alias.
    #
    # Say, for example, that an existing user has an `email` attribute of
    # `bob@example.com` and email is an alias in your user pool. If the new
    # user also has an email of `bob@example.com` and your `ConfirmSignUp`
    # response sets `ForceAliasCreation` to `true`, the new user can sign in
    # with a username of `bob@example.com` and the existing user can no
    # longer do so.
    #
    # If `false` and an attribute belongs to an existing alias, this request
    # returns an **AliasExistsException** error.
    #
    # For more information about sign-in aliases, see [Customizing sign-in
    # attributes](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html#user-pool-settings-aliases).
    member force_alias_creation : ::Bool, "ForceAliasCreation"

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member user_context_data : AWS::CognitoIdentityProvider::UserContextDataType, "UserContextData"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    # The optional session ID from a `SignUp` API request. You can sign in a
    # user directly from the sign-up process with the `USER_AUTH`
    # authentication flow.
    member session : ::String, "Session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", secret_hash="
      io << "[REDACTED]"
      io << ", username="
      io << "[REDACTED]"
      io << ", confirmation_code="
      @confirmation_code.inspect(io)
      io << ", force_alias_creation="
      @force_alias_creation.inspect(io)
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", user_context_data="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the response from the server for the registration
  # confirmation.
  class ConfirmSignUpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A session identifier that you can use to immediately sign in the
    # confirmed user. You can automatically sign users in with the one-time
    # password that they provided in a successful `ConfirmSignUp` request.
    member session : ::String, "Session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contextual user data used for evaluating the risk of an authentication
  # event by user pool threat protection.
  class ContextDataType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source IP address of your user's device.
    member ip_address : ::String, "IpAddress", required: true

    # **Required.**
    # The name of your application's service endpoint.
    member server_name : ::String, "ServerName", required: true

    # **Required.**
    # The path of your application's service endpoint.
    member server_path : ::String, "ServerPath", required: true

    # **Required.**
    # The HTTP headers from your user's authentication request.
    member http_headers : ::Array(AWS::CognitoIdentityProvider::HttpHeader), "HttpHeaders", required: true

    # Encoded device-fingerprint details that your app collected with the
    # Amazon Cognito context data collection library. For more information,
    # see [Adding user device and session data to API
    # requests](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-adaptive-authentication.html#user-pool-settings-adaptive-authentication-device-fingerprint).
    member encoded_data : ::String, "EncodedData"

    define_shape_methods
  end

  class CreateCIMDPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to create the CIMD policy.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client that you want to associate with the CIMD
    # policy.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # A friendly name for the CIMD policy.
    member policy_name : ::String, "PolicyName", required: true

    # The length of time, in seconds, that Amazon Cognito caches a client
    # metadata document when the document's `Cache-Control` header doesn't
    # set a `max-age` between one day and one year. When the header sets a
    # `max-age` in that range, Amazon Cognito uses the header value instead.
    # The value must be between 86,400 seconds (one day) and 31,556,952
    # seconds (one year). If you don't set a value, the default is 86,400
    # seconds.
    member cache_duration : ::Int32, "CacheDuration"

    # **Required.**
    # One to five HTTPS URL patterns. Amazon Cognito accepts a client ID
    # metadata document URL only when it matches one of these patterns. Each
    # pattern can contain at most one `*` wildcard, which must replace a
    # whole domain label or path segment. For example,
    # `https://*.example.com/client.json` or
    # `https://client.example.com/cimd/*`.
    member url_patterns : ::Array(::String), "URLPatterns", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", policy_name="
      @policy_name.inspect(io)
      io << ", cache_duration="
      @cache_duration.inspect(io)
      io << ", url_patterns="
      @url_patterns.inspect(io)
      io << ">"
    end
  end

  class CreateCIMDPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The CIMD policy that you created.
    member cimd_policy : AWS::CognitoIdentityProvider::CIMDPolicyType, "CIMDPolicy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cimd_policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the group. This name must be unique in your user pool.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The ID of the user pool where you want to create a user group.
    member user_pool_id : ::String, "UserPoolId", required: true

    # A description of the group that you're creating.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) for the IAM role that you want to
    # associate with the group. A group role primarily declares a preferred
    # role for the credentials that you get from an identity pool. Amazon
    # Cognito ID tokens have a `cognito:preferred_role` claim that presents
    # the highest-precedence group that a user belongs to. Both ID and
    # access tokens also contain a `cognito:groups` claim that list all the
    # groups that a user is a member of.
    member role_arn : ::String, "RoleArn"

    # A non-negative integer value that specifies the precedence of this
    # group relative to the other groups that a user can belong to in the
    # user pool. Zero is the highest precedence value. Groups with lower
    # `Precedence` values take precedence over groups with higher or null
    # `Precedence` values. If a user belongs to two or more groups, it is
    # the group with the lowest precedence value whose role ARN is given in
    # the user's tokens for the `cognito:roles` and `cognito:preferred_role`
    # claims.
    #
    # Two groups can have the same `Precedence` value. If this happens,
    # neither group takes precedence over the other. If two groups with the
    # same `Precedence` have the same role ARN, that role is used in the
    # `cognito:preferred_role` claim in tokens for users in each group. If
    # the two groups have different role ARNs, the `cognito:preferred_role`
    # claim isn't set in users' tokens.
    #
    # The default `Precedence` value is null. The maximum `Precedence` value
    # is `2^31-1`.
    member precedence : ::Int32, "Precedence"

    define_shape_methods
  end

  class CreateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response object for a created group.
    member group : AWS::CognitoIdentityProvider::GroupType, "Group"

    define_shape_methods
  end

  class CreateIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Id of the user pool where you want to create an IdP.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name that you want to assign to the IdP. You can pass the identity
    # provider name in the `identity_provider` query parameter of requests
    # to the [Authorize
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/authorization-endpoint.html)
    # to silently redirect to sign-in with the associated IdP.
    member provider_name : ::String, "ProviderName", required: true

    # **Required.**
    # The type of IdP that you want to add. Amazon Cognito supports OIDC,
    # SAML 2.0, Login With Amazon, Sign In With Apple, Google, and Facebook
    # IdPs.
    member provider_type : (AWS::CognitoIdentityProvider::IdentityProviderTypeType | ::String), "ProviderType", converter: AWS::CognitoIdentityProvider::Converters::IdentityProviderTypeType, required: true

    # **Required.**
    # The scopes, URLs, and identifiers for your external identity provider.
    # The following examples describe the provider detail keys for each IdP
    # type. These values and their schema are subject to change. Social IdP
    # `authorize_scopes` values must match the values listed here.
    #
    # OpenID Connect (OIDC)
    #
    # Amazon Cognito accepts the following elements when it can't discover
    # endpoint URLs from `oidc_issuer`: `attributes_url`, `authorize_url`,
    # `jwks_uri`, `token_url`.
    #
    # Create or update request: `"ProviderDetails": {
    # "attributes_request_method": "GET", "attributes_url":
    # "https://auth.example.com/userInfo", "authorize_scopes": "openid
    # profile email", "authorize_url": "https://auth.example.com/authorize",
    # "client_id": "1example23456789", "client_secret":
    # "provider-app-client-secret", "jwks_uri":
    # "https://auth.example.com/.well-known/jwks.json", "oidc_issuer":
    # "https://auth.example.com", "token_url": "https://example.com/token"
    # }`
    #
    # Describe response: `"ProviderDetails": { "attributes_request_method":
    # "GET", "attributes_url": "https://auth.example.com/userInfo",
    # "attributes_url_add_attributes": "false", "authorize_scopes": "openid
    # profile email", "authorize_url": "https://auth.example.com/authorize",
    # "client_id": "1example23456789", "client_secret":
    # "provider-app-client-secret", "jwks_uri":
    # "https://auth.example.com/.well-known/jwks.json", "oidc_issuer":
    # "https://auth.example.com", "token_url": "https://example.com/token"
    # }`
    #
    # SAML
    #
    # Create or update request with Metadata URL: `"ProviderDetails": {
    # "IDPInit": "true", "IDPSignout": "true", "EncryptedResponses" :
    # "true", "MetadataURL": "https://auth.example.com/sso/saml/metadata",
    # "RequestSigningAlgorithm": "rsa-sha256" }`
    #
    # Create or update request with Metadata file: `"ProviderDetails": {
    # "IDPInit": "true", "IDPSignout": "true", "EncryptedResponses" :
    # "true", "MetadataFile": "[metadata XML]", "RequestSigningAlgorithm":
    # "rsa-sha256" }`
    #
    # The value of `MetadataFile` must be the plaintext metadata document
    # with all quote (") characters escaped by backslashes.
    #
    # Describe response: `"ProviderDetails": { "IDPInit": "true",
    # "IDPSignout": "true", "EncryptedResponses" : "true",
    # "ActiveEncryptionCertificate": "[certificate]", "MetadataURL":
    # "https://auth.example.com/sso/saml/metadata",
    # "RequestSigningAlgorithm": "rsa-sha256", "SLORedirectBindingURI":
    # "https://auth.example.com/slo/saml", "SSORedirectBindingURI":
    # "https://auth.example.com/sso/saml" }`
    #
    # LoginWithAmazon
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "profile postal_code", "client_id":
    # "amzn1.application-oa2-client.1example23456789", "client_secret":
    # "provider-app-client-secret"`
    #
    # Describe response: `"ProviderDetails": { "attributes_url":
    # "https://api.amazon.com/user/profile",
    # "attributes_url_add_attributes": "false", "authorize_scopes": "profile
    # postal_code", "authorize_url": "https://www.amazon.com/ap/oa",
    # "client_id": "amzn1.application-oa2-client.1example23456789",
    # "client_secret": "provider-app-client-secret", "token_request_method":
    # "POST", "token_url": "https://api.amazon.com/auth/o2/token" }`
    #
    # Google
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "email profile openid", "client_id":
    # "1example23456789.apps.googleusercontent.com", "client_secret":
    # "provider-app-client-secret" }`
    #
    # Describe response: `"ProviderDetails": { "attributes_url":
    # "https://people.googleapis.com/v1/people/me?personFields=",
    # "attributes_url_add_attributes": "true", "authorize_scopes": "email
    # profile openid", "authorize_url":
    # "https://accounts.google.com/o/oauth2/v2/auth", "client_id":
    # "1example23456789.apps.googleusercontent.com", "client_secret":
    # "provider-app-client-secret", "oidc_issuer":
    # "https://accounts.google.com", "token_request_method": "POST",
    # "token_url": "https://www.googleapis.com/oauth2/v4/token" }`
    #
    # SignInWithApple
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "email name", "client_id": "com.example.cognito", "private_key":
    # "1EXAMPLE", "key_id": "2EXAMPLE", "team_id": "3EXAMPLE" }`
    #
    # Describe response: `"ProviderDetails": {
    # "attributes_url_add_attributes": "false", "authorize_scopes": "email
    # name", "authorize_url": "https://appleid.apple.com/auth/authorize",
    # "client_id": "com.example.cognito", "key_id": "1EXAMPLE",
    # "oidc_issuer": "https://appleid.apple.com", "team_id": "2EXAMPLE",
    # "token_request_method": "POST", "token_url":
    # "https://appleid.apple.com/auth/token" }`
    #
    # Facebook
    #
    # Create or update request: `"ProviderDetails": { "api_version":
    # "v17.0", "authorize_scopes": "public_profile, email", "client_id":
    # "1example23456789", "client_secret": "provider-app-client-secret" }`
    #
    # Describe response: `"ProviderDetails": { "api_version": "v17.0",
    # "attributes_url": "https://graph.facebook.com/v17.0/me?fields=",
    # "attributes_url_add_attributes": "true", "authorize_scopes":
    # "public_profile, email", "authorize_url":
    # "https://www.facebook.com/v17.0/dialog/oauth", "client_id":
    # "1example23456789", "client_secret": "provider-app-client-secret",
    # "token_request_method": "GET", "token_url":
    # "https://graph.facebook.com/v17.0/oauth/access_token" }`
    member provider_details : ::Hash(::String, ::String), "ProviderDetails", required: true

    # A mapping of IdP attributes to standard and custom user pool
    # attributes. Specify a user pool attribute as the key of the key-value
    # pair, and the IdP attribute claim name as the value.
    member attribute_mapping : ::Hash(::String, ::String), "AttributeMapping"

    # An array of IdP identifiers, for example `"IdPIdentifiers": [ "MyIdP",
    # "MyIdP2" ]`. Identifiers are friendly names that you can pass in the
    # `idp_identifier` query parameter of requests to the [Authorize
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/authorization-endpoint.html)
    # to silently redirect to sign-in with the associated IdP. Identifiers
    # in a domain format also enable the use of [email-address matching with
    # SAML
    # providers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managing-saml-idp-naming.html).
    member idp_identifiers : ::Array(::String), "IdpIdentifiers"

    # A mapping between the authentication context class reference (ACR)
    # levels of your user pool and the ACR values of the external OpenID
    # Connect (OIDC) identity provider (IdP). The map is keyed by level,
    # from `Level1` through `Level4`, and each value is the ACR value that
    # the IdP uses for the corresponding level. Amazon Cognito uses this
    # mapping to translate a requested user pool ACR level to the value that
    # the IdP expects, and to map an ACR value that the IdP returns back to
    # a user pool level. When the IdP returns an ACR value that isn't
    # mapped, Amazon Cognito resolves it to the lowest level. Only OIDC IdPs
    # support ACR mapping.
    #
    # Setting `AcrMapping` is available in all feature plans. It isn't
    # restricted to the Essentials or Plus feature plan.
    member acr_mapping : ::Hash(::String, ::String), "AcrMapping"

    define_shape_methods
  end

  class CreateIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the new user pool IdP.
    member identity_provider : AWS::CognitoIdentityProvider::IdentityProviderType, "IdentityProvider", required: true

    define_shape_methods
  end

  class CreateManagedLoginBrandingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to create a new branding style.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The app client that you want to display the new branding style. Must
    # be an app client in the requested user pool.
    #
    # When you omit this parameter, Amazon Cognito creates the style without
    # an app client. Assign it to app clients later with .
    member client_id : ::String, "ClientId"

    # A friendly name that identifies the new branding style in responses
    # and in the branding editor. When you reuse a style across app clients,
    # a name tells you what the style is for.
    member managed_login_branding_name : ::String, "ManagedLoginBrandingName"

    # When true, applies the default branding style options. These default
    # options are managed by Amazon Cognito. You can modify them later in
    # the branding editor.
    #
    # When you specify `true` for this option, you must also omit values for
    # `Settings` and `Assets` in the request.
    member use_cognito_provided_values : ::Bool, "UseCognitoProvidedValues"

    # A JSON file, encoded as a `Document` type, with the the settings that
    # you want to apply to your style.
    #
    # The following components are not currently implemented and reserved
    # for future use:
    #
    # - `signUp`
    # - `instructions`
    # - `sessionTimerDisplay`
    # - `languageSelector` (for localization, see [Managed login
    #   localization)](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-localization)
    member settings : ::AWS::Document, "Settings"

    # An array of image files that you want to apply to functions like
    # backgrounds, logos, and icons. Each object must also indicate whether
    # it is for dark mode, light mode, or browser-adaptive mode.
    member assets : ::Array(AWS::CognitoIdentityProvider::AssetType), "Assets"

    define_shape_methods
  end

  class CreateManagedLoginBrandingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the branding style that you created.
    member managed_login_branding : AWS::CognitoIdentityProvider::ManagedLoginBrandingType, "ManagedLoginBranding"

    define_shape_methods
  end

  class CreateResourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to create a resource server.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # A unique resource server identifier for the resource server. The
    # identifier can be an API friendly name like `solar-system-data`. You
    # can also set an API URL like
    # `https://solar-system-data-api.example.com` as your identifier.
    #
    # Amazon Cognito represents scopes in the access token in the format
    # `$resource-server-identifier/$scope`. Longer scope-identifier strings
    # increase the size of your access tokens.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # A friendly name for the resource server.
    member name : ::String, "Name", required: true

    # A list of custom scopes. Each scope is a key-value map with the keys
    # `ScopeName` and `ScopeDescription`. The name of a custom scope is a
    # combination of `ScopeName` and the resource server `Name` in this
    # request, for example `MyResourceServerName/MyScopeName`.
    member scopes : ::Array(AWS::CognitoIdentityProvider::ResourceServerScopeType), "Scopes"

    define_shape_methods
  end

  class CreateResourceServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the new resource server.
    member resource_server : AWS::CognitoIdentityProvider::ResourceServerType, "ResourceServer", required: true

    define_shape_methods
  end

  class CreateTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to create terms documents.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The ID of the app client that you want to display the new terms
    # documents. Must be an app client in the requested user pool.
    #
    # When you omit this parameter, Amazon Cognito creates the terms
    # documents without an app client. Assign them to app clients later with
    # .
    member client_id : ::String, "ClientId"

    # **Required.**
    # A friendly name for the document that you want to create in the
    # current request. Must begin with `terms-of-use` or `privacy-policy` as
    # identification of the document type. Provide URLs for both
    # `terms-of-use` and `privacy-policy` in separate requests.
    member terms_name : ::String, "TermsName", required: true

    # **Required.**
    # This parameter is reserved for future use and currently accepts only
    # one value.
    member terms_source : (AWS::CognitoIdentityProvider::TermsSourceType | ::String), "TermsSource", converter: AWS::CognitoIdentityProvider::Converters::TermsSourceType, required: true

    # **Required.**
    # This parameter is reserved for future use and currently accepts only
    # one value.
    member enforcement : (AWS::CognitoIdentityProvider::TermsEnforcementType | ::String), "Enforcement", converter: AWS::CognitoIdentityProvider::Converters::TermsEnforcementType, required: true

    # A map of URLs to languages. For each localized language that will view
    # the requested `TermsName`, assign a URL. A selection of
    # `cognito:default` displays for all languages that don't have a
    # language-specific URL.
    #
    # For example, `"cognito:default": "https://terms.example.com",
    # "cognito:spanish": "https://terms.example.com/es"`.
    member links : ::Hash(::String, ::String), "Links"

    define_shape_methods
  end

  class CreateTermsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of your terms documents. Includes a unique identifier for
    # later changes to the terms documents.
    member terms : AWS::CognitoIdentityProvider::TermsType, "Terms"

    define_shape_methods
  end

  # Represents the request to create the user import job.
  class CreateUserImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name for the user import job.
    member job_name : ::String, "JobName", required: true

    # **Required.**
    # The ID of the user pool that you want to import users into.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # You must specify an IAM role that has permission to log import-job
    # results to Amazon CloudWatch Logs. This parameter is the ARN of that
    # role.
    member cloud_watch_logs_role_arn : ::String, "CloudWatchLogsRoleArn", required: true

    # The password hashing algorithm used to generate the hashes in the CSV
    # file for this import job.
    #
    # Valid values: `BCRYPT` | `SCRYPT` | `ARGON2ID` | `PBKDF2_SHA256`
    member password_hashing_algorithm : (AWS::CognitoIdentityProvider::PasswordHashingAlgorithmType | ::String), "PasswordHashingAlgorithm", converter: AWS::CognitoIdentityProvider::Converters::PasswordHashingAlgorithmType

    define_shape_methods
  end

  # Represents the response from the server to the request to create the
  # user import job.
  class CreateUserImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the user import job. Includes logging destination,
    # status, and the Amazon S3 pre-signed URL for CSV upload.
    member user_import_job : AWS::CognitoIdentityProvider::UserImportJobType, "UserImportJob"

    define_shape_methods
  end

  # Represents the request to create a user pool client.
  class CreateUserPoolClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to create an app client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # A friendly name for the app client that you want to create.
    member client_name : ::String, "ClientName", required: true

    # When `true`, generates a client secret for the app client. Client
    # secrets are used with server-side and machine-to-machine applications.
    # Client secrets are automatically generated; you can't specify a secret
    # value. For more information, see [App client
    # types](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-client-apps.html#user-pool-settings-client-app-client-types).
    member generate_secret : ::Bool, "GenerateSecret"

    # A custom client secret that you want to use for the app client. You
    # cannot specify both GenerateSecret as true and provide a ClientSecret
    # value.
    member client_secret : ::String, "ClientSecret"

    # The refresh token time limit. After this limit expires, your user
    # can't use their refresh token. To specify the time unit for
    # `RefreshTokenValidity` as `seconds`, `minutes`, `hours`, or `days`,
    # set a `TokenValidityUnits` value in your API request.
    #
    # For example, when you set `RefreshTokenValidity` as `10` and
    # `TokenValidityUnits` as `days`, your user can refresh their session
    # and retrieve new access and ID tokens for 10 days.
    #
    # The default time unit for `RefreshTokenValidity` in an API request is
    # days. You can't set `RefreshTokenValidity` to 0. If you do, Amazon
    # Cognito overrides the value with the default value of 30 days. *Valid
    # range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your refresh tokens are valid for 30 days.
    member refresh_token_validity : ::Int32, "RefreshTokenValidity"

    # The access token time limit. After this limit expires, your user can't
    # use their access token. To specify the time unit for
    # `AccessTokenValidity` as `seconds`, `minutes`, `hours`, or `days`, set
    # a `TokenValidityUnits` value in your API request.
    #
    # For example, when you set `AccessTokenValidity` to `10` and
    # `TokenValidityUnits` to `hours`, your user can authorize access with
    # their access token for 10 hours.
    #
    # The default time unit for `AccessTokenValidity` in an API request is
    # hours. *Valid range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your access tokens are valid for one hour.
    member access_token_validity : ::Int32, "AccessTokenValidity"

    # The ID token time limit. After this limit expires, your user can't use
    # their ID token. To specify the time unit for `IdTokenValidity` as
    # `seconds`, `minutes`, `hours`, or `days`, set a `TokenValidityUnits`
    # value in your API request.
    #
    # For example, when you set `IdTokenValidity` as `10` and
    # `TokenValidityUnits` as `hours`, your user can authenticate their
    # session with their ID token for 10 hours.
    #
    # The default time unit for `IdTokenValidity` in an API request is
    # hours. *Valid range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your ID tokens are valid for one hour.
    member id_token_validity : ::Int32, "IdTokenValidity"

    # The units that validity times are represented in. The default unit for
    # refresh tokens is days, and the default for ID and access tokens are
    # hours.
    member token_validity_units : AWS::CognitoIdentityProvider::TokenValidityUnitsType, "TokenValidityUnits"

    # The list of user attributes that you want your app client to have read
    # access to. After your user authenticates in your app, their access
    # token authorizes them to read their own attribute value for any
    # attribute in this list.
    #
    # When you don't specify the `ReadAttributes` for your app client, your
    # app can read the values of `email_verified`, `phone_number_verified`,
    # and the standard attributes of your user pool. When your user pool app
    # client has read access to these default attributes, `ReadAttributes`
    # doesn't return any information. Amazon Cognito only populates
    # `ReadAttributes` in the API response if you have specified your own
    # custom set of read attributes.
    member read_attributes : ::Array(::String), "ReadAttributes"

    # The list of user attributes that you want your app client to have
    # write access to. After your user authenticates in your app, their
    # access token authorizes them to set or modify their own attribute
    # value for any attribute in this list.
    #
    # When you don't specify the `WriteAttributes` for your app client, your
    # app can write the values of all standard and custom attributes of your
    # user pool. When your user pool has write access to these default
    # attributes, `WriteAttributes` doesn't return any information. Amazon
    # Cognito only populates `WriteAttributes` in the API response if you
    # have specified your own custom set of write attributes.
    #
    # User attributes are shared by all app clients in a user pool. A value
    # that a user writes through one app client appears in the tokens that
    # every app client issues for that user. If you use an attribute for
    # authorization decisions, for example as a principal tag in an identity
    # pool, remove that attribute from the `WriteAttributes` of every app
    # client in your user pool. For more information, see [Using attributes
    # for access
    # control](https://docs.aws.amazon.com/cognito/latest/developerguide/attributes-for-access-control.html).
    #
    # If your app client allows users to sign in through an IdP, this array
    # must include all attributes that you have mapped to IdP attributes.
    # Amazon Cognito updates mapped attributes when users sign in to your
    # application through an IdP. If your app client does not have write
    # access to a mapped attribute, Amazon Cognito throws an error when it
    # tries to update the attribute. For more information, see [Specifying
    # IdP Attribute Mappings for Your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-specifying-attribute-mapping.html).
    member write_attributes : ::Array(::String), "WriteAttributes"

    # The [authentication
    # flows](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-authentication-flow-methods.html)
    # that you want your user pool client to support. For each app client in
    # your user pool, you can sign in your users with any combination of one
    # or more flows, including with a user name and Secure Remote Password
    # (SRP), a user name and password, or a custom authentication process
    # that you define with Lambda functions.
    #
    # **Note:**
    #
    # If you don't specify a value for `ExplicitAuthFlows`, your app client
    # supports `ALLOW_REFRESH_TOKEN_AUTH`, `ALLOW_USER_SRP_AUTH`, and
    # `ALLOW_CUSTOM_AUTH`.
    #
    # The values for authentication flow options include the following.
    #
    # - `ALLOW_USER_AUTH`: Enable selection-based sign-in with `USER_AUTH`.
    #   This setting covers username-password, secure remote password (SRP),
    #   passwordless, and passkey authentication. This authentiation flow
    #   can do username-password and SRP authentication without other
    #   `ExplicitAuthFlows` permitting them. For example users can complete
    #   an SRP challenge through `USER_AUTH` without the flow
    #   `USER_SRP_AUTH` being active for the app client. This flow doesn't
    #   include `CUSTOM_AUTH`. To activate this setting, your user pool must
    #   be in the [Essentials
    #   tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    #   or higher.
    # - `ALLOW_ADMIN_USER_PASSWORD_AUTH`: Enable admin based user password
    #   authentication flow `ADMIN_USER_PASSWORD_AUTH`. This setting
    #   replaces the `ADMIN_NO_SRP_AUTH` setting. With this authentication
    #   flow, your app passes a user name and password to Amazon Cognito in
    #   the request, instead of using the Secure Remote Password (SRP)
    #   protocol to securely transmit the password.
    # - `ALLOW_CUSTOM_AUTH`: Enable Lambda trigger based authentication.
    # - `ALLOW_USER_PASSWORD_AUTH`: Enable user password-based
    #   authentication. In this flow, Amazon Cognito receives the password
    #   in the request instead of using the SRP protocol to verify
    #   passwords.
    # - `ALLOW_USER_SRP_AUTH`: Enable SRP-based authentication.
    # - `ALLOW_REFRESH_TOKEN_AUTH`: Enable authflow to refresh tokens.
    # - `ALLOW_TOKEN_EXCHANGE_IMPERSONATION` – Use this flow to request
    #   `GetDerivedToken` token exchanges without an `ActorToken`. The
    #   issued token represents the subject user directly.
    # - `ALLOW_TOKEN_EXCHANGE_DELEGATION` – Use this flow to request
    #   `GetDerivedToken` token exchanges that include an `ActorToken`. The
    #   issued token carries an `act` claim that identifies the intermediary
    #   acting on the behalf of the subject.
    #
    # In some environments, you will see the values `ADMIN_NO_SRP_AUTH`,
    # `CUSTOM_AUTH_FLOW_ONLY`, or `USER_PASSWORD_AUTH`. You can't assign
    # these legacy `ExplicitAuthFlows` values to user pool clients at the
    # same time as values that begin with `ALLOW_`, like
    # `ALLOW_USER_SRP_AUTH`.
    member explicit_auth_flows : ::Array((AWS::CognitoIdentityProvider::ExplicitAuthFlowsType | ::String)), "ExplicitAuthFlows", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::ExplicitAuthFlowsType)

    # A list of provider names for the identity providers (IdPs) that are
    # supported on this client. The following are supported: `COGNITO`,
    # `Facebook`, `Google`, `SignInWithApple`, and `LoginWithAmazon`. You
    # can also specify the names that you configured for the SAML and OIDC
    # IdPs in your user pool, for example `MySAMLIdP` or `MyOIDCIdP`.
    #
    # This parameter sets the IdPs that [managed
    # login](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html)
    # will display on the login page for your app client. The removal of
    # `COGNITO` from this list doesn't prevent authentication operations for
    # local users with the user pools API in an Amazon Web Services SDK. The
    # only way to prevent SDK-based authentication is to block access with a
    # [WAF
    # rule](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-waf.html).
    member supported_identity_providers : ::Array(::String), "SupportedIdentityProviders"

    # A list of allowed redirect, or callback, URLs for managed login
    # authentication. These URLs are the paths where you want to send your
    # users' browsers after they complete authentication with managed login
    # or a third-party IdP. Typically, callback URLs are the home of an
    # application that uses OAuth or OIDC libraries to process
    # authentication outcomes.
    #
    # A redirect URI must meet the following requirements:
    #
    # - Be an absolute URI.
    # - Be registered with the authorization server. Amazon Cognito doesn't
    #   accept authorization requests with `redirect_uri` values that aren't
    #   in the list of `CallbackURLs` that you provide in this parameter.
    # - Not include a fragment component.
    #
    # See [OAuth 2.0 - Redirection
    # Endpoint](https://tools.ietf.org/html/rfc6749#section-3.1.2).
    #
    # Amazon Cognito requires HTTPS over HTTP except for callback URLs to
    # `http://localhost`, `http://127.0.0.1` and `http://[::1]`. These
    # callback URLs are for testing purposes only. You can specify custom
    # TCP ports for your callback URLs.
    #
    # App callback URLs such as `myapp://example` are also supported.
    member callback_ur_ls : ::Array(::String), "CallbackURLs"

    # A list of allowed logout URLs for managed login authentication. When
    # you pass `logout_uri` and `client_id` parameters to `/logout`, Amazon
    # Cognito signs out your user and redirects them to the logout URL. This
    # parameter describes the URLs that you want to be the permitted targets
    # of `logout_uri`. A typical use of these URLs is when a user selects
    # "Sign out" and you redirect them to your public homepage. For more
    # information, see [Logout
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/logout-endpoint.html).
    member logout_ur_ls : ::Array(::String), "LogoutURLs"

    # The default redirect URI. In app clients with one assigned IdP,
    # replaces `redirect_uri` in authentication requests. Must be in the
    # `CallbackURLs` list.
    member default_redirect_uri : ::String, "DefaultRedirectURI"

    # The OAuth grant types that you want your app client to generate for
    # clients in managed login authentication. To create an app client that
    # generates client credentials grants, you must add `client_credentials`
    # as the only allowed OAuth flow.
    #
    # code
    #
    # Use a code grant flow, which provides an authorization code as the
    # response. This code can be exchanged for access tokens with the
    # `/oauth2/token` endpoint.
    #
    # implicit
    #
    # Issue the access token, and the ID token when scopes like `openid` and
    # `profile` are requested, directly to your user.
    #
    # client_credentials
    #
    # Issue the access token from the `/oauth2/token` endpoint directly to a
    # non-person user, authorized by a combination of the client ID and
    # client secret.
    member allowed_o_auth_flows : ::Array((AWS::CognitoIdentityProvider::OAuthFlowType | ::String)), "AllowedOAuthFlows", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::OAuthFlowType)

    # The OAuth, OpenID Connect (OIDC), and custom scopes that you want to
    # permit your app client to authorize access with. Scopes govern access
    # control to user pool self-service API operations, user data from the
    # `userInfo` endpoint, and third-party APIs. Scope values include
    # `phone`, `email`, `openid`, and `profile`. The
    # `aws.cognito.signin.user.admin` scope authorizes user self-service
    # operations. Custom scopes with resource servers authorize access to
    # external APIs.
    member allowed_o_auth_scopes : ::Array(::String), "AllowedOAuthScopes"

    # Set to `true` to use OAuth 2.0 authorization server features in your
    # app client.
    #
    # This parameter must have a value of `true` before you can configure
    # the following features in your app client.
    #
    # - `CallBackURLs`: Callback URLs.
    # - `LogoutURLs`: Sign-out redirect URLs.
    # - `AllowedOAuthScopes`: OAuth 2.0 scopes.
    # - `AllowedOAuthFlows`: Support for authorization code, implicit, and
    #   client credentials OAuth 2.0 grants.
    #
    # To use authorization server features, configure one of these features
    # in the Amazon Cognito console or set `AllowedOAuthFlowsUserPoolClient`
    # to `true` in a `CreateUserPoolClient` or `UpdateUserPoolClient` API
    # request. If you don't set a value for
    # `AllowedOAuthFlowsUserPoolClient` in a request with the CLI or SDKs,
    # it defaults to `false`. When `false`, only SDK-based API sign-in is
    # permitted.
    member allowed_o_auth_flows_user_pool_client : ::Bool, "AllowedOAuthFlowsUserPoolClient"

    # The user pool analytics configuration for collecting metrics and
    # sending them to your Amazon Pinpoint campaign.
    #
    # In Amazon Web Services Regions where Amazon Pinpoint isn't available,
    # user pools might not have access to analytics or might be configurable
    # with campaigns in the US East (N. Virginia) Region. For more
    # information, see [Using Amazon Pinpoint
    # analytics](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-pinpoint-integration.html).
    member analytics_configuration : AWS::CognitoIdentityProvider::AnalyticsConfigurationType, "AnalyticsConfiguration"

    # When `ENABLED`, suppresses messages that might indicate a valid user
    # exists when someone attempts sign-in. This parameters sets your
    # preference for the errors and responses that you want Amazon Cognito
    # APIs to return during authentication, account confirmation, and
    # password recovery when the user doesn't exist in the user pool. When
    # set to `ENABLED` and the user doesn't exist, authentication returns an
    # error indicating either the username or password was incorrect.
    # Account confirmation and password recovery return a response
    # indicating a code was sent to a simulated destination. When set to
    # `LEGACY`, those APIs return a `UserNotFoundException` exception if the
    # user doesn't exist in the user pool.
    #
    # Defaults to `LEGACY`.
    member prevent_user_existence_errors : (AWS::CognitoIdentityProvider::PreventUserExistenceErrorTypes | ::String), "PreventUserExistenceErrors", converter: AWS::CognitoIdentityProvider::Converters::PreventUserExistenceErrorTypes

    # Activates or deactivates [token
    # revocation](https://docs.aws.amazon.com/cognito/latest/developerguide/token-revocation.html)
    # in the target app client.
    #
    # If you don't include this parameter, token revocation is automatically
    # activated for the new user pool client.
    member enable_token_revocation : ::Bool, "EnableTokenRevocation"

    # When `true`, your application can include additional `UserContextData`
    # in authentication requests. This data includes the IP address, and
    # contributes to analysis by threat protection features. For more
    # information about propagation of user context data, see [Adding
    # session data to API
    # requests](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-adaptive-authentication.html#user-pool-settings-adaptive-authentication-device-fingerprint).
    # If you don’t include this parameter, you can't send the source IP
    # address to Amazon Cognito threat protection features. You can only
    # activate `EnablePropagateAdditionalUserContextData` in an app client
    # that has a client secret.
    member enable_propagate_additional_user_context_data : ::Bool, "EnablePropagateAdditionalUserContextData"

    # Amazon Cognito creates a session token for each API request in an
    # authentication flow. `AuthSessionValidity` is the duration, in
    # minutes, of that session token. Your user pool native user must
    # respond to each authentication challenge before the session expires.
    member auth_session_validity : ::Int32, "AuthSessionValidity"

    # The configuration of your app client for refresh token rotation. When
    # enabled, your app client issues new ID, access, and refresh tokens
    # when users renew their sessions with refresh tokens. When disabled,
    # token refresh issues only ID and access tokens.
    member refresh_token_rotation : AWS::CognitoIdentityProvider::RefreshTokenRotationType, "RefreshTokenRotation"

    # Specifies whether Amazon Cognito stores and manages this app client's
    # secret in [Amazon Web Services Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/intro.html)
    # instead of returning the plaintext value. Applies only when
    # `GenerateSecret` is `true`. When you set this parameter to `true`, the
    # response returns `ClientSecretArn` instead of `ClientSecret`. Amazon
    # Cognito starts the first rotation of the secret right away, and then
    # rotates the secret every 7 days by default. You can change the
    # rotation schedule in Secrets Manager.
    #
    # Defaults to `false`. If you don't set this parameter, Amazon Cognito
    # doesn't manage the secret in Secrets Manager and returns the plaintext
    # `ClientSecret` value. The Amazon Cognito console turns on this option
    # by default when it creates an app client with a generated client
    # secret.
    member publish_secrets_in_aws_secrets_manager : ::Bool, "PublishSecretsInAWSSecretsManager"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_name="
      @client_name.inspect(io)
      io << ", generate_secret="
      @generate_secret.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", refresh_token_validity="
      @refresh_token_validity.inspect(io)
      io << ", access_token_validity="
      @access_token_validity.inspect(io)
      io << ", id_token_validity="
      @id_token_validity.inspect(io)
      io << ", token_validity_units="
      @token_validity_units.inspect(io)
      io << ", read_attributes="
      @read_attributes.inspect(io)
      io << ", write_attributes="
      @write_attributes.inspect(io)
      io << ", explicit_auth_flows="
      @explicit_auth_flows.inspect(io)
      io << ", supported_identity_providers="
      @supported_identity_providers.inspect(io)
      io << ", callback_ur_ls="
      @callback_ur_ls.inspect(io)
      io << ", logout_ur_ls="
      @logout_ur_ls.inspect(io)
      io << ", default_redirect_uri="
      @default_redirect_uri.inspect(io)
      io << ", allowed_o_auth_flows="
      @allowed_o_auth_flows.inspect(io)
      io << ", allowed_o_auth_scopes="
      @allowed_o_auth_scopes.inspect(io)
      io << ", allowed_o_auth_flows_user_pool_client="
      @allowed_o_auth_flows_user_pool_client.inspect(io)
      io << ", analytics_configuration="
      @analytics_configuration.inspect(io)
      io << ", prevent_user_existence_errors="
      @prevent_user_existence_errors.inspect(io)
      io << ", enable_token_revocation="
      @enable_token_revocation.inspect(io)
      io << ", enable_propagate_additional_user_context_data="
      @enable_propagate_additional_user_context_data.inspect(io)
      io << ", auth_session_validity="
      @auth_session_validity.inspect(io)
      io << ", refresh_token_rotation="
      @refresh_token_rotation.inspect(io)
      io << ", publish_secrets_in_aws_secrets_manager="
      @publish_secrets_in_aws_secrets_manager.inspect(io)
      io << ">"
    end
  end

  # Represents the response from the server to create a user pool client.
  class CreateUserPoolClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the new app client.
    member user_pool_client : AWS::CognitoIdentityProvider::UserPoolClientType, "UserPoolClient"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_client="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateUserPoolDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain string. For custom domains, this is the fully-qualified
    # domain name, such as `auth.example.com`. For prefix domains, this is
    # the prefix alone, such as `myprefix`. A prefix value of `myprefix` for
    # a user pool in the `us-east-1` Region results in a domain of
    # `myprefix.auth.us-east-1.amazoncognito.com`.
    member domain : ::String, "Domain", required: true

    # **Required.**
    # The ID of the user pool where you want to add a domain.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The version of managed login branding that you want to apply to your
    # domain. A value of `1` indicates hosted UI (classic) and a version of
    # `2` indicates managed login.
    #
    # Managed login requires that your user pool be configured for any
    # [feature
    # plan](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-sign-in-feature-plans.html)
    # other than `Lite`.
    #
    # A `ManagedLoginVersion` value of `2` does not activate managed login
    # pages for your app client. When you create an app client
    # programmatically, your app client has no branding style. To use
    # managed login, create a branding style using the
    # [CreateManagedLoginBranding](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_CreateManagedLoginBranding.html)
    # operation. When you use the console, Amazon Cognito assigns a default
    # branding style automatically. When you use the API or an SDK, you must
    # create a branding style yourself.
    member managed_login_version : ::Int32, "ManagedLoginVersion"

    # The configuration for a custom domain. Configures your domain with an
    # Certificate Manager certificate in the `us-east-1` Region.
    #
    # Provide this parameter only if you want to use a [custom
    # domain](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-add-custom-domain.html)
    # for your user pool. Otherwise, you can omit this parameter and use a
    # [prefix
    # domain](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-assign-domain-prefix.html)
    # instead.
    #
    # When you create a custom domain, the passkey RP ID defaults to the
    # custom domain. If you had a prefix domain active, this will cause
    # passkey integration for your prefix domain to stop working due to a
    # mismatch in RP ID. To keep the prefix domain passkey integration
    # working, you can explicitly set RP ID to the prefix domain.
    member custom_domain_config : AWS::CognitoIdentityProvider::CustomDomainConfigType, "CustomDomainConfig"

    # The configuration of routing for requests to the domain for replicas
    # of a replicated user pool. The routing configuration is currently only
    # supported for custom domains.
    member routing : AWS::CognitoIdentityProvider::RoutingType, "Routing"

    define_shape_methods
  end

  class CreateUserPoolDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of managed login branding applied your domain. A value of
    # `1` indicates hosted UI (classic) and a version of `2` indicates
    # managed login.
    member managed_login_version : ::Int32, "ManagedLoginVersion"

    # The fully-qualified domain name (FQDN) of the Amazon CloudFront
    # distribution that hosts your managed login or classic hosted UI pages.
    # Your domain-name authority must have an alias record that points
    # requests for your custom domain to this FQDN. Amazon Cognito returns
    # this value if you set a custom domain with `CustomDomainConfig`. If
    # you set an Amazon Cognito prefix domain, this parameter returns null.
    member cloud_front_domain : ::String, "CloudFrontDomain"

    # The routing configuration that was applied to the user pool domain.
    member routing : AWS::CognitoIdentityProvider::RoutingType, "Routing"

    define_shape_methods
  end

  class CreateUserPoolReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool to replicate.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The Amazon Web Services Region where you want to create the replica
    # user pool.
    member region_name : ::String, "RegionName", required: true

    # A map of tags to assign to the replica user pool. Each tag consists of
    # a key and an optional value, both of which you define. You can
    # maintain tags independently on replica user pools.
    member user_pool_tags : ::Hash(::String, ::String), "UserPoolTags"

    define_shape_methods
  end

  class CreateUserPoolReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the created user pool replica, including its status
    # and role.
    member user_pool_replica : AWS::CognitoIdentityProvider::UserPoolReplicaType, "UserPoolReplica"

    define_shape_methods
  end

  # Represents the request to create a user pool.
  class CreateUserPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name for your user pool.
    member pool_name : ::String, "PoolName", required: true

    # The password policy and sign-in policy in the user pool. The password
    # policy sets options like password complexity requirements and password
    # history. The sign-in policy sets the options available to applications
    # in [choice-based
    # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-selection-sdk.html#authentication-flows-selection-choice).
    member policies : AWS::CognitoIdentityProvider::UserPoolPolicyType, "Policies"

    # When active, `DeletionProtection` prevents accidental deletion of your
    # user pool. Before you can delete a user pool that you have protected
    # against deletion, you must deactivate this feature.
    #
    # When you try to delete a protected user pool in a `DeleteUserPool` API
    # request, Amazon Cognito returns an `InvalidParameterException` error.
    # To delete a protected user pool, send a new `DeleteUserPool` request
    # after you deactivate deletion protection in an `UpdateUserPool` API
    # request.
    member deletion_protection : (AWS::CognitoIdentityProvider::DeletionProtectionType | ::String), "DeletionProtection", converter: AWS::CognitoIdentityProvider::Converters::DeletionProtectionType

    # A collection of user pool Lambda triggers. Amazon Cognito invokes
    # triggers at several possible stages of authentication operations.
    # Triggers can modify the outcome of the operations that invoked them.
    member lambda_config : AWS::CognitoIdentityProvider::LambdaConfigType, "LambdaConfig"

    # The attributes that you want your user pool to automatically verify.
    # For more information, see [Verifying contact information at
    # sign-up](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#allowing-users-to-sign-up-and-confirm-themselves).
    member auto_verified_attributes : ::Array((AWS::CognitoIdentityProvider::VerifiedAttributeType | ::String)), "AutoVerifiedAttributes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::VerifiedAttributeType)

    # Attributes supported as an alias for this user pool. For more
    # information about alias attributes, see [Customizing sign-in
    # attributes](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html#user-pool-settings-aliases).
    member alias_attributes : ::Array((AWS::CognitoIdentityProvider::AliasAttributeType | ::String)), "AliasAttributes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::AliasAttributeType)

    # Specifies whether a user can use an email address or phone number as a
    # username when they sign up. For more information, see [Customizing
    # sign-in
    # attributes](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html#user-pool-settings-aliases).
    member username_attributes : ::Array((AWS::CognitoIdentityProvider::UsernameAttributeType | ::String)), "UsernameAttributes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::UsernameAttributeType)

    # This parameter is no longer used.
    member sms_verification_message : ::String, "SmsVerificationMessage"

    # This parameter is no longer used.
    member email_verification_message : ::String, "EmailVerificationMessage"

    # This parameter is no longer used.
    member email_verification_subject : ::String, "EmailVerificationSubject"

    # The template for the verification message that your user pool delivers
    # to users who set an email address or phone number attribute.
    #
    # Set the email message type that corresponds to your
    # `DefaultEmailOption` selection. For `CONFIRM_WITH_LINK`, specify an
    # `EmailMessageByLink` and leave `EmailMessage` blank. For
    # `CONFIRM_WITH_CODE`, specify an `EmailMessage` and leave
    # `EmailMessageByLink` blank. When you supply both parameters with
    # either choice, Amazon Cognito returns an error.
    member verification_message_template : AWS::CognitoIdentityProvider::VerificationMessageTemplateType, "VerificationMessageTemplate"

    # The contents of the SMS message that your user pool sends to users in
    # SMS OTP and MFA authentication.
    member sms_authentication_message : ::String, "SmsAuthenticationMessage"

    # Sets multi-factor authentication (MFA) to be on, off, or optional.
    # When `ON`, all users must set up MFA before they can sign in. When
    # `OPTIONAL`, your application must make a client-side determination of
    # whether a user wants to register an MFA device. For user pools with
    # adaptive authentication with threat protection, choose `OPTIONAL`.
    #
    # When `MfaConfiguration` is `OPTIONAL`, managed login doesn't
    # automatically prompt users to set up MFA. Amazon Cognito generates MFA
    # prompts in API responses and in managed login for users who have
    # chosen and configured a preferred MFA factor.
    #
    # The `CreateUserPool` operation supports only SMS MFA configuration. If
    # you set `MfaConfiguration` to either of these values, include an
    # `SmsConfiguration` in the same request:
    #
    # - `ON` – Requires MFA for all users
    # - `OPTIONAL` – Makes MFA optional for each user
    #
    # If you omit `SmsConfiguration`, the operation returns an
    # `InvalidParameterException`. To configure TOTP or email MFA, use the
    # [SetUserPoolMfaConfig](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_SetUserPoolMfaConfig.html)
    # operation. You can also use `SetUserPoolMfaConfig` to add MFA factors
    # later.
    member mfa_configuration : (AWS::CognitoIdentityProvider::UserPoolMfaType | ::String), "MfaConfiguration", converter: AWS::CognitoIdentityProvider::Converters::UserPoolMfaType

    # The settings for updates to user attributes. These settings include
    # the property `AttributesRequireVerificationBeforeUpdate`, a user-pool
    # setting that tells Amazon Cognito how to handle changes to the value
    # of your users' email address and phone number attributes. For more
    # information, see [Verifying updates to email addresses and phone
    # numbers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-email-phone-verification.html#user-pool-settings-verifications-verify-attribute-updates).
    member user_attribute_update_settings : AWS::CognitoIdentityProvider::UserAttributeUpdateSettingsType, "UserAttributeUpdateSettings"

    # The device-remembering configuration for a user pool. Device
    # remembering or device tracking is a "Remember me on this device"
    # option for user pools that perform authentication with the device key
    # of a trusted device in the back end, instead of a user-provided MFA
    # code. For more information about device authentication, see [Working
    # with user devices in your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    # A null value indicates that you have deactivated device remembering in
    # your user pool.
    #
    # **Note:**
    #
    # When you provide a value for any `DeviceConfiguration` field, you
    # activate the Amazon Cognito device-remembering feature. For more
    # information, see [Working with
    # devices](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    member device_configuration : AWS::CognitoIdentityProvider::DeviceConfigurationType, "DeviceConfiguration"

    # The email configuration of your user pool. The email configuration
    # type sets your preferred sending method, Amazon Web Services Region,
    # and sender for messages from your user pool.
    member email_configuration : AWS::CognitoIdentityProvider::EmailConfigurationType, "EmailConfiguration"

    # The settings for your Amazon Cognito user pool to send SMS messages
    # with Amazon Simple Notification Service. To send SMS messages with
    # Amazon SNS in the Amazon Web Services Region that you want, the Amazon
    # Cognito user pool uses an Identity and Access Management (IAM) role in
    # your Amazon Web Services account. For more information see [SMS
    # message
    # settings](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html).
    member sms_configuration : AWS::CognitoIdentityProvider::SmsConfigurationType, "SmsConfiguration"

    # The tag keys and values to assign to the user pool. A tag is a label
    # that you can use to categorize and manage user pools in different
    # ways, such as by purpose, owner, environment, or other criteria.
    member user_pool_tags : ::Hash(::String, ::String), "UserPoolTags"

    # The configuration for administrative creation of users. Includes the
    # template for the invitation message for new users, the duration of
    # temporary passwords, and permitting self-service sign-up.
    member admin_create_user_config : AWS::CognitoIdentityProvider::AdminCreateUserConfigType, "AdminCreateUserConfig"

    # An array of attributes for the new user pool. You can add custom
    # attributes and modify the properties of default attributes. The
    # specifications in this parameter set the required attributes in your
    # user pool. For more information, see [Working with user
    # attributes](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html).
    member schema : ::Array(AWS::CognitoIdentityProvider::SchemaAttributeType), "Schema"

    # Contains settings for activation of threat protection, including the
    # operating mode and additional authentication types. To log user
    # security information but take no action, set to `AUDIT`. To configure
    # automatic security responses to potentially unwanted traffic to your
    # user pool, set to `ENFORCED`.
    #
    # For more information, see [Adding advanced security to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-advanced-security.html).
    # To activate this setting, your user pool must be on the [Plus
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
    member user_pool_add_ons : AWS::CognitoIdentityProvider::UserPoolAddOnsType, "UserPoolAddOns"

    # The dynamic client registration configuration for the user pool. With
    # dynamic client registration, applications can register their own app
    # clients at runtime through the registration endpoint of your user pool
    # domain. To activate this setting, your user pool must be in the
    # [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member dcr_configuration : AWS::CognitoIdentityProvider::DcrConfigurationType, "DcrConfiguration"

    # Sets the case sensitivity option for sign-in usernames. When
    # `CaseSensitive` is `false` (case insensitive), users can sign in with
    # any combination of capital and lowercase letters. For example,
    # `username`, `USERNAME`, or `UserName`, or for email,
    # `email@example.com` or `EMaiL@eXamplE.Com`. For most use cases, set
    # case sensitivity to `false` as a best practice. When usernames and
    # email addresses are case insensitive, Amazon Cognito treats any
    # variation in case as the same user, and prevents a case variation from
    # being assigned to the same attribute for a different user.
    #
    # When `CaseSensitive` is `true` (case sensitive), Amazon Cognito
    # interprets `USERNAME` and `UserName` as distinct users.
    #
    # This configuration is immutable after you set it.
    member username_configuration : AWS::CognitoIdentityProvider::UsernameConfigurationType, "UsernameConfiguration"

    # The available verified method a user can use to recover their password
    # when they call `ForgotPassword`. You can use this setting to define a
    # preferred method when a user has more than one method available. With
    # this setting, SMS doesn't qualify for a valid password recovery
    # mechanism if the user also has SMS multi-factor authentication (MFA)
    # activated. Email MFA is also disqualifying for account recovery with
    # email. In the absence of this setting, Amazon Cognito uses the legacy
    # behavior to determine the recovery method where SMS is preferred over
    # email.
    #
    # As a best practice, configure both `verified_email` and
    # `verified_phone_number`, with one having a higher priority than the
    # other.
    member account_recovery_setting : AWS::CognitoIdentityProvider::AccountRecoverySettingType, "AccountRecoverySetting"

    # The user pool [feature
    # plan](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-sign-in-feature-plans.html),
    # or tier. This parameter determines the eligibility of the user pool
    # for features like managed login, access-token customization, and
    # threat protection. Defaults to `ESSENTIALS`.
    member user_pool_tier : (AWS::CognitoIdentityProvider::UserPoolTierType | ::String), "UserPoolTier", converter: AWS::CognitoIdentityProvider::Converters::UserPoolTierType

    # The key configuration for the user pool. Specifies the key type and
    # KMS key ARN for encryption.
    member key_configuration : AWS::CognitoIdentityProvider::KeyConfigurationType, "KeyConfiguration"

    # The issuer configuration for the user pool. Specifies the issuer type
    # for token generation.
    member issuer_configuration : AWS::CognitoIdentityProvider::IssuerConfigurationType, "IssuerConfiguration"

    # The custom names for the authentication context class reference (ACR)
    # levels in your user pool. Amazon Cognito defines four fixed ACR levels
    # that represent increasing authentication assurance. The combination of
    # authentication factors that satisfies each level is fixed and you
    # can't change it. With this configuration, you customize only the URI
    # name that Amazon Cognito reports for each level in the `acr` token
    # claim.
    #
    # You can override a subset of the levels. By default, the levels are
    # named `urn:cognito:loa:1` through `urn:cognito:loa:4`, and Amazon
    # Cognito applies the default name to any level that you don't specify.
    # Each name must be unique across all four levels, including any default
    # names that apply to levels you don't override. A name can contain any
    # character that is valid in a URL or a URN.
    #
    # Configuring custom ACR level names requires the Essentials or Plus
    # feature plan. To activate this setting, your user pool must be in the
    # [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member acr_configuration : ::Hash(::String, AWS::CognitoIdentityProvider::AcrLevelConfigType), "AcrConfiguration"

    define_shape_methods
  end

  # Represents the response from the server for the request to create a user
  # pool.
  class CreateUserPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the created user pool.
    member user_pool : AWS::CognitoIdentityProvider::UserPoolType, "UserPool"

    define_shape_methods
  end

  # The configuration for a custom domain, including the SSL certificate and
  # TLS security policy.
  class CustomDomainConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of an Certificate Manager SSL
    # certificate. You use this certificate for the subdomain of your custom
    # domain.
    member certificate_arn : ::String, "CertificateArn", required: true

    # The security policy for the custom domain. Defines the minimum TLS
    # version and cipher suites that Amazon CloudFront supports when
    # communicating with clients. For specific guidance, see [Supported
    # protocols and ciphers between viewers and
    # CloudFront](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/secure-connections-supported-viewer-protocols-ciphers.html).
    # Valid values are as follows:
    #
    # - `TLS_V1_3_2025` (strictest): A post-quantum-ready policy requiring
    #   TLS 1.3. It provides the strongest security posture and is ideal for
    #   workloads where all clients and browsers are updated to the latest
    #   versions. [Supported protocols and ciphers for
    #   TLSv1.3_2025](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/secure-connections-supported-viewer-protocols-ciphers.html).
    # - `TLS_V1_2_2021` (recommended): A post-quantum-ready policy which
    #   prefers TLS 1.3 but allows fallback to TLS 1.2 to accommodate older
    #   clients. It is the recommended minimum for typical commercial-grade
    #   consumer applications. [Supported protocols and ciphers for
    #   TLSv1.2_2021](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/secure-connections-supported-viewer-protocols-ciphers.html).
    # - `TLS_V1` (strongly discouraged): Permits fallback to TLS 1.0. It
    #   offers the broadest compatibility, including support for legacy
    #   clients that are more than a decade old. This compatibility comes at
    #   the expense of allowing TLS versions and cryptographic algorithms
    #   that are no longer considered safe for commercial use. [Supported
    #   protocols and ciphers for
    #   TLSv1](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/secure-connections-supported-viewer-protocols-ciphers.html).
    member security_policy : (AWS::CognitoIdentityProvider::SecurityPolicyType | ::String), "SecurityPolicy", converter: AWS::CognitoIdentityProvider::Converters::SecurityPolicyType

    define_shape_methods
  end

  # The properties of a custom email sender Lambda trigger.
  class CustomEmailLambdaVersionConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user pool trigger version of the request that Amazon Cognito sends
    # to your Lambda function. Higher-numbered versions add fields that
    # support new features.
    #
    # You must use a `LambdaVersion` of `V1_0` with a custom sender
    # function.
    member lambda_version : (AWS::CognitoIdentityProvider::CustomEmailSenderLambdaVersionType | ::String), "LambdaVersion", converter: AWS::CognitoIdentityProvider::Converters::CustomEmailSenderLambdaVersionType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the function that you want to assign
    # to your Lambda trigger.
    member lambda_arn : ::String, "LambdaArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::CustomEmailSenderLambdaVersionType, CustomEmailSenderLambdaVersionType,
    {V10, "V1_0", ""},
  )

  # The properties of a custom SMS sender Lambda trigger.
  class CustomSMSLambdaVersionConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user pool trigger version of the request that Amazon Cognito sends
    # to your Lambda function. Higher-numbered versions add fields that
    # support new features.
    #
    # You must use a `LambdaVersion` of `V1_0` with a custom sender
    # function.
    member lambda_version : (AWS::CognitoIdentityProvider::CustomSMSSenderLambdaVersionType | ::String), "LambdaVersion", converter: AWS::CognitoIdentityProvider::Converters::CustomSMSSenderLambdaVersionType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the function that you want to assign
    # to your Lambda trigger.
    member lambda_arn : ::String, "LambdaArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::CustomSMSSenderLambdaVersionType, CustomSMSSenderLambdaVersionType,
    {V10, "V1_0", ""},
  )

  # The dynamic client registration configuration for a user pool. Dynamic
  # client registration lets applications register their own app clients at
  # runtime through the registration endpoint of your user pool domain. To
  # activate this setting, your user pool must be in the [Essentials
  # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
  # or higher.
  #
  # Applications register app clients at the `/oauth2/register` endpoint of
  # your user pool domain. In authenticated registration, the application
  # sends an access token from your user pool that has the
  # `aws.cognito/dcr/register` scope. In open registration, the application
  # doesn't send a token.
  #
  # When you include this configuration in an `UpdateUserPool` request,
  # Amazon Cognito replaces the existing configuration with the one that you
  # provide.
  class DcrConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether dynamic client registration is turned on for the
    # user pool. If you provide a dynamic client registration configuration
    # without this value, Amazon Cognito turns dynamic client registration
    # on.
    member enable_status : (AWS::CognitoIdentityProvider::StatusType | ::String), "EnableStatus", converter: AWS::CognitoIdentityProvider::Converters::StatusType

    # Specifies whether open registration is turned on. When open
    # registration is on, applications can register app clients without an
    # initial access token. The default value is `false`.
    member open_dcr_enabled : ::Bool, "OpenDcrEnabled", default: false

    # The OAuth grant types that an app client created through authenticated
    # registration can request. If you don't set this value, authenticated
    # registration permits the `code` and `client_credentials` grant types.
    # If you set an empty list, Amazon Cognito rejects authenticated
    # registration requests. Dynamic client registration supports the
    # following values. Amazon Cognito accepts `implicit` in this list but
    # ignores it.
    #
    # code
    #
    # Use a code grant flow, which provides an authorization code as the
    # response. This code can be exchanged for access tokens with the
    # `/oauth2/token` endpoint.
    #
    # client_credentials
    #
    # Issue the access token from the `/oauth2/token` endpoint directly to a
    # non-person user using a combination of the client ID and client
    # secret.
    member authenticated_grant_types : ::Array((AWS::CognitoIdentityProvider::OAuthFlowType | ::String)), "AuthenticatedGrantTypes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::OAuthFlowType)

    # The OAuth grant types that an app client created through open
    # registration can request. If you don't set this value, open
    # registration permits only the `code` grant type. If you set an empty
    # list, Amazon Cognito rejects open registration requests. If you add
    # `client_credentials`, anyone can register an app client that requests
    # machine-to-machine (M2M) access tokens, and you pay for the M2M token
    # requests that those app clients make. Dynamic client registration
    # supports the following values. Amazon Cognito accepts `implicit` in
    # this list but ignores it.
    #
    # code
    #
    # Use a code grant flow, which provides an authorization code as the
    # response. This code can be exchanged for access tokens with the
    # `/oauth2/token` endpoint.
    #
    # client_credentials
    #
    # Issue the access token from the `/oauth2/token` endpoint directly to a
    # non-person user using a combination of the client ID and client
    # secret.
    member open_dcr_grant_types : ::Array((AWS::CognitoIdentityProvider::OAuthFlowType | ::String)), "OpenDcrGrantTypes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::OAuthFlowType)

    # The scopes that an app client created through dynamic client
    # registration can request, in addition to the standard OpenID Connect
    # (OIDC) scopes. You can include custom scopes from your resource
    # servers and `aws.cognito.signin.user.admin`. Registered app clients
    # can request the OIDC scopes `openid`, `email`, `phone`, and `profile`
    # without listing them here. If you don't set this value, registered app
    # clients can request only the OIDC scopes. A registered app client
    # can't request the `aws.cognito/dcr/register` scope, even if you
    # include it in this list.
    member allowed_scopes : ::Array(::String), "AllowedScopes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::DefaultEmailOptionType, DefaultEmailOptionType,
    {ConfirmWithLink, "CONFIRM_WITH_LINK", ""},
    {ConfirmWithCode, "CONFIRM_WITH_CODE", ""},
  )

  class DeleteCIMDPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the CIMD policy.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the CIMD policy that you want to delete.
    member cimd_policy_id : ::String, "CIMDPolicyId", required: true

    define_shape_methods
  end

  class DeleteCIMDPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the group that you want to delete.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The ID of the user pool where you want to delete the group.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  class DeleteIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to delete the identity
    # provider.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the IdP that you want to delete.
    member provider_name : ::String, "ProviderName", required: true

    define_shape_methods
  end

  class DeleteManagedLoginBrandingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the managed login branding style that you want to delete.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId", required: true

    # **Required.**
    # The ID of the user pool that contains the managed login branding style
    # that you want to delete.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  class DeleteResourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to delete the resource server.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The identifier of the resource server that you want to delete.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class DeleteTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the terms documents that you want to delete.
    member terms_id : ::String, "TermsId", required: true

    # **Required.**
    # The ID of the user pool that contains the terms documents that you
    # want to delete.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  # Represents the request to delete user attributes.
  class DeleteUserAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of strings representing the user attribute names you want to
    # delete.
    #
    # For custom attributes, you must prepend the `custom:` prefix to the
    # attribute name, for example `custom:department`.
    member user_attribute_names : ::Array(::String), "UserAttributeNames", required: true

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_attribute_names="
      @user_attribute_names.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the response from the server to delete user attributes.
  class DeleteUserAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request to delete a user pool client.
  class DeleteUserPoolClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to delete the client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the user pool app client that you want to delete.
    member client_id : ::String, "ClientId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request to delete a specific client secret from a user pool app
  # client.
  class DeleteUserPoolClientSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the app client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client from which you want to delete the secret.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The unique identifier of the client secret you want to delete.
    member client_secret_id : ::String, "ClientSecretId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", client_secret_id="
      @client_secret_id.inspect(io)
      io << ">"
    end
  end

  # The response from deleting a client secret.
  class DeleteUserPoolClientSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteUserPoolDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain that you want to delete. For custom domains, this is the
    # fully-qualified domain name like `auth.example.com`. For Amazon
    # Cognito prefix domains, this is the prefix alone, like `myprefix`.
    member domain : ::String, "Domain", required: true

    # **Required.**
    # The ID of the user pool where you want to delete the domain.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  class DeleteUserPoolDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteUserPoolReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the replica to delete.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The Amazon Web Services Region of the replica to delete.
    member region_name : ::String, "RegionName", required: true

    define_shape_methods
  end

  class DeleteUserPoolReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted user pool replica.
    member user_pool_replica : AWS::CognitoIdentityProvider::UserPoolReplicaType, "UserPoolReplica"

    define_shape_methods
  end

  # Represents the request to delete a user pool.
  class DeleteUserPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that you want to delete.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  # Represents the request to delete a user.
  class DeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteWebAuthnCredentialRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # **Required.**
    # The unique identifier of the passkey that you want to delete.
    member credential_id : ::String, "CredentialId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", credential_id="
      @credential_id.inspect(io)
      io << ">"
    end
  end

  class DeleteWebAuthnCredentialResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::DeletionProtectionType, DeletionProtectionType,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::DeliveryMediumType, DeliveryMediumType,
    {Sms, "SMS", ""},
    {Email, "EMAIL", ""},
  )

  class DescribeCIMDPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the CIMD policy.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the CIMD policy that you want to describe.
    member cimd_policy_id : ::String, "CIMDPolicyId", required: true

    define_shape_methods
  end

  class DescribeCIMDPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration of the requested CIMD policy.
    member cimd_policy : AWS::CognitoIdentityProvider::CIMDPolicyType, "CIMDPolicy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cimd_policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that has the IdP that you want to describe..
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the IdP that you want to describe.
    member provider_name : ::String, "ProviderName", required: true

    define_shape_methods
  end

  class DescribeIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the requested IdP.
    member identity_provider : AWS::CognitoIdentityProvider::IdentityProviderType, "IdentityProvider", required: true

    define_shape_methods
  end

  class DescribeManagedLoginBrandingByClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the app client where you want
    # more information about the managed login branding style.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The app client that's assigned to the branding style that you want
    # more information about.
    member client_id : ::String, "ClientId", required: true

    # When `true`, returns values for branding options that are unchanged
    # from Amazon Cognito defaults. When `false` or when you omit this
    # parameter, returns only values that you customized in your branding
    # style.
    member return_merged_resources : ::Bool, "ReturnMergedResources"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", return_merged_resources="
      @return_merged_resources.inspect(io)
      io << ">"
    end
  end

  class DescribeManagedLoginBrandingByClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the requested branding style.
    member managed_login_branding : AWS::CognitoIdentityProvider::ManagedLoginBrandingType, "ManagedLoginBranding"

    define_shape_methods
  end

  class DescribeManagedLoginBrandingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the managed login branding style
    # that you want to get information about.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the managed login branding style that you want to get more
    # information about.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId", required: true

    # When `true`, returns values for branding options that are unchanged
    # from Amazon Cognito defaults. When `false` or when you omit this
    # parameter, returns only values that you customized in your branding
    # style.
    member return_merged_resources : ::Bool, "ReturnMergedResources"

    define_shape_methods
  end

  class DescribeManagedLoginBrandingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the requested branding style.
    member managed_login_branding : AWS::CognitoIdentityProvider::ManagedLoginBrandingType, "ManagedLoginBranding"

    define_shape_methods
  end

  class DescribePointInTimeRecoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the recovery that you want to
    # describe.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the recovery that you want to describe. Amazon Cognito
    # returns this ID in the response to an `InitiatePointInTimeRecovery`
    # request.
    member restore_id : ::String, "RestoreId", required: true

    define_shape_methods
  end

  class DescribePointInTimeRecoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the requested recovery, including its status, the point
    # in time that it restores the user pool to, and the recovery preview.
    member restoration : AWS::CognitoIdentityProvider::RestorationType, "Restoration"

    define_shape_methods
  end

  class DescribeResourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that hosts the resource server.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # A unique resource server identifier for the resource server. The
    # identifier can be an API friendly name like `solar-system-data`. You
    # can also set an API URL like
    # `https://solar-system-data-api.example.com` as your identifier.
    #
    # Amazon Cognito represents scopes in the access token in the format
    # `$resource-server-identifier/$scope`. Longer scope-identifier strings
    # increase the size of your access tokens.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  class DescribeResourceServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the requested resource server.
    member resource_server : AWS::CognitoIdentityProvider::ResourceServerType, "ResourceServer", required: true

    define_shape_methods
  end

  class DescribeRiskConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool with the risk configuration that you want to
    # inspect. You can apply default risk configuration at the user pool
    # level and further customize it from user pool defaults at the
    # app-client level. Specify `ClientId` to inspect client-level
    # configuration, or `UserPoolId` to inspect pool-level configuration.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The ID of the app client with the risk configuration that you want to
    # inspect. You can apply default risk configuration at the user pool
    # level and further customize it from user pool defaults at the
    # app-client level. Specify `ClientId` to inspect client-level
    # configuration, or `UserPoolId` to inspect pool-level configuration.
    member client_id : ::String, "ClientId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeRiskConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the requested risk configuration.
    member risk_configuration : AWS::CognitoIdentityProvider::RiskConfigurationType, "RiskConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " risk_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeTermsByClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app client that the terms documents are associated with.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The ID of the user pool that contains the terms documents that you
    # want to describe.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the terms documents that you want to describe.
    member terms_name : ::String, "TermsName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", user_pool_id="
      @user_pool_id.inspect(io)
      io << ", terms_name="
      @terms_name.inspect(io)
      io << ">"
    end
  end

  class DescribeTermsByClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the requested terms documents, including a unique
    # identifier for later changes to the terms documents.
    member terms : AWS::CognitoIdentityProvider::TermsType, "Terms"

    define_shape_methods
  end

  class DescribeTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the terms documents that you want to describe.
    member terms_id : ::String, "TermsId", required: true

    # **Required.**
    # The ID of the user pool that contains the terms documents that you
    # want to describe.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  class DescribeTermsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the requested terms documents. Includes a unique
    # identifier for later changes to the terms documents.
    member terms : AWS::CognitoIdentityProvider::TermsType, "Terms"

    define_shape_methods
  end

  # Represents the request to describe the user import job.
  class DescribeUserImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that's associated with the import job.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The Id of the user import job that you want to describe.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  # Represents the response from the server to the request to describe the
  # user import job.
  class DescribeUserImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the user import job. Includes logging destination,
    # status, and the Amazon S3 pre-signed URL for CSV upload.
    member user_import_job : AWS::CognitoIdentityProvider::UserImportJobType, "UserImportJob"

    define_shape_methods
  end

  # Represents the request to describe a user pool client.
  class DescribeUserPoolClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the app client you want to
    # describe.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client that you want to describe.
    member client_id : ::String, "ClientId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the response from the server from a request to describe the
  # user pool client.
  class DescribeUserPoolClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the request app client.
    member user_pool_client : AWS::CognitoIdentityProvider::UserPoolClientType, "UserPoolClient"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_client="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeUserPoolDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain that you want to describe. For custom domains, this is the
    # fully-qualified domain name, such as `auth.example.com`. For Amazon
    # Cognito prefix domains, this is the prefix alone, such as `auth`.
    member domain : ::String, "Domain", required: true

    define_shape_methods
  end

  class DescribeUserPoolDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the requested user pool domain.
    member domain_description : AWS::CognitoIdentityProvider::DomainDescriptionType, "DomainDescription"

    define_shape_methods
  end

  # Represents the request to describe the user pool.
  class DescribeUserPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool you want to describe.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  # Represents the response to describe the user pool.
  class DescribeUserPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the requested user pool.
    member user_pool : AWS::CognitoIdentityProvider::UserPoolType, "UserPool"

    define_shape_methods
  end

  # The device-remembering configuration for a user pool.
  #
  # **Note:**
  #
  # When you provide a value for any property of `DeviceConfiguration`, you
  # activate the device remembering for the user pool.
  class DeviceConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When true, a remembered device can sign in with device authentication
    # instead of SMS and time-based one-time password (TOTP) factors for
    # multi-factor authentication (MFA).
    #
    # **Note:**
    #
    # Whether or not `ChallengeRequiredOnNewDevice` is true, users who sign
    # in with devices that have not been confirmed or remembered must still
    # provide a second factor in a user pool that requires MFA.
    member challenge_required_on_new_device : ::Bool, "ChallengeRequiredOnNewDevice", default: false

    # When true, Amazon Cognito doesn't automatically remember a user's
    # device when your app sends a `ConfirmDevice` API request. In your app,
    # create a prompt for your user to choose whether they want to remember
    # their device. Return the user's choice in an `UpdateDeviceStatus` API
    # request.
    #
    # When `DeviceOnlyRememberedOnUserPrompt` is `false`, Amazon Cognito
    # immediately remembers devices that you register in a `ConfirmDevice`
    # API request.
    member device_only_remembered_on_user_prompt : ::Bool, "DeviceOnlyRememberedOnUserPrompt", default: false

    define_shape_methods
  end

  struct DeviceKeyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user attempts to confirm a device with a
  # device key that already exists.
  class DeviceKeyExistsException < ServiceError
    json_error DeviceKeyExistsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::DeviceRememberedStatusType, DeviceRememberedStatusType,
    {Remembered, "remembered", ""},
    {NotRemembered, "not_remembered", ""},
  )

  # A Secure Remote Password (SRP) value that your application generates
  # when you register a user's device. For more information, see [Getting a
  # device
  # key](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-getting-a-device-key).
  class DeviceSecretVerifierConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A password verifier for a user's device. Used in SRP authentication.
    member password_verifier : ::String, "PasswordVerifier"

    # The salt that you want to use in SRP authentication with the user's
    # device.
    member salt : ::String, "Salt"

    define_shape_methods
  end

  # Information about a user's device that they've registered for device SRP
  # authentication in your application. For more information, see [Working
  # with user devices in your user
  # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
  class DeviceType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The device key, for example
    # `us-west-2_EXAMPLE-a1b2c3d4-5678-90ab-cdef-EXAMPLE22222`.
    member device_key : ::String, "DeviceKey"

    # Metadata about a user's device, like name and last-access source IP.
    member device_attributes : ::Array(AWS::CognitoIdentityProvider::AttributeType), "DeviceAttributes"

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member device_create_date : ::Time, "DeviceCreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member device_last_modified_date : ::Time, "DeviceLastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the user last signed in with the device.
    member device_last_authenticated_date : ::Time, "DeviceLastAuthenticatedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_key="
      @device_key.inspect(io)
      io << ", device_attributes="
      io << "[REDACTED]"
      io << ", device_create_date="
      @device_create_date.inspect(io)
      io << ", device_last_modified_date="
      @device_last_modified_date.inspect(io)
      io << ", device_last_authenticated_date="
      @device_last_authenticated_date.inspect(io)
      io << ">"
    end
  end

  class DisassociateManagedLoginBrandingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the branding style and the app
    # client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the branding style that you want the app client to stop
    # displaying.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId", required: true

    # **Required.**
    # The ID of the app client that you want to stop displaying the
    # requested branding style.
    member client_id : ::String, "ClientId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", managed_login_branding_id="
      @managed_login_branding_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateManagedLoginBrandingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the terms documents and the app
    # client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the terms documents that you want the app client to stop
    # displaying.
    member terms_id : ::String, "TermsId", required: true

    # **Required.**
    # The ID of the app client that you want to stop displaying the
    # requested terms documents.
    member client_id : ::String, "ClientId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", terms_id="
      @terms_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateTermsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A container for information about the user pool domain associated with
  # the hosted UI and OAuth endpoints.
  class DomainDescriptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool that the domain is attached to.
    member user_pool_id : ::String, "UserPoolId"

    # The Amazon Web Services account that you created the user pool in.
    member aws_account_id : ::String, "AWSAccountId"

    # The domain string. For custom domains, this is the fully-qualified
    # domain name, such as `auth.example.com`. For Amazon Cognito prefix
    # domains, this is the prefix alone, such as `auth`.
    member domain : ::String, "Domain"

    # The Amazon S3 bucket where the static files for this domain are
    # stored.
    member s3_bucket : ::String, "S3Bucket"

    # The Amazon CloudFront endpoint that hosts your custom domain.
    member cloud_front_distribution : ::String, "CloudFrontDistribution"

    # The app version.
    member version : ::String, "Version"

    # The domain status.
    member status : (AWS::CognitoIdentityProvider::DomainStatusType | ::String), "Status", converter: AWS::CognitoIdentityProvider::Converters::DomainStatusType

    # The configuration for a custom domain that hosts the sign-up and
    # sign-in webpages for your application.
    member custom_domain_config : AWS::CognitoIdentityProvider::CustomDomainConfigType, "CustomDomainConfig"

    # The version of managed login branding that you want to apply to your
    # domain. A value of `1` indicates hosted UI (classic) branding and a
    # version of `2` indicates managed login branding.
    #
    # Managed login requires that your user pool be configured for any
    # [feature
    # plan](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-sign-in-feature-plans.html)
    # other than `Lite`.
    member managed_login_version : ::Int32, "ManagedLoginVersion"

    # The routing configuration for the domain, including failover settings
    # for multi-region deployments. Currently only `Failover` configurations
    # are allowed.
    member routing : AWS::CognitoIdentityProvider::RoutingType, "Routing"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::DomainStatusType, DomainStatusType,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Updating, "UPDATING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  struct DuplicateProviderExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the provider is already supported by the
  # user pool.
  class DuplicateProviderException < ServiceError
    json_error DuplicateProviderExceptionPayload, message: message, message_key: "message"
  end

  # The email configuration of your user pool. The email configuration type
  # sets your preferred sending method, Amazon Web Services Region, and
  # sender for messages from your user pool.
  #
  # **Note:**
  #
  # Amazon Cognito can send email messages with Amazon Simple Email Service
  # resources in the Amazon Web Services Region where you created your user
  # pool, and in alternate Regions in some cases. For more information on
  # the supported Regions, see [Email settings for Amazon Cognito user
  # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-email.html).
  class EmailConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of a verified email address or an address from a verified
    # domain in Amazon SES. You can set a `SourceArn` email from a verified
    # domain only with an API request. You can set a verified email address,
    # but not an address in a verified domain, in the Amazon Cognito
    # console. Amazon Cognito uses the email address that you provide in one
    # of the following ways, depending on the value that you specify for the
    # `EmailSendingAccount` parameter:
    #
    # - If you specify `COGNITO_DEFAULT`, Amazon Cognito uses this address
    #   as the custom FROM address when it emails your users using its
    #   built-in email account.
    # - If you specify `DEVELOPER`, Amazon Cognito emails your users with
    #   this address by calling Amazon SES on your behalf.
    #
    # The Region value of the `SourceArn` parameter must indicate a
    # supported Amazon Web Services Region of your user pool. Typically, the
    # Region in the `SourceArn` and the user pool Region are the same. For
    # more information, see [Amazon SES email configuration
    # regions](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-email.html#user-pool-email-developer-region-mapping)
    # in the [Amazon Cognito Developer
    # Guide](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-identity-pools.html).
    member source_arn : ::String, "SourceArn"

    # The destination to which the receiver of the email should reply.
    member reply_to_email_address : ::String, "ReplyToEmailAddress"

    # Specifies whether Amazon Cognito uses its built-in functionality to
    # send your users email messages, or uses your Amazon Simple Email
    # Service email configuration. Specify one of the following values:
    #
    # COGNITO_DEFAULT
    #
    # When Amazon Cognito emails your users, it uses its built-in email
    # functionality. When you use the default option, Amazon Cognito allows
    # only a limited number of emails each day for your user pool. For
    # typical production environments, the default email limit is less than
    # the required delivery volume. To achieve a higher delivery volume,
    # specify DEVELOPER to use your Amazon SES email configuration.
    #
    # To look up the email delivery limit for the default option, see
    # [Limits](https://docs.aws.amazon.com/cognito/latest/developerguide/limits.html)
    # in the *Amazon Cognito Developer Guide*.
    #
    # The default FROM address is `no-reply@verificationemail.com`. To
    # customize the FROM address, provide the Amazon Resource Name (ARN) of
    # an Amazon SES verified email address for the `SourceArn` parameter.
    #
    # DEVELOPER
    #
    # When Amazon Cognito emails your users, it uses your Amazon SES
    # configuration. Amazon Cognito calls Amazon SES on your behalf to send
    # email from your verified email address. When you use this option, the
    # email delivery limits are the same limits that apply to your Amazon
    # SES verified email address in your Amazon Web Services account.
    #
    # If you use this option, provide the ARN of an Amazon SES verified
    # email address for the `SourceArn` parameter.
    #
    # Before Amazon Cognito can email your users, it requires additional
    # permissions to call Amazon SES on your behalf. When you update your
    # user pool with this option, Amazon Cognito creates a *service-linked
    # role*, which is a type of role in your Amazon Web Services account.
    # This role contains the permissions that allow you to access Amazon SES
    # and send email messages from your email address. For more information
    # about the service-linked role that Amazon Cognito creates, see [Using
    # Service-Linked Roles for Amazon
    # Cognito](https://docs.aws.amazon.com/cognito/latest/developerguide/using-service-linked-roles.html)
    # in the *Amazon Cognito Developer Guide*.
    member email_sending_account : (AWS::CognitoIdentityProvider::EmailSendingAccountType | ::String), "EmailSendingAccount", converter: AWS::CognitoIdentityProvider::Converters::EmailSendingAccountType

    # Either the sender’s email address or the sender’s name with their
    # email address. For example, `testuser@example.com` or `Test User`.
    # This address appears before the body of the email.
    member from : ::String, "From"

    # The set of configuration rules that can be applied to emails sent
    # using Amazon Simple Email Service. A configuration set is applied to
    # an email by including a reference to the configuration set in the
    # headers of the email. Once applied, all of the rules in that
    # configuration set are applied to the email. Configuration sets can be
    # used to apply the following types of rules to emails:
    #
    # Event publishing
    #
    # Amazon Simple Email Service can track the number of send, delivery,
    # open, click, bounce, and complaint events for each email sent. Use
    # event publishing to send information about these events to other
    # Amazon Web Services services such as and Amazon CloudWatch
    #
    # IP pool management
    #
    # When leasing dedicated IP addresses with Amazon Simple Email Service,
    # you can create groups of IP addresses, called dedicated IP pools. You
    # can then associate the dedicated IP pools with configuration sets.
    member configuration_set : ::String, "ConfigurationSet"

    define_shape_methods
  end

  # Sets or shows configuration for user pool email message MFA and sign-in
  # with one-time passwords (OTPs). Includes the subject and body of the
  # email message template for sign-in and MFA messages. To activate this
  # setting, your user pool must be in the [Essentials
  # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
  # or higher.
  class EmailMfaConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The template for the email messages that your user pool sends to users
    # with codes for MFA and sign-in with email OTPs. The message must
    # contain the `{####}` placeholder. In the message, Amazon Cognito
    # replaces this placeholder with the code. If you don't provide this
    # parameter, Amazon Cognito sends messages in the default format.
    member message : ::String, "Message"

    # The subject of the email messages that your user pool sends to users
    # with codes for MFA and email OTP sign-in.
    member subject : ::String, "Subject"

    define_shape_methods
  end

  # User preferences for multi-factor authentication with email messages.
  # Activates or deactivates email MFA and sets it as the preferred MFA
  # method when multiple methods are available. To activate this setting,
  # your user pool must be in the [Essentials
  # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
  # or higher.
  class EmailMfaSettingsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether email message MFA is active for a user. When the
    # value of this parameter is `Enabled`, the user will be prompted for
    # MFA during all sign-in attempts, unless device tracking is turned on
    # and the device has been trusted.
    member enabled : ::Bool, "Enabled", default: false

    # Specifies whether email message MFA is the user's preferred method.
    member preferred_mfa : ::Bool, "PreferredMfa", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::EmailSendingAccountType, EmailSendingAccountType,
    {CognitoDefault, "COGNITO_DEFAULT", ""},
    {Developer, "DEVELOPER", ""},
  )

  struct EnableSoftwareTokenMFAExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when there is a code mismatch and the service
  # fails to configure the software token TOTP multi-factor authentication
  # (MFA).
  class EnableSoftwareTokenMFAException < ServiceError
    json_error EnableSoftwareTokenMFAExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::EncryptionKeyType, EncryptionKeyType,
    {AwsOwnedKey, "AWS_OWNED_KEY", ""},
    {CustomerManagedKey, "CUSTOMER_MANAGED_KEY", ""},
  )

  # The configuration that Amazon Cognito uses to send SMS messages through
  # Amazon Web Services End User Messaging SMS. Provide this structure in
  # the `EumsSms` member of `SmsConfigurationType` to use Amazon Web
  # Services End User Messaging SMS instead of Amazon SNS.
  class EumsSmsConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM role that Amazon Cognito assumes to send SMS
    # messages through Amazon Web Services End User Messaging SMS. The role
    # must grant permission to call the `sms-voice:SendTextMessage`
    # operation.
    member caller_arn : ::String, "CallerArn", required: true

    # The external ID that Amazon Cognito includes when it assumes the
    # `CallerArn` role. Use this value as a condition in the role trust
    # policy to prevent the confused deputy problem.
    member external_id : ::String, "ExternalId"

    # The origination identity that Amazon Web Services End User Messaging
    # SMS uses to send messages to your users. This value can be one of the
    # following:
    #
    # - A phone number – A long code, toll-free number, or short code that
    #   is assigned to your account.
    # - A sender ID – An alphabetic name that identifies the message
    #   sender in supported countries.
    # - A phone pool – A group of phone numbers that Amazon Web Services
    #   End User Messaging SMS selects from when it sends messages.
    #
    # You can provide an E.164 phone number or the ARN of the phone number,
    # sender ID, or phone pool. Amazon Web Services End User Messaging SMS
    # evaluates IAM authorization with the value that you provide. If the
    # permissions policy of your `CallerArn` role scopes the
    # `sms-voice:SendTextMessage` resource to a specific ARN, provide that
    # same ARN. If the formats do not match, requests fail with an
    # `InvalidSmsRoleAccessPolicyException`.
    #
    # Depending on the destination country, you must provide an origination
    # identity. For country-specific requirements, see [Supported countries
    # and regions for SMS
    # messaging](https://docs.aws.amazon.com/sms-voice/latest/userguide/phone-numbers-sms-by-country.html)
    # in the Amazon Web Services End User Messaging SMS User Guide.
    member origination_identity : ::String, "OriginationIdentity"

    # The name of the Amazon Web Services End User Messaging SMS
    # configuration set that Amazon Cognito applies to messages, for logging
    # and event destinations. If you omit this member, Amazon Cognito sends
    # messages without applying a configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The principal entity ID required by India's Distributed Ledger
    # Technology (DLT) regulations for SMS messages.
    member in_entity_id : ::String, "InEntityId"

    # The registered template ID for the message template required by
    # India's DLT regulations for SMS messages.
    member in_template_id : ::String, "InTemplateId"

    # The Amazon Web Services Region of the Amazon Web Services End User
    # Messaging SMS resources that Amazon Cognito uses to send messages.
    # Amazon Web Services End User Messaging SMS must be available in your
    # user pool's Region.
    #
    # If you omit this parameter, Amazon Cognito uses the same Region as
    # your user pool. You can also set this parameter to your user pool's
    # Region explicitly. Amazon Cognito rejects any other value with an
    # `InvalidParameterException`.
    member region : ::String, "Region"

    define_shape_methods
  end

  # The context data that your application submitted in an authentication
  # request with threat protection, as displayed in an
  # `AdminListUserAuthEvents` response.
  class EventContextDataType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source IP address of your user's device.
    member ip_address : ::String, "IpAddress"

    # The user's device name.
    member device_name : ::String, "DeviceName"

    # The user's time zone.
    member timezone : ::String, "Timezone"

    # The user's city.
    member city : ::String, "City"

    # The user's country.
    member country : ::String, "Country"

    define_shape_methods
  end

  # The feedback that your application submitted to a threat protection
  # event log, as displayed in an `AdminListUserAuthEvents` response.
  class EventFeedbackType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Your feedback to the authentication event. When you provide a
    # `FeedbackValue` value of `valid`, you tell Amazon Cognito that you
    # trust a user session where Amazon Cognito has evaluated some level of
    # risk. When you provide a `FeedbackValue` value of `invalid`, you tell
    # Amazon Cognito that you don't trust a user session, or you don't
    # believe that Amazon Cognito evaluated a high-enough risk level.
    member feedback_value : (AWS::CognitoIdentityProvider::FeedbackValueType | ::String), "FeedbackValue", converter: AWS::CognitoIdentityProvider::Converters::FeedbackValueType, required: true

    # **Required.**
    # The submitter of the event feedback. For example, if you submit event
    # feedback in the Amazon Cognito console, this value is `Admin`.
    member provider : ::String, "Provider", required: true

    # The date that you or your user submitted the feedback.
    member feedback_date : ::Time, "FeedbackDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::EventFilterType, EventFilterType,
    {SignIn, "SIGN_IN", ""},
    {PasswordChange, "PASSWORD_CHANGE", ""},
    {SignUp, "SIGN_UP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::EventResponseType, EventResponseType,
    {Pass, "Pass", ""},
    {Fail, "Fail", ""},
    {InProgress, "InProgress", ""},
  )

  # The risk evaluation by adaptive authentication, as displayed in an
  # `AdminListUserAuthEvents` response. Contains evaluations of
  # compromised-credentials detection and assessed risk level and action
  # taken by adaptive authentication.
  class EventRiskType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action taken by adaptive authentication. If `NoRisk`, your user
    # pool took no action. If `AccountTakeover`, your user pool applied the
    # adaptive authentication automated response that you configured. If
    # `Block`, your user pool prevented the attempt.
    member risk_decision : (AWS::CognitoIdentityProvider::RiskDecisionType | ::String), "RiskDecision", converter: AWS::CognitoIdentityProvider::Converters::RiskDecisionType

    # The risk level that adaptive authentication assessed for the
    # authentication event.
    member risk_level : (AWS::CognitoIdentityProvider::RiskLevelType | ::String), "RiskLevel", converter: AWS::CognitoIdentityProvider::Converters::RiskLevelType

    # Indicates whether compromised credentials were detected during an
    # authentication event.
    member compromised_credentials_detected : ::Bool, "CompromisedCredentialsDetected"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::EventSourceName, EventSourceName,
    {UserNotification, "userNotification", ""},
    {UserAuthEvents, "userAuthEvents", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::EventType, EventType,
    {SignIn, "SignIn", ""},
    {SignUp, "SignUp", ""},
    {ForgotPassword, "ForgotPassword", ""},
    {PasswordChange, "PasswordChange", ""},
    {ResendCode, "ResendCode", ""},
  )

  struct ExpiredCodeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the expired code exception is thrown.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown if a code has expired.
  class ExpiredCodeException < ServiceError
    json_error ExpiredCodeExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ExplicitAuthFlowsType, ExplicitAuthFlowsType,
    {AdminNoSrpAuth, "ADMIN_NO_SRP_AUTH", ""},
    {CustomAuthFlowOnly, "CUSTOM_AUTH_FLOW_ONLY", ""},
    {UserPasswordAuth, "USER_PASSWORD_AUTH", ""},
    {AllowAdminUserPasswordAuth, "ALLOW_ADMIN_USER_PASSWORD_AUTH", ""},
    {AllowCustomAuth, "ALLOW_CUSTOM_AUTH", ""},
    {AllowUserPasswordAuth, "ALLOW_USER_PASSWORD_AUTH", ""},
    {AllowUserSrpAuth, "ALLOW_USER_SRP_AUTH", ""},
    {AllowRefreshTokenAuth, "ALLOW_REFRESH_TOKEN_AUTH", ""},
    {AllowUserAuth, "ALLOW_USER_AUTH", ""},
    {AllowTokenExchangeDelegation, "ALLOW_TOKEN_EXCHANGE_DELEGATION", ""},
    {AllowTokenExchangeImpersonation, "ALLOW_TOKEN_EXCHANGE_IMPERSONATION", ""},
  )

  # Specifies failover configuration for multi-region user pool domains.
  # Contains settings for the secondary region and health check
  # configuration.
  class FailoverType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The secondary Amazon Web Services Region to use for failover when the
    # primary region becomes unavailable.
    member secondary_region : ::String, "SecondaryRegion", required: true

    # **Required.**
    # The ID of the Amazon Web Services Route53 healthcheck that controls
    # routing. If the healthcheck is healthy, traffic will be routed to the
    # primary replica, and if the healthcheck is unhealthy, traffic will be
    # routed to the secondary region.
    member primary_route53_health_check_id : ::String, "PrimaryRoute53HealthCheckId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::FeatureType, FeatureType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct FeatureUnavailableInTierExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a feature that you attempted to use or
  # configure isn't included in your user pool's current feature plan. This
  # can occur when:
  #
  # - You configure a feature that your feature plan doesn't support.
  # - You make a request that uses a feature that requires a higher feature
  #   plan.
  #
  # To resolve this issue, upgrade your user pool to a feature plan that
  # includes the feature.
  class FeatureUnavailableInTierException < ServiceError
    json_error FeatureUnavailableInTierExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::FeedbackValueType, FeedbackValueType,
    {Valid, "Valid", ""},
    {Invalid, "Invalid", ""},
  )

  # Configuration for the Amazon Data Firehose stream destination of user
  # activity log export with threat protection.
  class FirehoseConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of an Amazon Data Firehose stream that's the destination for
    # threat protection log export.
    member stream_arn : ::String, "StreamArn"

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when WAF doesn't allow your request based on a
    # web ACL that's associated with your user pool.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when WAF doesn't allow your request based on a
  # web ACL that's associated with your user pool.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  # Represents the request to forget the device.
  class ForgetDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken"

    # **Required.**
    # The unique identifier, or device key, of the device that the user
    # wants to forget.
    member device_key : ::String, "DeviceKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", device_key="
      @device_key.inspect(io)
      io << ">"
    end
  end

  # Represents the request to reset a user's password.
  class ForgotPasswordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool app client associated with the current
    # signed-in user.
    member client_id : ::String, "ClientId", required: true

    # A keyed-hash message authentication code (HMAC) calculated using the
    # secret key of a user pool client and username plus the client ID in
    # the message. For more information about `SecretHash`, see [Computing
    # secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    member secret_hash : ::String, "SecretHash"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member user_context_data : AWS::CognitoIdentityProvider::UserContextDataType, "UserContextData"

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", secret_hash="
      io << "[REDACTED]"
      io << ", user_context_data="
      io << "[REDACTED]"
      io << ", username="
      io << "[REDACTED]"
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # The response from Amazon Cognito to a request to reset a password.
  class ForgotPasswordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the phone number or email address that Amazon
    # Cognito sent the password-recovery code to.
    member code_delivery_details : AWS::CognitoIdentityProvider::CodeDeliveryDetailsType, "CodeDeliveryDetails"

    define_shape_methods
  end

  # Represents the request to get the header information of the CSV file for
  # the user import job.
  class GetCSVHeaderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that you want to import users into.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  # Represents the response from the server to the request to get the header
  # information of the CSV file for the user import job.
  class GetCSVHeaderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the requested user pool.
    member user_pool_id : ::String, "UserPoolId"

    # A comma-separated list of attributes from your user pool. Save this
    # output to a `.csv` file and populate it with the attributes of the
    # users that you want to import.
    member csv_header : ::Array(::String), "CSVHeader"

    define_shape_methods
  end

  class GetClientTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app client that requests the access token. The app
    # client must have a client secret and the `ALLOW_CLIENT_TOKEN_AUTH`
    # authentication flow.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # An active secret for the app client.
    member secret : ::String, "Secret", required: true

    # The custom scopes to authorize in the access token, in the format
    # `resource-server-identifier/scope-name`. Each scope must belong to a
    # resource server in your user pool. If you don't specify any scopes,
    # Amazon Cognito authorizes the scopes that are configured for the app
    # client.
    member scopes : ::Array(::String), "Scopes"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", secret="
      io << "[REDACTED]"
      io << ", scopes="
      @scopes.inspect(io)
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  class GetClientTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access token that Amazon Cognito issues for the app client, and
    # its metadata.
    member client_authentication_result : AWS::CognitoIdentityProvider::ClientAuthenticationResultType, "ClientAuthenticationResult"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_authentication_result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the request to exchange a subject token for a new token.
  class GetDerivedTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app client that requests the token exchange.
    member client_id : ::String, "ClientId", required: true

    # The client secret of the requested app client, if the client has a
    # secret.
    member client_secret : ::String, "ClientSecret"

    # **Required.**
    # The token that you want to exchange for a new token. This is the
    # credential that represents the identity of the party on behalf of whom
    # the request is being made. If you use a Amazon Cognito token, use one
    # that belongs to the user pool of the app client that you use to make
    # the request.
    member subject_token : ::String, "SubjectToken", required: true

    # **Required.**
    # The type of the `SubjectToken` that you want to exchange. Valid
    # values:
    #
    # - `ACCESS_TOKEN` – The subject token is an access token.
    # - `ID_TOKEN` – The subject token is an ID token.
    # - `SAML2` – The subject token is a SAML 2.0 assertion.
    member subject_token_type : (AWS::CognitoIdentityProvider::TokenTypeIdentifierType | ::String), "SubjectTokenType", converter: AWS::CognitoIdentityProvider::Converters::TokenTypeIdentifierType, required: true

    # The name of the third-party identity provider that issued the
    # `SubjectToken`, if the subject token isn't a Amazon Cognito token.
    # Provide this value when your `SubjectToken` came from a SAML or OIDC
    # provider that you registered with your user pool, so that Amazon
    # Cognito can validate it against that provider's configuration. Omit
    # this parameter for a Amazon Cognito ID or access token.
    member subject_token_provider_name : ::String, "SubjectTokenProviderName"

    # A token that identifies the intermediary service that is exchanging
    # the token on behalf of the user. When you provide an `ActorToken`, the
    # token that Amazon Cognito issues carries an `act` claim that
    # identifies the intermediary, so that downstream services can
    # distinguish a user acting directly from an intermediary acting on the
    # user's behalf. This token is subject to the same user pool restriction
    # as `SubjectToken`.
    member actor_token : ::String, "ActorToken"

    # The type of the `ActorToken` that you provide. Required when you
    # provide an `ActorToken`. Valid values:
    #
    # - `ACCESS_TOKEN` – The actor token is an access token.
    # - `ID_TOKEN` – The actor token is an ID token.
    # - `SAML2` – The actor token is a SAML 2.0 assertion.
    member actor_token_type : (AWS::CognitoIdentityProvider::TokenTypeIdentifierType | ::String), "ActorTokenType", converter: AWS::CognitoIdentityProvider::Converters::TokenTypeIdentifierType

    # The name of the third-party identity provider that issued the
    # `ActorToken`, if the actor token isn't a Amazon Cognito token.
    member actor_token_provider_name : ::String, "ActorTokenProviderName"

    # The scopes that you want the new token to have. Amazon Cognito issues
    # a token with the intersection of these requested scopes, the scopes of
    # your `SubjectToken`, and the scopes that are allowed for the
    # requesting app client. If you don't specify any scopes, Amazon Cognito
    # issues a token with the same scopes as your `SubjectToken`.
    member scopes : ::Array(::String), "Scopes"

    # The logical name of the target service where you intend to use the
    # issued token. You can't request both `Audiences` and `Resources` in
    # the same request.
    member audiences : ::Array(::String), "Audiences"

    # The identifier of a resource server in your user pool where you intend
    # to use the issued token. You can't request both `Resources` and
    # `Audiences` in the same request.
    member resources : ::Array(::String), "Resources"

    # The type of token that you want Amazon Cognito to issue. Valid values:
    #
    # - `ACCESS_TOKEN` – Issues an access token.
    # - `ID_TOKEN` – Issues an ID token.
    #
    # Amazon Cognito can't issue a SAML assertion, so `SAML2` isn't a valid
    # value for this parameter.
    member requested_token_type : (AWS::CognitoIdentityProvider::IssuedTokenTypeIdentifierType | ::String), "RequestedTokenType", converter: AWS::CognitoIdentityProvider::Converters::IssuedTokenTypeIdentifierType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", subject_token="
      io << "[REDACTED]"
      io << ", subject_token_type="
      @subject_token_type.inspect(io)
      io << ", subject_token_provider_name="
      @subject_token_provider_name.inspect(io)
      io << ", actor_token="
      io << "[REDACTED]"
      io << ", actor_token_type="
      @actor_token_type.inspect(io)
      io << ", actor_token_provider_name="
      @actor_token_provider_name.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", audiences="
      @audiences.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", requested_token_type="
      @requested_token_type.inspect(io)
      io << ">"
    end
  end

  # Represents the response to a token exchange request.
  class GetDerivedTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token that Amazon Cognito issued in response to the token exchange
    # request.
    member issued_token : ::String, "IssuedToken", required: true

    # **Required.**
    # The type of the token in the `IssuedToken` parameter. Valid values:
    #
    # - `ACCESS_TOKEN` – The issued token is an access token.
    # - `ID_TOKEN` – The issued token is an ID token.
    member issued_token_type : (AWS::CognitoIdentityProvider::IssuedTokenTypeIdentifierType | ::String), "IssuedTokenType", converter: AWS::CognitoIdentityProvider::Converters::IssuedTokenTypeIdentifierType, required: true

    # **Required.**
    # The type of the issued token. For example, `Bearer`.
    member token_type : (AWS::CognitoIdentityProvider::OAuthTokenTypeType | ::String), "TokenType", converter: AWS::CognitoIdentityProvider::Converters::OAuthTokenTypeType, required: true

    # The number of seconds until the issued token expires.
    member expires_in : ::Int32, "ExpiresIn", default: 0

    # The scopes that Amazon Cognito granted in the issued token.
    member scopes : ::Array(::String), "Scopes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " issued_token="
      io << "[REDACTED]"
      io << ", issued_token_type="
      @issued_token_type.inspect(io)
      io << ", token_type="
      @token_type.inspect(io)
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ">"
    end
  end

  # Represents the request to get the device.
  class GetDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the device that you want to get information about.
    member device_key : ::String, "DeviceKey", required: true

    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device_key="
      @device_key.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Gets the device response.
  class GetDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details of the requested device. Includes device information,
    # last-accessed and created dates, and the device key.
    member device : AWS::CognitoIdentityProvider::DeviceType, "Device", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " device="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the group that you want to get information about.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The ID of the user pool that contains the group that you want to
    # query.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  class GetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A container for the requested group. Includes description, precedence,
    # and IAM role values.
    member group : AWS::CognitoIdentityProvider::GroupType, "Group"

    define_shape_methods
  end

  class GetIdentityProviderByIdentifierRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to get information about the
    # IdP.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The identifier that you assigned to your user pool. The identifier is
    # an alternative name for an IdP that is distinct from the IdP name. For
    # example, an IdP with a name of `MyIdP` might have an identifier of the
    # email domain `example.com`.
    member idp_identifier : ::String, "IdpIdentifier", required: true

    define_shape_methods
  end

  class GetIdentityProviderByIdentifierResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration of the IdP in your user pool. Includes additional
    # identifiers, the IdP name and type, and trust-relationship details
    # like the issuer URL.
    member identity_provider : AWS::CognitoIdentityProvider::IdentityProviderType, "IdentityProvider", required: true

    define_shape_methods
  end

  class GetLogDeliveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that has the logging configuration that you
    # want to view.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  class GetLogDeliveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logging configuration of the requested user pool. Includes types
    # of logs configured and their destinations.
    member log_delivery_configuration : AWS::CognitoIdentityProvider::LogDeliveryConfigurationType, "LogDeliveryConfiguration"

    define_shape_methods
  end

  class GetProvisionedLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The limit to retrieve. Specify the limit class and the attributes that
    # identify the limit.
    member limit_definition : AWS::CognitoIdentityProvider::LimitDefinitionType, "LimitDefinition", required: true

    define_shape_methods
  end

  class GetProvisionedLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The provisioned and default limit values for the requested limit.
    member limit : AWS::CognitoIdentityProvider::LimitType, "Limit", required: true

    define_shape_methods
  end

  # Request to get a signing certificate from Amazon Cognito.
  class GetSigningCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to view the signing
    # certificate.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  # Response from Amazon Cognito for a signing certificate request.
  class GetSigningCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The x.509 certificate that signs SAML 2.0 authentication requests for
    # your user pool.
    member certificate : ::String, "Certificate"

    define_shape_methods
  end

  class GetTokensFromRefreshTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid refresh token that can authorize the request for new tokens.
    # When refresh token rotation is active in the requested app client,
    # this token is invalidated after the request is complete and after an
    # optional grace period.
    member refresh_token : ::String, "RefreshToken", required: true

    # **Required.**
    # The app client that issued the refresh token to the user who wants to
    # request new tokens.
    member client_id : ::String, "ClientId", required: true

    # The client secret of the requested app client, if the client has a
    # secret.
    member client_secret : ::String, "ClientSecret"

    # When you enable device remembering, Amazon Cognito issues a device key
    # that you can use for device authentication that bypasses multi-factor
    # authentication (MFA). To implement `GetTokensFromRefreshToken` in a
    # user pool with device remembering, you must capture the device key
    # from the initial authentication request. If your application doesn't
    # provide the key of a registered device, Amazon Cognito issues a new
    # one. You must provide the confirmed device key in this request if
    # device remembering is enabled in your user pool.
    #
    # For more information about device remembering, see [Working with
    # devices](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    member device_key : ::String, "DeviceKey"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " refresh_token="
      io << "[REDACTED]"
      io << ", client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", device_key="
      @device_key.inspect(io)
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  class GetTokensFromRefreshTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member authentication_result : AWS::CognitoIdentityProvider::AuthenticationResultType, "AuthenticationResult"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_result="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetUICustomizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that you want to query for branding settings.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The ID of the app client that you want to query for branding settings.
    member client_id : ::String, "ClientId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetUICustomizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the classic hosted UI custom CSS and logo-image
    # branding that you applied to the user pool or app client.
    member ui_customization : AWS::CognitoIdentityProvider::UICustomizationType, "UICustomization", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ui_customization="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the request to get user attribute verification.
  class GetUserAttributeVerificationCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # **Required.**
    # The name of the attribute that the user wants to verify, for example
    # `email`.
    member attribute_name : ::String, "AttributeName", required: true

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", attribute_name="
      @attribute_name.inspect(io)
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # The verification code response returned by the server response to get
  # the user attribute verification code.
  class GetUserAttributeVerificationCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the delivery destination of the user attribute
    # verification code.
    member code_delivery_details : AWS::CognitoIdentityProvider::CodeDeliveryDetailsType, "CodeDeliveryDetails"

    define_shape_methods
  end

  class GetUserAuthFactorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetUserAuthFactorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the user who is eligible for the authentication factors in
    # the response.
    member username : ::String, "Username", required: true

    # The challenge method that Amazon Cognito returns to the user in
    # response to sign-in requests. Users can prefer SMS message, email
    # message, or TOTP MFA.
    member preferred_mfa_setting : ::String, "PreferredMfaSetting"

    # The MFA options that are activated for the user. The possible values
    # in this list are `SMS_MFA`, `EMAIL_OTP`, and `SOFTWARE_TOKEN_MFA`.
    member user_mfa_setting_list : ::Array(::String), "UserMFASettingList"

    # The authentication types that are available to the user with
    # `USER_AUTH` sign-in, for example `["PASSWORD", "WEB_AUTHN"]`.
    #
    # `PASSWORD` can only be used as a first authentication factor.
    # `SOFTWARE_TOKEN` can only be used as an MFA factor. `EMAIL_OTP`,
    # `SMS_OTP`, and `WEB_AUTHN` can be used as either a first
    # authentication factor or an MFA factor. `WEB_AUTHN` is available as an
    # MFA factor only when passkey MFA is enabled at the user pool level.
    member configured_user_auth_factors : ::Array((AWS::CognitoIdentityProvider::AuthFactorType | ::String)), "ConfiguredUserAuthFactors", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::AuthFactorType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      io << "[REDACTED]"
      io << ", preferred_mfa_setting="
      @preferred_mfa_setting.inspect(io)
      io << ", user_mfa_setting_list="
      @user_mfa_setting_list.inspect(io)
      io << ", configured_user_auth_factors="
      @configured_user_auth_factors.inspect(io)
      io << ">"
    end
  end

  class GetUserPoolClientSessionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the app client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client where you want to retrieve the session
    # configuration.
    member client_id : ::String, "ClientId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetUserPoolClientSessionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool that contains the app client.
    member user_pool_id : ::String, "UserPoolId"

    # The ID of the app client that the session configuration applies to.
    member client_id : ::String, "ClientId"

    # The SSO session settings for the app client.
    member sso_session : AWS::CognitoIdentityProvider::ClientSSOSessionConfigType, "SSOSession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", sso_session="
      @sso_session.inspect(io)
      io << ">"
    end
  end

  class GetUserPoolMfaConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to query WebAuthn and MFA
    # configuration.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  class GetUserPoolMfaConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Shows user pool configuration for SMS message MFA. Includes the
    # message template and the SMS message sending configuration for Amazon
    # SNS.
    member sms_mfa_configuration : AWS::CognitoIdentityProvider::SmsMfaConfigType, "SmsMfaConfiguration"

    # Shows user pool configuration for time-based one-time password (TOTP)
    # MFA. Includes TOTP enabled or disabled state.
    member software_token_mfa_configuration : AWS::CognitoIdentityProvider::SoftwareTokenMfaConfigType, "SoftwareTokenMfaConfiguration"

    # Shows configuration for user pool email message MFA and sign-in with
    # one-time passwords (OTPs). Includes the subject and body of the email
    # message template for sign-in and MFA messages. To activate this
    # setting, your user pool must be in the [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member email_mfa_configuration : AWS::CognitoIdentityProvider::EmailMfaConfigType, "EmailMfaConfiguration"

    # Displays the state of multi-factor authentication (MFA) as on, off, or
    # optional. When `ON`, all users must set up MFA before they can sign
    # in. When `OPTIONAL`, your application must make a client-side
    # determination of whether a user wants to register an MFA device. For
    # user pools with adaptive authentication with threat protection, choose
    # `OPTIONAL`.
    #
    # When `MfaConfiguration` is `OPTIONAL`, managed login doesn't
    # automatically prompt users to set up MFA. Amazon Cognito generates MFA
    # prompts in API responses and in managed login for users who have
    # chosen and configured a preferred MFA factor.
    member mfa_configuration : (AWS::CognitoIdentityProvider::UserPoolMfaType | ::String), "MfaConfiguration", converter: AWS::CognitoIdentityProvider::Converters::UserPoolMfaType

    # Shows user pool configuration for sign-in with passkey authenticators
    # such as biometric devices and security keys. Includes relying-party
    # configuration, user-verification requirements, and whether passkeys
    # can satisfy MFA requirements.
    member web_authn_configuration : AWS::CognitoIdentityProvider::WebAuthnConfigurationType, "WebAuthnConfiguration"

    define_shape_methods
  end

  class GetUserPoolSessionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to retrieve the session
    # configuration.
    member user_pool_id : ::String, "UserPoolId", required: true

    define_shape_methods
  end

  class GetUserPoolSessionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool that the session configuration applies to.
    member user_pool_id : ::String, "UserPoolId"

    # Indicates whether session tracking is enabled for the user pool.
    member user_session_tracking : (AWS::CognitoIdentityProvider::UserSessionTrackingType | ::String), "UserSessionTracking", converter: AWS::CognitoIdentityProvider::Converters::UserSessionTrackingType

    # The pool-wide token session settings for the user pool.
    member token_session : AWS::CognitoIdentityProvider::UserPoolTokenSessionConfigType, "TokenSession"

    define_shape_methods
  end

  # Represents the request to get information about the user.
  class GetUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the response from the server from the request to get
  # information about the user.
  class GetUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the user that you requested.
    member username : ::String, "Username", required: true

    # **Required.**
    # An array of name-value pairs representing user attributes.
    #
    # Custom attributes are prepended with the `custom:` prefix.
    member user_attributes : ::Array(AWS::CognitoIdentityProvider::AttributeType), "UserAttributes", required: true

    # *This response parameter is no longer supported.* It provides
    # information only about SMS MFA configurations. It doesn't provide
    # information about time-based one-time password (TOTP) software token
    # MFA configurations. To look up information about either type of MFA
    # configuration, use UserMFASettingList instead.
    member mfa_options : ::Array(AWS::CognitoIdentityProvider::MFAOptionType), "MFAOptions"

    # The user's preferred MFA. Users can prefer SMS message, email message,
    # or TOTP MFA.
    member preferred_mfa_setting : ::String, "PreferredMfaSetting"

    # The MFA options that are activated for the user. The possible values
    # in this list are `SMS_MFA`, `EMAIL_OTP`, and `SOFTWARE_TOKEN_MFA`.
    member user_mfa_setting_list : ::Array(::String), "UserMFASettingList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      io << "[REDACTED]"
      io << ", user_attributes="
      io << "[REDACTED]"
      io << ", mfa_options="
      @mfa_options.inspect(io)
      io << ", preferred_mfa_setting="
      @preferred_mfa_setting.inspect(io)
      io << ", user_mfa_setting_list="
      @user_mfa_setting_list.inspect(io)
      io << ">"
    end
  end

  # Represents the request to sign out all devices.
  class GlobalSignOutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response to the request to sign out all devices.
  class GlobalSignOutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct GroupExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito encounters a group that
  # already exists in the user pool.
  class GroupExistsException < ServiceError
    json_error GroupExistsExceptionPayload, message: message, message_key: "message"
  end

  # A user pool group. Contains details about the group and the way that it
  # contributes to IAM role decisions with identity pools. Identity pools
  # can make decisions about the IAM role to assign based on groups: users
  # get credentials for the role associated with their highest-priority
  # group.
  class GroupType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the group.
    member group_name : ::String, "GroupName"

    # The ID of the user pool that contains the group.
    member user_pool_id : ::String, "UserPoolId"

    # A friendly description of the group.
    member description : ::String, "Description"

    # The ARN of the IAM role associated with the group. If a group has the
    # highest priority of a user's groups, users who authenticate with an
    # identity pool get credentials for the `RoleArn` that's associated with
    # the group.
    member role_arn : ::String, "RoleArn"

    # A non-negative integer value that specifies the precedence of this
    # group relative to the other groups that a user can belong to in the
    # user pool. Zero is the highest precedence value. Groups with lower
    # `Precedence` values take precedence over groups with higher ornull
    # `Precedence` values. If a user belongs to two or more groups, it is
    # the group with the lowest precedence value whose role ARN is given in
    # the user's tokens for the `cognito:roles` and `cognito:preferred_role`
    # claims.
    #
    # Two groups can have the same `Precedence` value. If this happens,
    # neither group takes precedence over the other. If two groups with the
    # same `Precedence` have the same role ARN, that role is used in the
    # `cognito:preferred_role` claim in tokens for users in each group. If
    # the two groups have different role ARNs, the `cognito:preferred_role`
    # claim isn't set in users' tokens.
    #
    # The default `Precedence` value is `null`.
    member precedence : ::Int32, "Precedence"

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The HTTP header in the `ContextData` parameter.
  class HttpHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The header name.
    member header_name : ::String, "headerName"

    # The header value.
    member header_value : ::String, "headerValue"

    define_shape_methods
  end

  # A user pool identity provider (IdP). Contains information about a
  # third-party IdP to a user pool, the attributes that it populates to user
  # profiles, and the trust relationship between the IdP and your user pool.
  class IdentityProviderType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool associated with the IdP.
    member user_pool_id : ::String, "UserPoolId"

    # A friendly name for the IdP.
    member provider_name : ::String, "ProviderName"

    # The type of IdP. Either SAML, OIDC, or a named social identity
    # provider.
    member provider_type : (AWS::CognitoIdentityProvider::IdentityProviderTypeType | ::String), "ProviderType", converter: AWS::CognitoIdentityProvider::Converters::IdentityProviderTypeType

    # The scopes, URLs, and identifiers for your external identity provider.
    # The following examples describe the provider detail keys for each IdP
    # type. These values and their schema are subject to change. Social IdP
    # `authorize_scopes` values must match the values listed here.
    #
    # OpenID Connect (OIDC)
    #
    # Amazon Cognito accepts the following elements when it can't discover
    # endpoint URLs from `oidc_issuer`: `attributes_url`, `authorize_url`,
    # `jwks_uri`, `token_url`.
    #
    # Create or update request: `"ProviderDetails": {
    # "attributes_request_method": "GET", "attributes_url":
    # "https://auth.example.com/userInfo", "authorize_scopes": "openid
    # profile email", "authorize_url": "https://auth.example.com/authorize",
    # "client_id": "1example23456789", "client_secret":
    # "provider-app-client-secret", "jwks_uri":
    # "https://auth.example.com/.well-known/jwks.json", "oidc_issuer":
    # "https://auth.example.com", "token_url": "https://example.com/token"
    # }`
    #
    # Describe response: `"ProviderDetails": { "attributes_request_method":
    # "GET", "attributes_url": "https://auth.example.com/userInfo",
    # "attributes_url_add_attributes": "false", "authorize_scopes": "openid
    # profile email", "authorize_url": "https://auth.example.com/authorize",
    # "client_id": "1example23456789", "client_secret":
    # "provider-app-client-secret", "jwks_uri":
    # "https://auth.example.com/.well-known/jwks.json", "oidc_issuer":
    # "https://auth.example.com", "token_url": "https://example.com/token"
    # }`
    #
    # SAML
    #
    # Create or update request with Metadata URL: `"ProviderDetails": {
    # "IDPInit": "true", "IDPSignout": "true", "EncryptedResponses" :
    # "true", "MetadataURL": "https://auth.example.com/sso/saml/metadata",
    # "RequestSigningAlgorithm": "rsa-sha256" }`
    #
    # Create or update request with Metadata file: `"ProviderDetails": {
    # "IDPInit": "true", "IDPSignout": "true", "EncryptedResponses" :
    # "true", "MetadataFile": "[metadata XML]", "RequestSigningAlgorithm":
    # "rsa-sha256" }`
    #
    # The value of `MetadataFile` must be the plaintext metadata document
    # with all quote (") characters escaped by backslashes.
    #
    # Describe response: `"ProviderDetails": { "IDPInit": "true",
    # "IDPSignout": "true", "EncryptedResponses" : "true",
    # "ActiveEncryptionCertificate": "[certificate]", "MetadataURL":
    # "https://auth.example.com/sso/saml/metadata",
    # "RequestSigningAlgorithm": "rsa-sha256", "SLORedirectBindingURI":
    # "https://auth.example.com/slo/saml", "SSORedirectBindingURI":
    # "https://auth.example.com/sso/saml" }`
    #
    # LoginWithAmazon
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "profile postal_code", "client_id":
    # "amzn1.application-oa2-client.1example23456789", "client_secret":
    # "provider-app-client-secret"`
    #
    # Describe response: `"ProviderDetails": { "attributes_url":
    # "https://api.amazon.com/user/profile",
    # "attributes_url_add_attributes": "false", "authorize_scopes": "profile
    # postal_code", "authorize_url": "https://www.amazon.com/ap/oa",
    # "client_id": "amzn1.application-oa2-client.1example23456789",
    # "client_secret": "provider-app-client-secret", "token_request_method":
    # "POST", "token_url": "https://api.amazon.com/auth/o2/token" }`
    #
    # Google
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "email profile openid", "client_id":
    # "1example23456789.apps.googleusercontent.com", "client_secret":
    # "provider-app-client-secret" }`
    #
    # Describe response: `"ProviderDetails": { "attributes_url":
    # "https://people.googleapis.com/v1/people/me?personFields=",
    # "attributes_url_add_attributes": "true", "authorize_scopes": "email
    # profile openid", "authorize_url":
    # "https://accounts.google.com/o/oauth2/v2/auth", "client_id":
    # "1example23456789.apps.googleusercontent.com", "client_secret":
    # "provider-app-client-secret", "oidc_issuer":
    # "https://accounts.google.com", "token_request_method": "POST",
    # "token_url": "https://www.googleapis.com/oauth2/v4/token" }`
    #
    # SignInWithApple
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "email name", "client_id": "com.example.cognito", "private_key":
    # "1EXAMPLE", "key_id": "2EXAMPLE", "team_id": "3EXAMPLE" }`
    #
    # Describe response: `"ProviderDetails": {
    # "attributes_url_add_attributes": "false", "authorize_scopes": "email
    # name", "authorize_url": "https://appleid.apple.com/auth/authorize",
    # "client_id": "com.example.cognito", "key_id": "1EXAMPLE",
    # "oidc_issuer": "https://appleid.apple.com", "team_id": "2EXAMPLE",
    # "token_request_method": "POST", "token_url":
    # "https://appleid.apple.com/auth/token" }`
    #
    # Facebook
    #
    # Create or update request: `"ProviderDetails": { "api_version":
    # "v17.0", "authorize_scopes": "public_profile, email", "client_id":
    # "1example23456789", "client_secret": "provider-app-client-secret" }`
    #
    # Describe response: `"ProviderDetails": { "api_version": "v17.0",
    # "attributes_url": "https://graph.facebook.com/v17.0/me?fields=",
    # "attributes_url_add_attributes": "true", "authorize_scopes":
    # "public_profile, email", "authorize_url":
    # "https://www.facebook.com/v17.0/dialog/oauth", "client_id":
    # "1example23456789", "client_secret": "provider-app-client-secret",
    # "token_request_method": "GET", "token_url":
    # "https://graph.facebook.com/v17.0/oauth/access_token" }`
    member provider_details : ::Hash(::String, ::String), "ProviderDetails"

    # A mapping of IdP attributes to standard and custom user pool
    # attributes.
    member attribute_mapping : ::Hash(::String, ::String), "AttributeMapping"

    # A list of IdP identifiers. IdP identifiers are strings that represent
    # friendly names or domain names of IdPs, for example `MyIdP` or
    # `auth.example.com`. You can choose to route user authorization
    # requests to the right IdP with either IdP identifiers or IdP names.
    # For more information, see `identity_provider` and `idp_identifier` at
    # [Authorize
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/authorization-endpoint.html#get-authorize-request-parameters).
    member idp_identifiers : ::Array(::String), "IdpIdentifiers"

    # A mapping between the authentication context class reference (ACR)
    # levels of your user pool and the ACR values of the external OpenID
    # Connect (OIDC) identity provider (IdP), so that your application gets
    # a consistent step-up experience regardless of which IdP authenticated
    # the user. The map is keyed by level, from `Level1` through `Level4`.
    member acr_mapping : ::Hash(::String, ::String), "AcrMapping"

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::IdentityProviderTypeType, IdentityProviderTypeType,
    {Saml, "SAML", ""},
    {Facebook, "Facebook", ""},
    {Google, "Google", ""},
    {LoginWithAmazon, "LoginWithAmazon", ""},
    {SignInWithApple, "SignInWithApple", ""},
    {Oidc, "OIDC", ""},
  )

  # The properties of an inbound federation Lambda trigger.
  class InboundFederationLambdaType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user pool trigger version of the request that Amazon Cognito sends
    # to your Lambda function. Higher-numbered versions add fields that
    # support new features.
    #
    # You must use a `LambdaVersion` of `V1_0` with an inbound federation
    # function.
    member lambda_version : (AWS::CognitoIdentityProvider::InboundFederationLambdaVersionType | ::String), "LambdaVersion", converter: AWS::CognitoIdentityProvider::Converters::InboundFederationLambdaVersionType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the function that you want to assign
    # to your Lambda trigger.
    member lambda_arn : ::String, "LambdaArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::InboundFederationLambdaVersionType, InboundFederationLambdaVersionType,
    {V10, "V1_0", ""},
  )

  # Initiates the authentication request.
  class InitiateAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The authentication flow that you want to initiate. Each `AuthFlow` has
    # linked `AuthParameters` that you must submit. The following are some
    # example flows.
    #
    # USER_AUTH
    #
    # The entry point for [choice-based
    # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-selection-sdk.html#authentication-flows-selection-choice)
    # with passwords, one-time passwords, and WebAuthn authenticators.
    # Request a preferred authentication type or review available
    # authentication types. From the offered authentication types, select
    # one in a challenge response and then authenticate with that method in
    # an additional challenge response. To activate this setting, your user
    # pool must be in the [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    #
    # USER_SRP_AUTH
    #
    # Username-password authentication with the Secure Remote Password (SRP)
    # protocol. For more information, see [Use SRP password verification in
    # custom authentication
    # flow](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-authentication-flow.html#Using-SRP-password-verification-in-custom-authentication-flow).
    #
    # REFRESH_TOKEN_AUTH and REFRESH_TOKEN
    #
    # Receive new ID and access tokens when you pass a `REFRESH_TOKEN`
    # parameter with a valid refresh token as the value. For more
    # information, see [Using the refresh
    # token](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-using-the-refresh-token.html).
    #
    # CUSTOM_AUTH
    #
    # Custom authentication with Lambda triggers. For more information, see
    # [Custom authentication challenge Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-challenge.html).
    #
    # USER_PASSWORD_AUTH
    #
    # Client-side username-password authentication with the password sent
    # directly in the request. For more information about client-side and
    # server-side authentication, see [SDK authorization
    # models](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-public-server-side.html).
    #
    # `ADMIN_USER_PASSWORD_AUTH` is a flow type of `AdminInitiateAuth` and
    # isn't valid for InitiateAuth. `ADMIN_NO_SRP_AUTH` is a legacy
    # server-side username-password flow and isn't valid for InitiateAuth.
    member auth_flow : (AWS::CognitoIdentityProvider::AuthFlowType | ::String), "AuthFlow", converter: AWS::CognitoIdentityProvider::Converters::AuthFlowType, required: true

    # The authentication parameters. These are inputs corresponding to the
    # `AuthFlow` that you're invoking.
    #
    # The following are some authentication flows and their parameters. Add
    # a `SECRET_HASH` parameter if your app client has a client secret. Add
    # `DEVICE_KEY` if you want to bypass multi-factor authentication with a
    # remembered device.
    #
    # USER_AUTH
    #
    # - `USERNAME` (required)
    # - `PREFERRED_CHALLENGE`. If you don't provide a value for
    #   `PREFERRED_CHALLENGE`, Amazon Cognito responds with the
    #   `AvailableChallenges` parameter that specifies the available sign-in
    #   methods.
    # - `TARGET_ACR_VALUES`. An optional, space-separated list of the
    #   authentication context class reference (ACR) level URIs that you
    #   want the user to reach. List the levels in priority order, from
    #   highest to lowest. Amazon Cognito attempts the highest-priority
    #   level that the user can satisfy, and falls back through the list.
    #   Amazon Cognito ignores any value that it doesn't recognize. If none
    #   of the requested values are valid, Amazon Cognito returns an error.
    #   Requesting step-up authentication with this parameter requires the
    #   Essentials or Plus feature plan. On a lower feature plan,
    #   InitiateAuth returns a FeatureUnavailableInTierException. `USERNAME`
    #   is required. When you provide an `ACCESS_TOKEN`, you must also
    #   provide `TARGET_ACR_VALUES`. Amazon Cognito returns an error if you
    #   provide an `ACCESS_TOKEN` without `TARGET_ACR_VALUES`. The
    #   `USERNAME` that you provide must match the user that the
    #   `ACCESS_TOKEN` was issued for. For more information about step-up
    #   authentication and how Amazon Cognito handles multi-factor
    #   authentication requirements, see [Step-up authentication with ACR
    #   and
    #   AMR](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-step-up-authentication.html)
    #   in the *Amazon Cognito Developer Guide*.
    # - `MAX_AGE`. An optional integer that sets the maximum number of
    #   seconds allowed since the user last authenticated. If the user's
    #   most recent authentication is older than this value, Amazon Cognito
    #   discards the authentication-methods credit from any access token
    #   that you provide and processes the request as a fresh authentication
    #   toward the target level. The access token itself remains valid.
    #
    # USER_SRP_AUTH
    #
    # - `USERNAME` (required)
    # - `SRP_A` (required)
    #
    # USER_PASSWORD_AUTH
    #
    # - `USERNAME` (required)
    # - `PASSWORD` (required)
    #
    # REFRESH_TOKEN_AUTH/REFRESH_TOKEN
    #
    # - `REFRESH_TOKEN`(required)
    #
    # CUSTOM_AUTH
    #
    # - `USERNAME` (required)
    # - `ChallengeName: SRP_A` (when doing SRP authentication before custom
    #   challenges)
    # - `SRP_A: (An SRP_A value)` (when doing SRP authentication before
    #   custom challenges)
    #
    # For more information about `SECRET_HASH`, see [Computing secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    # For information about `DEVICE_KEY`, see [Working with user devices in
    # your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    member auth_parameters : ::Hash(::String, ::String), "AuthParameters"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # The `ClientMetadata` value is passed as input to the functions for
    # only the following triggers:
    #
    # - Pre signup
    # - Pre authentication
    # - User migration
    #
    # This request also invokes the functions for the following triggers,
    # but doesn't pass `ClientMetadata`:
    #
    # - Post authentication
    # - Custom message
    # - Pre token generation
    # - Create auth challenge
    # - Define auth challenge
    # - Custom email sender
    # - Custom SMS sender
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    # **Required.**
    # The ID of the app client that your user wants to sign in to.
    member client_id : ::String, "ClientId", required: true

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member user_context_data : AWS::CognitoIdentityProvider::UserContextDataType, "UserContextData"

    # The optional session ID from a `ConfirmSignUp` API request. You can
    # sign in a user directly from the sign-up process with the `USER_AUTH`
    # authentication flow. When you pass the session ID to `InitiateAuth`,
    # Amazon Cognito assumes the SMS or email message one-time verification
    # password from `ConfirmSignUp` as the primary authentication factor.
    # You're not required to submit this code a second time. This option is
    # only valid for users who have confirmed their sign-up and are signing
    # in for the first time within the authentication flow session duration
    # of the session ID.
    member session : ::String, "Session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_flow="
      @auth_flow.inspect(io)
      io << ", auth_parameters="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", user_context_data="
      io << "[REDACTED]"
      io << ", session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Initiates the authentication response.
  class InitiateAuthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an additional authentication challenge that you must
    # respond to.
    #
    # Possible challenges include the following:
    #
    # **Note:**
    #
    # All of the following challenges require `USERNAME` and, when the app
    # client has a client secret, `SECRET_HASH` in the parameters. Include a
    # `DEVICE_KEY` for device authentication.
    #
    # - `WEB_AUTHN`: Respond to the challenge with the results of a
    #   successful authentication with a WebAuthn authenticator, or passkey,
    #   as `CREDENTIAL`. Examples of WebAuthn authenticators include
    #   biometric devices and security keys.
    # - `PASSWORD`: Respond with the user's password as `PASSWORD`.
    # - `PASSWORD_SRP`: Respond with the initial SRP secret as `SRP_A`.
    # - `SELECT_CHALLENGE`: Respond with a challenge selection as `ANSWER`.
    #   It must be one of the challenge types in the `AvailableChallenges`
    #   response parameter. Add the parameters of the selected challenge,
    #   for example `USERNAME` and `SMS_OTP`.
    # - `SMS_MFA`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_MFA_CODE`
    # - `EMAIL_MFA`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_MFA_CODE`
    # - `EMAIL_OTP`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_OTP_CODE` .
    # - `SMS_OTP`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_OTP_CODE`.
    # - `PASSWORD_VERIFIER`: Respond with the second stage of SRP secrets as
    #   `PASSWORD_CLAIM_SIGNATURE`, `PASSWORD_CLAIM_SECRET_BLOCK`, and
    #   `TIMESTAMP`.
    # - `CUSTOM_CHALLENGE`: This is returned if your custom authentication
    #   flow determines that the user should pass another challenge before
    #   tokens are issued. The parameters of the challenge are determined by
    #   your Lambda function and issued in the `ChallengeParameters` of a
    #   challenge response.
    # - `DEVICE_SRP_AUTH`: Respond with the initial parameters of device SRP
    #   authentication. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `DEVICE_PASSWORD_VERIFIER`: Respond with `PASSWORD_CLAIM_SIGNATURE`,
    #   `PASSWORD_CLAIM_SECRET_BLOCK`, and `TIMESTAMP` after client-side SRP
    #   calculations. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `NEW_PASSWORD_REQUIRED`: For users who are required to change their
    #   passwords after successful first login. Respond to this challenge
    #   with `NEW_PASSWORD` and any required attributes that Amazon Cognito
    #   returned in the `requiredAttributes` parameter. You can also set
    #   values for attributes that aren't required by your user pool and
    #   that your app client can write. Amazon Cognito only returns this
    #   challenge for users who have temporary passwords. When you create
    #   passwordless users, you must provide values for all required
    #   attributes. In a `NEW_PASSWORD_REQUIRED` challenge response, you
    #   can't modify a required attribute that already has a value. In
    #   `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a
    #   value for any keys that Amazon Cognito returned in the
    #   `requiredAttributes` parameter, then use the
    #   `AdminUpdateUserAttributes` or `UpdateUserAttributes` API operation
    #   to modify the value of any additional attributes.
    # - `MFA_SETUP`: For users who are required to setup an MFA factor
    #   before they can sign in. The MFA types activated for the user pool
    #   will be listed in the challenge parameters `MFAS_CAN_SETUP` value.
    #   To set up time-based one-time password (TOTP) MFA, use the session
    #   returned in this challenge from `InitiateAuth` or
    #   `AdminInitiateAuth` as an input to `AssociateSoftwareToken`. Then,
    #   use the session returned by `VerifySoftwareToken` as an input to
    #   `RespondToAuthChallenge` or `AdminRespondToAuthChallenge` with
    #   challenge name `MFA_SETUP` to complete sign-in. To set up SMS or
    #   email MFA, collect a `phone_number` or `email` attribute for the
    #   user. Then restart the authentication flow with an `InitiateAuth` or
    #   `AdminInitiateAuth` request.
    member challenge_name : (AWS::CognitoIdentityProvider::ChallengeNameType | ::String), "ChallengeName", converter: AWS::CognitoIdentityProvider::Converters::ChallengeNameType

    # The session identifier that links a challenge response to the initial
    # authentication request. If the user must pass another challenge,
    # Amazon Cognito returns a session ID and challenge parameters.
    member session : ::String, "Session"

    # The required parameters of the `ChallengeName` challenge.
    #
    # All challenges require `USERNAME`. They also require `SECRET_HASH` if
    # your app client has a client secret.
    member challenge_parameters : ::Hash(::String, ::String), "ChallengeParameters"

    # The result of a successful and complete authentication request. This
    # result is only returned if the user doesn't need to pass another
    # challenge. If they must pass another challenge before they get tokens,
    # Amazon Cognito returns a challenge in `ChallengeName`,
    # `ChallengeParameters`, and `Session` response parameters.
    member authentication_result : AWS::CognitoIdentityProvider::AuthenticationResultType, "AuthenticationResult"

    # This response parameter lists the available authentication challenges
    # that users can select from in [choice-based
    # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-selection-sdk.html#authentication-flows-selection-choice).
    # For example, they might be able to choose between passkey
    # authentication, a one-time password from an SMS message, and a
    # traditional password.
    member available_challenges : ::Array((AWS::CognitoIdentityProvider::ChallengeNameType | ::String)), "AvailableChallenges", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::ChallengeNameType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " challenge_name="
      @challenge_name.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ", challenge_parameters="
      @challenge_parameters.inspect(io)
      io << ", authentication_result="
      io << "[REDACTED]"
      io << ", available_challenges="
      @available_challenges.inspect(io)
      io << ">"
    end
  end

  class InitiatePointInTimeRecoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that you want to recover.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The point in time that you want to recover your user pool to. Amazon
    # Cognito reverts changes to user data that occurred after this time.
    # The recovery point must be at least 15 minutes in the past and within
    # the recovery period of your user pool feature plan: up to 1 day in the
    # past with the Essentials feature plan, or up to 14 days in the past
    # with the Plus feature plan.
    member restore_timestamp : ::Time, "RestoreTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class InitiatePointInTimeRecoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the recovery that you initiated. Includes the recovery
    # ID that you can use in later requests to describe, start, or cancel
    # the recovery.
    member restoration : AWS::CognitoIdentityProvider::RestorationType, "Restoration"

    define_shape_methods
  end

  struct InternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when Amazon Cognito throws an internal error
    # exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito encounters an internal
  # error.
  class InternalErrorException < ServiceError
    json_error InternalErrorExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito encounters an internal
  # server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidEmailRoleAccessPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when you have an unverified email address or the
    # identity policy isn't set on an email address that Amazon Cognito can
    # access.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito isn't allowed to use your
  # email identity. HTTP status code: 400.
  class InvalidEmailRoleAccessPolicyException < ServiceError
    json_error InvalidEmailRoleAccessPolicyExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidLambdaResponseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when Amazon Cognito throws an invalid Lambda
    # response exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito encounters an invalid
  # Lambda response.
  class InvalidLambdaResponseException < ServiceError
    json_error InvalidLambdaResponseExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidOAuthFlowExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the specified OAuth flow is not valid.
  class InvalidOAuthFlowException < ServiceError
    json_error InvalidOAuthFlowExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the Amazon Cognito service throws an invalid
    # parameter exception.
    member message : ::String, "message"

    # The reason code of the exception.
    member reason_code : ::String, "reasonCode"

    define_shape_methods
  end

  # This exception is thrown when the Amazon Cognito service encounters an
  # invalid parameter.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPasswordExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when Amazon Cognito throws an invalid user
    # password exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito encounters an invalid
  # password.
  class InvalidPasswordException < ServiceError
    json_error InvalidPasswordExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSmsRoleAccessPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the invalid SMS role access policy exception
    # is thrown.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is returned when the role provided for SMS configuration
  # doesn't have permission to publish using Amazon SNS.
  class InvalidSmsRoleAccessPolicyException < ServiceError
    json_error InvalidSmsRoleAccessPolicyExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSmsRoleTrustRelationshipExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the role trust relationship for the SMS
    # message is not valid.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the trust relationship is not valid for
  # the role provided for SMS configuration. This can happen if you don't
  # trust `cognito-idp.amazonaws.com` or the external ID provided in the
  # role does not match what is provided in the SMS configuration for the
  # user pool.
  class InvalidSmsRoleTrustRelationshipException < ServiceError
    json_error InvalidSmsRoleTrustRelationshipExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidUserPoolConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the user pool configuration is not valid.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the user pool configuration is not valid.
  class InvalidUserPoolConfigurationException < ServiceError
    json_error InvalidUserPoolConfigurationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::IssuedTokenTypeIdentifierType, IssuedTokenTypeIdentifierType,
    {AccessToken, "ACCESS_TOKEN", ""},
    {IdToken, "ID_TOKEN", ""},
  )

  # Specifies the issuer configuration for a user pool. Contains settings
  # that determine how tokens are issued and validated.
  class IssuerConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of issuer configuration. Determines the token issuing
    # behavior for the user pool.
    #
    # ORIGINAL
    #
    # The original issuer configuration for user pools. The issuer URL is
    # hosted in the user pool’s region and provides OIDC endpoints
    # specific to that region.
    #
    # Original issuers have the format of
    # `https://cognito-idp.[region].amazonaws.com/[userPoolId]`
    #
    # UPDATED
    #
    # Recommended for all user pools, including for multi-Region
    # replication. Updated issuers host the same JWKS content in multiple
    # regions, resulting in improved resilience and efficiency.
    #
    # Updated issuers have the format of
    # `https://issuer-cognito-idp.[region].amazonaws.com/[userPoolId]`,
    # where region is the primary Amazon Web Services Region of your user
    # pool.
    member type_ : (AWS::CognitoIdentityProvider::IssuerType | ::String), "Type", converter: AWS::CognitoIdentityProvider::Converters::IssuerType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::IssuerType, IssuerType,
    {Original, "ORIGINAL", ""},
    {Updated, "UPDATED", ""},
  )

  # Specifies the key configuration for a user pool. Contains settings for
  # encryption keys used to secure user pool data.
  class KeyConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of encryption key used for the user pool.
    #
    # AWS_OWNED_KEY
    #
    # A key owned by Amazon Web Services in Key Management Service.
    #
    # CUSTOMER_MANAGED_KEY
    #
    # A key managed by the customer in Key Management Service. You must use
    # a multi-region key to enable multi-region replication for a user pool.
    member key_type : (AWS::CognitoIdentityProvider::EncryptionKeyType | ::String), "KeyType", converter: AWS::CognitoIdentityProvider::Converters::EncryptionKeyType

    # The Amazon Resource Name (ARN) of the KMS key used for encryption. If
    # not specified, Amazon Web Services managed keys are used.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # A collection of user pool Lambda triggers. Amazon Cognito invokes
  # triggers at several possible stages of user pool operations. Triggers
  # can modify the outcome of the operations that invoked them.
  class LambdaConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration of a [pre sign-up Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-pre-sign-up.html)
    # in a user pool. This trigger evaluates new users and can bypass
    # confirmation, [link a federated user
    # profile](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation-consolidate-users.html),
    # or block sign-up requests.
    member pre_sign_up : ::String, "PreSignUp"

    # A custom message Lambda trigger. This trigger is an opportunity to
    # customize all SMS and email messages from your user pool. When a
    # custom message trigger is active, your user pool routes all messages
    # to a Lambda function that returns a runtime-customized message subject
    # and body for your user pool to deliver to a user.
    member custom_message : ::String, "CustomMessage"

    # The configuration of a [post confirmation Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-post-confirmation.html)
    # in a user pool. This trigger can take custom actions after a user
    # confirms their user account and their email address or phone number.
    member post_confirmation : ::String, "PostConfirmation"

    # The configuration of a [pre authentication
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-pre-authentication.html)
    # in a user pool. This trigger can evaluate and modify user sign-in
    # events.
    member pre_authentication : ::String, "PreAuthentication"

    # The configuration of a [post authentication Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-post-authentication.html)
    # in a user pool. This trigger can take custom actions after a user
    # signs in.
    member post_authentication : ::String, "PostAuthentication"

    # The configuration of a define auth challenge Lambda trigger, one of
    # three triggers in the sequence of the [custom authentication challenge
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-challenge.html).
    member define_auth_challenge : ::String, "DefineAuthChallenge"

    # The configuration of a create auth challenge Lambda trigger, one of
    # three triggers in the sequence of the [custom authentication challenge
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-challenge.html).
    member create_auth_challenge : ::String, "CreateAuthChallenge"

    # The configuration of a verify auth challenge Lambda trigger, one of
    # three triggers in the sequence of the [custom authentication challenge
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-challenge.html).
    member verify_auth_challenge_response : ::String, "VerifyAuthChallengeResponse"

    # The legacy configuration of a [pre token generation Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-pre-token-generation.html)
    # in a user pool.
    #
    # Set this parameter for legacy purposes. If you also set an ARN in
    # `PreTokenGenerationConfig`, its value must be identical to
    # `PreTokenGeneration`. For new instances of pre token generation
    # triggers, set the `LambdaArn` of `PreTokenGenerationConfig`.
    member pre_token_generation : ::String, "PreTokenGeneration"

    # The configuration of a [migrate user Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-migrate-user.html)
    # in a user pool. This trigger can create user profiles when users sign
    # in or attempt to reset their password with credentials that don't
    # exist yet.
    member user_migration : ::String, "UserMigration"

    # The detailed configuration of a [pre token generation Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-pre-token-generation.html)
    # in a user pool. If you also set an ARN in `PreTokenGeneration`, its
    # value must be identical to `PreTokenGenerationConfig`.
    member pre_token_generation_config : AWS::CognitoIdentityProvider::PreTokenGenerationVersionConfigType, "PreTokenGenerationConfig"

    # The configuration of a custom SMS sender Lambda trigger. This trigger
    # routes all SMS notifications from a user pool to a Lambda function
    # that delivers the message using custom logic.
    member custom_sms_sender : AWS::CognitoIdentityProvider::CustomSMSLambdaVersionConfigType, "CustomSMSSender"

    # The configuration of a custom email sender Lambda trigger. This
    # trigger routes all email notifications from a user pool to a Lambda
    # function that delivers the message using custom logic.
    member custom_email_sender : AWS::CognitoIdentityProvider::CustomEmailLambdaVersionConfigType, "CustomEmailSender"

    # The ARN of an [KMS
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#master_keys).
    # Amazon Cognito uses the key to encrypt codes and temporary passwords
    # sent to custom sender Lambda triggers.
    member kms_key_id : ::String, "KMSKeyID"

    # The configuration of an inbound federation Lambda trigger. This
    # trigger can transform federated user attributes during the
    # authentication with external identity providers.
    member inbound_federation : AWS::CognitoIdentityProvider::InboundFederationLambdaType, "InboundFederation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::LimitClass, LimitClass,
    {ApiCategory, "API_CATEGORY", ""},
  )

  # The class and attributes that identify a specific limit at the account
  # level.
  class LimitDefinitionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The class of the limit. For API rate limits, this is `API_CATEGORY`.
    member limit_class : (AWS::CognitoIdentityProvider::LimitClass | ::String), "LimitClass", converter: AWS::CognitoIdentityProvider::Converters::LimitClass, required: true

    # **Required.**
    # The attributes that identify the specific limit. For API rate limits,
    # specify the `Category` key with a value like `UserAuthentication`,
    # `UserFederation`, or `UserCreation`.
    member attributes : ::Hash(::String, ::String), "Attributes", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when Amazon Cognito throws a limit exceeded
    # exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user exceeds the limit for a requested
  # Amazon Web Services resource.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # The limit definition and current limit values for a provisioned limit.
  class LimitType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The definition that identifies this limit, including the class and
    # attributes.
    member limit_definition : AWS::CognitoIdentityProvider::LimitDefinitionType, "LimitDefinition", required: true

    # **Required.**
    # The provisioned limit value, in requests per second (RPS). This is the
    # rate that Amazon Cognito currently enforces for your account.
    member provisioned_limit_value : ::Int32, "ProvisionedLimitValue", default: 0, required: true

    # **Required.**
    # The default (free) limit value, in requests per second (RPS). This is
    # the rate included at no additional cost.
    member free_limit_value : ::Int32, "FreeLimitValue", default: 0, required: true

    define_shape_methods
  end

  class ListCIMDPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool whose CIMD policies you want to list.
    member user_pool_id : ::String, "UserPoolId", required: true

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    # The maximum number of CIMD policies that you want Amazon Cognito to
    # return in the response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListCIMDPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of each CIMD policy in the user pool.
    member cimd_policies : ::Array(AWS::CognitoIdentityProvider::CIMDPolicySummaryType), "CIMDPolicies", required: true

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cimd_policies="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListClientMetadataURLsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the CIMD policy.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the CIMD policy whose client metadata document URLs you want
    # to list.
    member cimd_policy_id : ::String, "CIMDPolicyId", required: true

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    # The maximum number of URLs that you want Amazon Cognito to return in
    # the response.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListClientMetadataURLsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The client metadata document URLs for the CIMD policy, with the cache
    # state of each URL.
    member client_metadata_ur_ls : ::Array(AWS::CognitoIdentityProvider::ClientMetadataURLType), "ClientMetadataURLs", required: true

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the request to list the devices.
  class ListDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # The maximum number of devices that you want Amazon Cognito to return
    # in the response.
    member limit : ::Int32, "Limit"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", limit="
      @limit.inspect(io)
      io << ", pagination_token="
      @pagination_token.inspect(io)
      io << ">"
    end
  end

  # Represents the response to list devices.
  class ListDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of devices and their details. Each entry that's returned
    # includes device information, last-accessed and created dates, and the
    # device key.
    member devices : ::Array(AWS::CognitoIdentityProvider::DeviceType), "Devices"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " devices="
      io << "[REDACTED]"
      io << ", pagination_token="
      @pagination_token.inspect(io)
      io << ">"
    end
  end

  class ListGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to list user groups.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The maximum number of groups that you want Amazon Cognito to return in
    # the response.
    member limit : ::Int32, "Limit"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of groups and their details. Each entry that's returned
    # includes description, precedence, and IAM role values.
    member groups : ::Array(AWS::CognitoIdentityProvider::GroupType), "Groups"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIdentityProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to list IdPs.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The maximum number of IdPs that you want Amazon Cognito to return in
    # the response.
    member max_results : ::Int32, "MaxResults"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIdentityProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of the IdPs in your user pool. For each, the response
    # includes identifiers, the IdP name and type, and trust-relationship
    # details like the issuer URL.
    member providers : ::Array(AWS::CognitoIdentityProvider::ProviderDescription), "Providers", required: true

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedLoginBrandingAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the branding style.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the branding style whose app clients you want to list.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId", required: true

    # The maximum number of app clients that you want Amazon Cognito to
    # return in the response. When you don't provide a value, Amazon Cognito
    # returns up to 60 app clients.
    member max_results : ::Int32, "MaxResults"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedLoginBrandingAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The assignments between the requested branding style and the app
    # clients that display it.
    member managed_login_branding_associations : ::Array(AWS::CognitoIdentityProvider::ManagedLoginBrandingAssociationType), "ManagedLoginBrandingAssociations", required: true

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " managed_login_branding_associations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListManagedLoginBrandingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to list branding styles.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The maximum number of branding styles that you want Amazon Cognito to
    # return in the response. When you don't provide a value, Amazon Cognito
    # returns up to 60 branding styles.
    member max_results : ::Int32, "MaxResults"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedLoginBrandingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of each branding style in the requested user pool. Includes
    # the unique identifier for later changes to a style.
    member managed_login_brandings : ::Array(AWS::CognitoIdentityProvider::ManagedLoginBrandingsDescriptionType), "ManagedLoginBrandings", required: true

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPointInTimeRecoveriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to list point-in-time
    # recoveries.
    member user_pool_id : ::String, "UserPoolId", required: true

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    # The maximum number of recoveries that you want Amazon Cognito to
    # return in the response. Valid values are 1 through 60. The default
    # value is 60.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPointInTimeRecoveriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of each requested recovery, including its ID, status, and
    # the point in time that it restores the user pool to.
    member restorations : ::Array(AWS::CognitoIdentityProvider::RestorationDescriptionType), "Restorations"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceServersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to list resource servers.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The maximum number of resource servers that you want Amazon Cognito to
    # return in the response.
    member max_results : ::Int32, "MaxResults"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceServersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of resource servers and the details of their configuration.
    # For each, the response includes names, identifiers, and custom scopes.
    member resource_servers : ::Array(AWS::CognitoIdentityProvider::ResourceServerType), "ResourceServers", required: true

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the user pool that the tags are
    # assigned to.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags that are assigned to the user pool.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class ListTermsAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the terms documents.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the terms documents whose app clients you want to list.
    member terms_id : ::String, "TermsId", required: true

    # The maximum number of app clients that you want Amazon Cognito to
    # return in the response. When you don't provide a value, Amazon Cognito
    # returns up to 60 app clients.
    member max_results : ::Int32, "MaxResults"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTermsAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The assignments between the requested terms documents and the app
    # clients that display them.
    member terms_associations : ::Array(AWS::CognitoIdentityProvider::TermsAssociationType), "TermsAssociations", required: true

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " terms_associations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to list terms documents.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The maximum number of terms documents that you want Amazon Cognito to
    # return in the response.
    member max_results : ::Int32, "MaxResults"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTermsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of the requested terms documents. Includes unique
    # identifiers for later changes to the terms documents.
    member terms : ::Array(AWS::CognitoIdentityProvider::TermsDescriptionType), "Terms", required: true

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the request to list the user import jobs.
  class ListUserImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to list import jobs.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The maximum number of import jobs that you want Amazon Cognito to
    # return in the response.
    member max_results : ::Int32, "MaxResults", required: true

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods
  end

  # Represents the response from the server to the request to list the user
  # import jobs.
  class ListUserImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of user import jobs from the requested user pool. For each,
    # the response includes logging destination, status, and the Amazon S3
    # pre-signed URL for CSV upload.
    member user_import_jobs : ::Array(AWS::CognitoIdentityProvider::UserImportJobType), "UserImportJobs"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods
  end

  # The request to list client secrets for a user pool app client.
  class ListUserPoolClientSecretsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the app client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client whose secrets you want to list.
    member client_id : ::String, "ClientId", required: true

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The response containing the list of client secret metadata. This
  # response does not include a NextToken field as all secrets are returned
  # in a single response.
  class ListUserPoolClientSecretsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of client secret descriptors containing the identifier and
    # creation date for each secret. For security reasons, the response
    # never reveals the actual secret value in ClientSecretValue.
    member client_secrets : ::Array(AWS::CognitoIdentityProvider::ClientSecretDescriptorType), "ClientSecrets"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_secrets="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Represents the request to list the user pool clients.
  class ListUserPoolClientsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to list user pool clients.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The maximum number of app clients that you want Amazon Cognito to
    # return in the response.
    member max_results : ::Int32, "MaxResults"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    # Returns only app clients of this type. For dynamic client registration
    # (`DCR`) and other app clients, the following values are valid.
    #
    # REGULAR
    #
    # An app client not created through dynamic client registration.
    #
    # DCR
    #
    # An app client created through dynamic client registration.
    #
    # If you omit `ClientType`, the response includes app clients of all
    # types. When you set this filter, a page of results can contain fewer
    # app clients than `MaxResults`, or none, while the response still
    # includes a `NextToken`. Continue to request pages until the response
    # has no `NextToken`. The app clients in the response don't include
    # their type. To get the type of an app client, call
    # `DescribeUserPoolClient`.
    member client_type : (AWS::CognitoIdentityProvider::ClientTypeType | ::String), "ClientType", converter: AWS::CognitoIdentityProvider::Converters::ClientTypeType

    define_shape_methods
  end

  # Represents the response from the server that lists user pool clients.
  class ListUserPoolClientsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of app clients and their details. Includes app client ID and
    # name.
    member user_pool_clients : ::Array(AWS::CognitoIdentityProvider::UserPoolClientDescription), "UserPoolClients"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_clients="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListUserPoolReplicasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool for which to list replicas.
    member user_pool_id : ::String, "UserPoolId", required: true

    # A pagination token for retrieving the next page of results. If this
    # parameter is omitted, the operation returns the first page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListUserPoolReplicasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of user pool replicas, including information about their
    # status, role, and Region.
    member user_pool_replicas : ::Array(AWS::CognitoIdentityProvider::UserPoolReplicaType), "UserPoolReplicas"

    # A pagination token for retrieving the next page of results. If this
    # value is null, there are no more results to retrieve.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the request to list user pools.
  class ListUserPoolsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The maximum number of user pools that you want Amazon Cognito to
    # return in the response.
    member max_results : ::Int32, "MaxResults", required: true

    define_shape_methods
  end

  # Represents the response to list user pools.
  class ListUserPoolsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of user pools and their configuration details.
    member user_pools : ::Array(AWS::CognitoIdentityProvider::UserPoolDescriptionType), "UserPools"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListUserSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the user whose
    # sessions you want to list. Amazon Cognito derives the user pool and
    # username from this token.
    member access_token : ::String, "AccessToken", required: true

    # A pagination token that Amazon Cognito returned in a previous
    # response. Use this value to retrieve the next page of results if a
    # `NextToken` was included in a prior response.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListUserSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the user's active sessions. Each element describes one token
    # session or SSO session.
    member sessions : ::Array(AWS::CognitoIdentityProvider::SessionDescriptionType), "Sessions"

    # The pagination token to use in a subsequent request to retrieve the
    # next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sessions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListUsersInGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to view the membership of the
    # requested group.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the group that you want to query for user membership.
    member group_name : ::String, "GroupName", required: true

    # The maximum number of groups that you want Amazon Cognito to return in
    # the response. In some SDK contexts, this operation might return fewer
    # items than you specify in the `Limit` parameter without having reached
    # the end of the full list. If the response contains a
    # `PaginationToken`, then there are more results.
    member limit : ::Int32, "Limit"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListUsersInGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of users who are members in the group, and their attributes.
    member users : ::Array(AWS::CognitoIdentityProvider::UserType), "Users"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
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

  # Represents the request to list users.
  class ListUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to display or search for users.
    member user_pool_id : ::String, "UserPoolId", required: true

    # A JSON array of user attribute names, for example `given_name`, that
    # you want Amazon Cognito to include in the response for each user. When
    # you don't provide an `AttributesToGet` parameter, Amazon Cognito
    # returns all attributes for each user.
    #
    # Use `AttributesToGet` with required attributes in your user pool, or
    # in conjunction with `Filter`. Amazon Cognito returns an error if not
    # all users in the results have set a value for the attribute you
    # request. Attributes that you can't filter on, including custom
    # attributes, must have a value set in every user profile before an
    # `AttributesToGet` parameter returns results.
    member attributes_to_get : ::Array(::String), "AttributesToGet"

    # The maximum number of users that you want Amazon Cognito to return in
    # the response. In some SDK contexts, this operation might return fewer
    # items than you specify in the `Limit` parameter without having reached
    # the end of the full list. If the response contains a
    # `PaginationToken`, then there are more results.
    member limit : ::Int32, "Limit"

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member pagination_token : ::String, "PaginationToken"

    # A filter string of the form `"AttributeName Filter-Type
    # "AttributeValue"`. Quotation marks within the filter string must be
    # escaped using the backslash (`\`) character. For example,
    # `"family_name = \"Reddy\""`.
    #
    # - *AttributeName*: The name of the attribute to search for. You can
    #   only search for one attribute at a time.
    # - *Filter-Type*: For an exact match, use `=`, for example,
    #   "`given_name = \"Jon\"`". For a prefix ("starts with") match, use
    #   `^=`, for example, "`given_name ^= \"Jon\"`".
    # - *AttributeValue*: The attribute value that must be matched for each
    #   user.
    #
    # If the filter string is empty, `ListUsers` returns all users in the
    # user pool.
    #
    # You can only search for the following standard attributes:
    #
    # - `username` (case-sensitive)
    # - `email`
    # - `phone_number`
    # - `name`
    # - `given_name`
    # - `family_name`
    # - `preferred_username`
    # - `cognito:user_status` (called **Status** in the Console)
    #   (case-insensitive)
    # - `status (called Enabled in the Console) (case-sensitive)`
    # - `sub`
    #
    # Custom attributes aren't searchable.
    #
    # **Note:**
    #
    # You can also list users with a client-side filter. The server-side
    # filter matches no more than one attribute. For an advanced search, use
    # a client-side filter with the `--query` parameter of the `list-users`
    # action in the CLI. When you use a client-side filter, ListUsers
    # returns a paginated list of zero or more users. You can receive
    # multiple pages in a row with zero results. Repeat the query with each
    # pagination token that is returned until you receive a null pagination
    # token value, and then review the combined result.
    #
    # For more information about server-side and client-side filtering, see
    # [FilteringCLI
    # output](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-filter.html)
    # in the [Command Line Interface User
    # Guide](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-filter.html).
    #
    # For more information, see [Searching for Users Using the ListUsers
    # API](https://docs.aws.amazon.com/cognito/latest/developerguide/how-to-manage-user-accounts.html#cognito-user-pools-searching-for-users-using-listusers-api)
    # and [Examples of Using the ListUsers
    # API](https://docs.aws.amazon.com/cognito/latest/developerguide/how-to-manage-user-accounts.html#cognito-user-pools-searching-for-users-listusers-api-examples)
    # in the *Amazon Cognito Developer Guide*.
    member filter : ::String, "Filter"

    define_shape_methods
  end

  # The response from the request to list users.
  class ListUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of user pool users who match your query, and their
    # attributes. Between different requests, you might observe variations
    # in the sequence that users in this response object are sorted into.
    # The sort order of users isn't guaranteed to follow a single pattern,
    # but the paginated list from a single chain of requests won't return
    # duplicates.
    member users : ::Array(AWS::CognitoIdentityProvider::UserType), "Users"

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member pagination_token : ::String, "PaginationToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " users="
      io << "[REDACTED]"
      io << ", pagination_token="
      @pagination_token.inspect(io)
      io << ">"
    end
  end

  class ListWebAuthnCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # This API operation returns a limited number of results. The pagination
    # token is an identifier that you can present in an additional API
    # request with the same parameters. When you include the pagination
    # token, Amazon Cognito returns the next set of items after the current
    # list. Subsequent requests return a new pagination token. By use of
    # this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    # The maximum number of the user's passkey credentials that you want to
    # return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListWebAuthnCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of registered passkeys for a user.
    member credentials : ::Array(AWS::CognitoIdentityProvider::WebAuthnCredentialDescription), "Credentials", required: true

    # The identifier that Amazon Cognito returned with the previous request
    # to this operation. When you include a pagination token in your
    # request, Amazon Cognito returns the next set of items in the list. By
    # use of this token, you can paginate through the full list of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The configuration of user event logs to an external Amazon Web Services
  # service like Amazon Data Firehose, Amazon S3, or Amazon CloudWatch Logs.
  class LogConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `errorlevel` selection of logs that a user pool sends for detailed
    # activity logging. To send `userNotification` activity with
    # [information about message
    # delivery](https://docs.aws.amazon.com/cognito/latest/developerguide/exporting-quotas-and-usage.html),
    # choose `ERROR` with `CloudWatchLogsConfiguration`. To send
    # `userAuthEvents` activity with user logs from threat protection with
    # the Plus feature plan, choose `INFO` with one of
    # `CloudWatchLogsConfiguration`, `FirehoseConfiguration`, or
    # `S3Configuration`.
    member log_level : (AWS::CognitoIdentityProvider::LogLevel | ::String), "LogLevel", converter: AWS::CognitoIdentityProvider::Converters::LogLevel, required: true

    # **Required.**
    # The source of events that your user pool sends for logging. To send
    # error-level logs about user notification activity, set to
    # `userNotification`. To send info-level logs about threat-protection
    # user activity in user pools with the Plus feature plan, set to
    # `userAuthEvents`.
    member event_source : (AWS::CognitoIdentityProvider::EventSourceName | ::String), "EventSource", converter: AWS::CognitoIdentityProvider::Converters::EventSourceName, required: true

    # The CloudWatch log group destination of user pool detailed activity
    # logs, or of user activity log export with threat protection.
    member cloud_watch_logs_configuration : AWS::CognitoIdentityProvider::CloudWatchLogsConfigurationType, "CloudWatchLogsConfiguration"

    # The Amazon S3 bucket destination of user activity log export with
    # threat protection. To activate this setting, your user pool must be on
    # the [Plus
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
    member s3_configuration : AWS::CognitoIdentityProvider::S3ConfigurationType, "S3Configuration"

    # The Amazon Data Firehose stream destination of user activity log
    # export with threat protection. To activate this setting, your user
    # pool must be on the [Plus
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
    member firehose_configuration : AWS::CognitoIdentityProvider::FirehoseConfigurationType, "FirehoseConfiguration"

    define_shape_methods
  end

  # The logging parameters of a user pool, as returned in the response to a
  # `GetLogDeliveryConfiguration` request.
  class LogDeliveryConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you configured logging.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # A logging destination of a user pool. User pools can have multiple
    # logging destinations for message-delivery and user-activity logs.
    member log_configurations : ::Array(AWS::CognitoIdentityProvider::LogConfigurationType), "LogConfigurations", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::LogLevel, LogLevel,
    {Error, "ERROR", ""},
    {Info, "INFO", ""},
  )

  struct MFAMethodNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when Amazon Cognito throws an MFA method not
    # found exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito can't find a multi-factor
  # authentication (MFA) method.
  class MFAMethodNotFoundException < ServiceError
    json_error MFAMethodNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # *This data type is no longer supported.* Applies only to SMS
  # multi-factor authentication (MFA) configurations. Does not apply to
  # time-based one-time password (TOTP) software token MFA configurations.
  class MFAOptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The delivery medium to send the MFA code. You can use this parameter
    # to set only the `SMS` delivery medium value.
    member delivery_medium : (AWS::CognitoIdentityProvider::DeliveryMediumType | ::String), "DeliveryMedium", converter: AWS::CognitoIdentityProvider::Converters::DeliveryMediumType

    # The attribute name of the MFA option type. The only valid value is
    # `phone_number`.
    member attribute_name : ::String, "AttributeName"

    define_shape_methods
  end

  # The assignment between a managed login branding style and a user pool
  # app client. The app client displays the style that it's assigned.
  class ManagedLoginBrandingAssociationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the branding style and the app
    # client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the branding style that the app client displays.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId", required: true

    # **Required.**
    # The ID of the app client that displays the branding style.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The date and time when the app client was assigned the branding style.
    # When you move an app client from one style to another, this is the
    # date and time of the move. Amazon Cognito returns this timestamp in
    # UNIX epoch time format. Your SDK might render the output in a
    # human-readable format like ISO 8601.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", managed_login_branding_id="
      @managed_login_branding_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ">"
    end
  end

  struct ManagedLoginBrandingExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when you attempt to apply a managed login
  # branding style to an app client that already has an assigned style.
  class ManagedLoginBrandingExistsException < ServiceError
    json_error ManagedLoginBrandingExistsExceptionPayload, message: message, message_key: "message"
  end

  # A managed login branding style in a user pool. You can assign a style to
  # multiple app clients, and a style can have no app clients.
  class ManagedLoginBrandingType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the managed login branding style.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId"

    # The friendly name of the branding style. Amazon Cognito returns this
    # name in responses and displays it in the branding editor.
    member managed_login_branding_name : ::String, "ManagedLoginBrandingName"

    # The user pool where the branding style is assigned.
    member user_pool_id : ::String, "UserPoolId"

    # When true, applies the default branding style options. This option
    # reverts to default style options that are managed by Amazon Cognito.
    # You can modify them later in the branding editor.
    #
    # When you specify `true` for this option, you must also omit values for
    # `Settings` and `Assets` in the request.
    member use_cognito_provided_values : ::Bool, "UseCognitoProvidedValues", default: false

    # A JSON file, encoded as a `Document` type, with the the settings that
    # you want to apply to your style.
    #
    # The following components are not currently implemented and reserved
    # for future use:
    #
    # - `signUp`
    # - `instructions`
    # - `sessionTimerDisplay`
    # - `languageSelector` (for localization, see [Managed login
    #   localization)](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-localization)
    member settings : ::AWS::Document, "Settings"

    # An array of image files that you want to apply to roles like
    # backgrounds, logos, and icons. Each object must also indicate whether
    # it is for dark mode, light mode, or browser-adaptive mode.
    member assets : ::Array(AWS::CognitoIdentityProvider::AssetType), "Assets"

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A summary of a managed login branding style. Doesn't include the style's
  # settings and assets.
  class ManagedLoginBrandingsDescriptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the branding style.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId"

    # The friendly name of the branding style.
    member managed_login_branding_name : ::String, "ManagedLoginBrandingName"

    # The ID of the user pool that contains the branding style.
    member user_pool_id : ::String, "UserPoolId"

    # Specifies whether the style applies the default branding style options
    # that are managed by Amazon Cognito.
    member use_cognito_provided_values : ::Bool, "UseCognitoProvidedValues", default: false

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::MessageActionType, MessageActionType,
    {Resend, "RESEND", ""},
    {Suppress, "SUPPRESS", ""},
  )

  # The message template structure.
  class MessageTemplateType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message template for SMS messages.
    member sms_message : ::String, "SMSMessage"

    # The message template for email messages. EmailMessage is allowed only
    # if
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is DEVELOPER.
    member email_message : ::String, "EmailMessage"

    # The subject line for email messages. EmailSubject is allowed only if
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is DEVELOPER.
    member email_subject : ::String, "EmailSubject"

    define_shape_methods
  end

  # Information that your user pool responds with in
  # `AuthenticationResult`when you configure it to remember devices and a
  # user signs in with an unrecognized device. Amazon Cognito presents a new
  # device key that you can use to set up [device
  # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html)
  # in a "Remember me on this device" authentication model.
  class NewDeviceMetadataType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The device key, an identifier used in generating the
    # `DEVICE_PASSWORD_VERIFIER` for device SRP authentication.
    member device_key : ::String, "DeviceKey"

    # The device group key, an identifier used in generating the
    # `DEVICE_PASSWORD_VERIFIER` for device SRP authentication.
    member device_group_key : ::String, "DeviceGroupKey"

    define_shape_methods
  end

  struct NotAuthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the Amazon Cognito service returns a not
    # authorized exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user isn't authorized.
  class NotAuthorizedException < ServiceError
    json_error NotAuthorizedExceptionPayload, message: message, message_key: "message"
  end

  # The configuration for Amazon SES email messages that threat protection
  # sends to a user when your adaptive authentication automated response has
  # a *Notify* action.
  class NotifyConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the identity that is associated with
    # the sending authorization policy. This identity permits Amazon Cognito
    # to send for the email address specified in the `From` parameter.
    member source_arn : ::String, "SourceArn", required: true

    # The email address that sends the email message. The address must be
    # either individually verified with Amazon Simple Email Service, or from
    # a domain that has been verified with Amazon SES.
    member from : ::String, "From"

    # The reply-to email address of an email template. Can be an email
    # address in the format `admin@example.com` or `Administrator`.
    member reply_to : ::String, "ReplyTo"

    # The template for the email message that your user pool sends when a
    # detected risk event is blocked.
    member block_email : AWS::CognitoIdentityProvider::NotifyEmailType, "BlockEmail"

    # The template for the email message that your user pool sends when no
    # action is taken in response to a detected risk.
    member no_action_email : AWS::CognitoIdentityProvider::NotifyEmailType, "NoActionEmail"

    # The template for the email message that your user pool sends when MFA
    # is challenged in response to a detected risk.
    member mfa_email : AWS::CognitoIdentityProvider::NotifyEmailType, "MfaEmail"

    define_shape_methods
  end

  # The template for email messages that threat protection sends to a user
  # when your threat protection automated response has a *Notify* action.
  class NotifyEmailType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subject of the threat protection email notification.
    member subject : ::String, "Subject", required: true

    # The body of an email notification formatted in HTML. Choose an
    # `HtmlBody` or a `TextBody` to send an HTML-formatted or plaintext
    # message, respectively.
    member html_body : ::String, "HtmlBody"

    # The body of an email notification formatted in plaintext. Choose an
    # `HtmlBody` or a `TextBody` to send an HTML-formatted or plaintext
    # message, respectively.
    member text_body : ::String, "TextBody"

    define_shape_methods
  end

  # The minimum and maximum values of an attribute that is of the number
  # type, for example `custom:age`.
  class NumberAttributeConstraintsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum value of an attribute that is of the number data type.
    member min_value : ::String, "MinValue"

    # The maximum length of a number attribute value. Must be a number less
    # than or equal to `2^1023`, represented as a string with a length of
    # 131072 characters or fewer.
    member max_value : ::String, "MaxValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::OAuthFlowType, OAuthFlowType,
    {Code, "code", ""},
    {Implicit, "implicit", ""},
    {ClientCredentials, "client_credentials", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::OAuthTokenTypeType, OAuthTokenTypeType,
    {Bearer, "Bearer", ""},
    {NotApplicable, "N_A", ""},
  )

  struct OperationNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when an operation is not available in the
  # current region or for the current user pool configuration. This can
  # occur when attempting to perform operations that are not supported in
  # secondary replica regions.
  class OperationNotEnabledException < ServiceError
    json_error OperationNotEnabledExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::PasswordHashingAlgorithmType, PasswordHashingAlgorithmType,
    {Bcrypt, "BCRYPT", ""},
    {Scrypt, "SCRYPT", ""},
    {Argon2Id, "ARGON2ID", ""},
    {Pbkdf2Sha256, "PBKDF2_SHA256", ""},
  )

  struct PasswordHistoryPolicyViolationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The message returned when a user's new password matches a previous
  # password and doesn't comply with the password-history policy.
  class PasswordHistoryPolicyViolationException < ServiceError
    json_error PasswordHistoryPolicyViolationExceptionPayload, message: message, message_key: "message"
  end

  # The password policy settings for a user pool, including complexity,
  # history, and length requirements.
  class PasswordPolicyType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum length of the password in the policy that you have set.
    # This value can't be less than 6.
    member minimum_length : ::Int32, "MinimumLength"

    # The requirement in a password policy that users must include at least
    # one uppercase letter in their password.
    member require_uppercase : ::Bool, "RequireUppercase", default: false

    # The requirement in a password policy that users must include at least
    # one lowercase letter in their password.
    member require_lowercase : ::Bool, "RequireLowercase", default: false

    # The requirement in a password policy that users must include at least
    # one number in their password.
    member require_numbers : ::Bool, "RequireNumbers", default: false

    # The requirement in a password policy that users must include at least
    # one symbol in their password.
    member require_symbols : ::Bool, "RequireSymbols", default: false

    # The number of previous passwords that you want Amazon Cognito to
    # restrict each user from reusing. Users can't set a password that
    # matches any of `n` previous passwords, where `n` is the value of
    # `PasswordHistorySize`.
    member password_history_size : ::Int32, "PasswordHistorySize"

    # The number of days a temporary password is valid in the password
    # policy. If the user doesn't sign in during this time, an administrator
    # must reset their password. Defaults to `7`. If you submit a value of
    # `0`, Amazon Cognito treats it as a null value and sets
    # `TemporaryPasswordValidityDays` to its default value.
    #
    # **Note:**
    #
    # When you set `TemporaryPasswordValidityDays` for a user pool, you can
    # no longer set a value for the legacy `UnusedAccountValidityDays`
    # parameter in that user pool.
    member temporary_password_validity_days : ::Int32, "TemporaryPasswordValidityDays", default: 0

    define_shape_methods
  end

  struct PasswordResetRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when a password reset is required.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a password reset is required.
  class PasswordResetRequiredException < ServiceError
    json_error PasswordResetRequiredExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::PreTokenGenerationLambdaVersionType, PreTokenGenerationLambdaVersionType,
    {V10, "V1_0", ""},
    {V20, "V2_0", ""},
    {V30, "V3_0", ""},
  )

  # The properties of a pre token generation Lambda trigger.
  class PreTokenGenerationVersionConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user pool trigger version of the request that Amazon Cognito sends
    # to your Lambda function. Higher-numbered versions add fields that
    # support new features.
    member lambda_version : (AWS::CognitoIdentityProvider::PreTokenGenerationLambdaVersionType | ::String), "LambdaVersion", converter: AWS::CognitoIdentityProvider::Converters::PreTokenGenerationLambdaVersionType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the function that you want to assign
    # to your Lambda trigger.
    #
    # This parameter and the `PreTokenGeneration` property of `LambdaConfig`
    # have the same value. For new instances of pre token generation
    # triggers, set `LambdaArn`.
    member lambda_arn : ::String, "LambdaArn", required: true

    define_shape_methods
  end

  struct PreconditionNotMetExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when a precondition is not met.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a precondition is not met.
  class PreconditionNotMetException < ServiceError
    json_error PreconditionNotMetExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::PreventUserExistenceErrorTypes, PreventUserExistenceErrorTypes,
    {Legacy, "LEGACY", ""},
    {Enabled, "ENABLED", ""},
  )

  # The details of a user pool identity provider (IdP), including name and
  # type.
  class ProviderDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the IdP, for example `MySAMLProvider`.
    member provider_name : ::String, "ProviderName"

    # The type of the provider, for example `SAML`. Amazon Cognito supports
    # SAML 2.0, OIDC, and social IdPs. User pools list supported social IdPs
    # by name in this response parameter: Facebook, Google, Login with
    # Amazon, and Sign in with Apple.
    member provider_type : (AWS::CognitoIdentityProvider::IdentityProviderTypeType | ::String), "ProviderType", converter: AWS::CognitoIdentityProvider::Converters::IdentityProviderTypeType

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The characteristics of a source or destination user for linking a
  # federated user profile to a local user profile.
  class ProviderUserIdentifierType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the provider, such as Facebook, Google, or Login with
    # Amazon.
    member provider_name : ::String, "ProviderName"

    # The name of the provider attribute to link to, such as `NameID`.
    member provider_attribute_name : ::String, "ProviderAttributeName"

    # The value of the provider attribute to link to, such as
    # `xxxxx_account`.
    member provider_attribute_value : ::String, "ProviderAttributeValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::RecoveryOptionNameType, RecoveryOptionNameType,
    {VerifiedEmail, "verified_email", ""},
    {VerifiedPhoneNumber, "verified_phone_number", ""},
    {AdminOnly, "admin_only", ""},
  )

  # A recovery option for a user. The `AccountRecoverySettingType` data type
  # is an array of this object. Each `RecoveryOptionType` has a priority
  # property that determines whether it is a primary or secondary option.
  #
  # For example, if `verified_email` has a priority of `1` and
  # `verified_phone_number` has a priority of `2`, your user pool sends
  # account-recovery messages to a verified email address but falls back to
  # an SMS message if the user has a verified phone number. The `admin_only`
  # option prevents self-service account recovery.
  class RecoveryOptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Your priority preference for using the specified attribute in account
    # recovery. The highest priority is `1`.
    member priority : ::Int32, "Priority", required: true

    # **Required.**
    # The recovery method that this object sets a recovery option for.
    member name : (AWS::CognitoIdentityProvider::RecoveryOptionNameType | ::String), "Name", converter: AWS::CognitoIdentityProvider::Converters::RecoveryOptionNameType, required: true

    define_shape_methods
  end

  struct RefreshTokenReuseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is throw when your application requests token refresh
  # with a refresh token that has been invalidated by refresh-token
  # rotation.
  class RefreshTokenReuseException < ServiceError
    json_error RefreshTokenReuseExceptionPayload, message: message, message_key: "message"
  end

  # The configuration of your app client for refresh token rotation. When
  # enabled, your app client issues new ID, access, and refresh tokens when
  # users renew their sessions with refresh tokens. When disabled, token
  # refresh issues only ID and access tokens.
  class RefreshTokenRotationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of refresh token rotation for the current app client.
    member feature : (AWS::CognitoIdentityProvider::FeatureType | ::String), "Feature", converter: AWS::CognitoIdentityProvider::Converters::FeatureType, required: true

    # When you request a token refresh with `GetTokensFromRefreshToken`, the
    # original refresh token that you're rotating out can remain valid for a
    # period of time of up to 60 seconds. This allows for client-side
    # retries. When `RetryGracePeriodSeconds` is `0`, the grace period is
    # disabled and a successful request immediately invalidates the
    # submitted refresh token.
    member retry_grace_period_seconds : ::Int32, "RetryGracePeriodSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ReplicaRoleType, ReplicaRoleType,
    {Primary, "PRIMARY", ""},
    {Secondary, "SECONDARY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ReplicaStatusType, ReplicaStatusType,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # Represents the request to resend the confirmation code.
  class ResendConfirmationCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool app client where the user signed up.
    member client_id : ::String, "ClientId", required: true

    # A keyed-hash message authentication code (HMAC) calculated using the
    # secret key of a user pool client and username plus the client ID in
    # the message. For more information about `SecretHash`, see [Computing
    # secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    member secret_hash : ::String, "SecretHash"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member user_context_data : AWS::CognitoIdentityProvider::UserContextDataType, "UserContextData"

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", secret_hash="
      io << "[REDACTED]"
      io << ", user_context_data="
      io << "[REDACTED]"
      io << ", username="
      io << "[REDACTED]"
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # The response from the server when Amazon Cognito makes the request to
  # resend a confirmation code.
  class ResendConfirmationCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the phone number or email address that Amazon
    # Cognito sent the confirmation code to.
    member code_delivery_details : AWS::CognitoIdentityProvider::CodeDeliveryDetailsType, "CodeDeliveryDetails"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the Amazon Cognito service returns a
    # resource not found exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the Amazon Cognito service can't find the
  # requested resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::ResourceServerManagedByType, ResourceServerManagedByType,
    {Cognito, "COGNITO", ""},
  )

  # One custom scope associated with a user pool resource server. This data
  # type is a member of `ResourceServerScopeType`. For more information, see
  # [Scopes, M2M, and API authorization with resource
  # servers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-define-resource-servers.html).
  class ResourceServerScopeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scope. Amazon Cognito renders custom scopes in the
    # format `resourceServerIdentifier/ScopeName`. For example, if this
    # parameter is `exampleScope` in the resource server with the identifier
    # `exampleResourceServer`, you request and receive the scope
    # `exampleResourceServer/exampleScope`.
    member scope_name : ::String, "ScopeName", required: true

    # **Required.**
    # A friendly description of a custom scope.
    member scope_description : ::String, "ScopeDescription", required: true

    define_shape_methods
  end

  # The details of a resource server configuration and associated custom
  # scopes in a user pool.
  class ResourceServerType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool that contains the resource server
    # configuration.
    member user_pool_id : ::String, "UserPoolId"

    # A unique resource server identifier for the resource server. The
    # identifier can be an API friendly name like `solar-system-data`. You
    # can also set an API URL like
    # `https://solar-system-data-api.example.com` as your identifier.
    #
    # Amazon Cognito represents scopes in the access token in the format
    # `$resource-server-identifier/$scope`. Longer scope-identifier strings
    # increase the size of your access tokens.
    member identifier : ::String, "Identifier"

    # The name of the resource server.
    member name : ::String, "Name"

    # A list of scopes that are defined for the resource server.
    member scopes : ::Array(AWS::CognitoIdentityProvider::ResourceServerScopeType), "Scopes"

    # This value is reserved for resource servers that Amazon Cognito
    # manages. Resource servers that you create don't have this value.
    member managed_by : (AWS::CognitoIdentityProvider::ResourceServerManagedByType | ::String), "ManagedBy", converter: AWS::CognitoIdentityProvider::Converters::ResourceServerManagedByType

    define_shape_methods
  end

  # The request to respond to an authentication challenge.
  class RespondToAuthChallengeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app client where the user is signing in.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The name of the challenge that you are responding to.
    #
    # **Note:**
    #
    # You can't respond to an `ADMIN_NO_SRP_AUTH` challenge with this
    # operation.
    #
    # Possible challenges include the following:
    #
    # **Note:**
    #
    # All of the following challenges require `USERNAME` and, when the app
    # client has a client secret, `SECRET_HASH` in the parameters. Include a
    # `DEVICE_KEY` for device authentication.
    #
    # - `WEB_AUTHN`: Respond to the challenge with the results of a
    #   successful authentication with a WebAuthn authenticator, or passkey,
    #   as `CREDENTIAL`. Examples of WebAuthn authenticators include
    #   biometric devices and security keys.
    # - `PASSWORD`: Respond with the user's password as `PASSWORD`.
    # - `PASSWORD_SRP`: Respond with the initial SRP secret as `SRP_A`.
    # - `SELECT_CHALLENGE`: Respond with a challenge selection as `ANSWER`.
    #   It must be one of the challenge types in the `AvailableChallenges`
    #   response parameter. Add the parameters of the selected challenge,
    #   for example `USERNAME` and `SMS_OTP`.
    # - `SMS_MFA`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_MFA_CODE`
    # - `EMAIL_MFA`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_MFA_CODE`
    # - `EMAIL_OTP`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_OTP_CODE` .
    # - `SMS_OTP`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_OTP_CODE`.
    # - `PASSWORD_VERIFIER`: Respond with the second stage of SRP secrets as
    #   `PASSWORD_CLAIM_SIGNATURE`, `PASSWORD_CLAIM_SECRET_BLOCK`, and
    #   `TIMESTAMP`.
    # - `CUSTOM_CHALLENGE`: This is returned if your custom authentication
    #   flow determines that the user should pass another challenge before
    #   tokens are issued. The parameters of the challenge are determined by
    #   your Lambda function and issued in the `ChallengeParameters` of a
    #   challenge response.
    # - `DEVICE_SRP_AUTH`: Respond with the initial parameters of device SRP
    #   authentication. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `DEVICE_PASSWORD_VERIFIER`: Respond with `PASSWORD_CLAIM_SIGNATURE`,
    #   `PASSWORD_CLAIM_SECRET_BLOCK`, and `TIMESTAMP` after client-side SRP
    #   calculations. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `NEW_PASSWORD_REQUIRED`: For users who are required to change their
    #   passwords after successful first login. Respond to this challenge
    #   with `NEW_PASSWORD` and any required attributes that Amazon Cognito
    #   returned in the `requiredAttributes` parameter. You can also set
    #   values for attributes that aren't required by your user pool and
    #   that your app client can write. Amazon Cognito only returns this
    #   challenge for users who have temporary passwords. When you create
    #   passwordless users, you must provide values for all required
    #   attributes. In a `NEW_PASSWORD_REQUIRED` challenge response, you
    #   can't modify a required attribute that already has a value. In
    #   `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a
    #   value for any keys that Amazon Cognito returned in the
    #   `requiredAttributes` parameter, then use the
    #   `AdminUpdateUserAttributes` or `UpdateUserAttributes` API operation
    #   to modify the value of any additional attributes.
    # - `MFA_SETUP`: For users who are required to setup an MFA factor
    #   before they can sign in. The MFA types activated for the user pool
    #   will be listed in the challenge parameters `MFAS_CAN_SETUP` value.
    #   To set up time-based one-time password (TOTP) MFA, use the session
    #   returned in this challenge from `InitiateAuth` or
    #   `AdminInitiateAuth` as an input to `AssociateSoftwareToken`. Then,
    #   use the session returned by `VerifySoftwareToken` as an input to
    #   `RespondToAuthChallenge` or `AdminRespondToAuthChallenge` with
    #   challenge name `MFA_SETUP` to complete sign-in. To set up SMS or
    #   email MFA, collect a `phone_number` or `email` attribute for the
    #   user. Then restart the authentication flow with an `InitiateAuth` or
    #   `AdminInitiateAuth` request.
    member challenge_name : (AWS::CognitoIdentityProvider::ChallengeNameType | ::String), "ChallengeName", converter: AWS::CognitoIdentityProvider::Converters::ChallengeNameType, required: true

    # The session identifier that maintains the state of authentication
    # requests and challenge responses. If an `AdminInitiateAuth` or
    # `AdminRespondToAuthChallenge` API request results in a determination
    # that your application must pass another challenge, Amazon Cognito
    # returns a session with other challenge parameters. Send this session
    # identifier, unmodified, to the next `AdminRespondToAuthChallenge`
    # request.
    member session : ::String, "Session"

    # The responses to the challenge that you received in the previous
    # request. Each challenge has its own required response parameters. The
    # following examples are partial JSON request bodies that highlight
    # challenge-response parameters.
    #
    # **Important:**
    #
    # You must provide a SECRET_HASH parameter in all challenge responses to
    # an app client that has a client secret. Include a `DEVICE_KEY` for
    # device authentication.
    #
    # SELECT_CHALLENGE
    #
    # `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    # "USERNAME": "[username]", "ANSWER": "[Challenge name]"}`
    #
    # Available challenges are `PASSWORD`, `PASSWORD_SRP`, `EMAIL_OTP`,
    # `SMS_OTP`, and `WEB_AUTHN`.
    #
    # Complete authentication in the `SELECT_CHALLENGE` response for
    # `PASSWORD`, `PASSWORD_SRP`, and `WEB_AUTHN`:
    #
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "WEB_AUTHN", "USERNAME": "[username]", "CREDENTIAL":
    #   "[AuthenticationResponseJSON]"}` See
    #   [AuthenticationResponseJSON](https://www.w3.org/TR/WebAuthn-3/#dictdef-authenticationresponsejson).
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "PASSWORD", "USERNAME": "[username]", "PASSWORD":
    #   "[password]"}`
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "PASSWORD_SRP", "USERNAME": "[username]", "SRP_A":
    #   "[SRP_A]"}`
    #
    # For `SMS_OTP` and `EMAIL_OTP`, respond with the username and answer.
    # Your user pool will send a code for the user to submit in the next
    # challenge response.
    #
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "SMS_OTP", "USERNAME": "[username]"}`
    # - `"ChallengeName": "SELECT_CHALLENGE", "ChallengeResponses": {
    #   "ANSWER": "EMAIL_OTP", "USERNAME": "[username]"}`
    #
    # WEB_AUTHN
    #
    # `"ChallengeName": "WEB_AUTHN", "ChallengeResponses": { "USERNAME":
    # "[username]", "CREDENTIAL": "[AuthenticationResponseJSON]"}`
    #
    # See
    # [AuthenticationResponseJSON](https://www.w3.org/TR/WebAuthn-3/#dictdef-authenticationresponsejson).
    #
    # PASSWORD
    #
    # `"ChallengeName": "PASSWORD", "ChallengeResponses": { "USERNAME":
    # "[username]", "PASSWORD": "[password]"}`
    #
    # PASSWORD_SRP
    #
    # `"ChallengeName": "PASSWORD_SRP", "ChallengeResponses": { "USERNAME":
    # "[username]", "SRP_A": "[SRP_A]"}`
    #
    # SMS_OTP
    #
    # `"ChallengeName": "SMS_OTP", "ChallengeResponses": {"SMS_OTP_CODE":
    # "[code]", "USERNAME": "[username]"}`
    #
    # EMAIL_OTP
    #
    # `"ChallengeName": "EMAIL_OTP", "ChallengeResponses":
    # {"EMAIL_OTP_CODE": "[code]", "USERNAME": "[username]"}`
    #
    # SMS_MFA
    #
    # `"ChallengeName": "SMS_MFA", "ChallengeResponses": {"SMS_MFA_CODE":
    # "[code]", "USERNAME": "[username]"}`
    #
    # PASSWORD_VERIFIER
    #
    # This challenge response is part of the SRP flow. Amazon Cognito
    # requires that your application respond to this challenge within a few
    # seconds. When the response time exceeds this period, your user pool
    # returns a `NotAuthorizedException` error.
    #
    # `"ChallengeName": "PASSWORD_VERIFIER", "ChallengeResponses":
    # {"PASSWORD_CLAIM_SIGNATURE": "[claim_signature]",
    # "PASSWORD_CLAIM_SECRET_BLOCK": "[secret_block]", "TIMESTAMP":
    # [timestamp], "USERNAME": "[username]"}`
    #
    # CUSTOM_CHALLENGE
    #
    # `"ChallengeName": "CUSTOM_CHALLENGE", "ChallengeResponses":
    # {"USERNAME": "[username]", "ANSWER": "[challenge_answer]"}`
    #
    # NEW_PASSWORD_REQUIRED
    #
    # `"ChallengeName": "NEW_PASSWORD_REQUIRED", "ChallengeResponses":
    # {"NEW_PASSWORD": "[new_password]", "USERNAME": "[username]"}`
    #
    # To set any required attributes that `InitiateAuth` returned in an
    # `requiredAttributes` parameter, add
    # `"userAttributes.[attribute_name]": "[attribute_value]"`. This
    # parameter can also set values for writable attributes that aren't
    # required by your user pool.
    #
    # **Note:**
    #
    # In a `NEW_PASSWORD_REQUIRED` challenge response, you can't modify a
    # required attribute that already has a value. In
    # `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a value
    # for any keys that Amazon Cognito returned in the `requiredAttributes`
    # parameter, then use the `AdminUpdateUserAttributes` or
    # `UpdateUserAttributes` API operation to modify the value of any
    # additional attributes.
    #
    # SOFTWARE_TOKEN_MFA
    #
    # `"ChallengeName": "SOFTWARE_TOKEN_MFA", "ChallengeResponses":
    # {"USERNAME": "[username]", "SOFTWARE_TOKEN_MFA_CODE":
    # [authenticator_code]}`
    #
    # DEVICE_SRP_AUTH
    #
    # `"ChallengeName": "DEVICE_SRP_AUTH", "ChallengeResponses":
    # {"USERNAME": "[username]", "DEVICE_KEY": "[device_key]", "SRP_A":
    # "[srp_a]"}`
    #
    # DEVICE_PASSWORD_VERIFIER
    #
    # `"ChallengeName": "DEVICE_PASSWORD_VERIFIER", "ChallengeResponses":
    # {"DEVICE_KEY": "[device_key]", "PASSWORD_CLAIM_SIGNATURE":
    # "[claim_signature]", "PASSWORD_CLAIM_SECRET_BLOCK": "[secret_block]",
    # "TIMESTAMP": [timestamp], "USERNAME": "[username]"}`
    #
    # MFA_SETUP
    #
    # `"ChallengeName": "MFA_SETUP", "ChallengeResponses": {"USERNAME":
    # "[username]"}, "SESSION": "[Session ID from VerifySoftwareToken]"`
    #
    # SELECT_MFA_TYPE
    #
    # `"ChallengeName": "SELECT_MFA_TYPE", "ChallengeResponses":
    # {"USERNAME": "[username]", "ANSWER":
    # "[SMS_MFA|EMAIL_MFA|SOFTWARE_TOKEN_MFA]"}`
    #
    # For more information about `SECRET_HASH`, see [Computing secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    # For information about `DEVICE_KEY`, see [Working with user devices in
    # your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    member challenge_responses : ::Hash(::String, ::String), "ChallengeResponses"

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member user_context_data : AWS::CognitoIdentityProvider::UserContextDataType, "UserContextData"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", challenge_name="
      @challenge_name.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ", challenge_responses="
      io << "[REDACTED]"
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", user_context_data="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # The response to respond to the authentication challenge.
  class RespondToAuthChallengeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the next challenge that you must respond to.
    #
    # Possible challenges include the following:
    #
    # **Note:**
    #
    # All of the following challenges require `USERNAME` and, when the app
    # client has a client secret, `SECRET_HASH` in the parameters. Include a
    # `DEVICE_KEY` for device authentication.
    #
    # - `WEB_AUTHN`: Respond to the challenge with the results of a
    #   successful authentication with a WebAuthn authenticator, or passkey,
    #   as `CREDENTIAL`. Examples of WebAuthn authenticators include
    #   biometric devices and security keys.
    # - `PASSWORD`: Respond with the user's password as `PASSWORD`.
    # - `PASSWORD_SRP`: Respond with the initial SRP secret as `SRP_A`.
    # - `SELECT_CHALLENGE`: Respond with a challenge selection as `ANSWER`.
    #   It must be one of the challenge types in the `AvailableChallenges`
    #   response parameter. Add the parameters of the selected challenge,
    #   for example `USERNAME` and `SMS_OTP`.
    # - `SMS_MFA`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_MFA_CODE`
    # - `EMAIL_MFA`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_MFA_CODE`
    # - `EMAIL_OTP`: Respond with the code that your user pool delivered in
    #   an email message, as `EMAIL_OTP_CODE` .
    # - `SMS_OTP`: Respond with the code that your user pool delivered in an
    #   SMS message, as `SMS_OTP_CODE`.
    # - `PASSWORD_VERIFIER`: Respond with the second stage of SRP secrets as
    #   `PASSWORD_CLAIM_SIGNATURE`, `PASSWORD_CLAIM_SECRET_BLOCK`, and
    #   `TIMESTAMP`.
    # - `CUSTOM_CHALLENGE`: This is returned if your custom authentication
    #   flow determines that the user should pass another challenge before
    #   tokens are issued. The parameters of the challenge are determined by
    #   your Lambda function and issued in the `ChallengeParameters` of a
    #   challenge response.
    # - `DEVICE_SRP_AUTH`: Respond with the initial parameters of device SRP
    #   authentication. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `DEVICE_PASSWORD_VERIFIER`: Respond with `PASSWORD_CLAIM_SIGNATURE`,
    #   `PASSWORD_CLAIM_SECRET_BLOCK`, and `TIMESTAMP` after client-side SRP
    #   calculations. For more information, see [Signing in with a
    #   device](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html#user-pools-remembered-devices-signing-in-with-a-device).
    # - `NEW_PASSWORD_REQUIRED`: For users who are required to change their
    #   passwords after successful first login. Respond to this challenge
    #   with `NEW_PASSWORD` and any required attributes that Amazon Cognito
    #   returned in the `requiredAttributes` parameter. You can also set
    #   values for attributes that aren't required by your user pool and
    #   that your app client can write. Amazon Cognito only returns this
    #   challenge for users who have temporary passwords. When you create
    #   passwordless users, you must provide values for all required
    #   attributes. In a `NEW_PASSWORD_REQUIRED` challenge response, you
    #   can't modify a required attribute that already has a value. In
    #   `AdminRespondToAuthChallenge` or `RespondToAuthChallenge`, set a
    #   value for any keys that Amazon Cognito returned in the
    #   `requiredAttributes` parameter, then use the
    #   `AdminUpdateUserAttributes` or `UpdateUserAttributes` API operation
    #   to modify the value of any additional attributes.
    # - `MFA_SETUP`: For users who are required to setup an MFA factor
    #   before they can sign in. The MFA types activated for the user pool
    #   will be listed in the challenge parameters `MFAS_CAN_SETUP` value.
    #   To set up time-based one-time password (TOTP) MFA, use the session
    #   returned in this challenge from `InitiateAuth` or
    #   `AdminInitiateAuth` as an input to `AssociateSoftwareToken`. Then,
    #   use the session returned by `VerifySoftwareToken` as an input to
    #   `RespondToAuthChallenge` or `AdminRespondToAuthChallenge` with
    #   challenge name `MFA_SETUP` to complete sign-in. To set up SMS or
    #   email MFA, collect a `phone_number` or `email` attribute for the
    #   user. Then restart the authentication flow with an `InitiateAuth` or
    #   `AdminInitiateAuth` request.
    member challenge_name : (AWS::CognitoIdentityProvider::ChallengeNameType | ::String), "ChallengeName", converter: AWS::CognitoIdentityProvider::Converters::ChallengeNameType

    # The session identifier that maintains the state of authentication
    # requests and challenge responses. If an `InitiateAuth` or
    # `RespondToAuthChallenge` API request results in a determination that
    # your application must pass another challenge, Amazon Cognito returns a
    # session with other challenge parameters. Send this session identifier,
    # unmodified, to the next `RespondToAuthChallenge` request.
    member session : ::String, "Session"

    # The parameters that define your response to the next challenge.
    member challenge_parameters : ::Hash(::String, ::String), "ChallengeParameters"

    # The outcome of a successful authentication process. After your
    # application has passed all challenges, Amazon Cognito returns an
    # `AuthenticationResult` with the JSON web tokens (JWTs) that indicate
    # successful sign-in.
    member authentication_result : AWS::CognitoIdentityProvider::AuthenticationResultType, "AuthenticationResult"

    # This response parameter lists the available authentication challenges
    # that users can select from in [choice-based
    # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-selection-sdk.html#authentication-flows-selection-choice).
    # For example, they might be able to choose between passkey
    # authentication, a one-time password from an SMS message, and a
    # traditional password.
    member available_challenges : ::Array((AWS::CognitoIdentityProvider::ChallengeNameType | ::String)), "AvailableChallenges", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::ChallengeNameType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " challenge_name="
      @challenge_name.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ", challenge_parameters="
      @challenge_parameters.inspect(io)
      io << ", authentication_result="
      io << "[REDACTED]"
      io << ", available_challenges="
      @available_challenges.inspect(io)
      io << ">"
    end
  end

  # A summary of a point-in-time recovery of a user pool.
  class RestorationDescriptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the recovery.
    member restore_id : ::String, "RestoreId"

    # The status of the recovery. For a description of each status, see the
    # `RestoreStatus` parameter of `RestorationType`.
    member restore_status : (AWS::CognitoIdentityProvider::RestoreStatusType | ::String), "RestoreStatus", converter: AWS::CognitoIdentityProvider::Converters::RestoreStatusType

    # The point in time that the recovery restores the user pool to.
    member restore_timestamp : ::Time, "RestoreTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The details of a point-in-time recovery of a user pool.
  class RestorationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the recovery. Use this ID in requests to describe, start, or
    # cancel the recovery.
    member restore_id : ::String, "RestoreId"

    # The status of the recovery. Can be one of the following values.
    #
    # PREVIEW_GENERATING
    #
    # Amazon Cognito is generating the recovery preview, which might not be
    # available immediately. Write operations in the user pool are paused.
    #
    # PREVIEW_GENERATED
    #
    # The recovery preview is ready for review. Write operations in the user
    # pool are paused. Within 24 hours after you initiate the recovery,
    # apply it with a `StartPointInTimeRecovery` request or discard it with
    # a `CancelPointInTimeRecovery` request.
    #
    # PREVIEW_CANCELLED
    #
    # You canceled the recovery. Amazon Cognito resumed write operations and
    # didn't change your user pool data.
    #
    # PREVIEW_GENERATION_FAILED
    #
    # Amazon Cognito couldn't generate the recovery preview. Amazon Cognito
    # resumed write operations and didn't change your user pool data. You
    # can initiate a new recovery.
    #
    # PREVIEW_EXPIRED
    #
    # You didn't start or cancel the recovery within 24 hours after you
    # initiated it. Amazon Cognito resumed write operations and didn't
    # change your user pool data.
    #
    # RESTORING
    #
    # Amazon Cognito is restoring user data in the user pool to its state at
    # the recovery point. Write operations in the user pool are paused.
    #
    # RESTORE_COMPLETED
    #
    # Amazon Cognito restored your user pool to its state at the recovery
    # point and resumed write operations.
    #
    # TEMPORARY_INTERNAL_ERROR_SEE_SUPPORT_CASE
    #
    # The recovery encountered an internal error. Write operations in the
    # user pool remain paused. Amazon Web Services Support contacts you
    # through a support case to resolve the issue.
    #
    # AWS_ABORTED
    #
    # Amazon Cognito stopped the recovery because of an internal failure.
    # Write operations in the user pool remain paused, and you can't cancel
    # or retry the recovery. Amazon Web Services Support contacts you
    # through a support case to resolve the issue.
    member restore_status : (AWS::CognitoIdentityProvider::RestoreStatusType | ::String), "RestoreStatus", converter: AWS::CognitoIdentityProvider::Converters::RestoreStatusType

    # The point in time that the recovery restores the user pool to.
    member restore_timestamp : ::Time, "RestoreTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The end of the period of changes that the recovery reverts. This time
    # is shortly after the time that you initiated the recovery. The
    # recovery reverts changes to user data that occurred between
    # `RestoreTimestamp` and `TriggerTimestamp`.
    member trigger_timestamp : ::Time, "TriggerTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The recovery preview. For each type of entity, the preview shows the
    # number of entities that the recovery creates, updates, and deletes.
    # The preview doesn't include user data. Amazon Cognito returns the
    # preview when it's available.
    member restore_preview : ::Array(AWS::CognitoIdentityProvider::RestorePreviewType), "RestorePreview"

    define_shape_methods
  end

  # The number of entities of one type that a point-in-time recovery
  # creates, updates, and deletes.
  class RestorePreviewType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of user pool entity that the recovery changes. Can be one of
    # the following values.
    #
    # Users
    #
    # User profiles, including their attributes.
    #
    # Groups
    #
    # User pool groups.
    #
    # User MFAs
    #
    # The MFA settings of users.
    #
    # Passkeys
    #
    # The passkeys that users registered.
    member entity : ::String, "Entity"

    # The number of entities of this type that the recovery creates. These
    # entities existed at the recovery point and were deleted after it.
    member create_count : ::Int64, "CreateCount", default: 0_i64

    # The number of entities of this type that the recovery reverts to their
    # state at the recovery point. These entities were modified after the
    # recovery point.
    member update_count : ::Int64, "UpdateCount", default: 0_i64

    # The number of entities of this type that the recovery deletes. These
    # entities were created after the recovery point.
    member delete_count : ::Int64, "DeleteCount", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::RestoreStatusType, RestoreStatusType,
    {PreviewGenerating, "PREVIEW_GENERATING", ""},
    {PreviewGenerated, "PREVIEW_GENERATED", ""},
    {PreviewCancelled, "PREVIEW_CANCELLED", ""},
    {PreviewGenerationFailed, "PREVIEW_GENERATION_FAILED", ""},
    {PreviewExpired, "PREVIEW_EXPIRED", ""},
    {Restoring, "RESTORING", ""},
    {RestoreCompleted, "RESTORE_COMPLETED", ""},
    {TemporaryInternalErrorSeeSupportCase, "TEMPORARY_INTERNAL_ERROR_SEE_SUPPORT_CASE", ""},
    {AwsAborted, "AWS_ABORTED", ""},
  )

  # Controls whether revoking a session also revokes the sessions that are
  # linked to it. `NONE` revokes only the targeted session. `LINKED` also
  # revokes the directly linked session or sessions, interpreted relative to
  # the type of the targeted session: revoking a token session also revokes
  # the parent SSO session it came through, and revoking an SSO session also
  # revokes the token sessions that came through it. The set of linked
  # sessions is eventually consistent, so associated sessions are typically
  # revoked within a few seconds.
  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::RevokeAssociatedSessionsType, RevokeAssociatedSessionsType,
    {None, "NONE", ""},
    {Linked, "LINKED", ""},
  )

  class RevokeTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The refresh token that you want to revoke.
    member token : ::String, "Token", required: true

    # **Required.**
    # The ID of the app client where the token that you want to revoke was
    # issued.
    member client_id : ::String, "ClientId", required: true

    # The client secret of the requested app client, if the client has a
    # secret.
    member client_secret : ::String, "ClientSecret"

    # Specifies whether to also revoke the SSO session that is linked to the
    # token session being revoked. `NONE`, the default, revokes only the
    # token session that is associated with the refresh token. `LINKED` also
    # revokes the parent SSO session that the token session came through;
    # the other token sessions that came through that SSO session aren't
    # revoked. `LINKED` has no effect when session tracking is disabled or
    # when the token session has no parent SSO session.
    member revoke_associated_sessions : (AWS::CognitoIdentityProvider::RevokeAssociatedSessionsType | ::String), "RevokeAssociatedSessions", converter: AWS::CognitoIdentityProvider::Converters::RevokeAssociatedSessionsType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token="
      io << "[REDACTED]"
      io << ", client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", revoke_associated_sessions="
      @revoke_associated_sessions.inspect(io)
      io << ">"
    end
  end

  class RevokeTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RevokeUserSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the user. Amazon
    # Cognito uses this token to authorize the request and to identify the
    # user.
    member access_token : ::String, "AccessToken", required: true

    # **Required.**
    # The ID of the session to revoke. This is a 28-character string of
    # lowercase letters and digits, prefixed with `tkn` for a token session
    # or `sso` for an SSO session. This value can't identify the caller's
    # own current session.
    member session_id : ::String, "SessionId", required: true

    # Specifies whether to also revoke the sessions that are linked to the
    # targeted session. `NONE`, the default, revokes only the targeted
    # session. `LINKED` also revokes the directly linked session or
    # sessions, interpreted relative to the type of the targeted session:
    # revoking a token session also revokes the parent SSO session it came
    # through, and revoking an SSO session also revokes the token sessions
    # that came through it. The set of linked sessions is eventually
    # consistent, so associated sessions are typically revoked within a few
    # seconds.
    member revoke_associated_sessions : (AWS::CognitoIdentityProvider::RevokeAssociatedSessionsType | ::String), "RevokeAssociatedSessions", converter: AWS::CognitoIdentityProvider::Converters::RevokeAssociatedSessionsType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", revoke_associated_sessions="
      @revoke_associated_sessions.inspect(io)
      io << ">"
    end
  end

  class RevokeUserSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The settings of risk configuration for threat protection with threat
  # protection in a user pool.
  class RiskConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool that has the risk configuration applied.
    member user_pool_id : ::String, "UserPoolId"

    # The app client where this configuration is applied. When this
    # parameter isn't present, the risk configuration applies to all user
    # pool app clients that don't have client-level settings.
    member client_id : ::String, "ClientId"

    # Settings for compromised-credentials actions and authentication types
    # with threat protection in full-function `ENFORCED` mode.
    member compromised_credentials_risk_configuration : AWS::CognitoIdentityProvider::CompromisedCredentialsRiskConfigurationType, "CompromisedCredentialsRiskConfiguration"

    # The settings for automated responses and notification templates for
    # adaptive authentication with threat protection.
    member account_takeover_risk_configuration : AWS::CognitoIdentityProvider::AccountTakeoverRiskConfigurationType, "AccountTakeoverRiskConfiguration"

    # Exceptions to the risk evaluation configuration, including
    # always-allow and always-block IP address ranges.
    member risk_exception_configuration : AWS::CognitoIdentityProvider::RiskExceptionConfigurationType, "RiskExceptionConfiguration"

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", compromised_credentials_risk_configuration="
      @compromised_credentials_risk_configuration.inspect(io)
      io << ", account_takeover_risk_configuration="
      @account_takeover_risk_configuration.inspect(io)
      io << ", risk_exception_configuration="
      @risk_exception_configuration.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::RiskDecisionType, RiskDecisionType,
    {NoRisk, "NoRisk", ""},
    {AccountTakeover, "AccountTakeover", ""},
    {Block, "Block", ""},
  )

  # Exceptions to the risk evaluation configuration, including always-allow
  # and always-block IP address ranges.
  class RiskExceptionConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An always-block IP address list. Overrides the risk decision and
    # always blocks authentication requests. This parameter is displayed and
    # set in CIDR notation.
    member blocked_ip_range_list : ::Array(::String), "BlockedIPRangeList"

    # An always-allow IP address list. Risk detection isn't performed on the
    # IP addresses in this range list. This parameter is displayed and set
    # in CIDR notation.
    member skipped_ip_range_list : ::Array(::String), "SkippedIPRangeList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::RiskLevelType, RiskLevelType,
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  # Specifies routing configuration for user pool domains. Contains failover
  # settings for multi-region deployments.
  class RoutingType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The failover configuration that specifies the secondary region and
    # health check settings.
    member failover : AWS::CognitoIdentityProvider::FailoverType, "Failover"

    define_shape_methods
  end

  # Configuration for the Amazon S3 bucket destination of user activity log
  # export with threat protection.
  class S3ConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of an Amazon S3 bucket that's the destination for threat
    # protection log export.
    member bucket_arn : ::String, "BucketArn"

    define_shape_methods
  end

  # A user's preference for using SMS message multi-factor authentication
  # (MFA). Turns SMS MFA on and off, and can set SMS as preferred when other
  # MFA options are available. You can't turn off SMS MFA for any of your
  # users when MFA is required in your user pool; you can only set the type
  # that your user prefers.
  class SMSMfaSettingsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether SMS message MFA is activated. If an MFA type is
    # activated for a user, the user will be prompted for MFA during all
    # sign-in attempts, unless device tracking is turned on and the device
    # has been trusted.
    member enabled : ::Bool, "Enabled", default: false

    # Specifies whether SMS is the preferred MFA method. If true, your user
    # pool prompts the specified user for a code delivered by SMS message
    # after username-password sign-in succeeds.
    member preferred_mfa : ::Bool, "PreferredMfa", default: false

    define_shape_methods
  end

  # A list of the user attributes and their properties in your user pool.
  # The attribute schema contains standard attributes, custom attributes
  # with a `custom:` prefix, and developer attributes with a `dev:` prefix.
  # For more information, see [User pool
  # attributes](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html).
  #
  # Developer-only `dev:` attributes are a legacy feature of user pools, and
  # are read-only to all app clients. You can create and update
  # developer-only attributes only with IAM-authenticated API operations.
  # Use app client read/write permissions instead.
  class SchemaAttributeType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your user pool attribute. When you create or update a user
    # pool, adding a schema attribute creates a custom or developer-only
    # attribute. When you add an attribute with a `Name` value of
    # `MyAttribute`, Amazon Cognito creates the custom attribute
    # `custom:MyAttribute`. When `DeveloperOnlyAttribute` is `true`, Amazon
    # Cognito creates your attribute as `dev:MyAttribute`. In an operation
    # that describes a user pool, Amazon Cognito returns this value as
    # `value` for standard attributes, `custom:value` for custom attributes,
    # and `dev:value` for developer-only attributes..
    member name : ::String, "Name"

    # The data format of the values for your attribute. When you choose an
    # `AttributeDataType`, Amazon Cognito validates the input against the
    # data type. A custom attribute value in your user's ID token is always
    # a string, for example `"custom:isMember" : "true"` or
    # `"custom:YearsAsMember" : "12"`.
    member attribute_data_type : (AWS::CognitoIdentityProvider::AttributeDataType | ::String), "AttributeDataType", converter: AWS::CognitoIdentityProvider::Converters::AttributeDataType

    # **Note:**
    #
    # You should use
    # [WriteAttributes](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_UserPoolClientType.html#CognitoUserPools-Type-UserPoolClientType-WriteAttributes)
    # in the user pool client to control how attributes can be mutated for
    # new use cases instead of using `DeveloperOnlyAttribute`.
    #
    # Specifies whether the attribute type is developer only. This attribute
    # can only be modified by an administrator. Users won't be able to
    # modify this attribute using their access token. For example,
    # `DeveloperOnlyAttribute` can be modified using
    # AdminUpdateUserAttributes but can't be updated using
    # UpdateUserAttributes.
    member developer_only_attribute : ::Bool, "DeveloperOnlyAttribute"

    # Specifies whether the value of the attribute can be changed.
    #
    # Any user pool attribute whose value you map from an IdP attribute must
    # be mutable, with a parameter value of `true`. Amazon Cognito updates
    # mapped attributes when users sign in to your application through an
    # IdP. If an attribute is immutable, Amazon Cognito throws an error when
    # it attempts to update the attribute. For more information, see
    # [Specifying Identity Provider Attribute Mappings for Your User
    # Pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-specifying-attribute-mapping.html).
    member mutable : ::Bool, "Mutable"

    # Specifies whether a user pool attribute is required. If the attribute
    # is required and the user doesn't provide a value, registration or
    # sign-in will fail.
    member required : ::Bool, "Required"

    # Specifies the constraints for an attribute of the number type.
    member number_attribute_constraints : AWS::CognitoIdentityProvider::NumberAttributeConstraintsType, "NumberAttributeConstraints"

    # Specifies the constraints for an attribute of the string type.
    member string_attribute_constraints : AWS::CognitoIdentityProvider::StringAttributeConstraintsType, "StringAttributeConstraints"

    define_shape_methods
  end

  struct ScopeDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the specified scope doesn't exist.
  class ScopeDoesNotExistException < ServiceError
    json_error ScopeDoesNotExistExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::SecurityPolicyType, SecurityPolicyType,
    {TlsV1, "TLS_V1", ""},
    {TlsV122021, "TLS_V1_2_2021", ""},
    {TlsV132025, "TLS_V1_3_2025", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeded your account's service quota. To increase your
  # limit, use or submit a Service Quotas increase request.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Describes an active user session. Amazon Cognito returns this type in
  # the responses of `ListUserSessions` and `AdminListUserSessions`, for
  # both token sessions and SSO sessions.
  class SessionDescriptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the session. This is a 28-character string
    # of lowercase letters and digits, prefixed with `tkn` for a token
    # session or `sso` for an SSO session.
    member session_id : ::String, "SessionId"

    # The type of the session. Valid values are `TOKEN` and `SSO`.
    member session_type : (AWS::CognitoIdentityProvider::SessionTypeType | ::String), "SessionType", converter: AWS::CognitoIdentityProvider::Converters::SessionTypeType

    # The ID of the app client that the session belongs to.
    member client_id : ::String, "ClientId"

    # The date and time when the session was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the most recent activity on the session. For a
    # token session, this is the most recent token refresh or rotation; a
    # new authentication creates a new token session rather than updating an
    # existing one. For an SSO session, this is the most recent
    # authentication, token grant, or token rotation.
    member last_active_date : ::Time, "LastActiveDate", converter: AWS::JSON::EpochSecondsConverter

    # A description of the device associated with the most recent activity
    # on the session, derived from the parsed user agent (operating system
    # and browser or app). Amazon Cognito overwrites this value on each
    # sign-in, refresh, and rotation. The value can be `unknown`. The
    # maximum length is 1,024 characters.
    member device_type : ::String, "DeviceType"

    # The IP address associated with the most recent activity on the
    # session. Amazon Cognito overwrites this value on each refresh and
    # rotation. The maximum length is 128 characters.
    member last_ip_address : ::String, "LastIPAddress"

    # The geographic location of the most recent activity on the session,
    # derived from the IP address.
    member last_location : AWS::CognitoIdentityProvider::SessionLocationType, "LastLocation"

    # For a token session, the ID of the SSO session that the token session
    # originated from. This value is null for sessions that were initiated
    # through the API and didn't come through an SSO session. Amazon Cognito
    # returns this value for token sessions only.
    member origin_session_id : ::String, "OriginSessionId"

    # Specifies whether this session matches the access token supplied in
    # the request. This value is always `false` for the
    # `AdminListUserSessions` operation, which doesn't take an access token.
    member is_current_session : ::Bool, "IsCurrentSession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_id="
      @session_id.inspect(io)
      io << ", session_type="
      @session_type.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", create_date="
      @create_date.inspect(io)
      io << ", last_active_date="
      @last_active_date.inspect(io)
      io << ", device_type="
      @device_type.inspect(io)
      io << ", last_ip_address="
      io << "[REDACTED]"
      io << ", last_location="
      @last_location.inspect(io)
      io << ", origin_session_id="
      @origin_session_id.inspect(io)
      io << ", is_current_session="
      @is_current_session.inspect(io)
      io << ">"
    end
  end

  # The geographic location of the most recent activity on a session,
  # derived from the IP address.
  class SessionLocationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The city of the most recent activity on the session, derived from the
    # IP address. This value can be null if geo-IP resolution fails. The
    # maximum length is 256 characters.
    member city : ::String, "City"

    # The country of the most recent activity on the session, derived from
    # the IP address and returned in English (for example, `United States`).
    # This is a country name as returned by the geo-IP database, not an ISO
    # country code, and can be `unknown` if geo-IP resolution fails.
    member country : ::String, "Country"

    define_shape_methods
  end

  # The type of a user session. `TOKEN` identifies a token session, which
  # represents an app's authenticated session for a user and is tied to a
  # refresh token. `SSO` identifies an SSO session, which is a single
  # sign-on (SSO) session that records an authentication through managed
  # login and can let the user sign in to other apps without
  # re-authenticating.
  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::SessionTypeType, SessionTypeType,
    {Token, "TOKEN", ""},
    {Sso, "SSO", ""},
  )

  class SetLogDeliveryConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to configure logging.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # A collection of the logging configurations for a user pool.
    member log_configurations : ::Array(AWS::CognitoIdentityProvider::LogConfigurationType), "LogConfigurations", required: true

    define_shape_methods
  end

  class SetLogDeliveryConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logging configuration that you applied to the requested user pool.
    member log_delivery_configuration : AWS::CognitoIdentityProvider::LogDeliveryConfigurationType, "LogDeliveryConfiguration"

    define_shape_methods
  end

  class SetRiskConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to set a risk configuration. If
    # you include `UserPoolId` in your request, don't include `ClientId`.
    # When the client ID is null, the same risk configuration is applied to
    # all the clients in the userPool. When you include both `ClientId` and
    # `UserPoolId`, Amazon Cognito maps the configuration to the app client
    # only.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The ID of the app client where you want to set a risk configuration.
    # If `ClientId` is null, then the risk configuration is mapped to
    # `UserPoolId`. When the client ID is null, the same risk configuration
    # is applied to all the clients in the userPool.
    #
    # When you include a `ClientId` parameter, Amazon Cognito maps the
    # configuration to the app client. When you include both `ClientId` and
    # `UserPoolId`, Amazon Cognito maps the configuration to the app client
    # only.
    member client_id : ::String, "ClientId"

    # The configuration of automated reactions to detected compromised
    # credentials. Includes settings for blocking future sign-in requests
    # and for the types of password-submission events you want to monitor.
    member compromised_credentials_risk_configuration : AWS::CognitoIdentityProvider::CompromisedCredentialsRiskConfigurationType, "CompromisedCredentialsRiskConfiguration"

    # The settings for automated responses and notification templates for
    # adaptive authentication with threat protection.
    member account_takeover_risk_configuration : AWS::CognitoIdentityProvider::AccountTakeoverRiskConfigurationType, "AccountTakeoverRiskConfiguration"

    # A set of IP-address overrides to threat protection. You can set up
    # IP-address always-block and always-allow lists.
    member risk_exception_configuration : AWS::CognitoIdentityProvider::RiskExceptionConfigurationType, "RiskExceptionConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", compromised_credentials_risk_configuration="
      @compromised_credentials_risk_configuration.inspect(io)
      io << ", account_takeover_risk_configuration="
      @account_takeover_risk_configuration.inspect(io)
      io << ", risk_exception_configuration="
      @risk_exception_configuration.inspect(io)
      io << ">"
    end
  end

  class SetRiskConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The API response that contains the risk configuration that you set and
    # the timestamp of the most recent change.
    member risk_configuration : AWS::CognitoIdentityProvider::RiskConfigurationType, "RiskConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " risk_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SetUICustomizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to apply branding to the
    # classic hosted UI.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The ID of the app client that you want to customize. To apply a
    # default style to all app clients not configured with client-level
    # branding, set this parameter value to `ALL`.
    member client_id : ::String, "ClientId"

    # A plaintext CSS file that contains the custom fields that you want to
    # apply to your user pool or app client. To download a template, go to
    # the Amazon Cognito console. Navigate to your user pool *App clients*
    # tab, select *Login pages*, edit *Hosted UI (classic) style*, and
    # select the link to `CSS template.css`.
    member css : ::String, "CSS"

    # The image that you want to set as your login in the classic hosted UI,
    # as a Base64-formatted binary object.
    member image_file : ::Bytes, "ImageFile", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", css="
      @css.inspect(io)
      io << ", image_file="
      @image_file.inspect(io)
      io << ">"
    end
  end

  class SetUICustomizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the hosted UI branding that you applied.
    member ui_customization : AWS::CognitoIdentityProvider::UICustomizationType, "UICustomization", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ui_customization="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SetUserMFAPreferenceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # User preferences for SMS message MFA. Activates or deactivates SMS MFA
    # and sets it as the preferred MFA method when multiple methods are
    # available.
    member sms_mfa_settings : AWS::CognitoIdentityProvider::SMSMfaSettingsType, "SMSMfaSettings"

    # User preferences for time-based one-time password (TOTP) MFA.
    # Activates or deactivates TOTP MFA and sets it as the preferred MFA
    # method when multiple methods are available. Users must register a TOTP
    # authenticator before they set this as their preferred MFA method.
    member software_token_mfa_settings : AWS::CognitoIdentityProvider::SoftwareTokenMfaSettingsType, "SoftwareTokenMfaSettings"

    # User preferences for email message MFA. Activates or deactivates email
    # MFA and sets it as the preferred MFA method when multiple methods are
    # available. To activate this setting, your user pool must be in the
    # [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member email_mfa_settings : AWS::CognitoIdentityProvider::EmailMfaSettingsType, "EmailMfaSettings"

    # User preferences for passkey MFA. Activates or deactivates passkey MFA
    # for the user. When activated, passkey authentication requires user
    # verification, and passkey sign-in is available when MFA is required.
    # To activate this setting, the `FactorConfiguration` of your user pool
    # `WebAuthnConfiguration` must be `MULTI_FACTOR_WITH_USER_VERIFICATION`.
    # To activate this setting, your user pool must be in the [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member web_authn_mfa_settings : AWS::CognitoIdentityProvider::WebAuthnMfaSettingsType, "WebAuthnMfaSettings"

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sms_mfa_settings="
      @sms_mfa_settings.inspect(io)
      io << ", software_token_mfa_settings="
      @software_token_mfa_settings.inspect(io)
      io << ", email_mfa_settings="
      @email_mfa_settings.inspect(io)
      io << ", web_authn_mfa_settings="
      @web_authn_mfa_settings.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SetUserMFAPreferenceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class SetUserPoolClientSessionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the app client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client that you want to configure.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The SSO session settings for the app client.
    member sso_session : AWS::CognitoIdentityProvider::ClientSSOSessionConfigType, "SSOSession", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", sso_session="
      @sso_session.inspect(io)
      io << ">"
    end
  end

  class SetUserPoolClientSessionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool that contains the app client.
    member user_pool_id : ::String, "UserPoolId"

    # The ID of the app client that the session configuration was applied
    # to.
    member client_id : ::String, "ClientId"

    # The SSO session settings that were applied to the app client.
    member sso_session : AWS::CognitoIdentityProvider::ClientSSOSessionConfigType, "SSOSession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", sso_session="
      @sso_session.inspect(io)
      io << ">"
    end
  end

  class SetUserPoolMfaConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user pool ID.
    member user_pool_id : ::String, "UserPoolId", required: true

    # Configures user pool SMS messages for MFA. Sets the message template
    # and the SMS message sending configuration for Amazon SNS.
    member sms_mfa_configuration : AWS::CognitoIdentityProvider::SmsMfaConfigType, "SmsMfaConfiguration"

    # Configures a user pool for time-based one-time password (TOTP) MFA.
    # Enables or disables TOTP.
    member software_token_mfa_configuration : AWS::CognitoIdentityProvider::SoftwareTokenMfaConfigType, "SoftwareTokenMfaConfiguration"

    # Sets configuration for user pool email message MFA and sign-in with
    # one-time passwords (OTPs). Includes the subject and body of the email
    # message template for sign-in and MFA messages. To activate this
    # setting, your user pool must be in the [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member email_mfa_configuration : AWS::CognitoIdentityProvider::EmailMfaConfigType, "EmailMfaConfiguration"

    # Sets multi-factor authentication (MFA) to be on, off, or optional.
    # When `ON`, all users must set up MFA before they can sign in. When
    # `OPTIONAL`, your application must make a client-side determination of
    # whether a user wants to register an MFA device. For user pools with
    # adaptive authentication with threat protection, choose `OPTIONAL`.
    #
    # When `MfaConfiguration` is `OPTIONAL`, managed login doesn't
    # automatically prompt users to set up MFA. Amazon Cognito generates MFA
    # prompts in API responses and in managed login for users who have
    # chosen and configured a preferred MFA factor.
    member mfa_configuration : (AWS::CognitoIdentityProvider::UserPoolMfaType | ::String), "MfaConfiguration", converter: AWS::CognitoIdentityProvider::Converters::UserPoolMfaType

    # The configuration of your user pool for passkey, or WebAuthn,
    # authentication and registration. Includes relying-party configuration,
    # user-verification requirements, and whether passkeys can satisfy MFA
    # requirements.
    member web_authn_configuration : AWS::CognitoIdentityProvider::WebAuthnConfigurationType, "WebAuthnConfiguration"

    define_shape_methods
  end

  class SetUserPoolMfaConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Shows user pool SMS message configuration for MFA and sign-in with
    # SMS-message OTPs. Includes the message template and the SMS message
    # sending configuration for Amazon SNS.
    member sms_mfa_configuration : AWS::CognitoIdentityProvider::SmsMfaConfigType, "SmsMfaConfiguration"

    # Shows user pool configuration for time-based one-time password (TOTP)
    # MFA. Includes TOTP enabled or disabled state.
    member software_token_mfa_configuration : AWS::CognitoIdentityProvider::SoftwareTokenMfaConfigType, "SoftwareTokenMfaConfiguration"

    # Shows configuration for user pool email message MFA and sign-in with
    # one-time passwords (OTPs). Includes the subject and body of the email
    # message template for sign-in and MFA messages. To activate this
    # setting, your user pool must be in the [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member email_mfa_configuration : AWS::CognitoIdentityProvider::EmailMfaConfigType, "EmailMfaConfiguration"

    # Displays multi-factor authentication (MFA) as on, off, or optional.
    # When `ON`, all users must set up MFA before they can sign in. When
    # `OPTIONAL`, your application must make a client-side determination of
    # whether a user wants to register an MFA device. For user pools with
    # adaptive authentication with threat protection, choose `OPTIONAL`.
    #
    # When `MfaConfiguration` is `OPTIONAL`, managed login doesn't
    # automatically prompt users to set up MFA. Amazon Cognito generates MFA
    # prompts in API responses and in managed login for users who have
    # chosen and configured a preferred MFA factor.
    member mfa_configuration : (AWS::CognitoIdentityProvider::UserPoolMfaType | ::String), "MfaConfiguration", converter: AWS::CognitoIdentityProvider::Converters::UserPoolMfaType

    # The configuration of your user pool for passkey, or WebAuthn, sign-in
    # with authenticators such as biometric and security-key devices.
    # Includes relying-party configuration and settings for
    # user-verification requirements.
    member web_authn_configuration : AWS::CognitoIdentityProvider::WebAuthnConfigurationType, "WebAuthnConfiguration"

    define_shape_methods
  end

  class SetUserPoolSessionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to configure session tracking.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # Specifies whether Amazon Cognito tracks sessions for users in the user
    # pool. Set this value to `ENABLED` to turn on server-side session
    # tracking, or `DISABLED` to turn it off. When you set this value to
    # `DISABLED` while the user pool remains active, existing client-level
    # session configurations are retained but dormant, and are reactivated
    # when you enable tracking again.
    member user_session_tracking : (AWS::CognitoIdentityProvider::UserSessionTrackingType | ::String), "UserSessionTracking", converter: AWS::CognitoIdentityProvider::Converters::UserSessionTrackingType, required: true

    # **Required.**
    # The pool-wide token session settings to apply.
    member token_session : AWS::CognitoIdentityProvider::UserPoolTokenSessionConfigType, "TokenSession", required: true

    define_shape_methods
  end

  class SetUserPoolSessionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool that the session configuration was applied to.
    member user_pool_id : ::String, "UserPoolId"

    # The session tracking setting that was applied to the user pool.
    member user_session_tracking : (AWS::CognitoIdentityProvider::UserSessionTrackingType | ::String), "UserSessionTracking", converter: AWS::CognitoIdentityProvider::Converters::UserSessionTrackingType

    # The pool-wide token session settings that were applied.
    member token_session : AWS::CognitoIdentityProvider::UserPoolTokenSessionConfigType, "TokenSession"

    define_shape_methods
  end

  # Represents the request to set user settings.
  class SetUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # **Required.**
    # You can use this parameter only to set an SMS configuration that uses
    # SMS for delivery.
    member mfa_options : ::Array(AWS::CognitoIdentityProvider::MFAOptionType), "MFAOptions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", mfa_options="
      @mfa_options.inspect(io)
      io << ">"
    end
  end

  # The response from the server for a set user settings request.
  class SetUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The policy for allowed types of authentication in a user pool. To
  # activate this setting, your user pool must be in the [Essentials
  # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
  # or higher.
  class SignInPolicyType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sign-in methods that a user pool supports as the first factor. You
    # can permit users to start authentication with a standard username and
    # password, or with other one-time password and hardware factors.
    #
    # **Note:**
    #
    # `SOFTWARE_TOKEN` is not currently supported as a first auth factor. Do
    # not include this value in `AllowedFirstAuthFactors`.
    member allowed_first_auth_factors : ::Array((AWS::CognitoIdentityProvider::AuthFactorType | ::String)), "AllowedFirstAuthFactors", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::AuthFactorType)

    define_shape_methods
  end

  # Represents the request to register a user.
  class SignUpRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app client where the user wants to sign up.
    member client_id : ::String, "ClientId", required: true

    # A keyed-hash message authentication code (HMAC) calculated using the
    # secret key of a user pool client and username plus the client ID in
    # the message. For more information about `SecretHash`, see [Computing
    # secret hash
    # values](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#cognito-user-pools-computing-secret-hash).
    member secret_hash : ::String, "SecretHash"

    # **Required.**
    # The username of the user that you want to sign up. The value of this
    # parameter is typically a username, but can be any alias attribute in
    # your user pool.
    member username : ::String, "Username", required: true

    # The user's proposed password. The password must comply with the
    # [password
    # requirements](https://docs.aws.amazon.com/cognito/latest/developerguide/managing-users-passwords.html)
    # of your user pool.
    #
    # Users can sign up without a password when your user pool supports
    # passwordless sign-in with email or SMS OTPs. To create a user with no
    # password, omit this parameter or submit a blank value. You can only
    # create a passwordless user when passwordless sign-in is available.
    member password : ::String, "Password"

    # An array of name-value pairs representing user attributes.
    #
    # For custom attributes, include a `custom:` prefix in the attribute
    # name, for example `custom:department`.
    member user_attributes : ::Array(AWS::CognitoIdentityProvider::AttributeType), "UserAttributes"

    # Temporary user attributes that contribute to the outcomes of your pre
    # sign-up Lambda trigger. This set of key-value pairs are for custom
    # validation of information that you collect from your users but don't
    # need to retain.
    #
    # Your Lambda function can analyze this additional data and act on it.
    # Your function can automatically confirm and verify select users or
    # perform external API operations like logging user attributes and
    # validation data to Amazon CloudWatch Logs.
    #
    # For more information about the pre sign-up Lambda trigger, see [Pre
    # sign-up Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-pre-sign-up.html).
    member validation_data : ::Array(AWS::CognitoIdentityProvider::AttributeType), "ValidationData"

    # Information that supports analytics outcomes with Amazon Pinpoint,
    # including the user's endpoint ID. The endpoint ID is a destination for
    # Amazon Pinpoint push notifications, for example a device identifier,
    # email address, or phone number.
    member analytics_metadata : AWS::CognitoIdentityProvider::AnalyticsMetadataType, "AnalyticsMetadata"

    # Contextual data about your user session like the device fingerprint,
    # IP address, or location. Amazon Cognito threat protection evaluates
    # the risk of an authentication event based on the context that your app
    # generates and passes to Amazon Cognito when it makes API requests.
    #
    # For more information, see [Collecting data for threat protection in
    # applications](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-viewing-threat-protection-app.html).
    member user_context_data : AWS::CognitoIdentityProvider::UserContextDataType, "UserContextData"

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", secret_hash="
      io << "[REDACTED]"
      io << ", username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ", user_attributes="
      io << "[REDACTED]"
      io << ", validation_data="
      io << "[REDACTED]"
      io << ", analytics_metadata="
      @analytics_metadata.inspect(io)
      io << ", user_context_data="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # The response from the server for a registration request.
  class SignUpResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether the user was automatically confirmed. You can
    # auto-confirm users with a [pre sign-up Lambda
    # trigger](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-pre-sign-up.html).
    member user_confirmed : ::Bool, "UserConfirmed", default: false, required: true

    # **Required.**
    # The unique identifier of the new user, for example
    # `a1b2c3d4-5678-90ab-cdef-EXAMPLE11111`.
    member user_sub : ::String, "UserSub", required: true

    # In user pools that automatically verify and confirm new users, Amazon
    # Cognito sends users a message with a code or link that confirms
    # ownership of the phone number or email address that they entered. The
    # `CodeDeliveryDetails` object is information about the delivery
    # destination for that link or code.
    member code_delivery_details : AWS::CognitoIdentityProvider::CodeDeliveryDetailsType, "CodeDeliveryDetails"

    # A session Id that you can pass to `ConfirmSignUp` when you want to
    # immediately sign in your user with the `USER_AUTH` flow after they
    # complete sign-up.
    member session : ::String, "Session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_confirmed="
      @user_confirmed.inspect(io)
      io << ", user_sub="
      @user_sub.inspect(io)
      io << ", code_delivery_details="
      @code_delivery_details.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # User pool configuration for delivery of SMS messages with Amazon Simple
  # Notification Service. To send SMS messages with Amazon SNS in the Amazon
  # Web Services Region that you want, the Amazon Cognito user pool uses an
  # Identity and Access Management (IAM) role in your Amazon Web Services
  # account.
  class SmsConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon SNS caller. This is the
    # ARN of the IAM role in your Amazon Web Services account that Amazon
    # Cognito will use to send SMS messages. SMS messages are subject to a
    # [spending
    # limit](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-email-phone-verification.html).
    member sns_caller_arn : ::String, "SnsCallerArn", default: ""

    # The external ID provides additional security for your IAM role. You
    # can use an `ExternalId` with the IAM role that you use with Amazon SNS
    # to send SMS messages for your user pool. If you provide an
    # `ExternalId`, your Amazon Cognito user pool includes it in the request
    # to assume your IAM role. You can configure the role trust policy to
    # require that Amazon Cognito, and any principal, provide the
    # `ExternalID`. If you use the Amazon Cognito Management Console to
    # create a role for SMS multi-factor authentication (MFA), Amazon
    # Cognito creates a role with the required permissions and a trust
    # policy that demonstrates use of the `ExternalId`.
    #
    # For more information about the `ExternalId` of a role, see [How to use
    # an external ID when granting access to your Amazon Web Services
    # resources to a third
    # party](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html).
    member external_id : ::String, "ExternalId"

    # The Amazon Web Services Region to use with Amazon SNS integration. You
    # can choose the same Region as your user pool, or a supported **Legacy
    # Amazon SNS alternate Region**.
    #
    # Amazon Cognito resources in the Asia Pacific (Seoul) Amazon Web
    # Services Region must use your Amazon SNS configuration in the Asia
    # Pacific (Tokyo) Region. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html).
    member sns_region : ::String, "SnsRegion"

    # The configuration for sending SMS messages through Amazon Web Services
    # End User Messaging SMS, as an alternative to Amazon SNS. In a user
    # pool, provide either the Amazon SNS configuration (`SnsCallerArn`) or
    # this configuration, but not both. In Amazon Web Services Regions where
    # Amazon SNS is not available, this configuration is required.
    member eums_sms : AWS::CognitoIdentityProvider::EumsSmsConfigurationType, "EumsSms"

    define_shape_methods
  end

  # The configuration of multi-factor authentication (MFA) with SMS messages
  # in a user pool.
  class SmsMfaConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SMS authentication message that will be sent to users with the
    # code they must sign in with. The message must contain the `{####}`
    # placeholder. Your user pool replaces the placeholder with the MFA
    # code. If this parameter isn't provided, your user pool sends a default
    # message.
    member sms_authentication_message : ::String, "SmsAuthenticationMessage"

    # User pool configuration for delivery of SMS messages with Amazon
    # Simple Notification Service. To send SMS messages with Amazon SNS in
    # the Amazon Web Services Region that you want, the Amazon Cognito user
    # pool uses an Identity and Access Management (IAM) role in your Amazon
    # Web Services account.
    #
    # You can set `SmsConfiguration` in `CreateUserPool` and
    # `UpdateUserPool`, or in `SetUserPoolMfaConfig`.
    member sms_configuration : AWS::CognitoIdentityProvider::SmsConfigurationType, "SmsConfiguration"

    define_shape_methods
  end

  struct SoftwareTokenMFANotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the software token time-based one-time
  # password (TOTP) multi-factor authentication (MFA) isn't activated for
  # the user pool.
  class SoftwareTokenMFANotFoundException < ServiceError
    json_error SoftwareTokenMFANotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Settings for time-based one-time password (TOTP) multi-factor
  # authentication (MFA) in a user pool. Enables and disables availability
  # of this feature.
  class SoftwareTokenMfaConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The activation state of TOTP MFA.
    member enabled : ::Bool, "Enabled", default: false

    define_shape_methods
  end

  # A user's preference for using time-based one-time password (TOTP)
  # multi-factor authentication (MFA). Turns TOTP MFA on and off, and can
  # set TOTP as preferred when other MFA options are available. You can't
  # turn off TOTP MFA for any of your users when MFA is required in your
  # user pool; you can only set the type that your user prefers.
  class SoftwareTokenMfaSettingsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether software token MFA is activated. If an MFA type is
    # activated for a user, the user will be prompted for MFA during all
    # sign-in attempts, unless device tracking is turned on and the device
    # has been trusted.
    member enabled : ::Bool, "Enabled", default: false

    # Specifies whether software token MFA is the preferred MFA method.
    member preferred_mfa : ::Bool, "PreferredMfa", default: false

    define_shape_methods
  end

  class StartPointInTimeRecoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the recovery that you want to
    # start.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the recovery that you want to start. Amazon Cognito returns
    # this ID in the response to an `InitiatePointInTimeRecovery` request.
    member restore_id : ::String, "RestoreId", required: true

    define_shape_methods
  end

  class StartPointInTimeRecoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the recovery that you started, including its status.
    member restoration : AWS::CognitoIdentityProvider::RestorationType, "Restoration"

    define_shape_methods
  end

  # Represents the request to start the user import job.
  class StartUserImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that you want to start importing users into.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of a user import job that you previously created.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  # Represents the response from the server to the request to start the user
  # import job.
  class StartUserImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the user import job. Includes logging destination,
    # status, and the Amazon S3 pre-signed URL for CSV upload.
    member user_import_job : AWS::CognitoIdentityProvider::UserImportJobType, "UserImportJob"

    define_shape_methods
  end

  class StartWebAuthnRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartWebAuthnRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The information that a user can provide in their request to register
    # with their passkey provider.
    member credential_creation_options : ::AWS::Document, "CredentialCreationOptions", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::StatusType, StatusType,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  # Represents the request to stop the user import job.
  class StopUserImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that you want to stop.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of a running user import job.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  # Represents the response from the server to the request to stop the user
  # import job.
  class StopUserImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the user import job. Includes logging destination,
    # status, and the Amazon S3 pre-signed URL for CSV upload.
    member user_import_job : AWS::CognitoIdentityProvider::UserImportJobType, "UserImportJob"

    define_shape_methods
  end

  # The minimum and maximum length values of an attribute that is of the
  # string type, for example `custom:department`.
  class StringAttributeConstraintsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum length of a string attribute value.
    member min_length : ::String, "MinLength"

    # The maximum length of a string attribute value. Must be a number less
    # than or equal to `2^1023`, represented as a string with a length of
    # 131072 characters or fewer.
    member max_length : ::String, "MaxLength"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the user pool to assign the tags to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # An array of tag keys and values that you want to assign to the user
    # pool.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The assignment between a set of terms documents and a user pool app
  # client. The sign-up page of managed login for the app client displays
  # links to the documents that it's assigned. For more information, see
  # [Terms
  # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
  class TermsAssociationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the terms documents and the app
    # client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the terms documents that the app client displays.
    member terms_id : ::String, "TermsId", required: true

    # **Required.**
    # The ID of the app client that displays the terms documents.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The date and time when the app client was assigned the terms
    # documents. When you move an app client from one set of terms documents
    # to another with the same `TermsName`, this is the date and time of the
    # move. Amazon Cognito returns this timestamp in UNIX epoch time format.
    # Your SDK might render the output in a human-readable format like ISO
    # 8601.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", terms_id="
      @terms_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ">"
    end
  end

  # The details of a set of terms documents. For more information, see
  # [Terms
  # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
  class TermsDescriptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the requested terms documents.
    member terms_id : ::String, "TermsId", required: true

    # **Required.**
    # The type and friendly name of the requested terms documents.
    member terms_name : ::String, "TermsName", required: true

    # **Required.**
    # This parameter is reserved for future use and currently accepts one
    # value.
    member enforcement : (AWS::CognitoIdentityProvider::TermsEnforcementType | ::String), "Enforcement", converter: AWS::CognitoIdentityProvider::Converters::TermsEnforcementType, required: true

    # **Required.**
    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::TermsEnforcementType, TermsEnforcementType,
    {None, "NONE", ""},
  )

  struct TermsExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Terms document names must be unique to the app client. This exception is
  # thrown when you attempt to create terms documents with a duplicate
  # `TermsName`.
  class TermsExistsException < ServiceError
    json_error TermsExistsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::TermsSourceType, TermsSourceType,
    {Link, "LINK", ""},
  )

  # The details of a set of terms documents. For more information, see
  # [Terms
  # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
  class TermsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the terms documents.
    member terms_id : ::String, "TermsId", required: true

    # **Required.**
    # The ID of the user pool that contains the terms documents.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The type and friendly name of the terms documents.
    member terms_name : ::String, "TermsName", required: true

    # **Required.**
    # This parameter is reserved for future use and currently accepts one
    # value.
    member terms_source : (AWS::CognitoIdentityProvider::TermsSourceType | ::String), "TermsSource", converter: AWS::CognitoIdentityProvider::Converters::TermsSourceType, required: true

    # **Required.**
    # This parameter is reserved for future use and currently accepts one
    # value.
    member enforcement : (AWS::CognitoIdentityProvider::TermsEnforcementType | ::String), "Enforcement", converter: AWS::CognitoIdentityProvider::Converters::TermsEnforcementType, required: true

    # **Required.**
    # A map of URLs to languages. For each localized language that will view
    # the requested `TermsName`, assign a URL. A selection of
    # `cognito:default` displays for all languages that don't have a
    # language-specific URL.
    #
    # For example, `"cognito:default": "https://terms.example.com",
    # "cognito:spanish": "https://terms.example.com/es"`.
    member links : ::Hash(::String, ::String), "Links", required: true

    # **Required.**
    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the app client that displays the terms documents. When the
    # terms documents have no app client, Amazon Cognito returns an empty
    # string.
    member client_id : ::String, "ClientId", default: ""

    define_shape_methods
  end

  struct TierChangeNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when you've attempted to change your feature
  # plan but the operation isn't permitted.
  class TierChangeNotAllowedException < ServiceError
    json_error TierChangeNotAllowedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::TimeUnitsType, TimeUnitsType,
    {Seconds, "seconds", ""},
    {Minutes, "minutes", ""},
    {Hours, "hours", ""},
    {Days, "days", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::TokenTypeIdentifierType, TokenTypeIdentifierType,
    {AccessToken, "ACCESS_TOKEN", ""},
    {IdToken, "ID_TOKEN", ""},
    {Saml2, "SAML2", ""},
  )

  # The time units that, with `IdTokenValidity`, `AccessTokenValidity`, and
  # `RefreshTokenValidity`, set and display the duration of ID, access, and
  # refresh tokens for an app client. You can assign a separate token
  # validity unit to each type of token.
  class TokenValidityUnitsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A time unit for the value that you set in the `AccessTokenValidity`
    # parameter. The default `AccessTokenValidity` time unit is `hours`.
    # `AccessTokenValidity` duration can range from five minutes to one day.
    member access_token : (AWS::CognitoIdentityProvider::TimeUnitsType | ::String), "AccessToken", converter: AWS::CognitoIdentityProvider::Converters::TimeUnitsType

    # A time unit for the value that you set in the `IdTokenValidity`
    # parameter. The default `IdTokenValidity` time unit is `hours`.
    # `IdTokenValidity` duration can range from five minutes to one day.
    member id_token : (AWS::CognitoIdentityProvider::TimeUnitsType | ::String), "IdToken", converter: AWS::CognitoIdentityProvider::Converters::TimeUnitsType

    # A time unit for the value that you set in the `RefreshTokenValidity`
    # parameter. The default `RefreshTokenValidity` time unit is `days`.
    # `RefreshTokenValidity` duration can range from 60 minutes to 10 years.
    member refresh_token : (AWS::CognitoIdentityProvider::TimeUnitsType | ::String), "RefreshToken", converter: AWS::CognitoIdentityProvider::Converters::TimeUnitsType

    define_shape_methods
  end

  struct TooManyFailedAttemptsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when Amazon Cognito returns a
    # `TooManyFailedAttempts` exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the user has made too many failed attempts
  # for a given action, such as sign-in.
  class TooManyFailedAttemptsException < ServiceError
    json_error TooManyFailedAttemptsExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the Amazon Cognito service returns a too
    # many requests exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the user has made too many requests for a
  # given operation.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  # A container for the UI customization information for the hosted UI in a
  # user pool.
  class UICustomizationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool with hosted UI customizations.
    member user_pool_id : ::String, "UserPoolId"

    # The app client ID for your UI customization. When this value isn't
    # present, the customization applies to all user pool app clients that
    # don't have client-level settings..
    member client_id : ::String, "ClientId"

    # A URL path to the hosted logo image of your UI customization.
    member image_url : ::String, "ImageUrl"

    # The CSS values in the UI customization.
    member css : ::String, "CSS"

    # The CSS version number.
    member css_version : ::String, "CSSVersion"

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", image_url="
      @image_url.inspect(io)
      io << ", css="
      @css.inspect(io)
      io << ", css_version="
      @css_version.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ">"
    end
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that is thrown when the request isn't authorized. This can
  # happen due to an invalid access token in the request.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  struct UnexpectedLambdaExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when Amazon Cognito returns an unexpected Lambda
    # exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito encounters an unexpected
  # exception with Lambda.
  class UnexpectedLambdaException < ServiceError
    json_error UnexpectedLambdaExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedIdentityProviderExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the specified identifier isn't supported.
  class UnsupportedIdentityProviderException < ServiceError
    json_error UnsupportedIdentityProviderExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that is thrown when you attempt to perform an operation that
  # isn't enabled for the user pool client.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedTokenTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception that is thrown when an unsupported token is passed to an
  # operation.
  class UnsupportedTokenTypeException < ServiceError
    json_error UnsupportedTokenTypeExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedUserStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the user is in an unsupported state.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because the user is in an unsupported state.
  class UnsupportedUserStateException < ServiceError
    json_error UnsupportedUserStateExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the user pool that the tags are
    # assigned to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # An array of tag keys that you want to remove from the user pool.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAuthEventFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to update auth event feedback.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the user that you want to query or modify. The value of
    # this parameter is typically your user's username, but it can be any of
    # their alias attributes. If `username` isn't an alias attribute in your
    # user pool, this value must be the `sub` of a local user or the
    # username of a user from a third-party IdP.
    member username : ::String, "Username", required: true

    # **Required.**
    # The ID of the authentication event that you want to submit feedback
    # for.
    member event_id : ::String, "EventId", required: true

    # **Required.**
    # The feedback token, an encrypted object generated by Amazon Cognito
    # and passed to your user in the notification email message from the
    # event.
    member feedback_token : ::String, "FeedbackToken", required: true

    # **Required.**
    # Your feedback to the authentication event. When you provide a
    # `FeedbackValue` value of `valid`, you tell Amazon Cognito that you
    # trust a user session where Amazon Cognito has evaluated some level of
    # risk. When you provide a `FeedbackValue` value of `invalid`, you tell
    # Amazon Cognito that you don't trust a user session, or you don't
    # believe that Amazon Cognito evaluated a high-enough risk level.
    member feedback_value : (AWS::CognitoIdentityProvider::FeedbackValueType | ::String), "FeedbackValue", converter: AWS::CognitoIdentityProvider::Converters::FeedbackValueType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", event_id="
      @event_id.inspect(io)
      io << ", feedback_token="
      io << "[REDACTED]"
      io << ", feedback_value="
      @feedback_value.inspect(io)
      io << ">"
    end
  end

  class UpdateAuthEventFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCIMDPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the CIMD policy.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the CIMD policy that you want to update.
    member cimd_policy_id : ::String, "CIMDPolicyId", required: true

    # **Required.**
    # The ID of the app client that you want to associate with the CIMD
    # policy.
    member client_id : ::String, "ClientId", required: true

    # A friendly name for the CIMD policy. If you don't set a value, Amazon
    # Cognito keeps the current name.
    member policy_name : ::String, "PolicyName"

    # The length of time, in seconds, that Amazon Cognito caches a client
    # metadata document when the document's `Cache-Control` header doesn't
    # set a `max-age` between one day and one year. When the header sets a
    # `max-age` in that range, Amazon Cognito uses the header value instead.
    # The value must be between 86,400 seconds (one day) and 31,556,952
    # seconds (one year). If you don't set a value, Amazon Cognito keeps the
    # current cache duration.
    member cache_duration : ::Int32, "CacheDuration"

    # **Required.**
    # One to five HTTPS URL patterns. Amazon Cognito accepts a client ID
    # metadata document URL only when it matches one of these patterns. Each
    # pattern can contain at most one `*` wildcard, which must replace a
    # whole domain label or path segment. For example,
    # `https://*.example.com/client.json` or
    # `https://client.example.com/cimd/*`.
    member url_patterns : ::Array(::String), "URLPatterns", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", cimd_policy_id="
      @cimd_policy_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", policy_name="
      @policy_name.inspect(io)
      io << ", cache_duration="
      @cache_duration.inspect(io)
      io << ", url_patterns="
      @url_patterns.inspect(io)
      io << ">"
    end
  end

  class UpdateCIMDPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated CIMD policy.
    member cimd_policy : AWS::CognitoIdentityProvider::CIMDPolicyType, "CIMDPolicy", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cimd_policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateClientMetadataURLStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the CIMD policy.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the CIMD policy that the URL belongs to.
    member cimd_policy_id : ::String, "CIMDPolicyId", required: true

    # **Required.**
    # The client metadata document URL whose cache state you want to change.
    member url : ::String, "URL", required: true

    # **Required.**
    # The action to take on the cached client metadata document. Valid
    # values are as follows:
    #
    # - `REFRESH`: Retrieve the document from the URL again.
    # - `INVALIDATE`: Remove the cached document.
    member action : (AWS::CognitoIdentityProvider::CIMDCacheActionType | ::String), "Action", converter: AWS::CognitoIdentityProvider::Converters::CIMDCacheActionType, required: true

    define_shape_methods
  end

  class UpdateClientMetadataURLStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents the request to update the device status.
  class UpdateDeviceStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # **Required.**
    # The device key of the device you want to update, for example
    # `us-west-2_a1b2c3d4-5678-90ab-cdef-EXAMPLE11111`.
    member device_key : ::String, "DeviceKey", required: true

    # To enable device authentication with the specified device, set to
    # `remembered`.To disable, set to `not_remembered`.
    member device_remembered_status : (AWS::CognitoIdentityProvider::DeviceRememberedStatusType | ::String), "DeviceRememberedStatus", converter: AWS::CognitoIdentityProvider::Converters::DeviceRememberedStatusType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", device_key="
      @device_key.inspect(io)
      io << ", device_remembered_status="
      @device_remembered_status.inspect(io)
      io << ">"
    end
  end

  # The response to the request to update the device status.
  class UpdateDeviceStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the group that you want to update.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The ID of the user pool that contains the group you want to update.
    member user_pool_id : ::String, "UserPoolId", required: true

    # A new description of the existing group.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of an IAM role that you want to
    # associate with the group. The role assignment contributes to the
    # `cognito:roles` and `cognito:preferred_role` claims in group members'
    # tokens.
    member role_arn : ::String, "RoleArn"

    # A non-negative integer value that specifies the precedence of this
    # group relative to the other groups that a user can belong to in the
    # user pool. Zero is the highest precedence value. Groups with lower
    # `Precedence` values take precedence over groups with higher or null
    # `Precedence` values. If a user belongs to two or more groups, it is
    # the group with the lowest precedence value whose role ARN is given in
    # the user's tokens for the `cognito:roles` and `cognito:preferred_role`
    # claims.
    #
    # Two groups can have the same `Precedence` value. If this happens,
    # neither group takes precedence over the other. If two groups with the
    # same `Precedence` have the same role ARN, that role is used in the
    # `cognito:preferred_role` claim in tokens for users in each group. If
    # the two groups have different role ARNs, the `cognito:preferred_role`
    # claim isn't set in users' tokens.
    #
    # The default `Precedence` value is null. The maximum `Precedence` value
    # is `2^31-1`.
    member precedence : ::Int32, "Precedence"

    define_shape_methods
  end

  class UpdateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the updated details of the group, including precedence, IAM
    # role, and description.
    member group : AWS::CognitoIdentityProvider::GroupType, "Group"

    define_shape_methods
  end

  class UpdateIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Id of the user pool where you want to update your IdP.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The name of the IdP that you want to update. You can pass the identity
    # provider name in the `identity_provider` query parameter of requests
    # to the [Authorize
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/authorization-endpoint.html)
    # to silently redirect to sign-in with the associated IdP.
    member provider_name : ::String, "ProviderName", required: true

    # The scopes, URLs, and identifiers for your external identity provider.
    # The following examples describe the provider detail keys for each IdP
    # type. These values and their schema are subject to change. Social IdP
    # `authorize_scopes` values must match the values listed here.
    #
    # OpenID Connect (OIDC)
    #
    # Amazon Cognito accepts the following elements when it can't discover
    # endpoint URLs from `oidc_issuer`: `attributes_url`, `authorize_url`,
    # `jwks_uri`, `token_url`.
    #
    # Create or update request: `"ProviderDetails": {
    # "attributes_request_method": "GET", "attributes_url":
    # "https://auth.example.com/userInfo", "authorize_scopes": "openid
    # profile email", "authorize_url": "https://auth.example.com/authorize",
    # "client_id": "1example23456789", "client_secret":
    # "provider-app-client-secret", "jwks_uri":
    # "https://auth.example.com/.well-known/jwks.json", "oidc_issuer":
    # "https://auth.example.com", "token_url": "https://example.com/token"
    # }`
    #
    # Describe response: `"ProviderDetails": { "attributes_request_method":
    # "GET", "attributes_url": "https://auth.example.com/userInfo",
    # "attributes_url_add_attributes": "false", "authorize_scopes": "openid
    # profile email", "authorize_url": "https://auth.example.com/authorize",
    # "client_id": "1example23456789", "client_secret":
    # "provider-app-client-secret", "jwks_uri":
    # "https://auth.example.com/.well-known/jwks.json", "oidc_issuer":
    # "https://auth.example.com", "token_url": "https://example.com/token"
    # }`
    #
    # SAML
    #
    # Create or update request with Metadata URL: `"ProviderDetails": {
    # "IDPInit": "true", "IDPSignout": "true", "EncryptedResponses" :
    # "true", "MetadataURL": "https://auth.example.com/sso/saml/metadata",
    # "RequestSigningAlgorithm": "rsa-sha256" }`
    #
    # Create or update request with Metadata file: `"ProviderDetails": {
    # "IDPInit": "true", "IDPSignout": "true", "EncryptedResponses" :
    # "true", "MetadataFile": "[metadata XML]", "RequestSigningAlgorithm":
    # "rsa-sha256" }`
    #
    # The value of `MetadataFile` must be the plaintext metadata document
    # with all quote (") characters escaped by backslashes.
    #
    # Describe response: `"ProviderDetails": { "IDPInit": "true",
    # "IDPSignout": "true", "EncryptedResponses" : "true",
    # "ActiveEncryptionCertificate": "[certificate]", "MetadataURL":
    # "https://auth.example.com/sso/saml/metadata",
    # "RequestSigningAlgorithm": "rsa-sha256", "SLORedirectBindingURI":
    # "https://auth.example.com/slo/saml", "SSORedirectBindingURI":
    # "https://auth.example.com/sso/saml" }`
    #
    # LoginWithAmazon
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "profile postal_code", "client_id":
    # "amzn1.application-oa2-client.1example23456789", "client_secret":
    # "provider-app-client-secret"`
    #
    # Describe response: `"ProviderDetails": { "attributes_url":
    # "https://api.amazon.com/user/profile",
    # "attributes_url_add_attributes": "false", "authorize_scopes": "profile
    # postal_code", "authorize_url": "https://www.amazon.com/ap/oa",
    # "client_id": "amzn1.application-oa2-client.1example23456789",
    # "client_secret": "provider-app-client-secret", "token_request_method":
    # "POST", "token_url": "https://api.amazon.com/auth/o2/token" }`
    #
    # Google
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "email profile openid", "client_id":
    # "1example23456789.apps.googleusercontent.com", "client_secret":
    # "provider-app-client-secret" }`
    #
    # Describe response: `"ProviderDetails": { "attributes_url":
    # "https://people.googleapis.com/v1/people/me?personFields=",
    # "attributes_url_add_attributes": "true", "authorize_scopes": "email
    # profile openid", "authorize_url":
    # "https://accounts.google.com/o/oauth2/v2/auth", "client_id":
    # "1example23456789.apps.googleusercontent.com", "client_secret":
    # "provider-app-client-secret", "oidc_issuer":
    # "https://accounts.google.com", "token_request_method": "POST",
    # "token_url": "https://www.googleapis.com/oauth2/v4/token" }`
    #
    # SignInWithApple
    #
    # Create or update request: `"ProviderDetails": { "authorize_scopes":
    # "email name", "client_id": "com.example.cognito", "private_key":
    # "1EXAMPLE", "key_id": "2EXAMPLE", "team_id": "3EXAMPLE" }`
    #
    # Describe response: `"ProviderDetails": {
    # "attributes_url_add_attributes": "false", "authorize_scopes": "email
    # name", "authorize_url": "https://appleid.apple.com/auth/authorize",
    # "client_id": "com.example.cognito", "key_id": "1EXAMPLE",
    # "oidc_issuer": "https://appleid.apple.com", "team_id": "2EXAMPLE",
    # "token_request_method": "POST", "token_url":
    # "https://appleid.apple.com/auth/token" }`
    #
    # Facebook
    #
    # Create or update request: `"ProviderDetails": { "api_version":
    # "v17.0", "authorize_scopes": "public_profile, email", "client_id":
    # "1example23456789", "client_secret": "provider-app-client-secret" }`
    #
    # Describe response: `"ProviderDetails": { "api_version": "v17.0",
    # "attributes_url": "https://graph.facebook.com/v17.0/me?fields=",
    # "attributes_url_add_attributes": "true", "authorize_scopes":
    # "public_profile, email", "authorize_url":
    # "https://www.facebook.com/v17.0/dialog/oauth", "client_id":
    # "1example23456789", "client_secret": "provider-app-client-secret",
    # "token_request_method": "GET", "token_url":
    # "https://graph.facebook.com/v17.0/oauth/access_token" }`
    member provider_details : ::Hash(::String, ::String), "ProviderDetails"

    # A mapping of IdP attributes to standard and custom user pool
    # attributes. Specify a user pool attribute as the key of the key-value
    # pair, and the IdP attribute claim name as the value.
    member attribute_mapping : ::Hash(::String, ::String), "AttributeMapping"

    # An array of IdP identifiers, for example `"IdPIdentifiers": [ "MyIdP",
    # "MyIdP2" ]`. Identifiers are friendly names that you can pass in the
    # `idp_identifier` query parameter of requests to the [Authorize
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/authorization-endpoint.html)
    # to silently redirect to sign-in with the associated IdP. Identifiers
    # in a domain format also enable the use of [email-address matching with
    # SAML
    # providers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managing-saml-idp-naming.html).
    member idp_identifiers : ::Array(::String), "IdpIdentifiers"

    # A mapping between the authentication context class reference (ACR)
    # levels of your user pool and the ACR values of the external OpenID
    # Connect (OIDC) identity provider (IdP). This mapping has the same
    # behavior as it does when you create an identity provider. Only OIDC
    # IdPs support ACR mapping.
    #
    # Setting `AcrMapping` is available in all feature plans. It isn't
    # restricted to the Essentials or Plus feature plan.
    member acr_mapping : ::Hash(::String, ::String), "AcrMapping"

    define_shape_methods
  end

  class UpdateIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identity provider details.
    member identity_provider : AWS::CognitoIdentityProvider::IdentityProviderType, "IdentityProvider", required: true

    define_shape_methods
  end

  class UpdateManagedLoginBrandingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool that contains the managed login branding style
    # that you want to update.
    member user_pool_id : ::String, "UserPoolId"

    # The ID of the managed login branding style that you want to update.
    member managed_login_branding_id : ::String, "ManagedLoginBrandingId"

    # The new friendly name that you want to apply to the requested branding
    # style. Amazon Cognito returns this name in responses and displays it
    # in the branding editor.
    member managed_login_branding_name : ::String, "ManagedLoginBrandingName"

    # When `true`, applies the default branding style options. This option
    # reverts to default style options that are managed by Amazon Cognito.
    # You can modify them later in the branding editor.
    #
    # When you specify `true` for this option, you must also omit values for
    # `Settings` and `Assets` in the request.
    member use_cognito_provided_values : ::Bool, "UseCognitoProvidedValues"

    # A JSON file, encoded as a `Document` type, with the the settings that
    # you want to apply to your style.
    #
    # The following components are not currently implemented and reserved
    # for future use:
    #
    # - `signUp`
    # - `instructions`
    # - `sessionTimerDisplay`
    # - `languageSelector` (for localization, see [Managed login
    #   localization)](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-localization)
    member settings : ::AWS::Document, "Settings"

    # An array of image files that you want to apply to roles like
    # backgrounds, logos, and icons. Each object must also indicate whether
    # it is for dark mode, light mode, or browser-adaptive mode.
    member assets : ::Array(AWS::CognitoIdentityProvider::AssetType), "Assets"

    define_shape_methods
  end

  class UpdateManagedLoginBrandingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the branding style that you updated.
    member managed_login_branding : AWS::CognitoIdentityProvider::ManagedLoginBrandingType, "ManagedLoginBranding"

    define_shape_methods
  end

  class UpdateProvisionedLimitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The limit to update. Specify the limit class and the attributes that
    # identify the limit.
    member limit_definition : AWS::CognitoIdentityProvider::LimitDefinitionType, "LimitDefinition", required: true

    # **Required.**
    # The provisioned rate to set, in requests per second (RPS).
    member requested_limit_value : ::Int32, "RequestedLimitValue", required: true

    define_shape_methods
  end

  class UpdateProvisionedLimitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated provisioned and default limit values.
    member limit : AWS::CognitoIdentityProvider::LimitType, "Limit", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::UpdateReplicaStatusType, UpdateReplicaStatusType,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  class UpdateResourceServerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the resource server that you
    # want to update.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # A unique resource server identifier for the resource server. The
    # identifier can be an API friendly name like `solar-system-data`. You
    # can also set an API URL like
    # `https://solar-system-data-api.example.com` as your identifier.
    #
    # Amazon Cognito represents scopes in the access token in the format
    # `$resource-server-identifier/$scope`. Longer scope-identifier strings
    # increase the size of your access tokens.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The updated name of the resource server.
    member name : ::String, "Name", required: true

    # An array of updated custom scope names and descriptions that you want
    # to associate with your resource server.
    member scopes : ::Array(AWS::CognitoIdentityProvider::ResourceServerScopeType), "Scopes"

    define_shape_methods
  end

  class UpdateResourceServerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated details of the requested resource server.
    member resource_server : AWS::CognitoIdentityProvider::ResourceServerType, "ResourceServer", required: true

    define_shape_methods
  end

  class UpdateTermsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the terms document that you want to update.
    member terms_id : ::String, "TermsId", required: true

    # **Required.**
    # The ID of the user pool that contains the terms that you want to
    # update.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The new name that you want to apply to the requested terms documents.
    # You can't rename terms documents that more than one app client
    # displays.
    member terms_name : ::String, "TermsName"

    # This parameter is reserved for future use and currently accepts only
    # one value.
    member terms_source : (AWS::CognitoIdentityProvider::TermsSourceType | ::String), "TermsSource", converter: AWS::CognitoIdentityProvider::Converters::TermsSourceType

    # This parameter is reserved for future use and currently accepts only
    # one value.
    member enforcement : (AWS::CognitoIdentityProvider::TermsEnforcementType | ::String), "Enforcement", converter: AWS::CognitoIdentityProvider::Converters::TermsEnforcementType

    # A map of URLs to languages. For each localized language that will view
    # the requested `TermsName`, assign a URL. A selection of
    # `cognito:default` displays for all languages that don't have a
    # language-specific URL.
    #
    # For example, `"cognito:default": "https://terms.example.com",
    # "cognito:spanish": "https://terms.example.com/es"`.
    member links : ::Hash(::String, ::String), "Links"

    define_shape_methods
  end

  class UpdateTermsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the updates to your terms documents.
    member terms : AWS::CognitoIdentityProvider::TermsType, "Terms"

    define_shape_methods
  end

  # Represents the request to update user attributes.
  class UpdateUserAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of name-value pairs representing user attributes.
    #
    # For custom attributes, you must add a `custom:` prefix to the
    # attribute name.
    #
    # If you have set an attribute to require verification before Amazon
    # Cognito updates its value, this request doesn’t immediately update
    # the value of that attribute. After your user receives and responds to
    # a verification message to verify the new value, Amazon Cognito updates
    # the attribute value. Your user can sign in and receive messages with
    # the original attribute value until they verify the new value.
    member user_attributes : ::Array(AWS::CognitoIdentityProvider::AttributeType), "UserAttributes", required: true

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # A map of custom key-value pairs that you can provide as input for any
    # custom workflows that this action triggers. You create custom
    # workflows by assigning Lambda functions to user pool triggers.
    #
    # When Amazon Cognito invokes any of these functions, it passes a JSON
    # payload, which the function receives as input. This payload contains a
    # `clientMetadata` attribute that provides the data that you assigned to
    # the ClientMetadata parameter in your request. In your function code,
    # you can process the `clientMetadata` value to enhance your workflow
    # for your specific needs.
    #
    # To review the Lambda trigger types that Amazon Cognito invokes at
    # runtime with API requests, see [Connecting API actions to Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-working-with-lambda-triggers.html#lambda-triggers-by-event)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # When you use the `ClientMetadata` parameter, note that Amazon Cognito
    # won't do the following:
    #
    # - Store the `ClientMetadata` value. This data is available only to
    #   Lambda triggers that are assigned to a user pool to support custom
    #   workflows. If your user pool configuration doesn't include triggers,
    #   the `ClientMetadata` parameter serves no purpose.
    # - Validate the `ClientMetadata` value.
    # - Encrypt the `ClientMetadata` value. Don't send sensitive information
    #   in this parameter.
    member client_metadata : ::Hash(::String, ::String), "ClientMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_attributes="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", client_metadata="
      @client_metadata.inspect(io)
      io << ">"
    end
  end

  # Represents the response from the server for the request to update user
  # attributes.
  class UpdateUserAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When the attribute-update request includes an email address or phone
    # number attribute, Amazon Cognito sends a message to users with a code
    # that confirms ownership of the new value that they entered. The
    # `CodeDeliveryDetails` object is information about the delivery
    # destination for that link or code. This behavior happens in user pools
    # configured to automatically verify changes to those attributes. For
    # more information, see [Verifying when users change their email or
    # phone
    # number](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#verifying-when-users-change-their-email-or-phone-number).
    member code_delivery_details_list : ::Array(AWS::CognitoIdentityProvider::CodeDeliveryDetailsType), "CodeDeliveryDetailsList"

    define_shape_methods
  end

  # Represents the request to update the user pool client.
  class UpdateUserPoolClientRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool where you want to update the app client.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The ID of the app client that you want to update.
    member client_id : ::String, "ClientId", required: true

    # A friendly name for the app client.
    member client_name : ::String, "ClientName"

    # The refresh token time limit. After this limit expires, your user
    # can't use their refresh token. To specify the time unit for
    # `RefreshTokenValidity` as `seconds`, `minutes`, `hours`, or `days`,
    # set a `TokenValidityUnits` value in your API request.
    #
    # For example, when you set `RefreshTokenValidity` as `10` and
    # `TokenValidityUnits` as `days`, your user can refresh their session
    # and retrieve new access and ID tokens for 10 days.
    #
    # The default time unit for `RefreshTokenValidity` in an API request is
    # days. You can't set `RefreshTokenValidity` to 0. If you do, Amazon
    # Cognito overrides the value with the default value of 30 days. *Valid
    # range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your refresh tokens are valid for 30 days.
    member refresh_token_validity : ::Int32, "RefreshTokenValidity"

    # The access token time limit. After this limit expires, your user can't
    # use their access token. To specify the time unit for
    # `AccessTokenValidity` as `seconds`, `minutes`, `hours`, or `days`, set
    # a `TokenValidityUnits` value in your API request.
    #
    # For example, when you set `AccessTokenValidity` to `10` and
    # `TokenValidityUnits` to `hours`, your user can authorize access with
    # their access token for 10 hours.
    #
    # The default time unit for `AccessTokenValidity` in an API request is
    # hours. *Valid range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your access tokens are valid for one hour.
    member access_token_validity : ::Int32, "AccessTokenValidity"

    # The ID token time limit. After this limit expires, your user can't use
    # their ID token. To specify the time unit for `IdTokenValidity` as
    # `seconds`, `minutes`, `hours`, or `days`, set a `TokenValidityUnits`
    # value in your API request.
    #
    # For example, when you set `IdTokenValidity` as `10` and
    # `TokenValidityUnits` as `hours`, your user can authenticate their
    # session with their ID token for 10 hours.
    #
    # The default time unit for `IdTokenValidity` in an API request is
    # hours. *Valid range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your ID tokens are valid for one hour.
    member id_token_validity : ::Int32, "IdTokenValidity"

    # The units that validity times are represented in. The default unit for
    # refresh tokens is days, and the default for ID and access tokens are
    # hours.
    member token_validity_units : AWS::CognitoIdentityProvider::TokenValidityUnitsType, "TokenValidityUnits"

    # The list of user attributes that you want your app client to have read
    # access to. After your user authenticates in your app, their access
    # token authorizes them to read their own attribute value for any
    # attribute in this list.
    #
    # When you don't specify the `ReadAttributes` for your app client, your
    # app can read the values of `email_verified`, `phone_number_verified`,
    # and the standard attributes of your user pool. When your user pool app
    # client has read access to these default attributes, `ReadAttributes`
    # doesn't return any information. Amazon Cognito only populates
    # `ReadAttributes` in the API response if you have specified your own
    # custom set of read attributes.
    member read_attributes : ::Array(::String), "ReadAttributes"

    # The list of user attributes that you want your app client to have
    # write access to. After your user authenticates in your app, their
    # access token authorizes them to set or modify their own attribute
    # value for any attribute in this list.
    #
    # When you don't specify the `WriteAttributes` for your app client, your
    # app can write the values of all standard and custom attributes of your
    # user pool. When your user pool has write access to these default
    # attributes, `WriteAttributes` doesn't return any information. Amazon
    # Cognito only populates `WriteAttributes` in the API response if you
    # have specified your own custom set of write attributes.
    #
    # User attributes are shared by all app clients in a user pool. A value
    # that a user writes through one app client appears in the tokens that
    # every app client issues for that user. If you use an attribute for
    # authorization decisions, for example as a principal tag in an identity
    # pool, remove that attribute from the `WriteAttributes` of every app
    # client in your user pool. For more information, see [Using attributes
    # for access
    # control](https://docs.aws.amazon.com/cognito/latest/developerguide/attributes-for-access-control.html).
    #
    # If your app client allows users to sign in through an IdP, this array
    # must include all attributes that you have mapped to IdP attributes.
    # Amazon Cognito updates mapped attributes when users sign in to your
    # application through an IdP. If your app client does not have write
    # access to a mapped attribute, Amazon Cognito throws an error when it
    # tries to update the attribute. For more information, see [Specifying
    # IdP Attribute Mappings for Your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-specifying-attribute-mapping.html).
    member write_attributes : ::Array(::String), "WriteAttributes"

    # The [authentication
    # flows](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-authentication-flow-methods.html)
    # that you want your user pool client to support. For each app client in
    # your user pool, you can sign in your users with any combination of one
    # or more flows, including with a user name and Secure Remote Password
    # (SRP), a user name and password, or a custom authentication process
    # that you define with Lambda functions.
    #
    # **Note:**
    #
    # If you don't specify a value for `ExplicitAuthFlows`, your app client
    # supports `ALLOW_REFRESH_TOKEN_AUTH`, `ALLOW_USER_SRP_AUTH`, and
    # `ALLOW_CUSTOM_AUTH`.
    #
    # The values for authentication flow options include the following.
    #
    # - `ALLOW_USER_AUTH`: Enable selection-based sign-in with `USER_AUTH`.
    #   This setting covers username-password, secure remote password (SRP),
    #   passwordless, and passkey authentication. This authentiation flow
    #   can do username-password and SRP authentication without other
    #   `ExplicitAuthFlows` permitting them. For example users can complete
    #   an SRP challenge through `USER_AUTH` without the flow
    #   `USER_SRP_AUTH` being active for the app client. This flow doesn't
    #   include `CUSTOM_AUTH`. To activate this setting, your user pool must
    #   be in the [Essentials
    #   tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    #   or higher.
    # - `ALLOW_ADMIN_USER_PASSWORD_AUTH`: Enable admin based user password
    #   authentication flow `ADMIN_USER_PASSWORD_AUTH`. This setting
    #   replaces the `ADMIN_NO_SRP_AUTH` setting. With this authentication
    #   flow, your app passes a user name and password to Amazon Cognito in
    #   the request, instead of using the Secure Remote Password (SRP)
    #   protocol to securely transmit the password.
    # - `ALLOW_CUSTOM_AUTH`: Enable Lambda trigger based authentication.
    # - `ALLOW_USER_PASSWORD_AUTH`: Enable user password-based
    #   authentication. In this flow, Amazon Cognito receives the password
    #   in the request instead of using the SRP protocol to verify
    #   passwords.
    # - `ALLOW_USER_SRP_AUTH`: Enable SRP-based authentication.
    # - `ALLOW_REFRESH_TOKEN_AUTH`: Enable authflow to refresh tokens.
    # - `ALLOW_TOKEN_EXCHANGE_IMPERSONATION` – Use this flow to request
    #   `GetDerivedToken` token exchanges without an `ActorToken`. The
    #   issued token represents the subject user directly.
    # - `ALLOW_TOKEN_EXCHANGE_DELEGATION` – Use this flow to request
    #   `GetDerivedToken` token exchanges that include an `ActorToken`. The
    #   issued token carries an `act` claim that identifies the intermediary
    #   acting on the behalf of the subject.
    #
    # In some environments, you will see the values `ADMIN_NO_SRP_AUTH`,
    # `CUSTOM_AUTH_FLOW_ONLY`, or `USER_PASSWORD_AUTH`. You can't assign
    # these legacy `ExplicitAuthFlows` values to user pool clients at the
    # same time as values that begin with `ALLOW_`, like
    # `ALLOW_USER_SRP_AUTH`.
    member explicit_auth_flows : ::Array((AWS::CognitoIdentityProvider::ExplicitAuthFlowsType | ::String)), "ExplicitAuthFlows", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::ExplicitAuthFlowsType)

    # A list of provider names for the identity providers (IdPs) that are
    # supported on this client. The following are supported: `COGNITO`,
    # `Facebook`, `Google`, `SignInWithApple`, and `LoginWithAmazon`. You
    # can also specify the names that you configured for the SAML and OIDC
    # IdPs in your user pool, for example `MySAMLIdP` or `MyOIDCIdP`.
    #
    # This parameter sets the IdPs that [managed
    # login](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html)
    # will display on the login page for your app client. The removal of
    # `COGNITO` from this list doesn't prevent authentication operations for
    # local users with the user pools API in an Amazon Web Services SDK. The
    # only way to prevent SDK-based authentication is to block access with a
    # [WAF
    # rule](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-waf.html).
    member supported_identity_providers : ::Array(::String), "SupportedIdentityProviders"

    # A list of allowed redirect, or callback, URLs for managed login
    # authentication. These URLs are the paths where you want to send your
    # users' browsers after they complete authentication with managed login
    # or a third-party IdP. Typically, callback URLs are the home of an
    # application that uses OAuth or OIDC libraries to process
    # authentication outcomes.
    #
    # A redirect URI must meet the following requirements:
    #
    # - Be an absolute URI.
    # - Be registered with the authorization server. Amazon Cognito doesn't
    #   accept authorization requests with `redirect_uri` values that aren't
    #   in the list of `CallbackURLs` that you provide in this parameter.
    # - Not include a fragment component.
    #
    # See [OAuth 2.0 - Redirection
    # Endpoint](https://tools.ietf.org/html/rfc6749#section-3.1.2).
    #
    # Amazon Cognito requires HTTPS over HTTP except for http://localhost
    # for testing purposes only.
    #
    # App callback URLs such as `myapp://example` are also supported.
    member callback_ur_ls : ::Array(::String), "CallbackURLs"

    # A list of allowed logout URLs for managed login authentication. When
    # you pass `logout_uri` and `client_id` parameters to `/logout`, Amazon
    # Cognito signs out your user and redirects them to the logout URL. This
    # parameter describes the URLs that you want to be the permitted targets
    # of `logout_uri`. A typical use of these URLs is when a user selects
    # "Sign out" and you redirect them to your public homepage. For more
    # information, see [Logout
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/logout-endpoint.html).
    member logout_ur_ls : ::Array(::String), "LogoutURLs"

    # The default redirect URI. In app clients with one assigned IdP,
    # replaces `redirect_uri` in authentication requests. Must be in the
    # `CallbackURLs` list.
    member default_redirect_uri : ::String, "DefaultRedirectURI"

    # The OAuth grant types that you want your app client to generate. To
    # create an app client that generates client credentials grants, you
    # must add `client_credentials` as the only allowed OAuth flow.
    #
    # code
    #
    # Use a code grant flow, which provides an authorization code as the
    # response. This code can be exchanged for access tokens with the
    # `/oauth2/token` endpoint.
    #
    # implicit
    #
    # Issue the access token (and, optionally, ID token, based on scopes)
    # directly to your user.
    #
    # client_credentials
    #
    # Issue the access token from the `/oauth2/token` endpoint directly to a
    # non-person user using a combination of the client ID and client
    # secret.
    member allowed_o_auth_flows : ::Array((AWS::CognitoIdentityProvider::OAuthFlowType | ::String)), "AllowedOAuthFlows", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::OAuthFlowType)

    # The OAuth, OpenID Connect (OIDC), and custom scopes that you want to
    # permit your app client to authorize access with. Scopes govern access
    # control to user pool self-service API operations, user data from the
    # `userInfo` endpoint, and third-party APIs. Scope values include
    # `phone`, `email`, `openid`, and `profile`. The
    # `aws.cognito.signin.user.admin` scope authorizes user self-service
    # operations. Custom scopes with resource servers authorize access to
    # external APIs.
    member allowed_o_auth_scopes : ::Array(::String), "AllowedOAuthScopes"

    # Set to `true` to use OAuth 2.0 authorization server features in your
    # app client.
    #
    # This parameter must have a value of `true` before you can configure
    # the following features in your app client.
    #
    # - `CallBackURLs`: Callback URLs.
    # - `LogoutURLs`: Sign-out redirect URLs.
    # - `AllowedOAuthScopes`: OAuth 2.0 scopes.
    # - `AllowedOAuthFlows`: Support for authorization code, implicit, and
    #   client credentials OAuth 2.0 grants.
    #
    # To use authorization server features, configure one of these features
    # in the Amazon Cognito console or set `AllowedOAuthFlowsUserPoolClient`
    # to `true` in a `CreateUserPoolClient` or `UpdateUserPoolClient` API
    # request. If you don't set a value for
    # `AllowedOAuthFlowsUserPoolClient` in a request with the CLI or SDKs,
    # it defaults to `false`. When `false`, only SDK-based API sign-in is
    # permitted.
    member allowed_o_auth_flows_user_pool_client : ::Bool, "AllowedOAuthFlowsUserPoolClient"

    # The user pool analytics configuration for collecting metrics and
    # sending them to your Amazon Pinpoint campaign.
    #
    # In Amazon Web Services Regions where Amazon Pinpoint isn't available,
    # user pools might not have access to analytics or might be configurable
    # with campaigns in the US East (N. Virginia) Region. For more
    # information, see [Using Amazon Pinpoint
    # analytics](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-pinpoint-integration.html).
    member analytics_configuration : AWS::CognitoIdentityProvider::AnalyticsConfigurationType, "AnalyticsConfiguration"

    # When `ENABLED`, suppresses messages that might indicate a valid user
    # exists when someone attempts sign-in. This parameters sets your
    # preference for the errors and responses that you want Amazon Cognito
    # APIs to return during authentication, account confirmation, and
    # password recovery when the user doesn't exist in the user pool. When
    # set to `ENABLED` and the user doesn't exist, authentication returns an
    # error indicating either the username or password was incorrect.
    # Account confirmation and password recovery return a response
    # indicating a code was sent to a simulated destination. When set to
    # `LEGACY`, those APIs return a `UserNotFoundException` exception if the
    # user doesn't exist in the user pool.
    #
    # Defaults to `LEGACY`.
    member prevent_user_existence_errors : (AWS::CognitoIdentityProvider::PreventUserExistenceErrorTypes | ::String), "PreventUserExistenceErrors", converter: AWS::CognitoIdentityProvider::Converters::PreventUserExistenceErrorTypes

    # Activates or deactivates [token
    # revocation](https://docs.aws.amazon.com/cognito/latest/developerguide/token-revocation.html)
    # in the target app client.
    member enable_token_revocation : ::Bool, "EnableTokenRevocation"

    # When `true`, your application can include additional `UserContextData`
    # in authentication requests. This data includes the IP address, and
    # contributes to analysis by threat protection features. For more
    # information about propagation of user context data, see [Adding
    # session data to API
    # requests](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-adaptive-authentication.html#user-pool-settings-adaptive-authentication-device-fingerprint).
    # If you don’t include this parameter, you can't send the source IP
    # address to Amazon Cognito threat protection features. You can only
    # activate `EnablePropagateAdditionalUserContextData` in an app client
    # that has a client secret.
    member enable_propagate_additional_user_context_data : ::Bool, "EnablePropagateAdditionalUserContextData"

    # Amazon Cognito creates a session token for each API request in an
    # authentication flow. `AuthSessionValidity` is the duration, in
    # minutes, of that session token. Your user pool native user must
    # respond to each authentication challenge before the session expires.
    member auth_session_validity : ::Int32, "AuthSessionValidity"

    # The configuration of your app client for refresh token rotation. When
    # enabled, your app client issues new ID, access, and refresh tokens
    # when users renew their sessions with refresh tokens. When disabled,
    # token refresh issues only ID and access tokens.
    member refresh_token_rotation : AWS::CognitoIdentityProvider::RefreshTokenRotationType, "RefreshTokenRotation"

    # Specifies whether Amazon Cognito stores and manages this app client's
    # secret in [Amazon Web Services Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/intro.html)
    # instead of returning the plaintext value. When you set this parameter
    # to `true`, the response returns `ClientSecretArn` instead of
    # `ClientSecret`. By default, Amazon Cognito rotates the secret every 7
    # days. You can change the rotation schedule in Secrets Manager.
    #
    # Set to `true` to migrate an existing generated secret into Secrets
    # Manager, or `false` to move it back to Amazon Cognito and delete the
    # Secrets Manager secret. If you omit this parameter, Amazon Cognito
    # doesn't change how it manages the existing secret. Applies only to app
    # clients that already have a generated secret.
    #
    # When you set it to `true`, Amazon Cognito starts managing the app
    # client's secret in Secrets Manager and rotates it right away. If the
    # app client has two secrets, that first rotation deletes the older one.
    #
    # **Important:**
    #
    # When you set this parameter to `false`, Amazon Cognito immediately and
    # permanently deletes the Secrets Manager secret. There's no recovery
    # window. Applications that read the secret from Secrets Manager can no
    # longer get it.
    member publish_secrets_in_aws_secrets_manager : ::Bool, "PublishSecretsInAWSSecretsManager"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", client_name="
      @client_name.inspect(io)
      io << ", refresh_token_validity="
      @refresh_token_validity.inspect(io)
      io << ", access_token_validity="
      @access_token_validity.inspect(io)
      io << ", id_token_validity="
      @id_token_validity.inspect(io)
      io << ", token_validity_units="
      @token_validity_units.inspect(io)
      io << ", read_attributes="
      @read_attributes.inspect(io)
      io << ", write_attributes="
      @write_attributes.inspect(io)
      io << ", explicit_auth_flows="
      @explicit_auth_flows.inspect(io)
      io << ", supported_identity_providers="
      @supported_identity_providers.inspect(io)
      io << ", callback_ur_ls="
      @callback_ur_ls.inspect(io)
      io << ", logout_ur_ls="
      @logout_ur_ls.inspect(io)
      io << ", default_redirect_uri="
      @default_redirect_uri.inspect(io)
      io << ", allowed_o_auth_flows="
      @allowed_o_auth_flows.inspect(io)
      io << ", allowed_o_auth_scopes="
      @allowed_o_auth_scopes.inspect(io)
      io << ", allowed_o_auth_flows_user_pool_client="
      @allowed_o_auth_flows_user_pool_client.inspect(io)
      io << ", analytics_configuration="
      @analytics_configuration.inspect(io)
      io << ", prevent_user_existence_errors="
      @prevent_user_existence_errors.inspect(io)
      io << ", enable_token_revocation="
      @enable_token_revocation.inspect(io)
      io << ", enable_propagate_additional_user_context_data="
      @enable_propagate_additional_user_context_data.inspect(io)
      io << ", auth_session_validity="
      @auth_session_validity.inspect(io)
      io << ", refresh_token_rotation="
      @refresh_token_rotation.inspect(io)
      io << ", publish_secrets_in_aws_secrets_manager="
      @publish_secrets_in_aws_secrets_manager.inspect(io)
      io << ">"
    end
  end

  # Represents the response from the server to the request to update the
  # user pool client.
  class UpdateUserPoolClientResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated details of your app client.
    member user_pool_client : AWS::CognitoIdentityProvider::UserPoolClientType, "UserPoolClient"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_client="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The UpdateUserPoolDomain request input.
  class UpdateUserPoolDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain that you want to update. For custom domains,
    # this is the fully-qualified domain name, for example
    # `auth.example.com`. For prefix domains, this is the prefix alone, such
    # as `myprefix`.
    member domain : ::String, "Domain", required: true

    # **Required.**
    # The ID of the user pool that is associated with the domain you're
    # updating.
    member user_pool_id : ::String, "UserPoolId", required: true

    # A version number that indicates the state of managed login for your
    # domain. Version `1` is hosted UI (classic). Version `2` is the newer
    # managed login with the branding editor. For more information, see
    # [Managed
    # login](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html).
    member managed_login_version : ::Int32, "ManagedLoginVersion"

    # The configuration for a custom domain that hosts managed login for
    # your application. In an `UpdateUserPoolDomain` request, this parameter
    # specifies an SSL certificate for the managed login hosted webserver.
    # The certificate must be an ACM ARN in `us-east-1`.
    #
    # When you create a custom domain, the passkey RP ID defaults to the
    # custom domain. If you had a prefix domain active, this will cause
    # passkey integration for your prefix domain to stop working due to a
    # mismatch in RP ID. To keep the prefix domain passkey integration
    # working, you can explicitly set RP ID to the prefix domain.
    member custom_domain_config : AWS::CognitoIdentityProvider::CustomDomainConfigType, "CustomDomainConfig"

    # The routing configuration for the user pool domain. Specifies failover
    # settings for multi-region deployments.
    member routing : AWS::CognitoIdentityProvider::RoutingType, "Routing"

    define_shape_methods
  end

  # The UpdateUserPoolDomain response output.
  class UpdateUserPoolDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A version number that indicates the state of managed login for your
    # domain. Version `1` is hosted UI (classic). Version `2` is the newer
    # managed login with the branding editor. For more information, see
    # [Managed
    # login](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html).
    member managed_login_version : ::Int32, "ManagedLoginVersion"

    # The fully-qualified domain name (FQDN) of the Amazon CloudFront
    # distribution that hosts your managed login or classic hosted UI pages.
    # You domain-name authority must have an alias record that points
    # requests for your custom domain to this FQDN. Amazon Cognito returns
    # this value if you set a custom domain with `CustomDomainConfig`. If
    # you set an Amazon Cognito prefix domain, this operation returns a
    # blank response.
    member cloud_front_domain : ::String, "CloudFrontDomain"

    # The updated routing configuration for the user pool domain.
    member routing : AWS::CognitoIdentityProvider::RoutingType, "Routing"

    define_shape_methods
  end

  class UpdateUserPoolReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool that contains the replica to update.
    member user_pool_id : ::String, "UserPoolId", required: true

    # **Required.**
    # The Amazon Web Services Region of the replica to update.
    member region_name : ::String, "RegionName", required: true

    # **Required.**
    # The status to set for the replica. Valid values are ACTIVE and
    # INACTIVE.
    member status : (AWS::CognitoIdentityProvider::UpdateReplicaStatusType | ::String), "Status", converter: AWS::CognitoIdentityProvider::Converters::UpdateReplicaStatusType, required: true

    define_shape_methods
  end

  class UpdateUserPoolReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the updated user pool replica.
    member user_pool_replica : AWS::CognitoIdentityProvider::UserPoolReplicaType, "UserPoolReplica"

    define_shape_methods
  end

  # Represents the request to update the user pool.
  class UpdateUserPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the user pool you want to update.
    member user_pool_id : ::String, "UserPoolId", required: true

    # The password policy and sign-in policy in the user pool. The password
    # policy sets options like password complexity requirements and password
    # history. The sign-in policy sets the options available to applications
    # in [choice-based
    # authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication-flows-selection-sdk.html#authentication-flows-selection-choice).
    member policies : AWS::CognitoIdentityProvider::UserPoolPolicyType, "Policies"

    # When active, `DeletionProtection` prevents accidental deletion of your
    # user pool. Before you can delete a user pool that you have protected
    # against deletion, you must deactivate this feature.
    #
    # When you try to delete a protected user pool in a `DeleteUserPool` API
    # request, Amazon Cognito returns an `InvalidParameterException` error.
    # To delete a protected user pool, send a new `DeleteUserPool` request
    # after you deactivate deletion protection in an `UpdateUserPool` API
    # request.
    member deletion_protection : (AWS::CognitoIdentityProvider::DeletionProtectionType | ::String), "DeletionProtection", converter: AWS::CognitoIdentityProvider::Converters::DeletionProtectionType

    # A collection of user pool Lambda triggers. Amazon Cognito invokes
    # triggers at several possible stages of authentication operations.
    # Triggers can modify the outcome of the operations that invoked them.
    member lambda_config : AWS::CognitoIdentityProvider::LambdaConfigType, "LambdaConfig"

    # The attributes that you want your user pool to automatically verify.
    # Possible values: **email**, **phone_number**. For more information see
    # [Verifying contact information at
    # sign-up](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#allowing-users-to-sign-up-and-confirm-themselves).
    member auto_verified_attributes : ::Array((AWS::CognitoIdentityProvider::VerifiedAttributeType | ::String)), "AutoVerifiedAttributes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::VerifiedAttributeType)

    # This parameter is no longer used.
    member sms_verification_message : ::String, "SmsVerificationMessage"

    # This parameter is no longer used.
    member email_verification_message : ::String, "EmailVerificationMessage"

    # This parameter is no longer used.
    member email_verification_subject : ::String, "EmailVerificationSubject"

    # The template for the verification message that your user pool delivers
    # to users who set an email address or phone number attribute.
    #
    # Set the email message type that corresponds to your
    # `DefaultEmailOption` selection. For `CONFIRM_WITH_LINK`, specify an
    # `EmailMessageByLink` and leave `EmailMessage` blank. For
    # `CONFIRM_WITH_CODE`, specify an `EmailMessage` and leave
    # `EmailMessageByLink` blank. When you supply both parameters with
    # either choice, Amazon Cognito returns an error.
    member verification_message_template : AWS::CognitoIdentityProvider::VerificationMessageTemplateType, "VerificationMessageTemplate"

    # The contents of the SMS message that your user pool sends to users in
    # SMS authentication.
    member sms_authentication_message : ::String, "SmsAuthenticationMessage"

    # The settings for updates to user attributes. These settings include
    # the property `AttributesRequireVerificationBeforeUpdate`, a user-pool
    # setting that tells Amazon Cognito how to handle changes to the value
    # of your users' email address and phone number attributes. For more
    # information, see [Verifying updates to email addresses and phone
    # numbers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-email-phone-verification.html#user-pool-settings-verifications-verify-attribute-updates).
    member user_attribute_update_settings : AWS::CognitoIdentityProvider::UserAttributeUpdateSettingsType, "UserAttributeUpdateSettings"

    # Sets multi-factor authentication (MFA) to be on, off, or optional.
    # When `ON`, all users must set up MFA before they can sign in. When
    # `OPTIONAL`, your application must make a client-side determination of
    # whether a user wants to register an MFA device. For user pools with
    # adaptive authentication with threat protection, choose `OPTIONAL`.
    #
    # When `MfaConfiguration` is `OPTIONAL`, managed login doesn't
    # automatically prompt users to set up MFA. Amazon Cognito generates MFA
    # prompts in API responses and in managed login for users who have
    # chosen and configured a preferred MFA factor.
    member mfa_configuration : (AWS::CognitoIdentityProvider::UserPoolMfaType | ::String), "MfaConfiguration", converter: AWS::CognitoIdentityProvider::Converters::UserPoolMfaType

    # The device-remembering configuration for a user pool. Device
    # remembering or device tracking is a "Remember me on this device"
    # option for user pools that perform authentication with the device key
    # of a trusted device in the back end, instead of a user-provided MFA
    # code. For more information about device authentication, see [Working
    # with user devices in your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    # A null value indicates that you have deactivated device remembering in
    # your user pool.
    #
    # **Note:**
    #
    # When you provide a value for any `DeviceConfiguration` field, you
    # activate the Amazon Cognito device-remembering feature. For more
    # information, see [Working with
    # devices](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    member device_configuration : AWS::CognitoIdentityProvider::DeviceConfigurationType, "DeviceConfiguration"

    # The email configuration of your user pool. The email configuration
    # type sets your preferred sending method, Amazon Web Services Region,
    # and sender for email invitation and verification messages from your
    # user pool.
    member email_configuration : AWS::CognitoIdentityProvider::EmailConfigurationType, "EmailConfiguration"

    # The SMS configuration with the settings for your Amazon Cognito user
    # pool to send SMS message with Amazon Simple Notification Service. To
    # send SMS messages with Amazon SNS in the Amazon Web Services Region
    # that you want, the Amazon Cognito user pool uses an Identity and
    # Access Management (IAM) role in your Amazon Web Services account. For
    # more information see [SMS message
    # settings](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html).
    member sms_configuration : AWS::CognitoIdentityProvider::SmsConfigurationType, "SmsConfiguration"

    # The tag keys and values to assign to the user pool. A tag is a label
    # that you can use to categorize and manage user pools in different
    # ways, such as by purpose, owner, environment, or other criteria.
    member user_pool_tags : ::Hash(::String, ::String), "UserPoolTags"

    # The configuration for administrative creation of users. Includes the
    # template for the invitation message for new users, the duration of
    # temporary passwords, and permitting self-service sign-up.
    member admin_create_user_config : AWS::CognitoIdentityProvider::AdminCreateUserConfigType, "AdminCreateUserConfig"

    # Contains settings for activation of threat protection, including the
    # operating mode and additional authentication types. To log user
    # security information but take no action, set to `AUDIT`. To configure
    # automatic security responses to potentially unwanted traffic to your
    # user pool, set to `ENFORCED`.
    #
    # For more information, see [Adding advanced security to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-advanced-security.html).
    # To activate this setting, your user pool must be on the [Plus
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
    member user_pool_add_ons : AWS::CognitoIdentityProvider::UserPoolAddOnsType, "UserPoolAddOns"

    # The dynamic client registration configuration for the user pool. With
    # dynamic client registration, applications can register their own app
    # clients at runtime through the registration endpoint of your user pool
    # domain. To activate this setting, your user pool must be in the
    # [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    #
    # If you omit this parameter, Amazon Cognito keeps the existing
    # configuration. If you include it, Amazon Cognito replaces the existing
    # configuration with the one that you provide. Members that you omit
    # revert to their default values, and an omitted `EnableStatus` turns
    # dynamic client registration on.
    #
    # To change the feature plan of the user pool to Lite, you must also set
    # `EnableStatus` to `Disabled`.
    member dcr_configuration : AWS::CognitoIdentityProvider::DcrConfigurationType, "DcrConfiguration"

    # The available verified method a user can use to recover their password
    # when they call `ForgotPassword`. You can use this setting to define a
    # preferred method when a user has more than one method available. With
    # this setting, SMS doesn't qualify for a valid password recovery
    # mechanism if the user also has SMS multi-factor authentication (MFA)
    # activated. In the absence of this setting, Amazon Cognito uses the
    # legacy behavior to determine the recovery method where SMS is
    # preferred through email.
    member account_recovery_setting : AWS::CognitoIdentityProvider::AccountRecoverySettingType, "AccountRecoverySetting"

    # The updated name of your user pool.
    member pool_name : ::String, "PoolName"

    # The user pool [feature
    # plan](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-sign-in-feature-plans.html),
    # or tier. This parameter determines the eligibility of the user pool
    # for features like managed login, access-token customization, and
    # threat protection. Defaults to `ESSENTIALS`.
    member user_pool_tier : (AWS::CognitoIdentityProvider::UserPoolTierType | ::String), "UserPoolTier", converter: AWS::CognitoIdentityProvider::Converters::UserPoolTierType

    # The key configuration for the user pool. In secondary regions, this
    # parameter must match the existing configuration and cannot be
    # modified.
    member key_configuration : AWS::CognitoIdentityProvider::KeyConfigurationType, "KeyConfiguration"

    # The issuer configuration for the user pool. In secondary regions, this
    # parameter must match the existing configuration and cannot be
    # modified.
    member issuer_configuration : AWS::CognitoIdentityProvider::IssuerConfigurationType, "IssuerConfiguration"

    # The custom names for the authentication context class reference (ACR)
    # levels in your user pool. This configuration has the same behavior as
    # it does when you create a user pool: you customize only the URI name
    # that Amazon Cognito reports for each of the four fixed ACR levels, and
    # any level that you don't specify keeps its default name. Each name
    # must be unique across all four levels, including default names.
    #
    # Configuring custom ACR level names requires the Essentials or Plus
    # feature plan. To activate this setting, your user pool must be in the
    # [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member acr_configuration : ::Hash(::String, AWS::CognitoIdentityProvider::AcrLevelConfigType), "AcrConfiguration"

    define_shape_methods
  end

  # Represents the response from the server when you make a request to
  # update the user pool.
  class UpdateUserPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The settings for updates to user attributes. These settings include the
  # property `AttributesRequireVerificationBeforeUpdate`, a user-pool
  # setting that tells Amazon Cognito how to handle changes to the value of
  # your users' email address and phone number attributes. For more
  # information, see [Verifying updates to email addresses and phone
  # numbers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-email-phone-verification.html#user-pool-settings-verifications-verify-attribute-updates).
  class UserAttributeUpdateSettingsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Requires that your user verifies their email address, phone number, or
    # both before Amazon Cognito updates the value of that attribute. When
    # you update a user attribute that has this option activated, Amazon
    # Cognito sends a verification message to the new phone number or email
    # address. Amazon Cognito doesn’t change the value of the attribute
    # until your user responds to the verification message and confirms the
    # new value.
    #
    # When `AttributesRequireVerificationBeforeUpdate` is false, your user
    # pool doesn't require that your users verify attribute changes before
    # Amazon Cognito updates them. In a user pool where
    # `AttributesRequireVerificationBeforeUpdate` is false, API operations
    # that change attribute values can immediately update a user’s `email`
    # or `phone_number` attribute.
    member attributes_require_verification_before_update : ::Array((AWS::CognitoIdentityProvider::VerifiedAttributeType | ::String)), "AttributesRequireVerificationBeforeUpdate", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::VerifiedAttributeType)

    define_shape_methods
  end

  # Contextual data, such as the user's device fingerprint, IP address, or
  # location, used for evaluating the risk of an unexpected event by Amazon
  # Cognito threat protection.
  class UserContextDataType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source IP address of your user's device.
    member ip_address : ::String, "IpAddress"

    # Encoded device-fingerprint details that your app collected with the
    # Amazon Cognito context data collection library. For more information,
    # see [Adding user device and session data to API
    # requests](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-adaptive-authentication.html#user-pool-settings-adaptive-authentication-device-fingerprint).
    member encoded_data : ::String, "EncodedData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_address="
      io << "[REDACTED]"
      io << ", encoded_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct UserImportInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the user pool has an import job running.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when you're trying to modify a user pool while
  # a user import job is in progress for that pool.
  class UserImportInProgressException < ServiceError
    json_error UserImportInProgressExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::UserImportJobStatusType, UserImportJobStatusType,
    {Created, "Created", ""},
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Stopping, "Stopping", ""},
    {Expired, "Expired", ""},
    {Stopped, "Stopped", ""},
    {Failed, "Failed", ""},
    {Succeeded, "Succeeded", ""},
  )

  # A user import job in a user pool. Describes the status of user import
  # with a CSV file. For more information, see [Importing users into user
  # pools from a CSV
  # file](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-using-import-tool.html).
  class UserImportJobType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The friendly name of the user import job.
    member job_name : ::String, "JobName"

    # The ID of the user import job.
    member job_id : ::String, "JobId"

    # The ID of the user pool that the users are being imported into.
    member user_pool_id : ::String, "UserPoolId"

    # The pre-signed URL target for uploading the CSV file.
    member pre_signed_url : ::String, "PreSignedUrl"

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the user import job was started.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the user import job was completed.
    member completion_date : ::Time, "CompletionDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of the user import job. One of the following:
    #
    # - `Created` - The job was created but not started.
    # - `Pending` - A transition state. You have started the job, but it has
    #   not begun importing users yet.
    # - `InProgress` - The job has started, and users are being imported.
    # - `Stopping` - You have stopped the job, but the job has not stopped
    #   importing users yet.
    # - `Stopped` - You have stopped the job, and the job has stopped
    #   importing users.
    # - `Succeeded` - The job has completed successfully.
    # - `Failed` - The job has stopped due to an error.
    # - `Expired` - You created a job, but did not start the job within
    #   24-48 hours. All data associated with the job was deleted, and the
    #   job can't be started.
    member status : (AWS::CognitoIdentityProvider::UserImportJobStatusType | ::String), "Status", converter: AWS::CognitoIdentityProvider::Converters::UserImportJobStatusType

    # The role Amazon Resource Name (ARN) for the Amazon CloudWatch Logging
    # role for the user import job. For more information, see "Creating the
    # CloudWatch Logs IAM Role" in the Amazon Cognito Developer Guide.
    member cloud_watch_logs_role_arn : ::String, "CloudWatchLogsRoleArn"

    # The number of users that were successfully imported.
    member imported_users : ::Int64, "ImportedUsers", default: 0_i64

    # The number of users that were skipped.
    member skipped_users : ::Int64, "SkippedUsers", default: 0_i64

    # The number of users that couldn't be imported.
    member failed_users : ::Int64, "FailedUsers", default: 0_i64

    # The message returned when the user import job is completed.
    member completion_message : ::String, "CompletionMessage"

    # The password hashing algorithm used to generate the hashes in the CSV
    # file for this import job.
    #
    # Valid values: `BCRYPT` | `SCRYPT` | `ARGON2ID` | `PBKDF2_SHA256`
    member password_hashing_algorithm : (AWS::CognitoIdentityProvider::PasswordHashingAlgorithmType | ::String), "PasswordHashingAlgorithm", converter: AWS::CognitoIdentityProvider::Converters::PasswordHashingAlgorithmType

    define_shape_methods
  end

  struct UserLambdaValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when the Amazon Cognito service returns a user
    # validation exception with the Lambda service.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the Amazon Cognito service encounters a
  # user validation exception with the Lambda service.
  class UserLambdaValidationException < ServiceError
    json_error UserLambdaValidationExceptionPayload, message: message, message_key: "message"
  end

  struct UserNotConfirmedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when a user isn't confirmed successfully.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user isn't confirmed successfully.
  class UserNotConfirmedException < ServiceError
    json_error UserNotConfirmedExceptionPayload, message: message, message_key: "message"
  end

  struct UserNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when a user isn't found.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user isn't found.
  class UserNotFoundException < ServiceError
    json_error UserNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct UserPoolAddOnNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when user pool add-ons aren't enabled.
  class UserPoolAddOnNotEnabledException < ServiceError
    json_error UserPoolAddOnNotEnabledExceptionPayload, message: message, message_key: "message"
  end

  # Contains settings for activation of threat protection, including the
  # operating mode and additional authentication types. To log user security
  # information but take no action, set to `AUDIT`. To configure automatic
  # security responses to potentially unwanted traffic to your user pool,
  # set to `ENFORCED`.
  #
  # For more information, see [Adding advanced security to a user
  # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-advanced-security.html).
  # To activate this setting, your user pool must be on the [Plus
  # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
  class UserPoolAddOnsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operating mode of threat protection for standard authentication
    # types in your user pool, including username-password and secure remote
    # password (SRP) authentication.
    member advanced_security_mode : (AWS::CognitoIdentityProvider::AdvancedSecurityModeType | ::String), "AdvancedSecurityMode", converter: AWS::CognitoIdentityProvider::Converters::AdvancedSecurityModeType, required: true

    # Threat protection configuration options for additional authentication
    # types in your user pool, including custom authentication.
    member advanced_security_additional_flows : AWS::CognitoIdentityProvider::AdvancedSecurityAdditionalFlowsType, "AdvancedSecurityAdditionalFlows"

    define_shape_methods
  end

  # A short description of a user pool app client.
  class UserPoolClientDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app client ID.
    member client_id : ::String, "ClientId"

    # The ID of the user pool that's associated with the app client.
    member user_pool_id : ::String, "UserPoolId"

    # The app client name.
    member client_name : ::String, "ClientName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_name="
      @client_name.inspect(io)
      io << ">"
    end
  end

  # The configuration of a user pool client.
  class UserPoolClientType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool associated with the app client.
    member user_pool_id : ::String, "UserPoolId"

    # The name of the app client.
    member client_name : ::String, "ClientName"

    # The ID of the app client.
    member client_id : ::String, "ClientId"

    # The app client secret. Amazon Cognito returns this value only for the
    # secret that it generated when you created the app client, and only
    # until you delete that secret. Amazon Cognito doesn't return this value
    # in the following cases:
    #
    # - You provided a custom `ClientSecret` when you created the app
    #   client.
    # - You deleted the app client's original secret with
    #   `DeleteUserPoolClientSecret`.
    # - Amazon Cognito manages the app client's secret in Amazon Web
    #   Services Secrets Manager. Amazon Cognito returns `ClientSecretArn`
    #   instead.
    #
    # Amazon Cognito never returns a secret that you added with
    # `AddUserPoolClientSecret` in this field. When an app client has two
    # active secrets, this field contains the original secret.
    member client_secret : ::String, "ClientSecret"

    # The Amazon Resource Name (ARN) of the [Amazon Web Services Secrets
    # Manager](https://docs.aws.amazon.com/secretsmanager/latest/userguide/intro.html)
    # secret that stores this app client's secret, when Amazon Cognito
    # manages the secret in Secrets Manager. Retrieve the secret from
    # Secrets Manager by this ARN. The `SecretString` value is a JSON object
    # with `userPoolId`, `userPoolClientId`, and `clientSecretValue` fields.
    # Use `clientSecretValue` as the app client secret. Amazon Cognito
    # returns this ARN instead of `ClientSecret` for app clients whose
    # secret it manages in Secrets Manager.
    member client_secret_arn : ::String, "ClientSecretArn"

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # The refresh token time limit. After this limit expires, your user
    # can't use their refresh token. To specify the time unit for
    # `RefreshTokenValidity` as `seconds`, `minutes`, `hours`, or `days`,
    # set a `TokenValidityUnits` value in your API request.
    #
    # For example, when you set `RefreshTokenValidity` as `10` and
    # `TokenValidityUnits` as `days`, your user can refresh their session
    # and retrieve new access and ID tokens for 10 days.
    #
    # The default time unit for `RefreshTokenValidity` in an API request is
    # days. You can't set `RefreshTokenValidity` to 0. If you do, Amazon
    # Cognito overrides the value with the default value of 30 days. *Valid
    # range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your refresh tokens are valid for 30 days.
    member refresh_token_validity : ::Int32, "RefreshTokenValidity", default: 0

    # The access token time limit. After this limit expires, your user can't
    # use their access token. To specify the time unit for
    # `AccessTokenValidity` as `seconds`, `minutes`, `hours`, or `days`, set
    # a `TokenValidityUnits` value in your API request.
    #
    # For example, when you set `AccessTokenValidity` to `10` and
    # `TokenValidityUnits` to `hours`, your user can authorize access with
    # their access token for 10 hours.
    #
    # The default time unit for `AccessTokenValidity` in an API request is
    # hours. *Valid range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your access tokens are valid for one hour.
    member access_token_validity : ::Int32, "AccessTokenValidity"

    # The ID token time limit. After this limit expires, your user can't use
    # their ID token. To specify the time unit for `IdTokenValidity` as
    # `seconds`, `minutes`, `hours`, or `days`, set a `TokenValidityUnits`
    # value in your API request.
    #
    # For example, when you set `IdTokenValidity` as `10` and
    # `TokenValidityUnits` as `hours`, your user can authenticate their
    # session with their ID token for 10 hours.
    #
    # The default time unit for `IdTokenValidity` in an API request is
    # hours. *Valid range* is displayed below in seconds.
    #
    # If you don't specify otherwise in the configuration of your app
    # client, your ID tokens are valid for one hour.
    member id_token_validity : ::Int32, "IdTokenValidity"

    # The time units that, with `IdTokenValidity`, `AccessTokenValidity`,
    # and `RefreshTokenValidity`, set and display the duration of ID,
    # access, and refresh tokens for an app client. You can assign a
    # separate token validity unit to each type of token.
    member token_validity_units : AWS::CognitoIdentityProvider::TokenValidityUnitsType, "TokenValidityUnits"

    # The list of user attributes that you want your app client to have read
    # access to. After your user authenticates in your app, their access
    # token authorizes them to read their own attribute value for any
    # attribute in this list.
    #
    # When you don't specify the `ReadAttributes` for your app client, your
    # app can read the values of `email_verified`, `phone_number_verified`,
    # and the standard attributes of your user pool. When your user pool app
    # client has read access to these default attributes, `ReadAttributes`
    # doesn't return any information. Amazon Cognito only populates
    # `ReadAttributes` in the API response if you have specified your own
    # custom set of read attributes.
    member read_attributes : ::Array(::String), "ReadAttributes"

    # The list of user attributes that you want your app client to have
    # write access to. After your user authenticates in your app, their
    # access token authorizes them to set or modify their own attribute
    # value for any attribute in this list.
    #
    # When you don't specify the `WriteAttributes` for your app client, your
    # app can write the values of all standard and custom attributes of your
    # user pool. When your user pool has write access to these default
    # attributes, `WriteAttributes` doesn't return any information. Amazon
    # Cognito only populates `WriteAttributes` in the API response if you
    # have specified your own custom set of write attributes.
    #
    # User attributes are shared by all app clients in a user pool. A value
    # that a user writes through one app client appears in the tokens that
    # every app client issues for that user. If you use an attribute for
    # authorization decisions, for example as a principal tag in an identity
    # pool, remove that attribute from the `WriteAttributes` of every app
    # client in your user pool. For more information, see [Using attributes
    # for access
    # control](https://docs.aws.amazon.com/cognito/latest/developerguide/attributes-for-access-control.html).
    #
    # If your app client allows users to sign in through an IdP, this array
    # must include all attributes that you have mapped to IdP attributes.
    # Amazon Cognito updates mapped attributes when users sign in to your
    # application through an IdP. If your app client does not have write
    # access to a mapped attribute, Amazon Cognito throws an error when it
    # tries to update the attribute. For more information, see [Specifying
    # IdP Attribute Mappings for Your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-specifying-attribute-mapping.html).
    member write_attributes : ::Array(::String), "WriteAttributes"

    # The [authentication
    # flows](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-authentication-flow-methods.html)
    # that you want your user pool client to support. For each app client in
    # your user pool, you can sign in your users with any combination of one
    # or more flows, including with a user name and Secure Remote Password
    # (SRP), a user name and password, or a custom authentication process
    # that you define with Lambda functions.
    #
    # **Note:**
    #
    # If you don't specify a value for `ExplicitAuthFlows`, your app client
    # supports `ALLOW_REFRESH_TOKEN_AUTH`, `ALLOW_USER_SRP_AUTH`, and
    # `ALLOW_CUSTOM_AUTH`.
    #
    # The values for authentication flow options include the following.
    #
    # - `ALLOW_USER_AUTH`: Enable selection-based sign-in with `USER_AUTH`.
    #   This setting covers username-password, secure remote password (SRP),
    #   passwordless, and passkey authentication. This authentiation flow
    #   can do username-password and SRP authentication without other
    #   `ExplicitAuthFlows` permitting them. For example users can complete
    #   an SRP challenge through `USER_AUTH` without the flow
    #   `USER_SRP_AUTH` being active for the app client. This flow doesn't
    #   include `CUSTOM_AUTH`. To activate this setting, your user pool must
    #   be in the [Essentials
    #   tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    #   or higher.
    # - `ALLOW_ADMIN_USER_PASSWORD_AUTH`: Enable admin based user password
    #   authentication flow `ADMIN_USER_PASSWORD_AUTH`. This setting
    #   replaces the `ADMIN_NO_SRP_AUTH` setting. With this authentication
    #   flow, your app passes a user name and password to Amazon Cognito in
    #   the request, instead of using the Secure Remote Password (SRP)
    #   protocol to securely transmit the password.
    # - `ALLOW_CUSTOM_AUTH`: Enable Lambda trigger based authentication.
    # - `ALLOW_USER_PASSWORD_AUTH`: Enable user password-based
    #   authentication. In this flow, Amazon Cognito receives the password
    #   in the request instead of using the SRP protocol to verify
    #   passwords.
    # - `ALLOW_USER_SRP_AUTH`: Enable SRP-based authentication.
    # - `ALLOW_REFRESH_TOKEN_AUTH`: Enable authflow to refresh tokens.
    # - `ALLOW_TOKEN_EXCHANGE_IMPERSONATION` – Use this flow to request
    #   `GetDerivedToken` token exchanges without an `ActorToken`. The
    #   issued token represents the subject user directly.
    # - `ALLOW_TOKEN_EXCHANGE_DELEGATION` – Use this flow to request
    #   `GetDerivedToken` token exchanges that include an `ActorToken`. The
    #   issued token carries an `act` claim that identifies the intermediary
    #   acting on the behalf of the subject.
    #
    # In some environments, you will see the values `ADMIN_NO_SRP_AUTH`,
    # `CUSTOM_AUTH_FLOW_ONLY`, or `USER_PASSWORD_AUTH`. You can't assign
    # these legacy `ExplicitAuthFlows` values to user pool clients at the
    # same time as values that begin with `ALLOW_`, like
    # `ALLOW_USER_SRP_AUTH`.
    member explicit_auth_flows : ::Array((AWS::CognitoIdentityProvider::ExplicitAuthFlowsType | ::String)), "ExplicitAuthFlows", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::ExplicitAuthFlowsType)

    # A list of provider names for the identity providers (IdPs) that are
    # supported on this client. The following are supported: `COGNITO`,
    # `Facebook`, `Google`, `SignInWithApple`, and `LoginWithAmazon`. You
    # can also specify the names that you configured for the SAML and OIDC
    # IdPs in your user pool, for example `MySAMLIdP` or `MyOIDCIdP`.
    #
    # This parameter sets the IdPs that [managed
    # login](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html)
    # will display on the login page for your app client. The removal of
    # `COGNITO` from this list doesn't prevent authentication operations for
    # local users with the user pools API in an Amazon Web Services SDK. The
    # only way to prevent SDK-based authentication is to block access with a
    # [WAF
    # rule](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-waf.html).
    member supported_identity_providers : ::Array(::String), "SupportedIdentityProviders"

    # A list of allowed redirect (callback) URLs for the IdPs.
    #
    # A redirect URI must:
    #
    # - Be an absolute URI.
    # - Be registered with the authorization server.
    # - Not include a fragment component.
    #
    # See [OAuth 2.0 - Redirection
    # Endpoint](https://tools.ietf.org/html/rfc6749#section-3.1.2).
    #
    # Amazon Cognito requires HTTPS over HTTP for callback URLs to
    # `http://localhost`, `http://127.0.0.1` and `http://[::1]`. These
    # callback URLs are for testing purposes only. You can specify custom
    # TCP ports for your callback URLs.
    #
    # App callback URLs such as myapp://example are also supported.
    member callback_ur_ls : ::Array(::String), "CallbackURLs"

    # A list of allowed logout URLs for the IdPs.
    member logout_ur_ls : ::Array(::String), "LogoutURLs"

    # The default redirect URI. Must be in the `CallbackURLs` list.
    #
    # A redirect URI must:
    #
    # - Be an absolute URI.
    # - Be registered with the authorization server.
    # - Not include a fragment component.
    #
    # See [OAuth 2.0 - Redirection
    # Endpoint](https://tools.ietf.org/html/rfc6749#section-3.1.2).
    #
    # Amazon Cognito requires HTTPS over HTTP for callback URLs to
    # `http://localhost`, `http://127.0.0.1` and `http://[::1]`. These
    # callback URLs are for testing purposes only. You can specify custom
    # TCP ports for your callback URLs.
    #
    # App callback URLs such as myapp://example are also supported.
    member default_redirect_uri : ::String, "DefaultRedirectURI"

    # The OAuth grant types that you want your app client to generate. To
    # create an app client that generates client credentials grants, you
    # must add `client_credentials` as the only allowed OAuth flow.
    #
    # code
    #
    # Use a code grant flow, which provides an authorization code as the
    # response. This code can be exchanged for access tokens with the
    # `/oauth2/token` endpoint.
    #
    # implicit
    #
    # Issue the access token (and, optionally, ID token, based on scopes)
    # directly to your user.
    #
    # client_credentials
    #
    # Issue the access token from the `/oauth2/token` endpoint directly to a
    # non-person user using a combination of the client ID and client
    # secret.
    member allowed_o_auth_flows : ::Array((AWS::CognitoIdentityProvider::OAuthFlowType | ::String)), "AllowedOAuthFlows", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::OAuthFlowType)

    # The OAuth 2.0 scopes that you want your app client to support. Can
    # include standard OAuth scopes like `phone`, `email`, `openid`, and
    # `profile`. Can also include the `aws.cognito.signin.user.admin` scope
    # that authorizes user profile self-service operations and custom scopes
    # from resource servers.
    member allowed_o_auth_scopes : ::Array(::String), "AllowedOAuthScopes"

    # Set to `true` to use OAuth 2.0 authorization server features in your
    # app client.
    #
    # This parameter must have a value of `true` before you can configure
    # the following features in your app client.
    #
    # - `CallBackURLs`: Callback URLs.
    # - `LogoutURLs`: Sign-out redirect URLs.
    # - `AllowedOAuthScopes`: OAuth 2.0 scopes.
    # - `AllowedOAuthFlows`: Support for authorization code, implicit, and
    #   client credentials OAuth 2.0 grants.
    #
    # To use authorization server features, configure one of these features
    # in the Amazon Cognito console or set `AllowedOAuthFlowsUserPoolClient`
    # to `true` in a `CreateUserPoolClient` or `UpdateUserPoolClient` API
    # request. If you don't set a value for
    # `AllowedOAuthFlowsUserPoolClient` in a request with the CLI or SDKs,
    # it defaults to `false`. When `false`, only SDK-based API sign-in is
    # permitted.
    member allowed_o_auth_flows_user_pool_client : ::Bool, "AllowedOAuthFlowsUserPoolClient"

    # The user pool analytics configuration for collecting metrics and
    # sending them to your Amazon Pinpoint campaign.
    #
    # **Note:**
    #
    # In Amazon Web Services Regions where Amazon Pinpoint isn't available,
    # user pools only support sending events to Amazon Pinpoint projects in
    # Amazon Web Services Region us-east-1. In Regions where Amazon Pinpoint
    # is available, user pools support sending events to Amazon Pinpoint
    # projects within that same Region.
    member analytics_configuration : AWS::CognitoIdentityProvider::AnalyticsConfigurationType, "AnalyticsConfiguration"

    # When `ENABLED`, suppresses messages that might indicate a valid user
    # exists when someone attempts sign-in. This parameters sets your
    # preference for the errors and responses that you want Amazon Cognito
    # APIs to return during authentication, account confirmation, and
    # password recovery when the user doesn't exist in the user pool. When
    # set to `ENABLED` and the user doesn't exist, authentication returns an
    # error indicating either the username or password was incorrect.
    # Account confirmation and password recovery return a response
    # indicating a code was sent to a simulated destination. When set to
    # `LEGACY`, those APIs return a `UserNotFoundException` exception if the
    # user doesn't exist in the user pool.
    #
    # Defaults to `LEGACY`.
    member prevent_user_existence_errors : (AWS::CognitoIdentityProvider::PreventUserExistenceErrorTypes | ::String), "PreventUserExistenceErrors", converter: AWS::CognitoIdentityProvider::Converters::PreventUserExistenceErrorTypes

    # Indicates whether token revocation is activated for the user pool
    # client. When you create a new user pool client, token revocation is
    # activated by default.
    member enable_token_revocation : ::Bool, "EnableTokenRevocation"

    # When `EnablePropagateAdditionalUserContextData` is true, Amazon
    # Cognito accepts an `IpAddress` value that you send in the
    # `UserContextData` parameter. The `UserContextData` parameter sends
    # information to Amazon Cognito threat protection for risk analysis. You
    # can send `UserContextData` when you sign in Amazon Cognito native
    # users with the `InitiateAuth` and `RespondToAuthChallenge` API
    # operations.
    #
    # When `EnablePropagateAdditionalUserContextData` is false, you can't
    # send your user's source IP address to Amazon Cognito threat protection
    # with unauthenticated API operations.
    # `EnablePropagateAdditionalUserContextData` doesn't affect whether you
    # can send a source IP address in a `ContextData` parameter with the
    # authenticated API operations `AdminInitiateAuth` and
    # `AdminRespondToAuthChallenge`.
    #
    # You can only activate `EnablePropagateAdditionalUserContextData` in an
    # app client that has a client secret. For more information about
    # propagation of user context data, see [Adding user device and session
    # data to API
    # requests](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-adaptive-authentication.html#user-pool-settings-adaptive-authentication-device-fingerprint).
    member enable_propagate_additional_user_context_data : ::Bool, "EnablePropagateAdditionalUserContextData"

    # Amazon Cognito creates a session token for each API request in an
    # authentication flow. `AuthSessionValidity` is the duration, in
    # minutes, of that session token. Your user pool native user must
    # respond to each authentication challenge before the session expires.
    member auth_session_validity : ::Int32, "AuthSessionValidity"

    # The configuration of your app client for refresh token rotation. When
    # enabled, your app client issues new ID, access, and refresh tokens
    # when users renew their sessions with refresh tokens. When disabled,
    # token refresh issues only ID and access tokens.
    member refresh_token_rotation : AWS::CognitoIdentityProvider::RefreshTokenRotationType, "RefreshTokenRotation"

    # How the app client was created.
    #
    # REGULAR
    #
    # The app client wasn't created through dynamic client registration. For
    # example, you created it with `CreateUserPoolClient`.
    #
    # DCR
    #
    # An application registered the app client through dynamic client
    # registration. These app clients don't support client secret operations
    # such as `AddUserPoolClientSecret`, and they can't hold the
    # `aws.cognito/dcr/register` scope.
    member client_type : (AWS::CognitoIdentityProvider::ClientTypeType | ::String), "ClientType", converter: AWS::CognitoIdentityProvider::Converters::ClientTypeType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_name="
      @client_name.inspect(io)
      io << ", client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", client_secret_arn="
      @client_secret_arn.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", refresh_token_validity="
      @refresh_token_validity.inspect(io)
      io << ", access_token_validity="
      @access_token_validity.inspect(io)
      io << ", id_token_validity="
      @id_token_validity.inspect(io)
      io << ", token_validity_units="
      @token_validity_units.inspect(io)
      io << ", read_attributes="
      @read_attributes.inspect(io)
      io << ", write_attributes="
      @write_attributes.inspect(io)
      io << ", explicit_auth_flows="
      @explicit_auth_flows.inspect(io)
      io << ", supported_identity_providers="
      @supported_identity_providers.inspect(io)
      io << ", callback_ur_ls="
      @callback_ur_ls.inspect(io)
      io << ", logout_ur_ls="
      @logout_ur_ls.inspect(io)
      io << ", default_redirect_uri="
      @default_redirect_uri.inspect(io)
      io << ", allowed_o_auth_flows="
      @allowed_o_auth_flows.inspect(io)
      io << ", allowed_o_auth_scopes="
      @allowed_o_auth_scopes.inspect(io)
      io << ", allowed_o_auth_flows_user_pool_client="
      @allowed_o_auth_flows_user_pool_client.inspect(io)
      io << ", analytics_configuration="
      @analytics_configuration.inspect(io)
      io << ", prevent_user_existence_errors="
      @prevent_user_existence_errors.inspect(io)
      io << ", enable_token_revocation="
      @enable_token_revocation.inspect(io)
      io << ", enable_propagate_additional_user_context_data="
      @enable_propagate_additional_user_context_data.inspect(io)
      io << ", auth_session_validity="
      @auth_session_validity.inspect(io)
      io << ", refresh_token_rotation="
      @refresh_token_rotation.inspect(io)
      io << ", client_type="
      @client_type.inspect(io)
      io << ">"
    end
  end

  # A short description of a user pool.
  class UserPoolDescriptionType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user pool ID.
    member id : ::String, "Id"

    # The user pool name.
    member name : ::String, "Name"

    # A collection of user pool Lambda triggers. Amazon Cognito invokes
    # triggers at several possible stages of user pool operations. Triggers
    # can modify the outcome of the operations that invoked them.
    member lambda_config : AWS::CognitoIdentityProvider::LambdaConfigType, "LambdaConfig"

    # **Deprecated.** This property is no longer available.
    #
    # The user pool status.
    member status : (AWS::CognitoIdentityProvider::StatusType | ::String), "Status", converter: AWS::CognitoIdentityProvider::Converters::StatusType

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # A list of Amazon Web Services Regions where replicas of this user pool
    # exist.
    member replica_regions : ::Array(::String), "ReplicaRegions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::UserPoolMfaType, UserPoolMfaType,
    {Off, "OFF", ""},
    {On, "ON", ""},
    {Optional, "OPTIONAL", ""},
  )

  # A list of user pool policies. Contains the policy that sets
  # password-complexity requirements.
  class UserPoolPolicyType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The password policy settings for a user pool, including complexity,
    # history, and length requirements.
    member password_policy : AWS::CognitoIdentityProvider::PasswordPolicyType, "PasswordPolicy"

    # The policy for allowed types of authentication in a user pool.
    member sign_in_policy : AWS::CognitoIdentityProvider::SignInPolicyType, "SignInPolicy"

    define_shape_methods
  end

  # Contains information about a replica user pool, including Region,
  # status, role, and ARN.
  class UserPoolReplicaType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region where the replica is located.
    member region_name : ::String, "RegionName"

    # The current status of the replica.
    #
    # CREATING
    #
    # The replica is being created.
    #
    # INACTIVE
    #
    # The replica has been created, but is not accepting requests for
    # end-users. Administrator configuration operations are supported.
    #
    # ACTIVE
    #
    # The replica is available for both end-user and administrator
    # operations.
    #
    # DELETING
    #
    # The replica is being deleted.
    member status : (AWS::CognitoIdentityProvider::ReplicaStatusType | ::String), "Status", converter: AWS::CognitoIdentityProvider::Converters::ReplicaStatusType

    # The role of the user pool replica that determines which API operations
    # are enabled.
    #
    # PRIMARY
    #
    # The primary replica supports all end user and administrator
    # operations.
    #
    # SECONDARY
    #
    # The secondary replica supports a limited set of end user and
    # administrator operations. Generally, only administrator operations
    # that set configurations specific to the replica, and only end-user
    # operations that do not create or change attributes of a user are
    # supported.
    member role : (AWS::CognitoIdentityProvider::ReplicaRoleType | ::String), "Role", converter: AWS::CognitoIdentityProvider::Converters::ReplicaRoleType

    # The Amazon Resource Name (ARN) of the replica user pool.
    member user_pool_arn : ::String, "UserPoolArn"

    define_shape_methods
  end

  struct UserPoolTaggingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user pool tag can't be set or updated.
  class UserPoolTaggingException < ServiceError
    json_error UserPoolTaggingExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::UserPoolTierType, UserPoolTierType,
    {Lite, "LITE", ""},
    {Essentials, "ESSENTIALS", ""},
    {Plus, "PLUS", ""},
  )

  # The pool-wide token session settings for a user pool.
  class UserPoolTokenSessionConfigType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum number of active token sessions that a user can have
    # across the user pool. The minimum value is `1` and the maximum value
    # is `100`. The default is `20`. When a user reaches this limit, the
    # next successful authentication automatically evicts that user's least
    # recently used token session before it creates the new session.
    # Lowering this value doesn't evict existing sessions on its own; the
    # user is brought back within the limit on their next sign-in.
    member max_per_user : ::Int32, "MaxPerUser", required: true

    define_shape_methods
  end

  # The configuration of a user pool.
  class UserPoolType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the user pool.
    member id : ::String, "Id"

    # The name of the user pool.
    member name : ::String, "Name"

    # A list of user pool policies. Contains the policy that sets
    # password-complexity requirements.
    member policies : AWS::CognitoIdentityProvider::UserPoolPolicyType, "Policies"

    # When active, `DeletionProtection` prevents accidental deletion of your
    # user pool. Before you can delete a user pool that you have protected
    # against deletion, you must deactivate this feature.
    #
    # When you try to delete a protected user pool in a `DeleteUserPool` API
    # request, Amazon Cognito returns an `InvalidParameterException` error.
    # To delete a protected user pool, send a new `DeleteUserPool` request
    # after you deactivate deletion protection in an `UpdateUserPool` API
    # request.
    member deletion_protection : (AWS::CognitoIdentityProvider::DeletionProtectionType | ::String), "DeletionProtection", converter: AWS::CognitoIdentityProvider::Converters::DeletionProtectionType

    # A collection of user pool Lambda triggers. Amazon Cognito invokes
    # triggers at several possible stages of user pool operations. Triggers
    # can modify the outcome of the operations that invoked them.
    member lambda_config : AWS::CognitoIdentityProvider::LambdaConfigType, "LambdaConfig"

    # **Deprecated.** This property is no longer available.
    #
    # This parameter is no longer used.
    member status : (AWS::CognitoIdentityProvider::StatusType | ::String), "Status", converter: AWS::CognitoIdentityProvider::Converters::StatusType

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    # A list of the user attributes and their properties in your user pool.
    # The attribute schema contains standard attributes, custom attributes
    # with a `custom:` prefix, and developer attributes with a `dev:`
    # prefix. For more information, see [User pool
    # attributes](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html).
    #
    # Developer-only attributes are a legacy feature of user pools, and are
    # read-only to all app clients. You can create and update developer-only
    # attributes only with IAM-authenticated API operations. Use app client
    # read/write permissions instead.
    member schema_attributes : ::Array(AWS::CognitoIdentityProvider::SchemaAttributeType), "SchemaAttributes"

    # The attributes that are auto-verified in a user pool.
    member auto_verified_attributes : ::Array((AWS::CognitoIdentityProvider::VerifiedAttributeType | ::String)), "AutoVerifiedAttributes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::VerifiedAttributeType)

    # Attributes supported as an alias for this user pool. An alias is an
    # attribute that users can enter as an alternative username. Possible
    # values: **phone_number**, **email**, or **preferred_username**.
    member alias_attributes : ::Array((AWS::CognitoIdentityProvider::AliasAttributeType | ::String)), "AliasAttributes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::AliasAttributeType)

    # Specifies whether a user can use an email address or phone number as a
    # username when they sign up.
    member username_attributes : ::Array((AWS::CognitoIdentityProvider::UsernameAttributeType | ::String)), "UsernameAttributes", converter: ::JSON::ArrayConverter(AWS::CognitoIdentityProvider::Converters::UsernameAttributeType)

    # This parameter is no longer used.
    member sms_verification_message : ::String, "SmsVerificationMessage"

    # This parameter is no longer used.
    member email_verification_message : ::String, "EmailVerificationMessage"

    # This parameter is no longer used.
    member email_verification_subject : ::String, "EmailVerificationSubject"

    # The template for the verification message that your user pool delivers
    # to users who set an email address or phone number attribute.
    member verification_message_template : AWS::CognitoIdentityProvider::VerificationMessageTemplateType, "VerificationMessageTemplate"

    # The contents of the SMS authentication message.
    member sms_authentication_message : ::String, "SmsAuthenticationMessage"

    # The settings for updates to user attributes. These settings include
    # the property `AttributesRequireVerificationBeforeUpdate`, a user-pool
    # setting that tells Amazon Cognito how to handle changes to the value
    # of your users' email address and phone number attributes. For more
    # information, see [Verifying updates to email addresses and phone
    # numbers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-email-phone-verification.html#user-pool-settings-verifications-verify-attribute-updates).
    member user_attribute_update_settings : AWS::CognitoIdentityProvider::UserAttributeUpdateSettingsType, "UserAttributeUpdateSettings"

    # Can be one of the following values:
    #
    # - `OFF` - MFA tokens aren't required and can't be specified during
    #   user registration.
    # - `ON` - MFA tokens are required for all user registrations. You can
    #   only specify required when you're initially creating a user pool.
    # - `OPTIONAL` - Users have the option when registering to create an MFA
    #   token.
    member mfa_configuration : (AWS::CognitoIdentityProvider::UserPoolMfaType | ::String), "MfaConfiguration", converter: AWS::CognitoIdentityProvider::Converters::UserPoolMfaType

    # The device-remembering configuration for a user pool. A null value
    # indicates that you have deactivated device remembering in your user
    # pool.
    #
    # **Note:**
    #
    # When you provide a value for any `DeviceConfiguration` field, you
    # activate the Amazon Cognito device-remembering feature.
    member device_configuration : AWS::CognitoIdentityProvider::DeviceConfigurationType, "DeviceConfiguration"

    # A number estimating the size of the user pool.
    member estimated_number_of_users : ::Int32, "EstimatedNumberOfUsers", default: 0

    # The email configuration of your user pool. The email configuration
    # type sets your preferred sending method, Amazon Web Services Region,
    # and sender for messages from your user pool.
    member email_configuration : AWS::CognitoIdentityProvider::EmailConfigurationType, "EmailConfiguration"

    # User pool configuration for delivery of SMS messages with Amazon
    # Simple Notification Service. To send SMS messages with Amazon SNS in
    # the Amazon Web Services Region that you want, the Amazon Cognito user
    # pool uses an Identity and Access Management (IAM) role in your Amazon
    # Web Services account.
    member sms_configuration : AWS::CognitoIdentityProvider::SmsConfigurationType, "SmsConfiguration"

    # The tags that are assigned to the user pool. A tag is a label that you
    # can apply to user pools to categorize and manage them in different
    # ways, such as by purpose, owner, environment, or other criteria.
    member user_pool_tags : ::Hash(::String, ::String), "UserPoolTags"

    # The reason why the SMS configuration can't send the messages to your
    # users.
    #
    # This message might include comma-separated values to describe why your
    # SMS configuration can't send messages to user pool end users.
    #
    # InvalidSmsRoleAccessPolicyException
    #
    # The Identity and Access Management role that Amazon Cognito uses to
    # send SMS messages isn't properly configured. For more information, see
    # [SmsConfigurationType](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_SmsConfigurationType.html).
    #
    # SNSSandbox
    #
    # The Amazon Web Services account is in the SNS SMS Sandbox and messages
    # will only reach verified end users. This parameter won’t get
    # populated with SNSSandbox if the user creating the user pool doesn’t
    # have SNS permissions. To learn how to move your Amazon Web Services
    # account out of the sandbox, see [Moving out of the SMS
    # sandbox](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox-moving-to-production.html).
    member sms_configuration_failure : ::String, "SmsConfigurationFailure"

    # Deprecated. Review error codes from API requests with
    # `EventSource:cognito-idp.amazonaws.com` in CloudTrail for information
    # about problems with user pool email configuration.
    member email_configuration_failure : ::String, "EmailConfigurationFailure"

    # The domain prefix, if the user pool has a domain associated with it.
    member domain : ::String, "Domain"

    # A custom domain name that you provide to Amazon Cognito. This
    # parameter applies only if you use a custom domain to host the sign-up
    # and sign-in pages for your application. An example of a custom domain
    # name might be `auth.example.com`.
    #
    # For more information about adding a custom domain to your user pool,
    # see [Using Your Own Domain for the Hosted
    # UI](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-add-custom-domain.html).
    member custom_domain : ::String, "CustomDomain"

    # The configuration for `AdminCreateUser` requests.
    member admin_create_user_config : AWS::CognitoIdentityProvider::AdminCreateUserConfigType, "AdminCreateUserConfig"

    # Contains settings for activation of threat protection, including the
    # operating mode and additional authentication types. To log user
    # security information but take no action, set to `AUDIT`. To configure
    # automatic security responses to potentially unwanted traffic to your
    # user pool, set to `ENFORCED`.
    #
    # For more information, see [Adding advanced security to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-advanced-security.html).
    # To activate this setting, your user pool must be on the [Plus
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
    member user_pool_add_ons : AWS::CognitoIdentityProvider::UserPoolAddOnsType, "UserPoolAddOns"

    # The dynamic client registration configuration for the user pool. With
    # dynamic client registration, applications can register their own app
    # clients at runtime through the registration endpoint of your user pool
    # domain. To activate this setting, your user pool must be in the
    # [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member dcr_configuration : AWS::CognitoIdentityProvider::DcrConfigurationType, "DcrConfiguration"

    # Case sensitivity of the username input for the selected sign-in
    # option. When case sensitivity is set to `False` (case insensitive),
    # users can sign in with any combination of capital and lowercase
    # letters. For example, `username`, `USERNAME`, or `UserName`, or for
    # email, `email@example.com` or `EMaiL@eXamplE.Com`. For most use cases,
    # set case sensitivity to `False` (case insensitive) as a best practice.
    # When usernames and email addresses are case insensitive, Amazon
    # Cognito treats any variation in case as the same user, and prevents a
    # case variation from being assigned to the same attribute for a
    # different user.
    member username_configuration : AWS::CognitoIdentityProvider::UsernameConfigurationType, "UsernameConfiguration"

    # The Amazon Resource Name (ARN) of the user pool.
    member arn : ::String, "Arn"

    # The available verified method a user can use to recover their password
    # when they call `ForgotPassword`. You can use this setting to define a
    # preferred method when a user has more than one method available. With
    # this setting, SMS doesn't qualify for a valid password recovery
    # mechanism if the user also has SMS multi-factor authentication (MFA)
    # activated. In the absence of this setting, Amazon Cognito uses the
    # legacy behavior to determine the recovery method where SMS is
    # preferred through email.
    member account_recovery_setting : AWS::CognitoIdentityProvider::AccountRecoverySettingType, "AccountRecoverySetting"

    # The user pool [feature
    # plan](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-sign-in-feature-plans.html),
    # or tier. This parameter determines the eligibility of the user pool
    # for features like managed login, access-token customization, and
    # threat protection. Defaults to `ESSENTIALS`.
    member user_pool_tier : (AWS::CognitoIdentityProvider::UserPoolTierType | ::String), "UserPoolTier", converter: AWS::CognitoIdentityProvider::Converters::UserPoolTierType

    # The key configuration for the user pool, including encryption
    # settings.
    member key_configuration : AWS::CognitoIdentityProvider::KeyConfigurationType, "KeyConfiguration"

    # The issuer configuration for the user pool, including token issuing
    # settings.
    member issuer_configuration : AWS::CognitoIdentityProvider::IssuerConfigurationType, "IssuerConfiguration"

    # The names of the authentication context class reference (ACR) levels
    # for the user pool. Amazon Cognito always returns the effective
    # configuration, with default names merged in for any level that you
    # haven't customized.
    #
    # Configuring custom ACR level names requires the Essentials or Plus
    # feature plan. To activate this setting, your user pool must be in the
    # [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member acr_configuration : ::Hash(::String, AWS::CognitoIdentityProvider::AcrLevelConfigType), "AcrConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::UserSessionTrackingType, UserSessionTrackingType,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::UserStatusType, UserStatusType,
    {Unconfirmed, "UNCONFIRMED", ""},
    {Confirmed, "CONFIRMED", ""},
    {Archived, "ARCHIVED", ""},
    {Compromised, "COMPROMISED", ""},
    {Unknown, "UNKNOWN", ""},
    {ResetRequired, "RESET_REQUIRED", ""},
    {ForceChangePassword, "FORCE_CHANGE_PASSWORD", ""},
    {ExternalProvider, "EXTERNAL_PROVIDER", ""},
  )

  # A user profile in a Amazon Cognito user pool.
  class UserType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user's username.
    member username : ::String, "Username"

    # Names and values of a user's attributes, for example `email`.
    member attributes : ::Array(AWS::CognitoIdentityProvider::AttributeType), "Attributes"

    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member user_create_date : ::Time, "UserCreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the item was modified. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member user_last_modified_date : ::Time, "UserLastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the user's account is enabled or disabled.
    member enabled : ::Bool, "Enabled", default: false

    # The user status. This can be one of the following:
    #
    # - `UNCONFIRMED`: User has been created but not confirmed.
    # - `CONFIRMED`: User has been confirmed.
    # - `EXTERNAL_PROVIDER`: User signed in with a third-party IdP.
    # - `RESET_REQUIRED`: User is confirmed, but the user must request a
    #   code and reset their password before they can sign in.
    # - `FORCE_CHANGE_PASSWORD`: The user is confirmed and the user can sign
    #   in using a temporary password, but on first sign-in, the user must
    #   change their password to a new value before doing anything else.
    #
    # The statuses `ARCHIVED`, `UNKNOWN`, and `COMPROMISED` are no longer
    # used.
    member user_status : (AWS::CognitoIdentityProvider::UserStatusType | ::String), "UserStatus", converter: AWS::CognitoIdentityProvider::Converters::UserStatusType

    # The user's MFA configuration.
    member mfa_options : ::Array(AWS::CognitoIdentityProvider::MFAOptionType), "MFAOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", user_create_date="
      @user_create_date.inspect(io)
      io << ", user_last_modified_date="
      @user_last_modified_date.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", user_status="
      @user_status.inspect(io)
      io << ", mfa_options="
      @mfa_options.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::UserVerificationType, UserVerificationType,
    {Required, "required", ""},
    {Preferred, "preferred", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::UsernameAttributeType, UsernameAttributeType,
    {PhoneNumber, "phone_number", ""},
    {Email, "email", ""},
  )

  # The configuration of a user pool for username case sensitivity.
  class UsernameConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether user name case sensitivity will be applied for all
    # users in the user pool through Amazon Cognito APIs. For most use
    # cases, set case sensitivity to `False` (case insensitive) as a best
    # practice. When usernames and email addresses are case insensitive,
    # users can sign in as the same user when they enter a different
    # capitalization of their user name.
    #
    # Valid values include:
    #
    # true
    #
    # Enables case sensitivity for all username input. When this option is
    # set to `true`, users must sign in using the exact capitalization of
    # their given username, such as “UserName”. This is the default
    # value.
    #
    # false
    #
    # Enables case insensitivity for all username input. For example, when
    # this option is set to `false`, users can sign in using `username`,
    # `USERNAME`, or `UserName`. This option also enables both
    # `preferred_username` and `email` alias to be case insensitive, in
    # addition to the `username` attribute.
    member case_sensitive : ::Bool, "CaseSensitive", required: true

    define_shape_methods
  end

  struct UsernameExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message returned when Amazon Cognito throws a user name exists
    # exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when Amazon Cognito encounters a user name that
  # already exists in the user pool.
  class UsernameExistsException < ServiceError
    json_error UsernameExistsExceptionPayload, message: message, message_key: "message"
  end

  # The template for the verification message that your user pool delivers
  # to users who set an email address or phone number attribute.
  class VerificationMessageTemplateType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The template for SMS messages that Amazon Cognito sends to your users.
    member sms_message : ::String, "SmsMessage"

    # The template for email messages that Amazon Cognito sends to your
    # users. You can set an `EmailMessage` template only if the value of
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is `DEVELOPER`. When your
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is `DEVELOPER`, your user pool sends email messages with your own
    # Amazon SES configuration.
    member email_message : ::String, "EmailMessage"

    # The subject line for the email message template. You can set an
    # `EmailSubject` template only if the value of
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is `DEVELOPER`. When your
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is `DEVELOPER`, your user pool sends email messages with your own
    # Amazon SES configuration.
    member email_subject : ::String, "EmailSubject"

    # The email message template for sending a confirmation link to the
    # user. You can set an `EmailMessageByLink` template only if the value
    # of
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is `DEVELOPER`. When your
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is `DEVELOPER`, your user pool sends email messages with your own
    # Amazon SES configuration.
    member email_message_by_link : ::String, "EmailMessageByLink"

    # The subject line for the email message template for sending a
    # confirmation link to the user. You can set an `EmailSubjectByLink`
    # template only if the value of
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is `DEVELOPER`. When your
    # [EmailSendingAccount](https://docs.aws.amazon.com/cognito-user-identity-pools/latest/APIReference/API_EmailConfigurationType.html#CognitoUserPools-Type-EmailConfigurationType-EmailSendingAccount)
    # is `DEVELOPER`, your user pool sends email messages with your own
    # Amazon SES configuration.
    member email_subject_by_link : ::String, "EmailSubjectByLink"

    # The configuration of verification emails to contain a clickable link
    # or a verification code.
    #
    # For link, your template body must contain link text in the format
    # `{##Click here##}`. "Click here" in the example is a customizable
    # string. For code, your template body must contain a code placeholder
    # in the format `{####}`.
    member default_email_option : (AWS::CognitoIdentityProvider::DefaultEmailOptionType | ::String), "DefaultEmailOption", converter: AWS::CognitoIdentityProvider::Converters::DefaultEmailOptionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::VerifiedAttributeType, VerifiedAttributeType,
    {PhoneNumber, "phone_number", ""},
    {Email, "email", ""},
  )

  class VerifySoftwareTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken"

    # The session ID from an `AssociateSoftwareToken` request.
    member session : ::String, "Session"

    # **Required.**
    # A TOTP that the user generated in their configured authenticator app.
    member user_code : ::String, "UserCode", required: true

    # A friendly name for the device that's running the TOTP authenticator.
    member friendly_device_name : ::String, "FriendlyDeviceName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", session="
      io << "[REDACTED]"
      io << ", user_code="
      io << "[REDACTED]"
      io << ", friendly_device_name="
      @friendly_device_name.inspect(io)
      io << ">"
    end
  end

  class VerifySoftwareTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Cognito can accept or reject the code that you provide. This
    # response parameter indicates the success of TOTP verification. Some
    # reasons that this operation might return an error are clock skew on
    # the user's device and excessive retries.
    member status : (AWS::CognitoIdentityProvider::VerifySoftwareTokenResponseType | ::String), "Status", converter: AWS::CognitoIdentityProvider::Converters::VerifySoftwareTokenResponseType

    # This session ID satisfies an `MFA_SETUP` challenge. Supply the session
    # ID in your challenge response.
    member session : ::String, "Session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::VerifySoftwareTokenResponseType, VerifySoftwareTokenResponseType,
    {Success, "SUCCESS", ""},
    {Error, "ERROR", ""},
  )

  # Represents the request to verify user attributes.
  class VerifyUserAttributeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid access token that Amazon Cognito issued to the currently
    # signed-in user. Must include a scope claim for
    # `aws.cognito.signin.user.admin`.
    member access_token : ::String, "AccessToken", required: true

    # **Required.**
    # The name of the attribute that you want to verify.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The verification code that your user pool sent to the added or changed
    # attribute, for example the user's email address.
    member code : ::String, "Code", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", attribute_name="
      @attribute_name.inspect(io)
      io << ", code="
      @code.inspect(io)
      io << ">"
    end
  end

  # A container representing the response from the server from the request
  # to verify user attributes.
  class VerifyUserAttributeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct WebAuthnChallengeNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the challenge from `StartWebAuthn`
  # registration has expired.
  class WebAuthnChallengeNotFoundException < ServiceError
    json_error WebAuthnChallengeNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct WebAuthnClientMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the access token is for a different client
  # than the one in the original `StartWebAuthnRegistration` request.
  class WebAuthnClientMismatchException < ServiceError
    json_error WebAuthnClientMismatchExceptionPayload, message: message, message_key: "message"
  end

  struct WebAuthnConfigurationMissingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user pool doesn't have a configured
  # relying party id or a user pool domain.
  class WebAuthnConfigurationMissingException < ServiceError
    json_error WebAuthnConfigurationMissingExceptionPayload, message: message, message_key: "message"
  end

  # Settings for authentication (MFA) with passkey, or webauthN, biometric
  # and security-key devices in a user pool. Configures the following:
  #
  # - Configuration for requiring user-verification support in passkeys.
  # - The user pool relying-party ID. This is the domain, typically your
  #   user pool domain, that user's passkey providers should trust as a
  #   receiver of passkey authentication.
  # - The providers that you want to allow as origins for passkey
  #   authentication.
  class WebAuthnConfigurationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sets or displays the authentication domain, typically your user pool
    # domain, that passkey providers must use as a relying party (RP) in
    # their configuration.
    #
    # Under the following conditions, the passkey relying party ID must be
    # the fully-qualified domain name of your custom domain:
    #
    # - The user pool is configured for passkey authentication.
    # - The user pool has a custom domain, whether or not it also has a
    #   prefix domain.
    # - Your application performs authentication with managed login or the
    #   classic hosted UI.
    member relying_party_id : ::String, "RelyingPartyId"

    # When `required`, users can only register and sign in users with
    # passkeys that are capable of [user
    # verification](https://www.w3.org/TR/webauthn-2/#enum-userVerificationRequirement).
    # When `preferred`, your user pool doesn't require the use of
    # authenticators with user verification but encourages it.
    member user_verification : (AWS::CognitoIdentityProvider::UserVerificationType | ::String), "UserVerification", converter: AWS::CognitoIdentityProvider::Converters::UserVerificationType

    # Sets whether passkeys can be used as multi-factor authentication
    # (MFA). When set to `MULTI_FACTOR_WITH_USER_VERIFICATION`, passkey
    # authentication with user verification satisfies MFA requirements. When
    # set to `SINGLE_FACTOR` or not set, passkeys are a single
    # authentication factor. To activate this setting, your user pool must
    # be in the [Essentials
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-essentials.html)
    # or higher.
    member factor_configuration : (AWS::CognitoIdentityProvider::WebAuthnFactorConfigurationType | ::String), "FactorConfiguration", converter: AWS::CognitoIdentityProvider::Converters::WebAuthnFactorConfigurationType

    define_shape_methods
  end

  # The details of a passkey, or webauthN, biometric or security-key
  # authentication factor for a user.
  class WebAuthnCredentialDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the passkey credential.
    member credential_id : ::String, "CredentialId", required: true

    # **Required.**
    # An automatically-generated friendly name for the passkey credential.
    member friendly_credential_name : ::String, "FriendlyCredentialName", required: true

    # **Required.**
    # The relying-party ID of the provider for the passkey credential.
    member relying_party_id : ::String, "RelyingPartyId", required: true

    # **Required.**
    # Information about the transport methods of the passkey credential, for
    # example USB or Bluetooth Low Energy.
    member authenticator_transports : ::Array(::String), "AuthenticatorTransports", required: true

    # **Required.**
    # The date and time when the item was created. Amazon Cognito returns
    # this timestamp in UNIX epoch time format. Your SDK might render the
    # output in a human-readable format like ISO 8601 or a Java `Date`
    # object.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The general category of the passkey authenticator. Can be a platform,
    # or on-device authenticator like a built-in fingerprint scanner, or a
    # cross-platform device that's not attached to the device like a
    # Bluetooth security key.
    member authenticator_attachment : ::String, "AuthenticatorAttachment"

    define_shape_methods
  end

  struct WebAuthnCredentialNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when a user presents passkey credentials from
  # an unsupported device or provider.
  class WebAuthnCredentialNotSupportedException < ServiceError
    json_error WebAuthnCredentialNotSupportedExceptionPayload, message: message, message_key: "message"
  end

  # The configuration of passkey authentication as a single factor or a
  # multi-factor authentication (MFA) method. When set to
  # `MULTI_FACTOR_WITH_USER_VERIFICATION`, your user pool requires passkey
  # authenticators to perform [user
  # verification](https://www.w3.org/TR/webauthn-2/#user-verification), for
  # example a biometric or PIN. User verification combined with the passkey
  # constitutes multi-factor authentication. When set to `SINGLE_FACTOR`,
  # passkeys are a single authentication factor.
  ::AWS::Core.define_aws_enum(::AWS::CognitoIdentityProvider::WebAuthnFactorConfigurationType, WebAuthnFactorConfigurationType,
    {SingleFactor, "SINGLE_FACTOR", ""},
    {MultiFactorWithUserVerification, "MULTI_FACTOR_WITH_USER_VERIFICATION", ""},
  )

  # A user's preference for using passkey, or WebAuthn, multi-factor
  # authentication (MFA). Turns passkey MFA on and off for the user. Unlike
  # other MFA settings types, this type doesn't include a `PreferredMfa`
  # option because passkey MFA applies only when passkey is the first
  # authentication factor.
  class WebAuthnMfaSettingsType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether passkey MFA is activated for a user. When activated,
    # the user's passkey authentication requires user verification, and
    # passkey sign-in is available when MFA is required. The user must also
    # have at least one other MFA method such as SMS, TOTP, or email
    # activated to prevent account lockout.
    member enabled : ::Bool, "Enabled", default: false

    define_shape_methods
  end

  struct WebAuthnNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the passkey feature isn't enabled for the
  # user pool.
  class WebAuthnNotEnabledException < ServiceError
    json_error WebAuthnNotEnabledExceptionPayload, message: message, message_key: "message"
  end

  struct WebAuthnOriginNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the passkey credential's registration
  # origin does not align with the user pool relying party id.
  class WebAuthnOriginNotAllowedException < ServiceError
    json_error WebAuthnOriginNotAllowedExceptionPayload, message: message, message_key: "message"
  end

  struct WebAuthnRelyingPartyMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the given passkey credential is associated
  # with a different relying party ID than the user pool relying party ID.
  class WebAuthnRelyingPartyMismatchException < ServiceError
    json_error WebAuthnRelyingPartyMismatchExceptionPayload, message: message, message_key: "message"
  end
end
