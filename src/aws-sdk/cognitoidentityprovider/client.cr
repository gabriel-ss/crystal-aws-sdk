require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CognitoIdentityProvider
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSCognitoIdentityProviderService", "cognito-idp", "1.1", config, sdk_id: "Cognito Identity Provider")
    end

    # Adds additional user attributes to the user pool schema. Custom
    # attributes can be mutable or immutable and have a `custom:` or `dev:`
    # prefix. For more information, see [Custom
    # attributes](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-attributes.html#user-pool-settings-custom-attributes).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation add_custom_attributes, "AddCustomAttributes", ::AWS::CognitoIdentityProvider::AddCustomAttributesRequest, ::AWS::CognitoIdentityProvider::AddCustomAttributesResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserImportInProgressException]

    # Creates a new client secret for an existing confidential user pool app
    # client. Supports up to 2 active secrets per app client for
    # zero-downtime credential rotation workflows.
    #
    # `DescribeUserPoolClient` and `UpdateUserPoolClient` don't return
    # secrets that you add with this operation.
    json_operation add_user_pool_client_secret, "AddUserPoolClientSecret", ::AWS::CognitoIdentityProvider::AddUserPoolClientSecretRequest, ::AWS::CognitoIdentityProvider::AddUserPoolClientSecretResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Adds a user to a group. A user who is in a group can present a
    # preferred-role claim to an identity pool, and populates a
    # `cognito:groups` claim to their access and identity tokens.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_add_user_to_group, "AdminAddUserToGroup", ::AWS::CognitoIdentityProvider::AdminAddUserToGroupRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Confirms user sign-up as an administrator.
    #
    # This request sets a user account active in a user pool that [requires
    # confirmation of new user
    # accounts](https://docs.aws.amazon.com/cognito/latest/developerguide/signing-up-users-in-your-app.html#signing-up-users-in-your-app-and-confirming-them-as-admin)
    # before they can sign in. You can configure your user pool to not send
    # confirmation codes to new users and instead confirm them with this API
    # operation on the back end.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    #
    # To configure your user pool to require administrative confirmation of
    # users, set `AllowAdminCreateUserOnly` to `true` in a `CreateUserPool`
    # or `UpdateUserPool` request.
    json_operation admin_confirm_sign_up, "AdminConfirmSignUp", ::AWS::CognitoIdentityProvider::AdminConfirmSignUpRequest, ::AWS::CognitoIdentityProvider::AdminConfirmSignUpResponse,
      errors: [InternalErrorException, InvalidLambdaResponseException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyFailedAttemptsException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotFoundException]

    # Creates a new user in the specified user pool.
    #
    # If `MessageAction` isn't set, the default is to send a welcome message
    # via email or phone (SMS).
    #
    # This message is based on a template that you configured in your call
    # to create or update a user pool. This template includes your custom
    # sign-up instructions and placeholders for user name and temporary
    # password.
    #
    # Alternatively, you can call `AdminCreateUser` with `SUPPRESS` for the
    # `MessageAction` parameter, and Amazon Cognito won't send any email.
    #
    # In either case, if the user has a password, they will be in the
    # `FORCE_CHANGE_PASSWORD` state until they sign in and set their
    # password. Your invitation message template must have the `{####}`
    # password placeholder if your users have passwords. If your template
    # doesn't have this placeholder, Amazon Cognito doesn't deliver the
    # invitation message. In this case, you must update your message
    # template and resend the password with a new `AdminCreateUser` request
    # with a `MessageAction` value of `RESEND`.
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_create_user, "AdminCreateUser", ::AWS::CognitoIdentityProvider::AdminCreateUserRequest, ::AWS::CognitoIdentityProvider::AdminCreateUserResponse,
      errors: [CodeDeliveryFailureException, InternalErrorException, InvalidLambdaResponseException, InvalidParameterException, InvalidPasswordException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, NotAuthorizedException, OperationNotEnabledException, PreconditionNotMetException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UnsupportedUserStateException, UserLambdaValidationException, UsernameExistsException, UserNotFoundException],
      traits: {response_contains_sensitive: true}

    # Deletes a user's registered time-based one-time password (TOTP)
    # multi-factor authentication (MFA) factor, also known as a software
    # token. After this operation, the user can no longer sign in with TOTP
    # MFA, and can register a new TOTP factor with `AssociateSoftwareToken`.
    # Use this operation when a user loses access to their TOTP-generating
    # device, for example, a lost or reset phone, and needs to register a
    # new one.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_delete_software_token, "AdminDeleteSoftwareToken", ::AWS::CognitoIdentityProvider::AdminDeleteSoftwareTokenRequest, ::AWS::CognitoIdentityProvider::AdminDeleteSoftwareTokenResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException]

    # Deletes a user profile in your user pool.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_delete_user, "AdminDeleteUser", ::AWS::CognitoIdentityProvider::AdminDeleteUserRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Deletes attribute values from a user. This operation doesn't affect
    # tokens for existing user sessions. The next ID token that the user
    # receives will no longer have the deleted attributes.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_delete_user_attributes, "AdminDeleteUserAttributes", ::AWS::CognitoIdentityProvider::AdminDeleteUserAttributesRequest, ::AWS::CognitoIdentityProvider::AdminDeleteUserAttributesResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Prevents the user from signing in with the specified external (SAML or
    # social) identity provider (IdP). If the user that you want to
    # deactivate is a Amazon Cognito user pools native username + password
    # user, they can't use their password to sign in. If the user to
    # deactivate is a linked external IdP user, any link between that user
    # and an existing user is removed. When the external user signs in
    # again, and the user is no longer attached to the previously linked
    # `DestinationUser`, the user must create a new user account.
    #
    # The value of `ProviderName` must match the name of a user pool IdP.
    #
    # To deactivate a local user, set `ProviderName` to `Cognito` and the
    # `ProviderAttributeName` to `Cognito_Subject`. The
    # `ProviderAttributeValue` must be user's local username.
    #
    # The `ProviderAttributeName` must always be `Cognito_Subject` for
    # social IdPs. The `ProviderAttributeValue` must always be the exact
    # subject that was used when the user was originally linked as a source
    # user.
    #
    # For de-linking a SAML identity, there are two scenarios. If the linked
    # identity has not yet been used to sign in, the `ProviderAttributeName`
    # and `ProviderAttributeValue` must be the same values that were used
    # for the `SourceUser` when the identities were originally linked using
    # `AdminLinkProviderForUser` call. This is also true if the linking was
    # done with `ProviderAttributeName` set to `Cognito_Subject`. If the
    # user has already signed in, the `ProviderAttributeName` must be
    # `Cognito_Subject` and `ProviderAttributeValue` must be the `NameID`
    # from their SAML assertion.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_disable_provider_for_user, "AdminDisableProviderForUser", ::AWS::CognitoIdentityProvider::AdminDisableProviderForUserRequest, ::AWS::CognitoIdentityProvider::AdminDisableProviderForUserResponse,
      errors: [AliasExistsException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Deactivates a user profile and revokes all access tokens for the user.
    # A deactivated user can't sign in, but still appears in the responses
    # to `ListUsers` API requests.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_disable_user, "AdminDisableUser", ::AWS::CognitoIdentityProvider::AdminDisableUserRequest, ::AWS::CognitoIdentityProvider::AdminDisableUserResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Activates sign-in for a user profile that previously had sign-in
    # access disabled.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_enable_user, "AdminEnableUser", ::AWS::CognitoIdentityProvider::AdminEnableUserRequest, ::AWS::CognitoIdentityProvider::AdminEnableUserResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Forgets, or deletes, a remembered device from a user's profile. After
    # you forget the device, the user can no longer complete device
    # authentication with that device and when applicable, must submit MFA
    # codes again. For more information, see [Working with
    # devices](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_forget_device, "AdminForgetDevice", ::AWS::CognitoIdentityProvider::AdminForgetDeviceRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Given the device key, returns details for a user's device. For more
    # information, see [Working with
    # devices](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_get_device, "AdminGetDevice", ::AWS::CognitoIdentityProvider::AdminGetDeviceRequest, ::AWS::CognitoIdentityProvider::AdminGetDeviceResponse,
      errors: [InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Given a username, returns details about a user profile in a user pool.
    # You can specify alias attributes in the `Username` request parameter.
    #
    # This operation contributes to your monthly active user (MAU) count for
    # the purpose of billing.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_get_user, "AdminGetUser", ::AWS::CognitoIdentityProvider::AdminGetUserRequest, ::AWS::CognitoIdentityProvider::AdminGetUserResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException],
      traits: {response_contains_sensitive: true}

    # Lists the authentication options for a user in a user pool. Returns
    # the following:
    #
    # - The user's multi-factor authentication (MFA) preferences.
    # - The user's options for choice-based authentication with the
    #   `USER_AUTH` flow.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_get_user_auth_factors, "AdminGetUserAuthFactors", ::AWS::CognitoIdentityProvider::AdminGetUserAuthFactorsRequest, ::AWS::CognitoIdentityProvider::AdminGetUserAuthFactorsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException],
      traits: {response_contains_sensitive: true}

    # Starts sign-in for applications with a server-side component, for
    # example a traditional web application. This operation specifies the
    # authentication flow that you'd like to begin. The authentication flow
    # that you specify must be supported in your app client configuration.
    # For more information about authentication flows, see [Authentication
    # flows](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-authentication-flow-methods.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_initiate_auth, "AdminInitiateAuth", ::AWS::CognitoIdentityProvider::AdminInitiateAuthRequest, ::AWS::CognitoIdentityProvider::AdminInitiateAuthResponse,
      errors: [FeatureUnavailableInTierException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, InvalidUserPoolConfigurationException, MFAMethodNotFoundException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UnsupportedOperationException, UserLambdaValidationException, UserNotConfirmedException, UserNotFoundException],
      traits: {response_contains_sensitive: true}

    # Links an existing user account in a user pool, or `DestinationUser`,
    # to an identity from an external IdP, or `SourceUser`, based on a
    # specified attribute name and value from the external IdP.
    #
    # This operation connects a local user profile with a user identity who
    # hasn't yet signed in from their third-party IdP. When the user signs
    # in with their IdP, they get access-control configuration from the
    # local user profile. Linked local users can also sign in with SDK-based
    # API operations like `InitiateAuth` after they sign in at least once
    # through their IdP. For more information, see [Linking federated
    # users](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation-consolidate-users.html).
    #
    # **Note:**
    #
    # The maximum number of federated identities linked to a user is five.
    #
    # **Important:**
    #
    # Because this API allows a user with an external federated identity to
    # sign in as a local user, it is critical that it only be used with
    # external IdPs and linked attributes that you trust.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_link_provider_for_user, "AdminLinkProviderForUser", ::AWS::CognitoIdentityProvider::AdminLinkProviderForUserRequest, ::AWS::CognitoIdentityProvider::AdminLinkProviderForUserResponse,
      errors: [AliasExistsException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Lists a user's registered devices. Remembered devices are used in
    # authentication services where you offer a "Remember me" option for
    # users who you want to permit to sign in without MFA from a trusted
    # device. Users can bypass MFA while your application performs device
    # SRP authentication on the back end. For more information, see [Working
    # with
    # devices](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_list_devices, "AdminListDevices", ::AWS::CognitoIdentityProvider::AdminListDevicesRequest, ::AWS::CognitoIdentityProvider::AdminListDevicesResponse,
      errors: [InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists the groups that a user belongs to. User pool groups are
    # identifiers that you can reference from the contents of ID and access
    # tokens, and set preferred IAM roles for identity-pool authentication.
    # For more information, see [Adding groups to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-user-groups.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_list_groups_for_user, "AdminListGroupsForUser", ::AWS::CognitoIdentityProvider::AdminListGroupsForUserRequest, ::AWS::CognitoIdentityProvider::AdminListGroupsForUserResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Requests a history of user activity and any risks detected as part of
    # Amazon Cognito threat protection. For more information, see [Viewing
    # user event
    # history](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-adaptive-authentication.html#user-pool-settings-adaptive-authentication-event-user-history).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_list_user_auth_events, "AdminListUserAuthEvents", ::AWS::CognitoIdentityProvider::AdminListUserAuthEventsRequest, ::AWS::CognitoIdentityProvider::AdminListUserAuthEventsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException, UserPoolAddOnNotEnabledException]

    # Lists the active sessions for a specified user as an administrator.
    # The response includes both token sessions and SSO sessions. Only
    # active sessions are returned; revoked and expired sessions aren't
    # included. Amazon Cognito returns all of a user's sessions in a single
    # page of up to 125 sessions. The results are eventually consistent, and
    # new sessions are typically included within a few seconds.
    json_operation admin_list_user_sessions, "AdminListUserSessions", ::AWS::CognitoIdentityProvider::AdminListUserSessionsRequest, ::AWS::CognitoIdentityProvider::AdminListUserSessionsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException],
      traits: {response_contains_sensitive: true}

    # Given a username and a group name, removes them from the group. User
    # pool groups are identifiers that you can reference from the contents
    # of ID and access tokens, and set preferred IAM roles for identity-pool
    # authentication. For more information, see [Adding groups to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-user-groups.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_remove_user_from_group, "AdminRemoveUserFromGroup", ::AWS::CognitoIdentityProvider::AdminRemoveUserFromGroupRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Begins the password reset process. Sets the requested user’s account
    # into a `RESET_REQUIRED` status, and sends them a password-reset code.
    # Your user pool also sends the user a notification with a reset code
    # and the information that their password has been reset. At sign-in,
    # your application or the managed login session receives a challenge to
    # complete the reset by confirming the code and setting a new password.
    #
    # To use this API operation, your user pool must have self-service
    # account recovery configured.
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_reset_user_password, "AdminResetUserPassword", ::AWS::CognitoIdentityProvider::AdminResetUserPasswordRequest, ::AWS::CognitoIdentityProvider::AdminResetUserPasswordResponse,
      errors: [InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotFoundException]

    # Some API operations in a user pool generate a challenge, like a prompt
    # for an MFA code, for device authentication that bypasses MFA, or for a
    # custom authentication challenge. An `AdminRespondToAuthChallenge` API
    # request provides the answer to that challenge, like a code or a secure
    # remote password (SRP). The parameters of a response to an
    # authentication challenge vary with the type of challenge.
    #
    # For more information about custom authentication challenges, see
    # [Custom authentication challenge Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-challenge.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_respond_to_auth_challenge, "AdminRespondToAuthChallenge", ::AWS::CognitoIdentityProvider::AdminRespondToAuthChallengeRequest, ::AWS::CognitoIdentityProvider::AdminRespondToAuthChallengeResponse,
      errors: [AliasExistsException, CodeMismatchException, ExpiredCodeException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidPasswordException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, InvalidUserPoolConfigurationException, MFAMethodNotFoundException, NotAuthorizedException, OperationNotEnabledException, PasswordHistoryPolicyViolationException, PasswordResetRequiredException, ResourceNotFoundException, SoftwareTokenMFANotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotConfirmedException, UserNotFoundException],
      traits: {response_contains_sensitive: true}

    # Revokes a specific user session as an administrator. Amazon Cognito
    # revokes all refresh and access tokens that are associated with the
    # session and deletes the session record. You can revoke either a token
    # session or an SSO session, and you can optionally cascade the
    # revocation to linked sessions.
    json_operation admin_revoke_user_session, "AdminRevokeUserSession", ::AWS::CognitoIdentityProvider::AdminRevokeUserSessionRequest, ::AWS::CognitoIdentityProvider::AdminRevokeUserSessionResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Sets the user's multi-factor authentication (MFA) preference,
    # including which MFA options are activated, and if any are preferred.
    # Only one factor can be set as preferred. The preferred MFA factor will
    # be used to authenticate a user if multiple factors are activated. If
    # multiple options are activated and no preference is set, a challenge
    # to choose an MFA option will be returned during sign-in.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_set_user_mfa_preference, "AdminSetUserMFAPreference", ::AWS::CognitoIdentityProvider::AdminSetUserMFAPreferenceRequest, ::AWS::CognitoIdentityProvider::AdminSetUserMFAPreferenceResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, UserNotConfirmedException, UserNotFoundException]

    # Sets the specified user's password in a user pool. This operation
    # administratively sets a temporary or permanent password for a user.
    # With this operation, you can bypass self-service password changes and
    # permit immediate sign-in with the password that you set. To do this,
    # set `Permanent` to `true`.
    #
    # You can also set a new temporary password in this request, send it to
    # a user, and require them to choose a new password on their next
    # sign-in. To do this, set `Permanent` to `false`.
    #
    # If the password is temporary, the user's `Status` becomes
    # `FORCE_CHANGE_PASSWORD`. When the user next tries to sign in, the
    # `InitiateAuth` or `AdminInitiateAuth` response includes the
    # `NEW_PASSWORD_REQUIRED` challenge. If the user doesn't sign in before
    # the temporary password expires, they can no longer sign in and you
    # must repeat this operation to set a temporary or permanent password
    # for them.
    #
    # After the user sets a new password, or if you set a permanent
    # password, their status becomes `Confirmed`.
    #
    # `AdminSetUserPassword` can set a password for the user profile that
    # Amazon Cognito creates for third-party federated users. When you set a
    # password, the federated user's status changes from `EXTERNAL_PROVIDER`
    # to `CONFIRMED`. A user in this state can sign in as a federated user,
    # and initiate authentication flows in the API like a linked native
    # user. They can also modify their password and attributes in
    # token-authenticated API requests like `ChangePassword` and
    # `UpdateUserAttributes`. As a best security practice and to keep users
    # in sync with your external IdP, don't set passwords on federated user
    # profiles. To set up a federated user for native sign-in with a linked
    # native user, refer to [Linking federated users to an existing user
    # profile](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation-consolidate-users.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_set_user_password, "AdminSetUserPassword", ::AWS::CognitoIdentityProvider::AdminSetUserPasswordRequest, ::AWS::CognitoIdentityProvider::AdminSetUserPasswordResponse,
      errors: [InternalErrorException, InvalidParameterException, InvalidPasswordException, NotAuthorizedException, OperationNotEnabledException, PasswordHistoryPolicyViolationException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # *This action is no longer supported.* You can use it to configure only
    # SMS MFA. You can't use it to configure time-based one-time password
    # (TOTP) software token MFA.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_set_user_settings, "AdminSetUserSettings", ::AWS::CognitoIdentityProvider::AdminSetUserSettingsRequest, ::AWS::CognitoIdentityProvider::AdminSetUserSettingsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, UserNotFoundException]

    # Provides the feedback for an authentication event generated by threat
    # protection features. Your response indicates that you think that the
    # event either was from a valid user or was an unwanted authentication
    # attempt. This feedback improves the risk evaluation decision for the
    # user pool as part of Amazon Cognito threat protection. To activate
    # this setting, your user pool must be on the [Plus
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
    #
    # To train the threat-protection model to recognize trusted and
    # untrusted sign-in characteristics, configure threat protection in
    # audit-only mode and provide a mechanism for users or administrators to
    # submit feedback. Your feedback can tell Amazon Cognito that a risk
    # rating was assigned at a level you don't agree with.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_update_auth_event_feedback, "AdminUpdateAuthEventFeedback", ::AWS::CognitoIdentityProvider::AdminUpdateAuthEventFeedbackRequest, ::AWS::CognitoIdentityProvider::AdminUpdateAuthEventFeedbackResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException, UserPoolAddOnNotEnabledException]

    # Updates the status of a user's device so that it is marked as
    # remembered or not remembered for the purpose of device authentication.
    # Device authentication is a "remember me" mechanism that silently
    # completes sign-in from trusted devices with a device key instead of a
    # user-provided MFA code. This operation changes the status of a device
    # without deleting it, so you can enable it again later. For more
    # information about device authentication, see [Working with
    # devices](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_update_device_status, "AdminUpdateDeviceStatus", ::AWS::CognitoIdentityProvider::AdminUpdateDeviceStatusRequest, ::AWS::CognitoIdentityProvider::AdminUpdateDeviceStatusResponse,
      errors: [InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Updates the specified user's attributes. To delete an attribute from
    # your user, submit the attribute in your API request with a blank
    # value.
    #
    # For custom attributes, you must add a `custom:` prefix to the
    # attribute name, for example `custom:department`.
    #
    # This operation can set a user's email address or phone number as
    # verified and permit immediate sign-in in user pools that require
    # verification of these attributes. To do this, set the `email_verified`
    # or `phone_number_verified` attribute to `true`.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    json_operation admin_update_user_attributes, "AdminUpdateUserAttributes", ::AWS::CognitoIdentityProvider::AdminUpdateUserAttributesRequest, ::AWS::CognitoIdentityProvider::AdminUpdateUserAttributesResponse,
      errors: [AliasExistsException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotFoundException]

    # Invalidates the identity, access, and refresh tokens that Amazon
    # Cognito issued to a user. Call this operation with your administrative
    # credentials when your user signs out of your app. This results in the
    # following behavior.
    #
    # - Amazon Cognito no longer accepts *token-authorized* user operations
    #   that you authorize with a signed-out user's access tokens. For more
    #   information, see [Using the Amazon Cognito user pools API and user
    #   pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #   Amazon Cognito returns an `Access Token has been revoked` error when
    #   your app attempts to authorize a user pools API request with a
    #   revoked access token that contains the scope
    #   `aws.cognito.signin.user.admin`.
    # - Amazon Cognito no longer accepts a signed-out user's ID token in a
    #   [GetId](https://docs.aws.amazon.com/cognitoidentity/latest/APIReference/API_GetId.html)
    #   request to an identity pool with `ServerSideTokenCheck` enabled for
    #   its user pool IdP configuration in
    #   [CognitoIdentityProvider](https://docs.aws.amazon.com/cognitoidentity/latest/APIReference/API_CognitoIdentityProvider.html).
    # - Amazon Cognito no longer accepts a signed-out user's refresh tokens
    #   in refresh requests.
    #
    # Other requests might be valid until your user's token expires. This
    # operation doesn't clear the [managed
    # login](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html)
    # session cookie. To clear the session for a user who signed in with
    # managed login or the classic hosted UI, direct their browser session
    # to the [logout
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/logout-endpoint.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation admin_user_global_sign_out, "AdminUserGlobalSignOut", ::AWS::CognitoIdentityProvider::AdminUserGlobalSignOutRequest, ::AWS::CognitoIdentityProvider::AdminUserGlobalSignOutResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException]

    # Assigns an Amazon Cognito managed login branding style to an app
    # client. The app client then displays that style in managed login. You
    # can assign one style to multiple app clients and reuse a single style
    # across your user pool.
    #
    # When the app client currently displays another style, this operation
    # moves it to the requested style in one step, so that managed login is
    # never without a style. The style that the app client left remains in
    # your user pool, even when it has no other app clients. You can assign
    # it to app clients again, or delete it.
    #
    # When the app client already displays the requested style, this
    # operation changes nothing and returns the existing assignment.
    #
    # You can assign a style to a maximum of 100 app clients. For more
    # information about quotas, see [Quotas in Amazon
    # Cognito](https://docs.aws.amazon.com/cognito/latest/developerguide/quotas.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation associate_managed_login_branding, "AssociateManagedLoginBranding", ::AWS::CognitoIdentityProvider::AssociateManagedLoginBrandingRequest, ::AWS::CognitoIdentityProvider::AssociateManagedLoginBrandingResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Begins setup of time-based one-time password (TOTP) multi-factor
    # authentication (MFA) for a user, with a unique private key that Amazon
    # Cognito generates and returns in the API response. You can authorize
    # an `AssociateSoftwareToken` request with either the user's access
    # token, or a session string from a challenge response that you received
    # from Amazon Cognito.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    json_operation associate_software_token, "AssociateSoftwareToken", ::AWS::CognitoIdentityProvider::AssociateSoftwareTokenRequest, ::AWS::CognitoIdentityProvider::AssociateSoftwareTokenResponse,
      errors: [ConcurrentModificationException, ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, SoftwareTokenMFANotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Assigns a set of Amazon Cognito terms documents to an app client. The
    # app client then displays links to those documents in the sign-up page
    # of managed login. You can assign one set of terms documents to
    # multiple app clients and reuse a single set across your user pool.
    #
    # An app client displays one set of terms documents for each
    # `TermsName`, for example one `terms-of-use` document and one
    # `privacy-policy` document. When the app client is already assigned
    # another set with the same `TermsName`, this operation moves it to the
    # requested set in one step. The set that the app client left remains in
    # your user pool, even when it has no other app clients. You can assign
    # it to app clients again, or delete it.
    #
    # When the `TermsName` differs, the app client keeps its existing
    # assignment and gains an additional one.
    #
    # When the app client is already assigned the requested terms documents,
    # this operation changes nothing and returns the existing assignment.
    #
    # You can assign a set of terms documents to a maximum of 100 app
    # clients. For more information about quotas, see [Quotas in Amazon
    # Cognito](https://docs.aws.amazon.com/cognito/latest/developerguide/quotas.html).
    #
    # For more information, see [Terms
    # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation associate_terms, "AssociateTerms", ::AWS::CognitoIdentityProvider::AssociateTermsRequest, ::AWS::CognitoIdentityProvider::AssociateTermsResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Cancels a point-in-time recovery of a user pool before Amazon Cognito
    # applies any changes. You can cancel a recovery when its status is
    # `PREVIEW_GENERATING` or `PREVIEW_GENERATED`. When you cancel a
    # recovery, Amazon Cognito discards the recovery preview, resumes write
    # operations in the user pool, and sets the status of the recovery to
    # `PREVIEW_CANCELLED`. Your user pool data doesn't change.
    #
    # You can't cancel a recovery after you start it with a request.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation cancel_point_in_time_recovery, "CancelPointInTimeRecovery", ::AWS::CognitoIdentityProvider::CancelPointInTimeRecoveryRequest, ::AWS::CognitoIdentityProvider::CancelPointInTimeRecoveryResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Changes the password for the currently signed-in user.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation change_password, "ChangePassword", ::AWS::CognitoIdentityProvider::ChangePasswordRequest, ::AWS::CognitoIdentityProvider::ChangePasswordResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, InvalidPasswordException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PasswordHistoryPolicyViolationException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Completes registration of a passkey authenticator for the currently
    # signed-in user.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    json_operation complete_web_authn_registration, "CompleteWebAuthnRegistration", ::AWS::CognitoIdentityProvider::CompleteWebAuthnRegistrationRequest, ::AWS::CognitoIdentityProvider::CompleteWebAuthnRegistrationResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, TooManyRequestsException, WebAuthnChallengeNotFoundException, WebAuthnClientMismatchException, WebAuthnCredentialNotSupportedException, WebAuthnNotEnabledException, WebAuthnOriginNotAllowedException, WebAuthnRelyingPartyMismatchException],
      traits: {unsigned: true}

    # Confirms a device that a user wants to remember. A remembered device
    # is a "Remember me on this device" option for user pools that perform
    # authentication with the device key of a trusted device in the back
    # end, instead of a user-provided MFA code. For more information about
    # device authentication, see [Working with user devices in your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation confirm_device, "ConfirmDevice", ::AWS::CognitoIdentityProvider::ConfirmDeviceRequest, ::AWS::CognitoIdentityProvider::ConfirmDeviceResponse,
      errors: [DeviceKeyExistsException, ForbiddenException, InternalErrorException, InvalidLambdaResponseException, InvalidParameterException, InvalidPasswordException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UsernameExistsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # This public API operation accepts a confirmation code that Amazon
    # Cognito sent to a user and accepts a new password for that user.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation confirm_forgot_password, "ConfirmForgotPassword", ::AWS::CognitoIdentityProvider::ConfirmForgotPasswordRequest, ::AWS::CognitoIdentityProvider::ConfirmForgotPasswordResponse,
      errors: [CodeMismatchException, ExpiredCodeException, ForbiddenException, InternalErrorException, InvalidLambdaResponseException, InvalidParameterException, InvalidPasswordException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PasswordHistoryPolicyViolationException, ResourceNotFoundException, TooManyFailedAttemptsException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Confirms the account of a new user. This public API operation submits
    # a code that Amazon Cognito sent to your user when they signed up in
    # your user pool. After your user enters their code, they confirm
    # ownership of the email address or phone number that they provided, and
    # their user account becomes active. Depending on your user pool
    # configuration, your users will receive their confirmation code in an
    # email or SMS message.
    #
    # Local users who signed up in your user pool are the only type of user
    # who can confirm sign-up with a code. Users who federate through an
    # external identity provider (IdP) have already been confirmed by their
    # IdP.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation confirm_sign_up, "ConfirmSignUp", ::AWS::CognitoIdentityProvider::ConfirmSignUpRequest, ::AWS::CognitoIdentityProvider::ConfirmSignUpResponse,
      errors: [AliasExistsException, CodeMismatchException, ExpiredCodeException, ForbiddenException, InternalErrorException, InvalidLambdaResponseException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyFailedAttemptsException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Creates a Client ID Metadata Document (CIMD) policy for an app client.
    # With a CIMD policy, OAuth clients can identify themselves to your user
    # pool with an HTTPS URL as their client ID. Amazon Cognito retrieves
    # the client metadata document from that URL and accepts the client only
    # when the URL matches one of the URL patterns in the policy.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_cimd_policy, "CreateCIMDPolicy", ::AWS::CognitoIdentityProvider::CreateCIMDPolicyRequest, ::AWS::CognitoIdentityProvider::CreateCIMDPolicyResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Creates a new group in the specified user pool. For more information
    # about user pool groups, see [Adding groups to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-user-groups.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_group, "CreateGroup", ::AWS::CognitoIdentityProvider::CreateGroupRequest, ::AWS::CognitoIdentityProvider::CreateGroupResponse,
      errors: [GroupExistsException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Adds a configuration and trust relationship between a third-party
    # identity provider (IdP) and a user pool. Amazon Cognito accepts
    # sign-in with third-party identity providers through managed login and
    # OIDC relying-party libraries. For more information, see [Third-party
    # IdP
    # sign-in](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_identity_provider, "CreateIdentityProvider", ::AWS::CognitoIdentityProvider::CreateIdentityProviderRequest, ::AWS::CognitoIdentityProvider::CreateIdentityProviderResponse,
      errors: [DuplicateProviderException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Creates a new set of branding settings for a user pool style in Amazon
    # Cognito. This operation programmatically creates a new style in the
    # branding editor.
    #
    # To assign the new style to an app client immediately, provide a
    # `ClientId`. To create a style that you want to assign to app clients
    # later, omit `ClientId` and then assign the style with .
    #
    # Provides values for UI customization in a `Settings` JSON object and
    # image files in an `Assets` array. To send the JSON object `Document`
    # type parameter in `Settings`, you might need to update to the most
    # recent version of your Amazon Web Services SDK. To create a new style
    # with default settings, set `UseCognitoProvidedValues` to `true` and
    # don't provide values for any other options.
    #
    # This operation has a 2-megabyte request-size limit and include the CSS
    # settings and image assets for your app client. Your branding settings
    # might exceed 2MB in size. Amazon Cognito doesn't require that you pass
    # all parameters in one request and preserves existing style settings
    # that you don't specify. If your request is larger than 2MB, separate
    # it into multiple requests, each with a size smaller than the limit.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_managed_login_branding, "CreateManagedLoginBranding", ::AWS::CognitoIdentityProvider::CreateManagedLoginBrandingRequest, ::AWS::CognitoIdentityProvider::CreateManagedLoginBrandingResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, LimitExceededException, ManagedLoginBrandingExistsException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Creates a new OAuth2.0 resource server and defines custom scopes
    # within it. Resource servers are associated with custom scopes and
    # machine-to-machine (M2M) authorization. For more information, see
    # [Access control with resource
    # servers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-define-resource-servers.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_resource_server, "CreateResourceServer", ::AWS::CognitoIdentityProvider::CreateResourceServerRequest, ::AWS::CognitoIdentityProvider::CreateResourceServerResponse,
      errors: [InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Creates terms documents in an Amazon Cognito user pool. When Terms and
    # conditions and Privacy policy documents are configured, an app client
    # that is assigned them displays links to them in the sign-up page of
    # managed login for the app client.
    #
    # To assign the new terms documents to an app client immediately,
    # provide a `ClientId`. To create terms documents that you want to
    # assign to app clients later, omit `ClientId` and then assign them with
    # .
    #
    # You can provide URLs for terms documents in the languages that are
    # supported by [managed login
    # localization](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-localization).
    # Amazon Cognito directs users to the terms documents for their current
    # language, with fallback to `default` if no document exists for the
    # language.
    #
    # Each request accepts one type of terms document and a map of
    # language-to-link for that document type. You must provide both types
    # of terms documents in at least one language before Amazon Cognito
    # displays your terms documents. Supply each type in separate requests.
    #
    # For more information, see [Terms
    # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_terms, "CreateTerms", ::AWS::CognitoIdentityProvider::CreateTermsRequest, ::AWS::CognitoIdentityProvider::CreateTermsResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TermsExistsException, TooManyRequestsException]

    # Creates a user import job. You can import users into user pools from a
    # comma-separated values (CSV) file without adding Amazon Cognito MAU
    # costs to your Amazon Web Services bill.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_user_import_job, "CreateUserImportJob", ::AWS::CognitoIdentityProvider::CreateUserImportJobRequest, ::AWS::CognitoIdentityProvider::CreateUserImportJobResponse,
      errors: [InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PreconditionNotMetException, ResourceNotFoundException, TooManyRequestsException]

    # Creates a new Amazon Cognito user pool. This operation sets basic and
    # advanced configuration options.
    #
    # **Important:**
    #
    # If you don't provide a value for an attribute, Amazon Cognito sets it
    # to its default value.
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_user_pool, "CreateUserPool", ::AWS::CognitoIdentityProvider::CreateUserPoolRequest, ::AWS::CognitoIdentityProvider::CreateUserPoolResponse,
      errors: [FeatureUnavailableInTierException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, LimitExceededException, NotAuthorizedException, TierChangeNotAllowedException, TooManyRequestsException, UserPoolTaggingException]

    # Creates an app client in a user pool. This operation sets basic and
    # advanced configuration options.
    #
    # Unlike app clients created in the console, Amazon Cognito doesn't
    # automatically assign a branding style to app clients that you
    # configure with this API operation. Managed login and classic hosted UI
    # pages aren't available for your client until after you apply a
    # branding style.
    #
    # **Important:**
    #
    # If you don't provide a value for an attribute, Amazon Cognito sets it
    # to its default value.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_user_pool_client, "CreateUserPoolClient", ::AWS::CognitoIdentityProvider::CreateUserPoolClientRequest, ::AWS::CognitoIdentityProvider::CreateUserPoolClientResponse,
      errors: [FeatureUnavailableInTierException, InternalErrorException, InvalidOAuthFlowException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, ScopeDoesNotExistException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # A user pool domain hosts managed login, an authorization server and
    # web server for authentication in your application. This operation
    # creates a new user pool prefix domain or custom domain and sets the
    # managed login branding version. Set the branding version to `1` for
    # hosted UI (classic) or `2` for managed login. When you choose a custom
    # domain, you must provide an SSL certificate in the US East (N.
    # Virginia) Amazon Web Services Region in your request.
    #
    # Your prefix domain might take up to one minute to take effect. Your
    # custom domain is online within five minutes, but it can take up to one
    # hour to distribute your SSL certificate.
    #
    # For more information about adding a custom domain to your user pool,
    # see [Configuring a user pool
    # domain](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-add-custom-domain.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_user_pool_domain, "CreateUserPoolDomain", ::AWS::CognitoIdentityProvider::CreateUserPoolDomainRequest, ::AWS::CognitoIdentityProvider::CreateUserPoolDomainResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException]

    # Creates a replica of an existing user pool in a specified Amazon Web
    # Services Region. The replica enables multi-region replication for high
    # availability and disaster recovery. To create a replica, you must have
    # permissions to create user pools in the target Region.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation create_user_pool_replica, "CreateUserPoolReplica", ::AWS::CognitoIdentityProvider::CreateUserPoolReplicaRequest, ::AWS::CognitoIdentityProvider::CreateUserPoolReplicaResponse,
      errors: [FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserPoolTaggingException]

    # Deletes a Client ID Metadata Document (CIMD) policy.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation delete_cimd_policy, "DeleteCIMDPolicy", ::AWS::CognitoIdentityProvider::DeleteCIMDPolicyRequest, ::AWS::CognitoIdentityProvider::DeleteCIMDPolicyResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes a group from the specified user pool. When you delete a group,
    # that group no longer contributes to users' `cognito:preferred_group`
    # or `cognito:groups` claims, and no longer influence access-control
    # decision that are based on group membership. For more information
    # about user pool groups, see [Adding groups to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-user-groups.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation delete_group, "DeleteGroup", ::AWS::CognitoIdentityProvider::DeleteGroupRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes a user pool identity provider (IdP). After you delete an IdP,
    # users can no longer sign in to your user pool through that IdP. For
    # more information about user pool IdPs, see [Third-party IdP
    # sign-in](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation delete_identity_provider, "DeleteIdentityProvider", ::AWS::CognitoIdentityProvider::DeleteIdentityProviderRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException, UnsupportedIdentityProviderException]

    # Deletes a managed login branding style. When you delete a style, you
    # delete the branding association for an app client. When an app client
    # doesn't have a style assigned, your managed login pages for that app
    # client are nonfunctional until you create a new style or switch the
    # domain branding version.
    #
    # **Note:**
    #
    # You can't delete a style that more than one app client displays.
    # Remove the additional assignments with before you delete the style.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation delete_managed_login_branding, "DeleteManagedLoginBranding", ::AWS::CognitoIdentityProvider::DeleteManagedLoginBrandingRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes a resource server. After you delete a resource server, users
    # can no longer generate access tokens with scopes that are associate
    # with that resource server.
    #
    # Resource servers are associated with custom scopes and
    # machine-to-machine (M2M) authorization. For more information, see
    # [Access control with resource
    # servers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-define-resource-servers.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation delete_resource_server, "DeleteResourceServer", ::AWS::CognitoIdentityProvider::DeleteResourceServerRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes the terms documents with the requested ID from your app
    # client.
    #
    # **Note:**
    #
    # You can't delete terms documents that more than one app client
    # displays. Remove the additional assignments with before you delete the
    # documents.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation delete_terms, "DeleteTerms", ::AWS::CognitoIdentityProvider::DeleteTermsRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes the profile of the currently signed-in user. A deleted user
    # profile can no longer be used to sign in and can't be restored.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation delete_user, "DeleteUser", ::AWS::CognitoIdentityProvider::DeleteUserRequest, nil, return_type: Nil,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Deletes attributes from the currently signed-in user. For example,
    # your application can submit a request to this operation when a user
    # wants to remove their `birthdate` attribute value.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation delete_user_attributes, "DeleteUserAttributes", ::AWS::CognitoIdentityProvider::DeleteUserAttributesRequest, ::AWS::CognitoIdentityProvider::DeleteUserAttributesResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Deletes a user pool. After you delete a user pool, users can no longer
    # sign in to any associated applications.
    #
    # When you delete a user pool, it's no longer visible or operational in
    # your Amazon Web Services account. Amazon Cognito retains deleted user
    # pools in an inactive state for 14 days, then begins a cleanup process
    # that fully removes them from Amazon Web Services systems. In case of
    # accidental deletion, contact Amazon Web Services Support within 14
    # days for restoration assistance.
    #
    # Amazon Cognito begins full deletion of all resources from deleted user
    # pools after 14 days. In the case of large user pools, the cleanup
    # process might take significant additional time before all user data is
    # permanently deleted.
    json_operation delete_user_pool, "DeleteUserPool", ::AWS::CognitoIdentityProvider::DeleteUserPoolRequest, nil, return_type: Nil,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserImportInProgressException]

    # Deletes a user pool app client. After you delete an app client, users
    # can no longer sign in to the associated application.
    #
    # **Note:**
    #
    # Deleting an app client doesn't delete the managed login branding style
    # or the terms documents that the app client displayed. Those resources
    # remain in your user pool, and you can assign them to other app clients
    # or delete them.
    json_operation delete_user_pool_client, "DeleteUserPoolClient", ::AWS::CognitoIdentityProvider::DeleteUserPoolClientRequest, nil, return_type: Nil,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes a specific client secret from a user pool app client. You
    # cannot delete the last remaining secret for an app client.
    #
    # When you delete the secret that the app client had when you created
    # it, `DescribeUserPoolClient` and `UpdateUserPoolClient` no longer
    # return `ClientSecret` for the app client.
    json_operation delete_user_pool_client_secret, "DeleteUserPoolClientSecret", ::AWS::CognitoIdentityProvider::DeleteUserPoolClientSecretRequest, ::AWS::CognitoIdentityProvider::DeleteUserPoolClientSecretResponse,
      errors: [InternalServerException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, TooManyRequestsException]

    # Given a user pool ID and domain identifier, deletes a user pool
    # domain. After you delete a user pool domain, your managed login pages
    # and authorization server are no longer available.
    json_operation delete_user_pool_domain, "DeleteUserPoolDomain", ::AWS::CognitoIdentityProvider::DeleteUserPoolDomainRequest, ::AWS::CognitoIdentityProvider::DeleteUserPoolDomainResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException]

    # Deletes a secondary replica user pool. You can only delete replicas
    # that are in the INACTIVE status. This operation must be called from
    # the primary Region.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation delete_user_pool_replica, "DeleteUserPoolReplica", ::AWS::CognitoIdentityProvider::DeleteUserPoolReplicaRequest, ::AWS::CognitoIdentityProvider::DeleteUserPoolReplicaResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Deletes a registered passkey, or WebAuthn, authenticator for the
    # currently signed-in user.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation delete_web_authn_credential, "DeleteWebAuthnCredential", ::AWS::CognitoIdentityProvider::DeleteWebAuthnCredentialRequest, ::AWS::CognitoIdentityProvider::DeleteWebAuthnCredentialResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException],
      traits: {unsigned: true}

    # Returns the configuration of a Client ID Metadata Document (CIMD)
    # policy.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation describe_cimd_policy, "DescribeCIMDPolicy", ::AWS::CognitoIdentityProvider::DescribeCIMDPolicyRequest, ::AWS::CognitoIdentityProvider::DescribeCIMDPolicyResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Given a user pool ID and identity provider (IdP) name, returns details
    # about the IdP.
    json_operation describe_identity_provider, "DescribeIdentityProvider", ::AWS::CognitoIdentityProvider::DescribeIdentityProviderRequest, ::AWS::CognitoIdentityProvider::DescribeIdentityProviderResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Given the ID of a managed login branding style, returns detailed
    # information about the style.
    json_operation describe_managed_login_branding, "DescribeManagedLoginBranding", ::AWS::CognitoIdentityProvider::DescribeManagedLoginBrandingRequest, ::AWS::CognitoIdentityProvider::DescribeManagedLoginBrandingResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given the ID of a user pool app client, returns detailed information
    # about the style assigned to the app client.
    json_operation describe_managed_login_branding_by_client, "DescribeManagedLoginBrandingByClient", ::AWS::CognitoIdentityProvider::DescribeManagedLoginBrandingByClientRequest, ::AWS::CognitoIdentityProvider::DescribeManagedLoginBrandingByClientResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Returns details about a point-in-time recovery of a user pool,
    # including its status and the point in time that it restores the user
    # pool to. After Amazon Cognito generates the recovery preview, the
    # response also includes the number of entities that the recovery
    # creates, updates, and deletes. Review the preview before you apply the
    # recovery with a request or discard it with a request.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation describe_point_in_time_recovery, "DescribePointInTimeRecovery", ::AWS::CognitoIdentityProvider::DescribePointInTimeRecoveryRequest, ::AWS::CognitoIdentityProvider::DescribePointInTimeRecoveryResponse,
      errors: [FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Describes a resource server. For more information about resource
    # servers, see [Access control with resource
    # servers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-define-resource-servers.html).
    json_operation describe_resource_server, "DescribeResourceServer", ::AWS::CognitoIdentityProvider::DescribeResourceServerRequest, ::AWS::CognitoIdentityProvider::DescribeResourceServerResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given an app client or user pool ID where threat protection is
    # configured, describes the risk configuration. This operation returns
    # details about adaptive authentication, compromised credentials, and
    # IP-address allow- and denylists. For more information about threat
    # protection, see [Threat
    # protection](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pool-settings-threat-protection.html).
    json_operation describe_risk_configuration, "DescribeRiskConfiguration", ::AWS::CognitoIdentityProvider::DescribeRiskConfigurationRequest, ::AWS::CognitoIdentityProvider::DescribeRiskConfigurationResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserPoolAddOnNotEnabledException],
      traits: {response_contains_sensitive: true}

    # Returns details for the requested terms documents ID. For more
    # information, see [Terms
    # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation describe_terms, "DescribeTerms", ::AWS::CognitoIdentityProvider::DescribeTermsRequest, ::AWS::CognitoIdentityProvider::DescribeTermsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Returns details for the terms documents that are associated with an
    # app client, identified by the app client ID, user pool ID, and terms
    # name. For more information, see [Terms
    # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
    #
    # To call `DescribeTermsByClient`, you must have the
    # `cognito-idp:DescribeTermsByClient` Identity and Access Management
    # (IAM) permission. An IAM policy that denies
    # `cognito-idp:DescribeTerms` also denies requests to
    # `DescribeTermsByClient`.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation describe_terms_by_client, "DescribeTermsByClient", ::AWS::CognitoIdentityProvider::DescribeTermsByClientRequest, ::AWS::CognitoIdentityProvider::DescribeTermsByClientResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Describes a user import job. For more information about user CSV
    # import, see [Importing users from a CSV
    # file](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-using-import-tool.html).
    json_operation describe_user_import_job, "DescribeUserImportJob", ::AWS::CognitoIdentityProvider::DescribeUserImportJobRequest, ::AWS::CognitoIdentityProvider::DescribeUserImportJobResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given a user pool ID, returns configuration information. This
    # operation is useful when you want to inspect an existing user pool and
    # programmatically replicate the configuration to another user pool.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation describe_user_pool, "DescribeUserPool", ::AWS::CognitoIdentityProvider::DescribeUserPoolRequest, ::AWS::CognitoIdentityProvider::DescribeUserPoolResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserPoolTaggingException]

    # Given an app client ID, returns configuration information. This
    # operation is useful when you want to inspect an existing app client
    # and programmatically replicate the configuration to another app
    # client. For more information about app clients, see [App
    # clients](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-client-apps.html).
    #
    # The response includes `ClientSecret` only when Amazon Cognito
    # generated the app client's original secret and you haven't deleted it.
    # The response doesn't include custom secrets that you provided, or
    # secrets that you added with `AddUserPoolClientSecret`. After you
    # delete the original secret with `DeleteUserPoolClientSecret`, the
    # response doesn't include `ClientSecret`. To get the IDs and creation
    # dates of all of an app client's secrets without their values, use
    # `ListUserPoolClientSecrets`.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation describe_user_pool_client, "DescribeUserPoolClient", ::AWS::CognitoIdentityProvider::DescribeUserPoolClientRequest, ::AWS::CognitoIdentityProvider::DescribeUserPoolClientResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Given a user pool domain name, returns information about the domain
    # configuration.
    #
    # **Note:**
    #
    # This operation doesn't return results when you query a prefix domain
    # in a secondary Region. Prefix domains are Region-specific and can only
    # be described in the Region where they were created. To describe a
    # prefix domain for a replica user pool, make the request to the primary
    # Region's endpoint.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation describe_user_pool_domain, "DescribeUserPoolDomain", ::AWS::CognitoIdentityProvider::DescribeUserPoolDomainRequest, ::AWS::CognitoIdentityProvider::DescribeUserPoolDomainResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException]

    # Removes the assignment of a managed login branding style from an app
    # client. The app client then displays the default Amazon Cognito style
    # in managed login.
    #
    # The branding style remains in your user pool, even when the requested
    # app client was its last one. You can assign it to app clients again,
    # or delete it with .
    #
    # When the requested app client doesn't display the requested style,
    # this operation changes nothing and succeeds. When the requested style
    # doesn't exist, this operation returns a `ResourceNotFoundException`
    # error.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation disassociate_managed_login_branding, "DisassociateManagedLoginBranding", ::AWS::CognitoIdentityProvider::DisassociateManagedLoginBrandingRequest, ::AWS::CognitoIdentityProvider::DisassociateManagedLoginBrandingResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Removes the assignment of a set of terms documents from an app client.
    # The sign-up page of managed login for the app client stops displaying
    # links to those documents.
    #
    # The terms documents remain in your user pool, even when the requested
    # app client was their last one. You can assign them to app clients
    # again, or delete them with .
    #
    # When the requested app client isn't assigned the requested terms
    # documents, this operation changes nothing and succeeds. When the
    # requested terms documents don't exist, this operation returns a
    # `ResourceNotFoundException` error.
    #
    # For more information, see [Terms
    # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation disassociate_terms, "DisassociateTerms", ::AWS::CognitoIdentityProvider::DisassociateTermsRequest, ::AWS::CognitoIdentityProvider::DisassociateTermsResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given a device key, deletes a remembered device as the currently
    # signed-in user. For more information about device authentication, see
    # [Working with user devices in your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation forget_device, "ForgetDevice", ::AWS::CognitoIdentityProvider::ForgetDeviceRequest, nil, return_type: Nil,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Sends a password-reset confirmation code to the email address or phone
    # number of the requested username. The message delivery method is
    # determined by the user's available attributes and the
    # `AccountRecoverySetting` configuration of the user pool.
    #
    # For the `Username` parameter, you can use the username or an email,
    # phone, or preferred username alias.
    #
    # If neither a verified phone number nor a verified email exists, Amazon
    # Cognito responds with an `InvalidParameterException` error . If your
    # app client has a client secret and you don't provide a `SECRET_HASH`
    # parameter, this API returns `NotAuthorizedException`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    json_operation forgot_password, "ForgotPassword", ::AWS::CognitoIdentityProvider::ForgotPasswordRequest, ::AWS::CognitoIdentityProvider::ForgotPasswordResponse,
      errors: [CodeDeliveryFailureException, ForbiddenException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotFoundException],
      traits: {unsigned: true}

    # Issues an access token for machine-to-machine (M2M) authorization.
    # Your app client provides its client ID and secret, and receives an
    # access token that authorizes requests to your resource servers.
    #
    # To use this operation, you must configure the app client with a client
    # secret and enable the `ALLOW_CLIENT_TOKEN_AUTH` authentication flow.
    # The `ALLOW_CLIENT_TOKEN_AUTH` flow is mutually exclusive with user
    # authentication flows. It must be the only authentication flow that you
    # configure for the app client. For more information, see [Scopes, M2M,
    # and resource
    # servers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-define-resource-servers.html).
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation get_client_token, "GetClientToken", ::AWS::CognitoIdentityProvider::GetClientTokenRequest, ::AWS::CognitoIdentityProvider::GetClientTokenResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Given a user pool ID, generates a comma-separated value (CSV) list
    # populated with available user attributes in the user pool. This list
    # is the header for the CSV file that determines the users in a user
    # import job. Save the content of `CSVHeader` in the response as a
    # `.csv` file and populate it with the usernames and attributes of users
    # that you want to import. For more information about CSV user import,
    # see [Importing users from a CSV
    # file](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-using-import-tool.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation get_csv_header, "GetCSVHeader", ::AWS::CognitoIdentityProvider::GetCSVHeaderRequest, ::AWS::CognitoIdentityProvider::GetCSVHeaderResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Exchanges an existing token for a new token that is scoped and
    # audience-bound for a specific downstream service, following the OAuth
    # 2.0 Token Exchange grant type. For more information about the OAuth
    # 2.0 Token Exchange grant type, see [RFC 8693 - OAuth 2.0 Token
    # Exchange](https://tools.ietf.org/html/rfc8693) on the IETF website.
    # Present a `SubjectToken`, the credential that you already hold, to
    # receive a new token appropriate for calling a specific resource server
    # or audience.
    #
    # If you also present an `ActorToken` that identifies an intermediary
    # service, the issued token carries an `act` claim that identifies the
    # intermediary, and downstream services can distinguish a user acting
    # directly from an intermediary acting on the user's behalf. If you
    # don't present an `ActorToken`, the issued token appears as if the user
    # acted directly.
    #
    # To use this operation, you must have IAM credentials, or you must
    # present the requesting app client's `ClientId` and, if the client has
    # a secret, `ClientSecret`, in the request.
    #
    # The requesting app client must have
    # `ALLOW_TOKEN_EXCHANGE_IMPERSONATION` or
    # `ALLOW_TOKEN_EXCHANGE_DELEGATION` in its `ExplicitAuthFlows`
    # (depending on whether you include an `ActorToken`), or the request
    # fails.
    json_operation get_derived_token, "GetDerivedToken", ::AWS::CognitoIdentityProvider::GetDerivedTokenRequest, ::AWS::CognitoIdentityProvider::GetDerivedTokenResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidLambdaResponseException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotFoundException],
      traits: {response_contains_sensitive: true}

    # Given a device key, returns information about a remembered device for
    # the current user. For more information about device authentication,
    # see [Working with user devices in your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation get_device, "GetDevice", ::AWS::CognitoIdentityProvider::GetDeviceRequest, ::AWS::CognitoIdentityProvider::GetDeviceResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Given a user pool ID and a group name, returns information about the
    # user group.
    #
    # For more information about user pool groups, see [Adding groups to a
    # user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-user-groups.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation get_group, "GetGroup", ::AWS::CognitoIdentityProvider::GetGroupRequest, ::AWS::CognitoIdentityProvider::GetGroupResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given the identifier of an identity provider (IdP), for example
    # `examplecorp`, returns information about the user pool configuration
    # for that IdP. For more information about IdPs, see [Third-party IdP
    # sign-in](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation.html).
    json_operation get_identity_provider_by_identifier, "GetIdentityProviderByIdentifier", ::AWS::CognitoIdentityProvider::GetIdentityProviderByIdentifierRequest, ::AWS::CognitoIdentityProvider::GetIdentityProviderByIdentifierResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Given a user pool ID, returns the logging configuration. User pools
    # can export message-delivery error and threat-protection activity logs
    # to external Amazon Web Services services. For more information, see
    # [Exporting user pool
    # logs](https://docs.aws.amazon.com/cognito/latest/developerguide/exporting-quotas-and-usage.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation get_log_delivery_configuration, "GetLogDeliveryConfiguration", ::AWS::CognitoIdentityProvider::GetLogDeliveryConfigurationRequest, ::AWS::CognitoIdentityProvider::GetLogDeliveryConfigurationResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Returns the current provisioned limit for a specific API category.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation get_provisioned_limit, "GetProvisionedLimit", ::AWS::CognitoIdentityProvider::GetProvisionedLimitRequest, ::AWS::CognitoIdentityProvider::GetProvisionedLimitResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Given a user pool ID, returns the signing certificate for SAML 2.0
    # federation.
    #
    # Issued certificates are valid for 10 years from the date of issue.
    # Amazon Cognito issues and assigns a new signing certificate annually.
    # This renewal process returns a new value in the response to
    # `GetSigningCertificate`, but doesn't invalidate the original
    # certificate.
    #
    # For more information, see [Signing SAML
    # requests](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-SAML-signing-encryption.html#cognito-user-pools-SAML-signing).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation get_signing_certificate, "GetSigningCertificate", ::AWS::CognitoIdentityProvider::GetSigningCertificateRequest, ::AWS::CognitoIdentityProvider::GetSigningCertificateResponse,
      errors: [InternalErrorException, InvalidParameterException, OperationNotEnabledException, ResourceNotFoundException]

    # Given a refresh token, issues new ID, access, and optionally refresh
    # tokens for the user who owns the submitted token. This operation
    # issues a new refresh token and invalidates the original refresh token
    # after an optional grace period when refresh token rotation is enabled.
    # If refresh token rotation is disabled, issues new ID and access tokens
    # only.
    json_operation get_tokens_from_refresh_token, "GetTokensFromRefreshToken", ::AWS::CognitoIdentityProvider::GetTokensFromRefreshTokenRequest, ::AWS::CognitoIdentityProvider::GetTokensFromRefreshTokenResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidLambdaResponseException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, RefreshTokenReuseException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Given a user pool ID or app client, returns information about classic
    # hosted UI branding that you applied, if any. Returns user-pool level
    # branding information if no app client branding is applied, or if you
    # don't specify an app client ID. Returns an empty object if you haven't
    # applied hosted UI branding to either the client or the user pool. For
    # more information, see [Hosted UI (classic)
    # branding](https://docs.aws.amazon.com/cognito/latest/developerguide/hosted-ui-classic-branding.html).
    json_operation get_ui_customization, "GetUICustomization", ::AWS::CognitoIdentityProvider::GetUICustomizationRequest, ::AWS::CognitoIdentityProvider::GetUICustomizationResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Gets user attributes and and MFA settings for the currently signed-in
    # user.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation get_user, "GetUser", ::AWS::CognitoIdentityProvider::GetUserRequest, ::AWS::CognitoIdentityProvider::GetUserResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Given an attribute name, sends a user attribute verification code for
    # the specified attribute name to the currently signed-in user.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    json_operation get_user_attribute_verification_code, "GetUserAttributeVerificationCode", ::AWS::CognitoIdentityProvider::GetUserAttributeVerificationCodeRequest, ::AWS::CognitoIdentityProvider::GetUserAttributeVerificationCodeResponse,
      errors: [CodeDeliveryFailureException, ForbiddenException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Lists the authentication options for the currently signed-in user.
    # Returns the following:
    #
    # - The user's multi-factor authentication (MFA) preferences.
    # - The user's options for choice-based authentication with the
    #   `USER_AUTH` flow.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation get_user_auth_factors, "GetUserAuthFactors", ::AWS::CognitoIdentityProvider::GetUserAuthFactorsRequest, ::AWS::CognitoIdentityProvider::GetUserAuthFactorsResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Retrieves the session configuration for a user pool app client. If you
    # have never called `SetUserPoolClientSessionConfiguration` for the app
    # client, this operation returns the default SSO session maximum
    # validity of `60` minutes.
    json_operation get_user_pool_client_session_configuration, "GetUserPoolClientSessionConfiguration", ::AWS::CognitoIdentityProvider::GetUserPoolClientSessionConfigurationRequest, ::AWS::CognitoIdentityProvider::GetUserPoolClientSessionConfigurationResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Given a user pool ID, returns configuration for sign-in with WebAuthn
    # authenticators and for multi-factor authentication (MFA). This
    # operation describes the following:
    #
    # - The WebAuthn relying party (RP) ID and user-verification settings.
    # - The required, optional, or disabled state of MFA for all user pool
    #   users.
    # - The message templates for email and SMS MFA.
    # - The enabled or disabled state of time-based one-time password (TOTP)
    #   MFA.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation get_user_pool_mfa_config, "GetUserPoolMfaConfig", ::AWS::CognitoIdentityProvider::GetUserPoolMfaConfigRequest, ::AWS::CognitoIdentityProvider::GetUserPoolMfaConfigResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Retrieves the session tracking configuration for a user pool,
    # including whether session tracking is enabled and the pool-wide
    # maximum number of active token sessions for each user. If you have
    # never called `SetUserPoolSessionConfiguration` for the user pool, this
    # operation returns the default values: `UserSessionTracking` as
    # `DISABLED` and a `MaxPerUser` value of `20`.
    json_operation get_user_pool_session_configuration, "GetUserPoolSessionConfiguration", ::AWS::CognitoIdentityProvider::GetUserPoolSessionConfigurationRequest, ::AWS::CognitoIdentityProvider::GetUserPoolSessionConfigurationResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Invalidates the identity, access, and refresh tokens that Amazon
    # Cognito issued to a user. Call this operation when your user signs out
    # of your app. This results in the following behavior.
    #
    # - Amazon Cognito no longer accepts *token-authorized* user operations
    #   that you authorize with a signed-out user's access tokens. For more
    #   information, see [Using the Amazon Cognito user pools API and user
    #   pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #   Amazon Cognito returns an `Access Token has been revoked` error when
    #   your app attempts to authorize a user pools API request with a
    #   revoked access token that contains the scope
    #   `aws.cognito.signin.user.admin`.
    # - Amazon Cognito no longer accepts a signed-out user's ID token in a
    #   [GetId](https://docs.aws.amazon.com/cognitoidentity/latest/APIReference/API_GetId.html)
    #   request to an identity pool with `ServerSideTokenCheck` enabled for
    #   its user pool IdP configuration in
    #   [CognitoIdentityProvider](https://docs.aws.amazon.com/cognitoidentity/latest/APIReference/API_CognitoIdentityProvider.html).
    # - Amazon Cognito no longer accepts a signed-out user's refresh tokens
    #   in refresh requests.
    #
    # Other requests might be valid until your user's token expires. This
    # operation doesn't clear the [managed
    # login](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html)
    # session cookie. To clear the session for a user who signed in with
    # managed login or the classic hosted UI, direct their browser session
    # to the [logout
    # endpoint](https://docs.aws.amazon.com/cognito/latest/developerguide/logout-endpoint.html).
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation global_sign_out, "GlobalSignOut", ::AWS::CognitoIdentityProvider::GlobalSignOutRequest, ::AWS::CognitoIdentityProvider::GlobalSignOutResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException],
      traits: {unsigned: true}

    # Declares an authentication flow and initiates sign-in for a user in
    # the Amazon Cognito user directory. Amazon Cognito might respond with
    # an additional challenge or an `AuthenticationResult` that contains the
    # outcome of a successful authentication. You can't sign in a user with
    # a federated IdP with `InitiateAuth`. For more information, see
    # [Authentication](https://docs.aws.amazon.com/cognito/latest/developerguide/authentication.html).
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    json_operation initiate_auth, "InitiateAuth", ::AWS::CognitoIdentityProvider::InitiateAuthRequest, ::AWS::CognitoIdentityProvider::InitiateAuthResponse,
      errors: [FeatureUnavailableInTierException, ForbiddenException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UnsupportedOperationException, UserLambdaValidationException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Initiates a point-in-time recovery of a user pool to a time in the
    # past that you specify. This operation is the first step of a recovery
    # and doesn't change your user pool data. Amazon Cognito pauses write
    # operations in the user pool and generates a recovery preview, which
    # might not be available immediately. The preview shows the number of
    # entities that the recovery creates, updates, and deletes. To check the
    # status of the recovery and review the preview, make a request. When
    # the status is `PREVIEW_GENERATED`, apply the recovery with a request
    # or discard it with a request. The time that it takes to generate the
    # recovery preview doesn't depend on the size of your user pool.
    #
    # **Important:**
    #
    # Point-in-time recovery is a disaster recovery feature. Use it to
    # recover from accidental or unauthorized changes that affect your user
    # data, for example the deletion or corruption of many users. Don't use
    # point-in-time recovery to remove users that were created recently or
    # to revert changes to individual users. To delete or update individual
    # users, use operations like and .
    #
    # While a recovery is in progress, Amazon Cognito blocks operations that
    # write to the user pool, for example user sign-up, user creation, and
    # attribute updates. Sign-in and read operations continue to work, with
    # the following exceptions:
    #
    # - Users who must set a new password, set up MFA, or respond to a TOTP
    #   MFA challenge can't complete sign-in. Sign-in with the
    #   `NEW_PASSWORD_REQUIRED`, `MFA_SETUP`, and `SOFTWARE_TOKEN_MFA`
    #   challenges fails until the recovery ends.
    # - Federated users can sign in only if they have previously signed in
    #   to the user pool and their attributes from the external identity
    #   provider haven't changed.
    # - You can't create or start user import jobs. Start your import jobs
    #   after the recovery ends.
    #
    # If you don't start or cancel the recovery within 24 hours after you
    # initiate it, the recovery preview expires. Amazon Cognito then resumes
    # write operations and doesn't change your user pool data. The 24-hour
    # period includes the time that Amazon Cognito takes to generate the
    # recovery preview.
    #
    # A point-in-time recovery restores user data, including user profiles
    # and attributes, group memberships, passwords, MFA settings, and
    # passkeys. It doesn't restore user pool configuration, for example app
    # clients, the attribute schema, encryption settings, or multi-Region
    # replication settings. Users who changed their password after the
    # recovery point keep their current password.
    #
    # The following requirements and limits apply to point-in-time recovery:
    #
    # - Your user pool must be on the Essentials or Plus [feature
    #   plan](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-sign-in-feature-plans.html).
    #   With the Essentials feature plan, you can recover your user pool to
    #   a point in time up to 1 day in the past. With the Plus feature plan,
    #   you can recover up to 14 days in the past. Your user pool must have
    #   been on the required feature plan at the recovery point. For
    #   example, to recover to a point in time 14 days ago, your user pool
    #   must have been on the Plus feature plan for the past 14 days.
    # - The recovery point must be at least 15 minutes in the past and can't
    #   be earlier than the creation time of the user pool.
    # - A user pool can have only one active recovery at a time.
    # - An Amazon Web Services account can have up to five active recoveries
    #   at a time across all of its user pools. An organization in Amazon
    #   Web Services Organizations can have up to ten active recoveries at a
    #   time across all of its accounts.
    # - You can complete one recovery of a user pool in a 24-hour period.
    # - You can create up to three recovery previews of a user pool, ten
    #   recovery previews in an Amazon Web Services account, and 15 recovery
    #   previews in an organization in Amazon Web Services Organizations in
    #   a 24-hour period. You can create up to ten recovery previews of a
    #   user pool in a 30-day period.
    # - You can't initiate a recovery while a user import job is in progress
    #   in your user pool. Wait for the import job to complete, or stop it
    #   with a request, and then initiate the recovery.
    # - In a user pool with multi-Region replication, you can initiate a
    #   recovery only in the primary Amazon Web Services Region, and only
    #   after replication is complete.
    # - If your user pool uses a customer managed key in KMS for encryption,
    #   the key must remain enabled and accessible to Amazon Cognito for the
    #   duration of the recovery.
    # - Some user pools don't support point-in-time recovery, for example
    #   some older user pools and user pools that contain user data with
    #   characters or formats that point-in-time recovery doesn't support.
    #   If your user pool doesn't support it, Amazon Cognito returns an
    #   error when you initiate a recovery. To get help with this
    #   limitation, contact Amazon Web Services Support.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation initiate_point_in_time_recovery, "InitiatePointInTimeRecovery", ::AWS::CognitoIdentityProvider::InitiatePointInTimeRecoveryRequest, ::AWS::CognitoIdentityProvider::InitiatePointInTimeRecoveryResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Lists the Client ID Metadata Document (CIMD) policies in a user pool.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_cimd_policies, "ListCIMDPolicies", ::AWS::CognitoIdentityProvider::ListCIMDPoliciesRequest, ::AWS::CognitoIdentityProvider::ListCIMDPoliciesResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists the client ID metadata document URLs that Amazon Cognito has
    # received for a Client ID Metadata Document (CIMD) policy, with the
    # cache state of each URL.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_client_metadata_ur_ls, "ListClientMetadataURLs", ::AWS::CognitoIdentityProvider::ListClientMetadataURLsRequest, ::AWS::CognitoIdentityProvider::ListClientMetadataURLsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Lists the devices that Amazon Cognito has registered to the currently
    # signed-in user. For more information about device authentication, see
    # [Working with user devices in your user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation list_devices, "ListDevices", ::AWS::CognitoIdentityProvider::ListDevicesRequest, ::AWS::CognitoIdentityProvider::ListDevicesResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Given a user pool ID, returns user pool groups and their details.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_groups, "ListGroups", ::AWS::CognitoIdentityProvider::ListGroupsRequest, ::AWS::CognitoIdentityProvider::ListGroupsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given a user pool ID, returns information about configured identity
    # providers (IdPs). For more information about IdPs, see [Third-party
    # IdP
    # sign-in](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_identity_providers, "ListIdentityProviders", ::AWS::CognitoIdentityProvider::ListIdentityProvidersRequest, ::AWS::CognitoIdentityProvider::ListIdentityProvidersResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Returns the app clients that display a managed login branding style.
    # Results are paginated. To retrieve additional results, present the
    # pagination token from the response in a new request with the same
    # parameters.
    #
    # A pagination token is bound to the user pool and the branding style
    # that you requested it with. To list the app clients of another style,
    # start a new request without a pagination token.
    #
    # When the requested style doesn't exist in the requested user pool,
    # this operation returns a `ResourceNotFoundException` error.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_managed_login_branding_associations, "ListManagedLoginBrandingAssociations", ::AWS::CognitoIdentityProvider::ListManagedLoginBrandingAssociationsRequest, ::AWS::CognitoIdentityProvider::ListManagedLoginBrandingAssociationsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Returns the managed login branding styles in a user pool, with a
    # summary of each. Results are paginated. To retrieve additional
    # results, present the pagination token from the response in a new
    # request with the same parameters.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_managed_login_brandings, "ListManagedLoginBrandings", ::AWS::CognitoIdentityProvider::ListManagedLoginBrandingsRequest, ::AWS::CognitoIdentityProvider::ListManagedLoginBrandingsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Lists the point-in-time recoveries of a user pool, including the
    # active recovery and past recoveries. The response lists the most
    # recent recoveries first and doesn't include recovery previews. To get
    # the recovery preview of a recovery, make a request.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_point_in_time_recoveries, "ListPointInTimeRecoveries", ::AWS::CognitoIdentityProvider::ListPointInTimeRecoveriesRequest, ::AWS::CognitoIdentityProvider::ListPointInTimeRecoveriesResponse,
      errors: [FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given a user pool ID, returns all resource servers and their details.
    # For more information about resource servers, see [Access control with
    # resource
    # servers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-define-resource-servers.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_resource_servers, "ListResourceServers", ::AWS::CognitoIdentityProvider::ListResourceServersRequest, ::AWS::CognitoIdentityProvider::ListResourceServersResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Lists the tags that are assigned to an Amazon Cognito user pool. For
    # more information, see [Tagging
    # resources](https://docs.aws.amazon.com/cognito/latest/developerguide/tagging.html).
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CognitoIdentityProvider::ListTagsForResourceRequest, ::AWS::CognitoIdentityProvider::ListTagsForResourceResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Returns details about all terms documents for the requested user pool.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_terms, "ListTerms", ::AWS::CognitoIdentityProvider::ListTermsRequest, ::AWS::CognitoIdentityProvider::ListTermsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Returns the app clients that display a set of terms documents. Results
    # are paginated. To retrieve additional results, present the pagination
    # token from the response in a new request with the same parameters.
    #
    # A pagination token is bound to the user pool and the terms documents
    # that you requested it with. To list the app clients of another set of
    # terms documents, start a new request without a pagination token.
    #
    # When the requested terms documents don't exist in the requested user
    # pool, this operation returns a `ResourceNotFoundException` error.
    #
    # For more information, see [Terms
    # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_terms_associations, "ListTermsAssociations", ::AWS::CognitoIdentityProvider::ListTermsAssociationsRequest, ::AWS::CognitoIdentityProvider::ListTermsAssociationsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Given a user pool ID, returns user import jobs and their details.
    # Import jobs are retained in user pool configuration so that you can
    # stage, stop, start, review, and delete them. For more information
    # about user import, see [Importing users from a CSV
    # file](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-using-import-tool.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_user_import_jobs, "ListUserImportJobs", ::AWS::CognitoIdentityProvider::ListUserImportJobsRequest, ::AWS::CognitoIdentityProvider::ListUserImportJobsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given a user pool ID, lists app clients. App clients are sets of rules
    # for the access that you want a user pool to grant to one application.
    # For more information, see [App
    # clients](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-client-apps.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_user_pool_clients, "ListUserPoolClients", ::AWS::CognitoIdentityProvider::ListUserPoolClientsRequest, ::AWS::CognitoIdentityProvider::ListUserPoolClientsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists all client secrets associated with a user pool app client.
    # Returns metadata about the secrets. The response does not include
    # pagination tokens as there are only 2 secrets at any given time and we
    # return both with every ListUserPoolClientSecrets call. For security
    # reasons, the response never reveals the actual secret value in
    # ClientSecretValue.
    json_operation list_user_pool_client_secrets, "ListUserPoolClientSecrets", ::AWS::CognitoIdentityProvider::ListUserPoolClientSecretsRequest, ::AWS::CognitoIdentityProvider::ListUserPoolClientSecretsResponse,
      errors: [InternalServerException, InvalidParameterException, LimitExceededException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists all replicas for a user pool, including both primary and
    # secondary replicas. We recommend using pagination to ensure that the
    # operation returns quickly and successfully.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_user_pool_replicas, "ListUserPoolReplicas", ::AWS::CognitoIdentityProvider::ListUserPoolReplicasRequest, ::AWS::CognitoIdentityProvider::ListUserPoolReplicasResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Lists user pools and their details in the current Amazon Web Services
    # account.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_user_pools, "ListUserPools", ::AWS::CognitoIdentityProvider::ListUserPoolsRequest, ::AWS::CognitoIdentityProvider::ListUserPoolsResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, TooManyRequestsException]

    # Given a user pool ID, returns a list of users and their basic details
    # in a user pool.
    #
    # This operation is eventually consistent. You might experience a delay
    # before results are up-to-date. To validate the existence or
    # configuration of an individual user, use `AdminGetUser`.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_users, "ListUsers", ::AWS::CognitoIdentityProvider::ListUsersRequest, ::AWS::CognitoIdentityProvider::ListUsersResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Lists the active sessions for the currently signed-in user. Amazon
    # Cognito authorizes this operation with the user's access token and
    # returns all of the user's active sessions across every app client in
    # the user pool, including both token sessions and SSO sessions. The
    # `IsCurrentSession` field identifies the session that the calling
    # access token belongs to. The results are eventually consistent, and
    # new sessions are typically included within a few seconds.
    json_operation list_user_sessions, "ListUserSessions", ::AWS::CognitoIdentityProvider::ListUserSessionsRequest, ::AWS::CognitoIdentityProvider::ListUserSessionsResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Given a user pool ID and a group name, returns a list of users in the
    # group. For more information about user pool groups, see [Adding groups
    # to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-user-groups.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation list_users_in_group, "ListUsersInGroup", ::AWS::CognitoIdentityProvider::ListUsersInGroupRequest, ::AWS::CognitoIdentityProvider::ListUsersInGroupResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Generates a list of the currently signed-in user's registered passkey,
    # or WebAuthn, credentials.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation list_web_authn_credentials, "ListWebAuthnCredentials", ::AWS::CognitoIdentityProvider::ListWebAuthnCredentialsRequest, ::AWS::CognitoIdentityProvider::ListWebAuthnCredentialsResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, TooManyRequestsException],
      traits: {unsigned: true}

    # Resends the code that confirms a new account for a user who has signed
    # up in your user pool. Amazon Cognito sends confirmation codes to the
    # user attribute in the `AutoVerifiedAttributes` property of your user
    # pool. When you prompt new users for the confirmation code, include a
    # "Resend code" option that generates a call to this API operation.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    json_operation resend_confirmation_code, "ResendConfirmationCode", ::AWS::CognitoIdentityProvider::ResendConfirmationCodeRequest, ::AWS::CognitoIdentityProvider::ResendConfirmationCodeResponse,
      errors: [CodeDeliveryFailureException, ForbiddenException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotFoundException],
      traits: {unsigned: true}

    # Some API operations in a user pool generate a challenge, like a prompt
    # for an MFA code, for device authentication that bypasses MFA, or for a
    # custom authentication challenge. A `RespondToAuthChallenge` API
    # request provides the answer to that challenge, like a code or a secure
    # remote password (SRP). The parameters of a response to an
    # authentication challenge vary with the type of challenge.
    #
    # For more information about custom authentication challenges, see
    # [Custom authentication challenge Lambda
    # triggers](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-challenge.html).
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    json_operation respond_to_auth_challenge, "RespondToAuthChallenge", ::AWS::CognitoIdentityProvider::RespondToAuthChallengeRequest, ::AWS::CognitoIdentityProvider::RespondToAuthChallengeResponse,
      errors: [AliasExistsException, CodeMismatchException, ExpiredCodeException, ForbiddenException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidPasswordException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, InvalidUserPoolConfigurationException, MFAMethodNotFoundException, NotAuthorizedException, OperationNotEnabledException, PasswordHistoryPolicyViolationException, PasswordResetRequiredException, ResourceNotFoundException, SoftwareTokenMFANotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Revokes all of the access tokens generated by, and at the same time
    # as, the specified refresh token. After a token is revoked, you can't
    # use the revoked token to access Amazon Cognito user APIs, or to
    # authorize access to your resource server.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation revoke_token, "RevokeToken", ::AWS::CognitoIdentityProvider::RevokeTokenRequest, ::AWS::CognitoIdentityProvider::RevokeTokenResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, OperationNotEnabledException, TooManyRequestsException, UnauthorizedException, UnsupportedOperationException, UnsupportedTokenTypeException],
      traits: {unsigned: true}

    # Revokes a specific session for the currently signed-in user. Amazon
    # Cognito authorizes this operation with the user's access token,
    # revokes all refresh and access tokens that are associated with the
    # session, and deletes the session record. You can't revoke the session
    # that the calling access token belongs to.
    json_operation revoke_user_session, "RevokeUserSession", ::AWS::CognitoIdentityProvider::RevokeUserSessionRequest, ::AWS::CognitoIdentityProvider::RevokeUserSessionResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Sets up or modifies the logging configuration of a user pool. User
    # pools can export user notification logs and, when threat protection is
    # active, user-activity logs. For more information, see [Exporting user
    # pool
    # logs](https://docs.aws.amazon.com/cognito/latest/developerguide/exporting-quotas-and-usage.html).
    json_operation set_log_delivery_configuration, "SetLogDeliveryConfiguration", ::AWS::CognitoIdentityProvider::SetLogDeliveryConfigurationRequest, ::AWS::CognitoIdentityProvider::SetLogDeliveryConfigurationResponse,
      errors: [FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException]

    # Configures threat protection for a user pool or app client. Sets
    # configuration for the following.
    #
    # - Responses to risks with adaptive authentication
    # - Responses to vulnerable passwords with compromised-credentials
    #   detection
    # - Notifications to users who have had risky activity detected
    # - IP-address denylist and allowlist
    #
    # To set the risk configuration for the user pool to defaults, send this
    # request with only the `UserPoolId` parameter. To reset the threat
    # protection settings of an app client to be inherited from the user
    # pool, send `UserPoolId` and `ClientId` parameters only. To change
    # threat protection to audit-only or off, update the value of
    # `UserPoolAddOns` in an `UpdateUserPool` request. To activate this
    # setting, your user pool must be on the [Plus
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
    #
    # In secondary regions for user pools with multi-region replication,
    # only the `SourceARN` and `From` attributes of `NotifyConfiguration`
    # can be modified to configure region-specific SES integration. All
    # other risk configuration settings must match the existing values to
    # maintain consistency across replicas.
    json_operation set_risk_configuration, "SetRiskConfiguration", ::AWS::CognitoIdentityProvider::SetRiskConfigurationRequest, ::AWS::CognitoIdentityProvider::SetRiskConfigurationResponse,
      errors: [CodeDeliveryFailureException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserPoolAddOnNotEnabledException],
      traits: {response_contains_sensitive: true}

    # Configures UI branding settings for domains with the hosted UI
    # (classic) branding version. Your user pool must have a domain.
    # Configure a domain with .
    #
    # Set the default configuration for all clients with a `ClientId` of
    # `ALL`. When the `ClientId` value is an app client ID, the settings you
    # pass in this request apply to that app client and override the default
    # `ALL` configuration.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation set_ui_customization, "SetUICustomization", ::AWS::CognitoIdentityProvider::SetUICustomizationRequest, ::AWS::CognitoIdentityProvider::SetUICustomizationResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Set the user's multi-factor authentication (MFA) method preference,
    # including which MFA factors are activated and if any are preferred.
    # Only one factor can be set as preferred. The preferred MFA factor will
    # be used to authenticate a user if multiple factors are activated. If
    # multiple options are activated and no preference is set, a challenge
    # to choose an MFA option will be returned during sign-in. If an MFA
    # type is activated for a user, the user will be prompted for MFA during
    # all sign-in attempts unless device tracking is turned on and the
    # device has been trusted. If you want MFA to be applied selectively
    # based on the assessed risk level of sign-in attempts, deactivate MFA
    # for users and turn on Adaptive Authentication for the user pool.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation set_user_mfa_preference, "SetUserMFAPreference", ::AWS::CognitoIdentityProvider::SetUserMFAPreferenceRequest, ::AWS::CognitoIdentityProvider::SetUserMFAPreferenceResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Sets the session configuration for a user pool app client. The
    # configurable client-level setting is the maximum validity period for
    # silent reuse of an SSO session. This operation performs a full
    # replacement of the client-level session configuration; every request
    # parameter is required, and session tracking must be enabled for the
    # user pool. The user pool must be in the Essentials or Plus tier.
    # Otherwise, this operation returns a
    # `FeatureUnavailableInTierException`.
    json_operation set_user_pool_client_session_configuration, "SetUserPoolClientSessionConfiguration", ::AWS::CognitoIdentityProvider::SetUserPoolClientSessionConfigurationRequest, ::AWS::CognitoIdentityProvider::SetUserPoolClientSessionConfigurationResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Sets user pool multi-factor authentication (MFA) and passkey
    # configuration. For more information about user pool MFA, see [Adding
    # MFA](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-settings-mfa.html).
    # For more information about WebAuthn passkeys see [Authentication
    # flows](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-authentication-flow-methods.html#amazon-cognito-user-pools-authentication-flow-methods-passkey).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    json_operation set_user_pool_mfa_config, "SetUserPoolMfaConfig", ::AWS::CognitoIdentityProvider::SetUserPoolMfaConfigRequest, ::AWS::CognitoIdentityProvider::SetUserPoolMfaConfigResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Enables or disables session tracking for a user pool, and sets the
    # pool-wide maximum number of active token sessions that each user can
    # have. This operation performs a full replacement of the pool-level
    # session configuration; every request parameter is required. The user
    # pool must be in the Essentials or Plus tier. Otherwise, this operation
    # returns a `FeatureUnavailableInTierException`.
    json_operation set_user_pool_session_configuration, "SetUserPoolSessionConfiguration", ::AWS::CognitoIdentityProvider::SetUserPoolSessionConfigurationRequest, ::AWS::CognitoIdentityProvider::SetUserPoolSessionConfigurationResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # *This action is no longer supported.* You can use it to configure only
    # SMS MFA. You can't use it to configure time-based one-time password
    # (TOTP) software token or email MFA.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation set_user_settings, "SetUserSettings", ::AWS::CognitoIdentityProvider::SetUserSettingsRequest, ::AWS::CognitoIdentityProvider::SetUserSettingsResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Registers a user with an app client and requests a user name,
    # password, and user attributes in the user pool.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    #
    # You might receive a `LimitExceeded` exception in response to this
    # request if you have exceeded a rate quota for email or SMS messages,
    # and if your user pool automatically verifies email addresses or phone
    # numbers. When you get this exception in the response, the user is
    # successfully created and is in an `UNCONFIRMED` state.
    json_operation sign_up, "SignUp", ::AWS::CognitoIdentityProvider::SignUpRequest, ::AWS::CognitoIdentityProvider::SignUpResponse,
      errors: [CodeDeliveryFailureException, ForbiddenException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidPasswordException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UsernameExistsException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Applies a point-in-time recovery to a user pool. Before you start a
    # recovery, review the recovery preview in the response to a request.
    # You can start a recovery when its status is `PREVIEW_GENERATED`.
    #
    # When you start a recovery, Amazon Cognito sets its status to
    # `RESTORING` and restores user data in the user pool to its state at
    # the recovery point. Write operations in the user pool remain paused
    # until the recovery is complete. Sign-in and read operations continue
    # to work. When the status of the recovery changes to
    # `RESTORE_COMPLETED`, Amazon Cognito resumes write operations.
    #
    # You can't cancel a recovery after you start it.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation start_point_in_time_recovery, "StartPointInTimeRecovery", ::AWS::CognitoIdentityProvider::StartPointInTimeRecoveryRequest, ::AWS::CognitoIdentityProvider::StartPointInTimeRecoveryResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Instructs your user pool to start importing users from a CSV file that
    # contains their usernames and attributes. For more information about
    # importing users from a CSV file, see [Importing users from a CSV
    # file](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-using-import-tool.html).
    json_operation start_user_import_job, "StartUserImportJob", ::AWS::CognitoIdentityProvider::StartUserImportJobRequest, ::AWS::CognitoIdentityProvider::StartUserImportJobResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PreconditionNotMetException, ResourceNotFoundException, TooManyRequestsException]

    # Requests credential creation options from your user pool for the
    # currently signed-in user. Returns information about the user pool, the
    # user profile, and authentication requirements. Users must provide this
    # information in their request to enroll your application with their
    # passkey provider.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    json_operation start_web_authn_registration, "StartWebAuthnRegistration", ::AWS::CognitoIdentityProvider::StartWebAuthnRegistrationRequest, ::AWS::CognitoIdentityProvider::StartWebAuthnRegistrationResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, TooManyRequestsException, WebAuthnConfigurationMissingException, WebAuthnNotEnabledException],
      traits: {unsigned: true}

    # Instructs your user pool to stop a running job that's importing users
    # from a CSV file that contains their usernames and attributes. For more
    # information about importing users from a CSV file, see [Importing
    # users from a CSV
    # file](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-using-import-tool.html).
    json_operation stop_user_import_job, "StopUserImportJob", ::AWS::CognitoIdentityProvider::StopUserImportJobRequest, ::AWS::CognitoIdentityProvider::StopUserImportJobResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, PreconditionNotMetException, ResourceNotFoundException, TooManyRequestsException]

    # Assigns a set of tags to an Amazon Cognito user pool. A tag is a label
    # that you can use to categorize and manage user pools in different
    # ways, such as by purpose, owner, environment, or other criteria.
    #
    # Each tag consists of a key and value, both of which you define. A key
    # is a general category for more specific values. For example, if you
    # have two versions of a user pool, one for testing and another for
    # production, you might assign an `Environment` tag key to both user
    # pools. The value of this key might be `Test` for one user pool, and
    # `Production` for the other.
    #
    # Tags are useful for cost tracking and access control. You can activate
    # your tags so that they appear on the Billing and Cost Management
    # console, where you can track the costs associated with your user
    # pools. In an Identity and Access Management policy, you can constrain
    # permissions for user pools based on specific tags or tag values.
    #
    # You can use this action up to 5 times per second, per account. A user
    # pool can have as many as 50 tags.
    json_operation tag_resource, "TagResource", ::AWS::CognitoIdentityProvider::TagResourceRequest, ::AWS::CognitoIdentityProvider::TagResourceResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Given tag IDs that you previously assigned to a user pool, removes
    # them.
    json_operation untag_resource, "UntagResource", ::AWS::CognitoIdentityProvider::UntagResourceRequest, ::AWS::CognitoIdentityProvider::UntagResourceResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Provides the feedback for an authentication event generated by threat
    # protection features. The user's response indicates that you think that
    # the event either was from a valid user or was an unwanted
    # authentication attempt. This feedback improves the risk evaluation
    # decision for the user pool as part of Amazon Cognito threat
    # protection. To activate this setting, your user pool must be on the
    # [Plus
    # tier](https://docs.aws.amazon.com/cognito/latest/developerguide/feature-plans-features-plus.html).
    #
    # This operation requires a `FeedbackToken` that Amazon Cognito
    # generates and adds to notification emails when users have potentially
    # suspicious authentication events. Users invoke this operation when
    # they select the link that corresponds to `{one-click-link-valid}` or
    # `{one-click-link-invalid}` in your notification template. Because
    # `FeedbackToken` is a required parameter, you can't make requests to
    # `UpdateAuthEventFeedback` without the contents of the notification
    # email message.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation update_auth_event_feedback, "UpdateAuthEventFeedback", ::AWS::CognitoIdentityProvider::UpdateAuthEventFeedbackRequest, ::AWS::CognitoIdentityProvider::UpdateAuthEventFeedbackResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException, UserNotFoundException, UserPoolAddOnNotEnabledException],
      traits: {unsigned: true}

    # Updates the configuration of a Client ID Metadata Document (CIMD)
    # policy.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_cimd_policy, "UpdateCIMDPolicy", ::AWS::CognitoIdentityProvider::UpdateCIMDPolicyRequest, ::AWS::CognitoIdentityProvider::UpdateCIMDPolicyResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # Changes the cache state of a client metadata document URL for a Client
    # ID Metadata Document (CIMD) policy. Refresh a URL to make Amazon
    # Cognito retrieve the client metadata document again, or invalidate it
    # to remove the cached document.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_client_metadata_url_state, "UpdateClientMetadataURLState", ::AWS::CognitoIdentityProvider::UpdateClientMetadataURLStateRequest, ::AWS::CognitoIdentityProvider::UpdateClientMetadataURLStateResponse,
      errors: [CachedCIMDURLDoesNotExistException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Updates the status of a the currently signed-in user's device so that
    # it is marked as remembered or not remembered for the purpose of device
    # authentication. Device authentication is a "remember me" mechanism
    # that silently completes sign-in from trusted devices with a device key
    # instead of a user-provided MFA code. This operation changes the status
    # of a device without deleting it, so you can enable it again later. For
    # more information about device authentication, see [Working with
    # devices](https://docs.aws.amazon.com/cognito/latest/developerguide/amazon-cognito-user-pools-device-tracking.html).
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation update_device_status, "UpdateDeviceStatus", ::AWS::CognitoIdentityProvider::UpdateDeviceStatusRequest, ::AWS::CognitoIdentityProvider::UpdateDeviceStatusResponse,
      errors: [ForbiddenException, InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Given the name of a user pool group, updates any of the properties for
    # precedence, IAM role, or description. For more information about user
    # pool groups, see [Adding groups to a user
    # pool](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-user-groups.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_group, "UpdateGroup", ::AWS::CognitoIdentityProvider::UpdateGroupRequest, ::AWS::CognitoIdentityProvider::UpdateGroupResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Modifies the configuration and trust relationship between a
    # third-party identity provider (IdP) and a user pool. Amazon Cognito
    # accepts sign-in with third-party identity providers through managed
    # login and OIDC relying-party libraries. For more information, see
    # [Third-party IdP
    # sign-in](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-identity-federation.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_identity_provider, "UpdateIdentityProvider", ::AWS::CognitoIdentityProvider::UpdateIdentityProviderRequest, ::AWS::CognitoIdentityProvider::UpdateIdentityProviderResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, TooManyRequestsException, UnsupportedIdentityProviderException]

    # Configures the branding settings for a user pool style. This operation
    # is the programmatic option for the configuration of a style in the
    # branding editor.
    #
    # Provides values for UI customization in a `Settings` JSON object and
    # image files in an `Assets` array.
    #
    # This operation has a 2-megabyte request-size limit and include the CSS
    # settings and image assets for your app client. Your branding settings
    # might exceed 2MB in size. Amazon Cognito doesn't require that you pass
    # all parameters in one request and preserves existing style settings
    # that you don't specify. If your request is larger than 2MB, separate
    # it into multiple requests, each with a size smaller than the limit.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_managed_login_branding, "UpdateManagedLoginBranding", ::AWS::CognitoIdentityProvider::UpdateManagedLoginBrandingRequest, ::AWS::CognitoIdentityProvider::UpdateManagedLoginBrandingResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Sets the provisioned limit for a specific API category. The value must
    # be between the default limit and your account-level maximum limit in
    # Service Quotas.
    #
    # If you use managed login user pools, submit an Amazon Web Services
    # Support case and receive Amazon Cognito approval before you adjust the
    # `UserAuthentication` or `UserFederation` categories. Without approval,
    # adjustments succeed but don't apply to managed login.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_provisioned_limit, "UpdateProvisionedLimit", ::AWS::CognitoIdentityProvider::UpdateProvisionedLimitRequest, ::AWS::CognitoIdentityProvider::UpdateProvisionedLimitResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, ResourceNotFoundException, ServiceQuotaExceededException, TooManyRequestsException]

    # Updates the name and scopes of a resource server. All other fields are
    # read-only. For more information about resource servers, see [Access
    # control with resource
    # servers](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-define-resource-servers.html).
    #
    # **Important:**
    #
    # If you don't provide a value for an attribute, it is set to the
    # default value.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_resource_server, "UpdateResourceServer", ::AWS::CognitoIdentityProvider::UpdateResourceServerRequest, ::AWS::CognitoIdentityProvider::UpdateResourceServerResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Modifies existing terms documents for the requested app client. When
    # Terms and conditions and Privacy policy documents are configured, the
    # app client displays links to them in the sign-up page of managed login
    # for the app client.
    #
    # You can provide URLs for terms documents in the languages that are
    # supported by [managed login
    # localization](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-localization).
    # Amazon Cognito directs users to the terms documents for their current
    # language, with fallback to `default` if no document exists for the
    # language.
    #
    # Each request accepts one type of terms document and a map of
    # language-to-link for that document type. You must provide both types
    # of terms documents in at least one language before Amazon Cognito
    # displays your terms documents. Supply each type in separate requests.
    #
    # For more information, see [Terms
    # documents](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-managed-login.html#managed-login-terms-documents).
    #
    # **Note:**
    #
    # You can't rename terms documents that more than one app client
    # displays. To give an app client terms documents with a different name,
    # assign it another set of documents with . To change where the current
    # documents point, update `Links`.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_terms, "UpdateTerms", ::AWS::CognitoIdentityProvider::UpdateTermsRequest, ::AWS::CognitoIdentityProvider::UpdateTermsResponse,
      errors: [ConcurrentModificationException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TermsExistsException, TooManyRequestsException]

    # Updates the currently signed-in user's attributes. To delete an
    # attribute from the user, submit the attribute in your API request with
    # a blank value.
    #
    # For custom attributes, you must add a `custom:` prefix to the
    # attribute name, for example `custom:department`.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    json_operation update_user_attributes, "UpdateUserAttributes", ::AWS::CognitoIdentityProvider::UpdateUserAttributesRequest, ::AWS::CognitoIdentityProvider::UpdateUserAttributesResponse,
      errors: [AliasExistsException, CodeDeliveryFailureException, CodeMismatchException, ExpiredCodeException, ForbiddenException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidLambdaResponseException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UnexpectedLambdaException, UserLambdaValidationException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    # Updates the configuration of a user pool. To avoid setting parameters
    # to Amazon Cognito defaults, construct this API request to pass the
    # existing configuration of your user pool, modified to include the
    # changes that you want to make.
    #
    # **Important:**
    #
    # If you don't provide a value for an attribute, Amazon Cognito sets it
    # to its default value.
    #
    # In secondary regions for user pools with multi-region replication,
    # regional configurations for email, SMS, Lambda functions, and tags can
    # be updated. Both global and regional settings must be provided as
    # inputs, with global settings required to match existing values to
    # maintain consistency across replicas.
    #
    # **Note:**
    #
    # This action might generate an SMS text message. Starting June 1, 2021,
    # US telecom carriers require you to register an origination phone
    # number before you can send SMS messages to US phone numbers. If you
    # use SMS text messages in Amazon Cognito, you must register a phone
    # number with [Amazon
    # Pinpoint](https://console.aws.amazon.com/pinpoint/home/). Amazon
    # Cognito uses the registered number automatically. Otherwise, Amazon
    # Cognito users who must receive SMS messages might not be able to sign
    # up, activate their accounts, or sign in.
    #
    # If you have never used SMS text messages with Amazon Cognito or any
    # other Amazon Web Services service, Amazon Simple Notification Service
    # might place your account in the SMS sandbox. In *[sandbox
    # mode](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)*,
    # you can send messages only to verified phone numbers. After you test
    # your app while in the sandbox environment, you can move out of the
    # sandbox and into production. For more information, see [SMS message
    # settings for Amazon Cognito user
    # pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html)
    # in the *Amazon Cognito Developer Guide*.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_user_pool, "UpdateUserPool", ::AWS::CognitoIdentityProvider::UpdateUserPoolRequest, ::AWS::CognitoIdentityProvider::UpdateUserPoolResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidEmailRoleAccessPolicyException, InvalidParameterException, InvalidSmsRoleAccessPolicyException, InvalidSmsRoleTrustRelationshipException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TierChangeNotAllowedException, TooManyRequestsException, UserImportInProgressException, UserPoolTaggingException]

    # Given a user pool app client ID, updates the configuration. To avoid
    # setting parameters to Amazon Cognito defaults, construct this API
    # request to pass the existing configuration of your app client,
    # modified to include the changes that you want to make.
    #
    # **Important:**
    #
    # If you don't provide a value for an attribute, Amazon Cognito sets it
    # to its default value.
    #
    # Unlike app clients created in the console, Amazon Cognito doesn't
    # automatically assign a branding style to app clients that you
    # configure with this API operation. Managed login and classic hosted UI
    # pages aren't available for your client until after you apply a
    # branding style.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_user_pool_client, "UpdateUserPoolClient", ::AWS::CognitoIdentityProvider::UpdateUserPoolClientRequest, ::AWS::CognitoIdentityProvider::UpdateUserPoolClientResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidOAuthFlowException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, ScopeDoesNotExistException, TooManyRequestsException],
      traits: {response_contains_sensitive: true}

    # A user pool domain hosts managed login, an authorization server and
    # web server for authentication in your application. This operation
    # updates the branding version for user pool domains between `1` for
    # hosted UI (classic) and `2` for managed login. It also updates the SSL
    # certificate for user pool custom domains.
    #
    # Changes to the domain branding version take up to one minute to take
    # effect for a prefix domain and up to five minutes for a custom domain.
    #
    # This operation doesn't change the name of your user pool domain. To
    # change your domain, delete it with `DeleteUserPoolDomain` and create a
    # new domain with `CreateUserPoolDomain`.
    #
    # You can pass the ARN of a new Certificate Manager certificate in this
    # request. Typically, ACM certificates automatically renew and you user
    # pool can continue to use the same ARN. But if you generate a new
    # certificate for your custom domain name, replace the original
    # configuration with the new ARN in this request.
    #
    # ACM certificates for custom domains must be in the US East (N.
    # Virginia) Amazon Web Services Region. After you submit your request,
    # Amazon Cognito requires up to 1 hour to distribute your new
    # certificate to your custom domain.
    #
    # For more information about adding a custom domain to your user pool,
    # see [Configuring a user pool
    # domain](https://docs.aws.amazon.com/cognito/latest/developerguide/cognito-user-pools-add-custom-domain.html).
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_user_pool_domain, "UpdateUserPoolDomain", ::AWS::CognitoIdentityProvider::UpdateUserPoolDomainRequest, ::AWS::CognitoIdentityProvider::UpdateUserPoolDomainResponse,
      errors: [ConcurrentModificationException, FeatureUnavailableInTierException, InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Updates replica-specific settings for a user pool replica. You can
    # modify the status to activate or deactivate the replica. This request
    # can be made in both primary and secondary regions of the user pool.
    #
    # **Note:**
    #
    # Amazon Cognito evaluates Identity and Access Management (IAM) policies
    # in requests for this API operation. For this operation, you must use
    # IAM credentials to authorize requests, and you must grant yourself the
    # corresponding IAM permission in a policy.
    #
    # **Learn more**
    #
    # - [Signing Amazon Web Services API
    #   Requests](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-signing.html)
    # - [Using the Amazon Cognito user pools API and user pool
    #   endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html)
    json_operation update_user_pool_replica, "UpdateUserPoolReplica", ::AWS::CognitoIdentityProvider::UpdateUserPoolReplicaRequest, ::AWS::CognitoIdentityProvider::UpdateUserPoolReplicaResponse,
      errors: [InternalErrorException, InvalidParameterException, NotAuthorizedException, OperationNotEnabledException, ResourceNotFoundException, TooManyRequestsException]

    # Registers the current user's time-based one-time password (TOTP)
    # authenticator with a code generated in their authenticator app from a
    # private key that's supplied by your user pool. Marks the user's
    # software token MFA status as "verified" if successful. The request
    # takes an access token or a session string, but not both.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation verify_software_token, "VerifySoftwareToken", ::AWS::CognitoIdentityProvider::VerifySoftwareTokenRequest, ::AWS::CognitoIdentityProvider::VerifySoftwareTokenResponse,
      errors: [CodeMismatchException, EnableSoftwareTokenMFAException, ForbiddenException, InternalErrorException, InvalidParameterException, InvalidUserPoolConfigurationException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, SoftwareTokenMFANotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true, response_contains_sensitive: true}

    # Submits a verification code for a signed-in user who has added or
    # changed a value of an auto-verified attribute. When successful, the
    # user's attribute becomes verified and the attribute `email_verified`
    # or `phone_number_verified` becomes `true`.
    #
    # If your user pool requires verification before Amazon Cognito updates
    # the attribute value, this operation updates the affected attribute to
    # its pending value.
    #
    # Authorize this action with a signed-in user's access token. It must
    # include the scope `aws.cognito.signin.user.admin`.
    #
    # **Note:**
    #
    # Amazon Cognito doesn't evaluate Identity and Access Management (IAM)
    # policies in requests for this API operation. For this operation, you
    # can't use IAM credentials to authorize requests, and you can't grant
    # IAM permissions in policies. For more information about authorization
    # models in Amazon Cognito, see [Using the Amazon Cognito user pools API
    # and user pool
    # endpoints](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pools-API-operations.html).
    json_operation verify_user_attribute, "VerifyUserAttribute", ::AWS::CognitoIdentityProvider::VerifyUserAttributeRequest, ::AWS::CognitoIdentityProvider::VerifyUserAttributeResponse,
      errors: [AliasExistsException, CodeMismatchException, ExpiredCodeException, ForbiddenException, InternalErrorException, InvalidParameterException, LimitExceededException, NotAuthorizedException, OperationNotEnabledException, PasswordResetRequiredException, ResourceNotFoundException, TooManyRequestsException, UserNotConfirmedException, UserNotFoundException],
      traits: {unsigned: true}

    def admin_list_groups_for_user_pages(input : AdminListGroupsForUserRequest) : ::Iterator(AdminListGroupsForUserResponse)
      Paginators::AdminListGroupsForUser.new(self, input)
    end

    define_kwargs_overload(:admin_list_groups_for_user_pages, AdminListGroupsForUserRequest, ::Iterator(AdminListGroupsForUserResponse))

    def admin_list_groups_for_user_each_item(input : AdminListGroupsForUserRequest) : ::Iterator(GroupType)
      admin_list_groups_for_user_pages(input).flat_map do |page|
        page.groups || ::Array(GroupType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:admin_list_groups_for_user_each_item, AdminListGroupsForUserRequest, ::Iterator(GroupType))

    def admin_list_user_auth_events_pages(input : AdminListUserAuthEventsRequest) : ::Iterator(AdminListUserAuthEventsResponse)
      Paginators::AdminListUserAuthEvents.new(self, input)
    end

    define_kwargs_overload(:admin_list_user_auth_events_pages, AdminListUserAuthEventsRequest, ::Iterator(AdminListUserAuthEventsResponse))

    def admin_list_user_auth_events_each_item(input : AdminListUserAuthEventsRequest) : ::Iterator(AuthEventType)
      admin_list_user_auth_events_pages(input).flat_map do |page|
        page.auth_events || ::Array(AuthEventType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:admin_list_user_auth_events_each_item, AdminListUserAuthEventsRequest, ::Iterator(AuthEventType))

    def list_cimd_policies_pages(input : ListCIMDPoliciesRequest) : ::Iterator(ListCIMDPoliciesResponse)
      Paginators::ListCIMDPolicies.new(self, input)
    end

    define_kwargs_overload(:list_cimd_policies_pages, ListCIMDPoliciesRequest, ::Iterator(ListCIMDPoliciesResponse))

    def list_cimd_policies_each_item(input : ListCIMDPoliciesRequest) : ::Iterator(CIMDPolicySummaryType)
      list_cimd_policies_pages(input).flat_map do |page|
        page.cimd_policies || ::Array(CIMDPolicySummaryType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cimd_policies_each_item, ListCIMDPoliciesRequest, ::Iterator(CIMDPolicySummaryType))

    def list_client_metadata_ur_ls_pages(input : ListClientMetadataURLsRequest) : ::Iterator(ListClientMetadataURLsResponse)
      Paginators::ListClientMetadataURLs.new(self, input)
    end

    define_kwargs_overload(:list_client_metadata_ur_ls_pages, ListClientMetadataURLsRequest, ::Iterator(ListClientMetadataURLsResponse))

    def list_client_metadata_ur_ls_each_item(input : ListClientMetadataURLsRequest) : ::Iterator(ClientMetadataURLType)
      list_client_metadata_ur_ls_pages(input).flat_map do |page|
        page.client_metadata_ur_ls || ::Array(ClientMetadataURLType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_client_metadata_ur_ls_each_item, ListClientMetadataURLsRequest, ::Iterator(ClientMetadataURLType))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(GroupType)
      list_groups_pages(input).flat_map do |page|
        page.groups || ::Array(GroupType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(GroupType))

    def list_identity_providers_pages(input : ListIdentityProvidersRequest) : ::Iterator(ListIdentityProvidersResponse)
      Paginators::ListIdentityProviders.new(self, input)
    end

    define_kwargs_overload(:list_identity_providers_pages, ListIdentityProvidersRequest, ::Iterator(ListIdentityProvidersResponse))

    def list_identity_providers_each_item(input : ListIdentityProvidersRequest) : ::Iterator(ProviderDescription)
      list_identity_providers_pages(input).flat_map do |page|
        page.providers || ::Array(ProviderDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_identity_providers_each_item, ListIdentityProvidersRequest, ::Iterator(ProviderDescription))

    def list_resource_servers_pages(input : ListResourceServersRequest) : ::Iterator(ListResourceServersResponse)
      Paginators::ListResourceServers.new(self, input)
    end

    define_kwargs_overload(:list_resource_servers_pages, ListResourceServersRequest, ::Iterator(ListResourceServersResponse))

    def list_resource_servers_each_item(input : ListResourceServersRequest) : ::Iterator(ResourceServerType)
      list_resource_servers_pages(input).flat_map do |page|
        page.resource_servers || ::Array(ResourceServerType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_servers_each_item, ListResourceServersRequest, ::Iterator(ResourceServerType))

    def list_user_pool_clients_pages(input : ListUserPoolClientsRequest) : ::Iterator(ListUserPoolClientsResponse)
      Paginators::ListUserPoolClients.new(self, input)
    end

    define_kwargs_overload(:list_user_pool_clients_pages, ListUserPoolClientsRequest, ::Iterator(ListUserPoolClientsResponse))

    def list_user_pool_clients_each_item(input : ListUserPoolClientsRequest) : ::Iterator(UserPoolClientDescription)
      list_user_pool_clients_pages(input).flat_map do |page|
        page.user_pool_clients || ::Array(UserPoolClientDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_pool_clients_each_item, ListUserPoolClientsRequest, ::Iterator(UserPoolClientDescription))

    def list_user_pools_pages(input : ListUserPoolsRequest) : ::Iterator(ListUserPoolsResponse)
      Paginators::ListUserPools.new(self, input)
    end

    define_kwargs_overload(:list_user_pools_pages, ListUserPoolsRequest, ::Iterator(ListUserPoolsResponse))

    def list_user_pools_each_item(input : ListUserPoolsRequest) : ::Iterator(UserPoolDescriptionType)
      list_user_pools_pages(input).flat_map do |page|
        page.user_pools || ::Array(UserPoolDescriptionType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_user_pools_each_item, ListUserPoolsRequest, ::Iterator(UserPoolDescriptionType))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(UserType)
      list_users_pages(input).flat_map do |page|
        page.users || ::Array(UserType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(UserType))

    def list_users_in_group_pages(input : ListUsersInGroupRequest) : ::Iterator(ListUsersInGroupResponse)
      Paginators::ListUsersInGroup.new(self, input)
    end

    define_kwargs_overload(:list_users_in_group_pages, ListUsersInGroupRequest, ::Iterator(ListUsersInGroupResponse))

    def list_users_in_group_each_item(input : ListUsersInGroupRequest) : ::Iterator(UserType)
      list_users_in_group_pages(input).flat_map do |page|
        page.users || ::Array(UserType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_in_group_each_item, ListUsersInGroupRequest, ::Iterator(UserType))
    OPERATIONS = {
      {name: :add_custom_attributes, input: AddCustomAttributesRequest, output: AddCustomAttributesResponse, kind: :request},
      {name: :add_user_pool_client_secret, input: AddUserPoolClientSecretRequest, output: AddUserPoolClientSecretResponse, kind: :request},
      {name: :admin_add_user_to_group, input: AdminAddUserToGroupRequest, output: Nil, kind: :request},
      {name: :admin_confirm_sign_up, input: AdminConfirmSignUpRequest, output: AdminConfirmSignUpResponse, kind: :request},
      {name: :admin_create_user, input: AdminCreateUserRequest, output: AdminCreateUserResponse, kind: :request},
      {name: :admin_delete_software_token, input: AdminDeleteSoftwareTokenRequest, output: AdminDeleteSoftwareTokenResponse, kind: :request},
      {name: :admin_delete_user, input: AdminDeleteUserRequest, output: Nil, kind: :request},
      {name: :admin_delete_user_attributes, input: AdminDeleteUserAttributesRequest, output: AdminDeleteUserAttributesResponse, kind: :request},
      {name: :admin_disable_provider_for_user, input: AdminDisableProviderForUserRequest, output: AdminDisableProviderForUserResponse, kind: :request},
      {name: :admin_disable_user, input: AdminDisableUserRequest, output: AdminDisableUserResponse, kind: :request},
      {name: :admin_enable_user, input: AdminEnableUserRequest, output: AdminEnableUserResponse, kind: :request},
      {name: :admin_forget_device, input: AdminForgetDeviceRequest, output: Nil, kind: :request},
      {name: :admin_get_device, input: AdminGetDeviceRequest, output: AdminGetDeviceResponse, kind: :request},
      {name: :admin_get_user, input: AdminGetUserRequest, output: AdminGetUserResponse, kind: :request},
      {name: :admin_get_user_auth_factors, input: AdminGetUserAuthFactorsRequest, output: AdminGetUserAuthFactorsResponse, kind: :request},
      {name: :admin_initiate_auth, input: AdminInitiateAuthRequest, output: AdminInitiateAuthResponse, kind: :request},
      {name: :admin_link_provider_for_user, input: AdminLinkProviderForUserRequest, output: AdminLinkProviderForUserResponse, kind: :request},
      {name: :admin_list_devices, input: AdminListDevicesRequest, output: AdminListDevicesResponse, kind: :request},
      {name: :admin_list_groups_for_user, input: AdminListGroupsForUserRequest, output: AdminListGroupsForUserResponse, kind: :request},
      {name: :admin_list_user_auth_events, input: AdminListUserAuthEventsRequest, output: AdminListUserAuthEventsResponse, kind: :request},
      {name: :admin_list_user_sessions, input: AdminListUserSessionsRequest, output: AdminListUserSessionsResponse, kind: :request},
      {name: :admin_remove_user_from_group, input: AdminRemoveUserFromGroupRequest, output: Nil, kind: :request},
      {name: :admin_reset_user_password, input: AdminResetUserPasswordRequest, output: AdminResetUserPasswordResponse, kind: :request},
      {name: :admin_respond_to_auth_challenge, input: AdminRespondToAuthChallengeRequest, output: AdminRespondToAuthChallengeResponse, kind: :request},
      {name: :admin_revoke_user_session, input: AdminRevokeUserSessionRequest, output: AdminRevokeUserSessionResponse, kind: :request},
      {name: :admin_set_user_mfa_preference, input: AdminSetUserMFAPreferenceRequest, output: AdminSetUserMFAPreferenceResponse, kind: :request},
      {name: :admin_set_user_password, input: AdminSetUserPasswordRequest, output: AdminSetUserPasswordResponse, kind: :request},
      {name: :admin_set_user_settings, input: AdminSetUserSettingsRequest, output: AdminSetUserSettingsResponse, kind: :request},
      {name: :admin_update_auth_event_feedback, input: AdminUpdateAuthEventFeedbackRequest, output: AdminUpdateAuthEventFeedbackResponse, kind: :request},
      {name: :admin_update_device_status, input: AdminUpdateDeviceStatusRequest, output: AdminUpdateDeviceStatusResponse, kind: :request},
      {name: :admin_update_user_attributes, input: AdminUpdateUserAttributesRequest, output: AdminUpdateUserAttributesResponse, kind: :request},
      {name: :admin_user_global_sign_out, input: AdminUserGlobalSignOutRequest, output: AdminUserGlobalSignOutResponse, kind: :request},
      {name: :associate_managed_login_branding, input: AssociateManagedLoginBrandingRequest, output: AssociateManagedLoginBrandingResponse, kind: :request},
      {name: :associate_software_token, input: AssociateSoftwareTokenRequest, output: AssociateSoftwareTokenResponse, kind: :request},
      {name: :associate_terms, input: AssociateTermsRequest, output: AssociateTermsResponse, kind: :request},
      {name: :cancel_point_in_time_recovery, input: CancelPointInTimeRecoveryRequest, output: CancelPointInTimeRecoveryResponse, kind: :request},
      {name: :change_password, input: ChangePasswordRequest, output: ChangePasswordResponse, kind: :request},
      {name: :complete_web_authn_registration, input: CompleteWebAuthnRegistrationRequest, output: CompleteWebAuthnRegistrationResponse, kind: :request},
      {name: :confirm_device, input: ConfirmDeviceRequest, output: ConfirmDeviceResponse, kind: :request},
      {name: :confirm_forgot_password, input: ConfirmForgotPasswordRequest, output: ConfirmForgotPasswordResponse, kind: :request},
      {name: :confirm_sign_up, input: ConfirmSignUpRequest, output: ConfirmSignUpResponse, kind: :request},
      {name: :create_cimd_policy, input: CreateCIMDPolicyRequest, output: CreateCIMDPolicyResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :create_identity_provider, input: CreateIdentityProviderRequest, output: CreateIdentityProviderResponse, kind: :request},
      {name: :create_managed_login_branding, input: CreateManagedLoginBrandingRequest, output: CreateManagedLoginBrandingResponse, kind: :request},
      {name: :create_resource_server, input: CreateResourceServerRequest, output: CreateResourceServerResponse, kind: :request},
      {name: :create_terms, input: CreateTermsRequest, output: CreateTermsResponse, kind: :request},
      {name: :create_user_import_job, input: CreateUserImportJobRequest, output: CreateUserImportJobResponse, kind: :request},
      {name: :create_user_pool, input: CreateUserPoolRequest, output: CreateUserPoolResponse, kind: :request},
      {name: :create_user_pool_client, input: CreateUserPoolClientRequest, output: CreateUserPoolClientResponse, kind: :request},
      {name: :create_user_pool_domain, input: CreateUserPoolDomainRequest, output: CreateUserPoolDomainResponse, kind: :request},
      {name: :create_user_pool_replica, input: CreateUserPoolReplicaRequest, output: CreateUserPoolReplicaResponse, kind: :request},
      {name: :delete_cimd_policy, input: DeleteCIMDPolicyRequest, output: DeleteCIMDPolicyResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: Nil, kind: :request},
      {name: :delete_identity_provider, input: DeleteIdentityProviderRequest, output: Nil, kind: :request},
      {name: :delete_managed_login_branding, input: DeleteManagedLoginBrandingRequest, output: Nil, kind: :request},
      {name: :delete_resource_server, input: DeleteResourceServerRequest, output: Nil, kind: :request},
      {name: :delete_terms, input: DeleteTermsRequest, output: Nil, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: Nil, kind: :request},
      {name: :delete_user_attributes, input: DeleteUserAttributesRequest, output: DeleteUserAttributesResponse, kind: :request},
      {name: :delete_user_pool, input: DeleteUserPoolRequest, output: Nil, kind: :request},
      {name: :delete_user_pool_client, input: DeleteUserPoolClientRequest, output: Nil, kind: :request},
      {name: :delete_user_pool_client_secret, input: DeleteUserPoolClientSecretRequest, output: DeleteUserPoolClientSecretResponse, kind: :request},
      {name: :delete_user_pool_domain, input: DeleteUserPoolDomainRequest, output: DeleteUserPoolDomainResponse, kind: :request},
      {name: :delete_user_pool_replica, input: DeleteUserPoolReplicaRequest, output: DeleteUserPoolReplicaResponse, kind: :request},
      {name: :delete_web_authn_credential, input: DeleteWebAuthnCredentialRequest, output: DeleteWebAuthnCredentialResponse, kind: :request},
      {name: :describe_cimd_policy, input: DescribeCIMDPolicyRequest, output: DescribeCIMDPolicyResponse, kind: :request},
      {name: :describe_identity_provider, input: DescribeIdentityProviderRequest, output: DescribeIdentityProviderResponse, kind: :request},
      {name: :describe_managed_login_branding, input: DescribeManagedLoginBrandingRequest, output: DescribeManagedLoginBrandingResponse, kind: :request},
      {name: :describe_managed_login_branding_by_client, input: DescribeManagedLoginBrandingByClientRequest, output: DescribeManagedLoginBrandingByClientResponse, kind: :request},
      {name: :describe_point_in_time_recovery, input: DescribePointInTimeRecoveryRequest, output: DescribePointInTimeRecoveryResponse, kind: :request},
      {name: :describe_resource_server, input: DescribeResourceServerRequest, output: DescribeResourceServerResponse, kind: :request},
      {name: :describe_risk_configuration, input: DescribeRiskConfigurationRequest, output: DescribeRiskConfigurationResponse, kind: :request},
      {name: :describe_terms, input: DescribeTermsRequest, output: DescribeTermsResponse, kind: :request},
      {name: :describe_terms_by_client, input: DescribeTermsByClientRequest, output: DescribeTermsByClientResponse, kind: :request},
      {name: :describe_user_import_job, input: DescribeUserImportJobRequest, output: DescribeUserImportJobResponse, kind: :request},
      {name: :describe_user_pool, input: DescribeUserPoolRequest, output: DescribeUserPoolResponse, kind: :request},
      {name: :describe_user_pool_client, input: DescribeUserPoolClientRequest, output: DescribeUserPoolClientResponse, kind: :request},
      {name: :describe_user_pool_domain, input: DescribeUserPoolDomainRequest, output: DescribeUserPoolDomainResponse, kind: :request},
      {name: :disassociate_managed_login_branding, input: DisassociateManagedLoginBrandingRequest, output: DisassociateManagedLoginBrandingResponse, kind: :request},
      {name: :disassociate_terms, input: DisassociateTermsRequest, output: DisassociateTermsResponse, kind: :request},
      {name: :forget_device, input: ForgetDeviceRequest, output: Nil, kind: :request},
      {name: :forgot_password, input: ForgotPasswordRequest, output: ForgotPasswordResponse, kind: :request},
      {name: :get_client_token, input: GetClientTokenRequest, output: GetClientTokenResponse, kind: :request},
      {name: :get_csv_header, input: GetCSVHeaderRequest, output: GetCSVHeaderResponse, kind: :request},
      {name: :get_derived_token, input: GetDerivedTokenRequest, output: GetDerivedTokenResponse, kind: :request},
      {name: :get_device, input: GetDeviceRequest, output: GetDeviceResponse, kind: :request},
      {name: :get_group, input: GetGroupRequest, output: GetGroupResponse, kind: :request},
      {name: :get_identity_provider_by_identifier, input: GetIdentityProviderByIdentifierRequest, output: GetIdentityProviderByIdentifierResponse, kind: :request},
      {name: :get_log_delivery_configuration, input: GetLogDeliveryConfigurationRequest, output: GetLogDeliveryConfigurationResponse, kind: :request},
      {name: :get_provisioned_limit, input: GetProvisionedLimitRequest, output: GetProvisionedLimitResponse, kind: :request},
      {name: :get_signing_certificate, input: GetSigningCertificateRequest, output: GetSigningCertificateResponse, kind: :request},
      {name: :get_tokens_from_refresh_token, input: GetTokensFromRefreshTokenRequest, output: GetTokensFromRefreshTokenResponse, kind: :request},
      {name: :get_ui_customization, input: GetUICustomizationRequest, output: GetUICustomizationResponse, kind: :request},
      {name: :get_user, input: GetUserRequest, output: GetUserResponse, kind: :request},
      {name: :get_user_attribute_verification_code, input: GetUserAttributeVerificationCodeRequest, output: GetUserAttributeVerificationCodeResponse, kind: :request},
      {name: :get_user_auth_factors, input: GetUserAuthFactorsRequest, output: GetUserAuthFactorsResponse, kind: :request},
      {name: :get_user_pool_client_session_configuration, input: GetUserPoolClientSessionConfigurationRequest, output: GetUserPoolClientSessionConfigurationResponse, kind: :request},
      {name: :get_user_pool_mfa_config, input: GetUserPoolMfaConfigRequest, output: GetUserPoolMfaConfigResponse, kind: :request},
      {name: :get_user_pool_session_configuration, input: GetUserPoolSessionConfigurationRequest, output: GetUserPoolSessionConfigurationResponse, kind: :request},
      {name: :global_sign_out, input: GlobalSignOutRequest, output: GlobalSignOutResponse, kind: :request},
      {name: :initiate_auth, input: InitiateAuthRequest, output: InitiateAuthResponse, kind: :request},
      {name: :initiate_point_in_time_recovery, input: InitiatePointInTimeRecoveryRequest, output: InitiatePointInTimeRecoveryResponse, kind: :request},
      {name: :list_cimd_policies, input: ListCIMDPoliciesRequest, output: ListCIMDPoliciesResponse, kind: :request},
      {name: :list_client_metadata_ur_ls, input: ListClientMetadataURLsRequest, output: ListClientMetadataURLsResponse, kind: :request},
      {name: :list_devices, input: ListDevicesRequest, output: ListDevicesResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_identity_providers, input: ListIdentityProvidersRequest, output: ListIdentityProvidersResponse, kind: :request},
      {name: :list_managed_login_branding_associations, input: ListManagedLoginBrandingAssociationsRequest, output: ListManagedLoginBrandingAssociationsResponse, kind: :request},
      {name: :list_managed_login_brandings, input: ListManagedLoginBrandingsRequest, output: ListManagedLoginBrandingsResponse, kind: :request},
      {name: :list_point_in_time_recoveries, input: ListPointInTimeRecoveriesRequest, output: ListPointInTimeRecoveriesResponse, kind: :request},
      {name: :list_resource_servers, input: ListResourceServersRequest, output: ListResourceServersResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_terms, input: ListTermsRequest, output: ListTermsResponse, kind: :request},
      {name: :list_terms_associations, input: ListTermsAssociationsRequest, output: ListTermsAssociationsResponse, kind: :request},
      {name: :list_user_import_jobs, input: ListUserImportJobsRequest, output: ListUserImportJobsResponse, kind: :request},
      {name: :list_user_pool_clients, input: ListUserPoolClientsRequest, output: ListUserPoolClientsResponse, kind: :request},
      {name: :list_user_pool_client_secrets, input: ListUserPoolClientSecretsRequest, output: ListUserPoolClientSecretsResponse, kind: :request},
      {name: :list_user_pool_replicas, input: ListUserPoolReplicasRequest, output: ListUserPoolReplicasResponse, kind: :request},
      {name: :list_user_pools, input: ListUserPoolsRequest, output: ListUserPoolsResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :list_user_sessions, input: ListUserSessionsRequest, output: ListUserSessionsResponse, kind: :request},
      {name: :list_users_in_group, input: ListUsersInGroupRequest, output: ListUsersInGroupResponse, kind: :request},
      {name: :list_web_authn_credentials, input: ListWebAuthnCredentialsRequest, output: ListWebAuthnCredentialsResponse, kind: :request},
      {name: :resend_confirmation_code, input: ResendConfirmationCodeRequest, output: ResendConfirmationCodeResponse, kind: :request},
      {name: :respond_to_auth_challenge, input: RespondToAuthChallengeRequest, output: RespondToAuthChallengeResponse, kind: :request},
      {name: :revoke_token, input: RevokeTokenRequest, output: RevokeTokenResponse, kind: :request},
      {name: :revoke_user_session, input: RevokeUserSessionRequest, output: RevokeUserSessionResponse, kind: :request},
      {name: :set_log_delivery_configuration, input: SetLogDeliveryConfigurationRequest, output: SetLogDeliveryConfigurationResponse, kind: :request},
      {name: :set_risk_configuration, input: SetRiskConfigurationRequest, output: SetRiskConfigurationResponse, kind: :request},
      {name: :set_ui_customization, input: SetUICustomizationRequest, output: SetUICustomizationResponse, kind: :request},
      {name: :set_user_mfa_preference, input: SetUserMFAPreferenceRequest, output: SetUserMFAPreferenceResponse, kind: :request},
      {name: :set_user_pool_client_session_configuration, input: SetUserPoolClientSessionConfigurationRequest, output: SetUserPoolClientSessionConfigurationResponse, kind: :request},
      {name: :set_user_pool_mfa_config, input: SetUserPoolMfaConfigRequest, output: SetUserPoolMfaConfigResponse, kind: :request},
      {name: :set_user_pool_session_configuration, input: SetUserPoolSessionConfigurationRequest, output: SetUserPoolSessionConfigurationResponse, kind: :request},
      {name: :set_user_settings, input: SetUserSettingsRequest, output: SetUserSettingsResponse, kind: :request},
      {name: :sign_up, input: SignUpRequest, output: SignUpResponse, kind: :request},
      {name: :start_point_in_time_recovery, input: StartPointInTimeRecoveryRequest, output: StartPointInTimeRecoveryResponse, kind: :request},
      {name: :start_user_import_job, input: StartUserImportJobRequest, output: StartUserImportJobResponse, kind: :request},
      {name: :start_web_authn_registration, input: StartWebAuthnRegistrationRequest, output: StartWebAuthnRegistrationResponse, kind: :request},
      {name: :stop_user_import_job, input: StopUserImportJobRequest, output: StopUserImportJobResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_auth_event_feedback, input: UpdateAuthEventFeedbackRequest, output: UpdateAuthEventFeedbackResponse, kind: :request},
      {name: :update_cimd_policy, input: UpdateCIMDPolicyRequest, output: UpdateCIMDPolicyResponse, kind: :request},
      {name: :update_client_metadata_url_state, input: UpdateClientMetadataURLStateRequest, output: UpdateClientMetadataURLStateResponse, kind: :request},
      {name: :update_device_status, input: UpdateDeviceStatusRequest, output: UpdateDeviceStatusResponse, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: UpdateGroupResponse, kind: :request},
      {name: :update_identity_provider, input: UpdateIdentityProviderRequest, output: UpdateIdentityProviderResponse, kind: :request},
      {name: :update_managed_login_branding, input: UpdateManagedLoginBrandingRequest, output: UpdateManagedLoginBrandingResponse, kind: :request},
      {name: :update_provisioned_limit, input: UpdateProvisionedLimitRequest, output: UpdateProvisionedLimitResponse, kind: :request},
      {name: :update_resource_server, input: UpdateResourceServerRequest, output: UpdateResourceServerResponse, kind: :request},
      {name: :update_terms, input: UpdateTermsRequest, output: UpdateTermsResponse, kind: :request},
      {name: :update_user_attributes, input: UpdateUserAttributesRequest, output: UpdateUserAttributesResponse, kind: :request},
      {name: :update_user_pool, input: UpdateUserPoolRequest, output: UpdateUserPoolResponse, kind: :request},
      {name: :update_user_pool_client, input: UpdateUserPoolClientRequest, output: UpdateUserPoolClientResponse, kind: :request},
      {name: :update_user_pool_domain, input: UpdateUserPoolDomainRequest, output: UpdateUserPoolDomainResponse, kind: :request},
      {name: :update_user_pool_replica, input: UpdateUserPoolReplicaRequest, output: UpdateUserPoolReplicaResponse, kind: :request},
      {name: :verify_software_token, input: VerifySoftwareTokenRequest, output: VerifySoftwareTokenResponse, kind: :request},
      {name: :verify_user_attribute, input: VerifyUserAttributeRequest, output: VerifyUserAttributeResponse, kind: :request},
    }
  end
end
