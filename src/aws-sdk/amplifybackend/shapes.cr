require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AmplifyBackend
  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::AdditionalConstraintsElement, AdditionalConstraintsElement,
    {RequireDigit, "REQUIRE_DIGIT", ""},
    {RequireLowercase, "REQUIRE_LOWERCASE", ""},
    {RequireSymbol, "REQUIRE_SYMBOL", ""},
    {RequireUppercase, "REQUIRE_UPPERCASE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::AuthResources, AuthResources,
    {UserPoolOnly, "USER_POOL_ONLY", ""},
    {IdentityPoolAndUserPool, "IDENTITY_POOL_AND_USER_POOL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::AuthenticatedElement, AuthenticatedElement,
    {Read, "READ", ""},
    {CreateAndUpdate, "CREATE_AND_UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  # The authentication settings for accessing provisioned data models in
  # your Amplify project.
  class BackendAPIAppSyncAuthSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Cognito user pool ID, if Amazon Cognito was used as an
    # authentication setting to access your data models.
    member cognito_user_pool_id : ::String, "cognitoUserPoolId"

    # The API key description for API_KEY, if it was used as an
    # authentication mechanism to access your data models.
    member description : ::String, "description"

    # The API key expiration time for API_KEY, if it was used as an
    # authentication mechanism to access your data models.
    member expiration_time : ::Float64, "expirationTime", converter: AWS::JSON::Float64Converter

    # The expiry time for the OpenID authentication mechanism.
    member open_id_auth_ttl : ::String, "openIDAuthTTL"

    # The clientID for openID, if openID was used as an authentication
    # setting to access your data models.
    member open_id_client_id : ::String, "openIDClientId"

    # The expiry time for the OpenID authentication mechanism.
    member open_id_iat_ttl : ::String, "openIDIatTTL"

    # The openID issuer URL, if openID was used as an authentication setting
    # to access your data models.
    member open_id_issue_url : ::String, "openIDIssueURL"

    # The OpenID provider name, if OpenID was used as an authentication
    # mechanism to access your data models.
    member open_id_provider_name : ::String, "openIDProviderName"

    define_shape_methods
  end

  # Describes the auth types for your configured data models.
  class BackendAPIAuthType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the authentication mode.
    member mode : (AWS::AmplifyBackend::Mode | ::String), "mode", converter: AWS::AmplifyBackend::Converters::Mode

    # Describes settings for the authentication mode.
    member settings : AWS::AmplifyBackend::BackendAPIAppSyncAuthSettings, "settings"

    define_shape_methods
  end

  # Describes the conflict resolution configuration for your data model
  # configured in your Amplify project.
  class BackendAPIConflictResolution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The strategy for conflict resolution.
    member resolution_strategy : (AWS::AmplifyBackend::ResolutionStrategy | ::String), "resolutionStrategy", converter: AWS::AmplifyBackend::Converters::ResolutionStrategy

    define_shape_methods
  end

  # The resource config for the data model, configured as a part of the
  # Amplify project.
  class BackendAPIResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Additional authentication methods used to interact with your data
    # models.
    member additional_auth_types : ::Array(AWS::AmplifyBackend::BackendAPIAuthType), "additionalAuthTypes"

    # The API name used to interact with the data model, configured as a
    # part of your Amplify project.
    member api_name : ::String, "apiName"

    # The conflict resolution strategy for your data stored in the data
    # models.
    member conflict_resolution : AWS::AmplifyBackend::BackendAPIConflictResolution, "conflictResolution"

    # The default authentication type for interacting with the configured
    # data models in your Amplify project.
    member default_auth_type : AWS::AmplifyBackend::BackendAPIAuthType, "defaultAuthType"

    # The service used to provision and interact with the data model.
    member service : ::String, "service"

    # The definition of the data model in the annotated transform of the
    # GraphQL schema.
    member transform_schema : ::String, "transformSchema"

    define_shape_methods
  end

  # Describes Apple social federation configurations for allowing your app
  # users to sign in using OAuth.
  class BackendAuthAppleProviderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the client_id (also called Services ID) that comes from
    # Apple.
    member client_id : ::String, "client_id"

    # Describes the key_id that comes from Apple.
    member key_id : ::String, "key_id"

    # Describes the private_key that comes from Apple.
    member private_key : ::String, "private_key"

    # Describes the team_id that comes from Apple.
    member team_id : ::String, "team_id"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", key_id="
      io << "[REDACTED]"
      io << ", private_key="
      io << "[REDACTED]"
      io << ", team_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes third-party social federation configurations for allowing your
  # app users to sign in using OAuth.
  class BackendAuthSocialProviderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the client_id, which can be obtained from the third-party
    # social federation provider.
    member client_id : ::String, "client_id"

    # Describes the client_secret, which can be obtained from third-party
    # social federation providers.
    member client_secret : ::String, "client_secret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response object for this operation.
  class BackendJobRespObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The app ID.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName", required: true

    # The time when the job was created.
    member create_time : ::String, "createTime"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    # The time when the job was last updated.
    member update_time : ::String, "updateTime"

    define_shape_methods
  end

  # Describes the read, write, and delete permissions users have against
  # your storage S3 bucket.
  class BackendStoragePermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Lists all authenticated user read, write, and delete permissions for
    # your S3 bucket.
    member authenticated : ::Array((AWS::AmplifyBackend::AuthenticatedElement | ::String)), "authenticated", converter: ::JSON::ArrayConverter(AWS::AmplifyBackend::Converters::AuthenticatedElement), required: true

    # Lists all unauthenticated user read, write, and delete permissions for
    # your S3 bucket.
    member un_authenticated : ::Array((AWS::AmplifyBackend::UnAuthenticatedElement | ::String)), "unAuthenticated", converter: ::JSON::ArrayConverter(AWS::AmplifyBackend::Converters::UnAuthenticatedElement)

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error message to inform that the request failed.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error returned if a request is not formed properly.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # The request body for CloneBackend.
  class CloneBackendRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The name of the destination backend environment to be created.
    member target_environment_name : ::String, "targetEnvironmentName", required: true

    define_shape_methods
  end

  class CloneBackendResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # The request body for CreateBackendAPI.
  class CreateBackendAPIRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName", required: true

    # **Required.**
    # The resource configuration for this request.
    member resource_config : AWS::AmplifyBackend::BackendAPIResourceConfig, "resourceConfig", required: true

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class CreateBackendAPIResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # **(DEPRECATED)** Describes the forgot password policy for authenticating
  # into the Amplify app.
  class CreateBackendAuthForgotPasswordConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # **(DEPRECATED)** Describes which mode to use (either SMS or email) to
    # deliver messages to app users who want to recover their password.
    member delivery_method : (AWS::AmplifyBackend::DeliveryMethod | ::String), "deliveryMethod", converter: AWS::AmplifyBackend::Converters::DeliveryMethod, required: true

    # **(DEPRECATED)** The configuration for the email sent when an app user
    # forgets their password.
    member email_settings : AWS::AmplifyBackend::EmailSettings, "emailSettings"

    # **(DEPRECATED)** The configuration for the SMS message sent when an
    # app user forgets their password.
    member sms_settings : AWS::AmplifyBackend::SmsSettings, "smsSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_method="
      @delivery_method.inspect(io)
      io << ", email_settings="
      io << "[REDACTED]"
      io << ", sms_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes authorization configurations for the auth resources,
  # configured as a part of your Amplify project.
  class CreateBackendAuthIdentityPoolConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the Amazon Cognito identity pool used for authorization.
    member identity_pool_name : ::String, "identityPoolName", required: true

    # **Required.**
    # Set to true or false based on whether you want to enable guest
    # authorization to your Amplify app.
    member unauthenticated_login : ::Bool, "unauthenticatedLogin", required: true

    define_shape_methods
  end

  # Describes whether to apply multi-factor authentication policies for your
  # Amazon Cognito user pool configured as a part of your Amplify project.
  class CreateBackendAuthMFAConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describes whether MFA should be [ON, OFF, or OPTIONAL] for
    # authentication in your Amplify project.
    member mfa_mode : (AWS::AmplifyBackend::MFAMode | ::String), "MFAMode", converter: AWS::AmplifyBackend::Converters::MFAMode, required: true

    # Describes the configuration settings and methods for your Amplify app
    # users to use MFA.
    member settings : AWS::AmplifyBackend::Settings, "settings"

    define_shape_methods
  end

  # Creates the OAuth configuration for your Amplify project.
  class CreateBackendAuthOAuthConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The domain prefix for your Amplify app.
    member domain_prefix : ::String, "domainPrefix"

    # **Required.**
    # The OAuth grant type that you use to allow app users to authenticate
    # from your Amplify app.
    member o_auth_grant_type : (AWS::AmplifyBackend::OAuthGrantType | ::String), "oAuthGrantType", converter: AWS::AmplifyBackend::Converters::OAuthGrantType, required: true

    # **Required.**
    # List of OAuth-related flows used to allow your app users to
    # authenticate from your Amplify app.
    member o_auth_scopes : ::Array((AWS::AmplifyBackend::OAuthScopesElement | ::String)), "oAuthScopes", converter: ::JSON::ArrayConverter(AWS::AmplifyBackend::Converters::OAuthScopesElement), required: true

    # **Required.**
    # The redirected URI for signing in to your Amplify app.
    member redirect_sign_in_ur_is : ::Array(::String), "redirectSignInURIs", required: true

    # **Required.**
    # Redirect URLs that OAuth uses when a user signs out of an Amplify app.
    member redirect_sign_out_ur_is : ::Array(::String), "redirectSignOutURIs", required: true

    # The settings for using social providers to access your Amplify app.
    member social_provider_settings : AWS::AmplifyBackend::SocialProviderSettings, "socialProviderSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_prefix="
      @domain_prefix.inspect(io)
      io << ", o_auth_grant_type="
      @o_auth_grant_type.inspect(io)
      io << ", o_auth_scopes="
      @o_auth_scopes.inspect(io)
      io << ", redirect_sign_in_ur_is="
      @redirect_sign_in_ur_is.inspect(io)
      io << ", redirect_sign_out_ur_is="
      @redirect_sign_out_ur_is.inspect(io)
      io << ", social_provider_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The password policy configuration for the backend to your Amplify
  # project.
  class CreateBackendAuthPasswordPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Additional constraints for the password used to access the backend of
    # your Amplify project.
    member additional_constraints : ::Array((AWS::AmplifyBackend::AdditionalConstraintsElement | ::String)), "additionalConstraints", converter: ::JSON::ArrayConverter(AWS::AmplifyBackend::Converters::AdditionalConstraintsElement)

    # **Required.**
    # The minimum length of the password used to access the backend of your
    # Amplify project.
    member minimum_length : ::Float64, "minimumLength", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # The request body for CreateBackendAuth.
  class CreateBackendAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName", required: true

    # **Required.**
    # The resource configuration for this request object.
    member resource_config : AWS::AmplifyBackend::CreateBackendAuthResourceConfig, "resourceConfig", required: true

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", backend_environment_name="
      @backend_environment_name.inspect(io)
      io << ", resource_config="
      io << "[REDACTED]"
      io << ", resource_name="
      @resource_name.inspect(io)
      io << ">"
    end
  end

  # Defines the resource configuration when creating an auth resource in
  # your Amplify project.
  class CreateBackendAuthResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines whether you want to configure only authentication or both
    # authentication and authorization settings.
    member auth_resources : (AWS::AmplifyBackend::AuthResources | ::String), "authResources", converter: AWS::AmplifyBackend::Converters::AuthResources, required: true

    # Describes the authorization configuration for the Amazon Cognito
    # identity pool, provisioned as a part of your auth resource in the
    # Amplify project.
    member identity_pool_configs : AWS::AmplifyBackend::CreateBackendAuthIdentityPoolConfig, "identityPoolConfigs"

    # **Required.**
    # Defines the service name to use when configuring an authentication
    # resource in your Amplify project.
    member service : (AWS::AmplifyBackend::Service | ::String), "service", converter: AWS::AmplifyBackend::Converters::Service, required: true

    # **Required.**
    # Describes authentication configuration for the Amazon Cognito user
    # pool, provisioned as a part of your auth resource in the Amplify
    # project.
    member user_pool_configs : AWS::AmplifyBackend::CreateBackendAuthUserPoolConfig, "userPoolConfigs", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_resources="
      @auth_resources.inspect(io)
      io << ", identity_pool_configs="
      @identity_pool_configs.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", user_pool_configs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBackendAuthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # Describes the Amazon Cognito user pool configuration for the auth
  # resource to be configured for your Amplify project.
  class CreateBackendAuthUserPoolConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **(DEPRECATED)** Describes the forgotten password policy for your
    # Amazon Cognito user pool, configured as a part of your Amplify
    # project.
    member forgot_password : AWS::AmplifyBackend::CreateBackendAuthForgotPasswordConfig, "forgotPassword"

    # Describes whether to apply multi-factor authentication policies for
    # your Amazon Cognito user pool configured as a part of your Amplify
    # project.
    member mfa : AWS::AmplifyBackend::CreateBackendAuthMFAConfig, "mfa"

    # Describes the OAuth policy and rules for your Amazon Cognito user
    # pool, configured as a part of your Amplify project.
    member o_auth : AWS::AmplifyBackend::CreateBackendAuthOAuthConfig, "oAuth"

    # Describes the password policy for your Amazon Cognito user pool,
    # configured as a part of your Amplify project.
    member password_policy : AWS::AmplifyBackend::CreateBackendAuthPasswordPolicyConfig, "passwordPolicy"

    # **Required.**
    # The required attributes to sign up new users in the user pool.
    member required_sign_up_attributes : ::Array((AWS::AmplifyBackend::RequiredSignUpAttributesElement | ::String)), "requiredSignUpAttributes", converter: ::JSON::ArrayConverter(AWS::AmplifyBackend::Converters::RequiredSignUpAttributesElement), required: true

    # **Required.**
    # Describes the sign-in methods that your Amplify app users use to log
    # in using the Amazon Cognito user pool, configured as a part of your
    # Amplify project.
    member sign_in_method : (AWS::AmplifyBackend::SignInMethod | ::String), "signInMethod", converter: AWS::AmplifyBackend::Converters::SignInMethod, required: true

    # **Required.**
    # The Amazon Cognito user pool name.
    member user_pool_name : ::String, "userPoolName", required: true

    # Describes the email or SMS verification message for your Amazon
    # Cognito user pool, configured as a part of your Amplify project.
    member verification_message : AWS::AmplifyBackend::CreateBackendAuthVerificationMessageConfig, "verificationMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " forgot_password="
      io << "[REDACTED]"
      io << ", mfa="
      @mfa.inspect(io)
      io << ", o_auth="
      io << "[REDACTED]"
      io << ", password_policy="
      @password_policy.inspect(io)
      io << ", required_sign_up_attributes="
      @required_sign_up_attributes.inspect(io)
      io << ", sign_in_method="
      @sign_in_method.inspect(io)
      io << ", user_pool_name="
      @user_pool_name.inspect(io)
      io << ", verification_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Creates an email or SMS verification message for the auth resource
  # configured for your Amplify project.
  class CreateBackendAuthVerificationMessageConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of verification message to send.
    member delivery_method : (AWS::AmplifyBackend::DeliveryMethod | ::String), "deliveryMethod", converter: AWS::AmplifyBackend::Converters::DeliveryMethod, required: true

    # The settings for the email message.
    member email_settings : AWS::AmplifyBackend::EmailSettings, "emailSettings"

    # The settings for the SMS message.
    member sms_settings : AWS::AmplifyBackend::SmsSettings, "smsSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_method="
      @delivery_method.inspect(io)
      io << ", email_settings="
      io << "[REDACTED]"
      io << ", sms_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request body for CreateBackendConfig.
  class CreateBackendConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # The app ID for the backend manager.
    member backend_manager_app_id : ::String, "backendManagerAppId"

    define_shape_methods
  end

  class CreateBackendConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # The request body for CreateBackend.
  class CreateBackendRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The name of the app.
    member app_name : ::String, "appName", required: true

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName", required: true

    # The resource configuration for creating a backend.
    member resource_config : AWS::AmplifyBackend::ResourceConfig, "resourceConfig"

    # The name of the resource.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  class CreateBackendResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # The request body for CreateBackendStorage.
  class CreateBackendStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName", required: true

    # **Required.**
    # The resource configuration for creating backend storage.
    member resource_config : AWS::AmplifyBackend::CreateBackendStorageResourceConfig, "resourceConfig", required: true

    # **Required.**
    # The name of the storage resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  # The resource configuration for creating backend storage.
  class CreateBackendStorageResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the S3 bucket.
    member bucket_name : ::String, "bucketName"

    # **Required.**
    # The authorization configuration for the storage S3 bucket.
    member permissions : AWS::AmplifyBackend::BackendStoragePermissions, "permissions", required: true

    # **Required.**
    # The name of the storage service.
    member service_name : (AWS::AmplifyBackend::ServiceName | ::String), "serviceName", converter: AWS::AmplifyBackend::Converters::ServiceName, required: true

    define_shape_methods
  end

  class CreateBackendStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  class CreateTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    define_shape_methods
  end

  class CreateTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # One-time challenge code for authenticating into the Amplify Admin UI.
    member challenge_code : ::String, "challengeCode"

    # A unique ID provided when creating a new challenge token.
    member session_id : ::String, "sessionId"

    # The expiry time for the one-time generated token code.
    member ttl : ::String, "ttl"

    define_shape_methods
  end

  # The request body for DeleteBackendAPI.
  class DeleteBackendAPIRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # Defines the resource configuration for the data model in your Amplify
    # project.
    member resource_config : AWS::AmplifyBackend::BackendAPIResourceConfig, "resourceConfig"

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class DeleteBackendAPIResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # The request body for DeleteBackendAuth.
  class DeleteBackendAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class DeleteBackendAuthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  class DeleteBackendRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    define_shape_methods
  end

  class DeleteBackendResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # The request body for DeleteBackendStorage.
  class DeleteBackendStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The name of the storage resource.
    member resource_name : ::String, "resourceName", required: true

    # **Required.**
    # The name of the storage service.
    member service_name : (AWS::AmplifyBackend::ServiceName | ::String), "serviceName", converter: AWS::AmplifyBackend::Converters::ServiceName, required: true

    define_shape_methods
  end

  class DeleteBackendStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  class DeleteTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    define_shape_methods
  end

  class DeleteTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the request succeeded or failed.
    member is_success : ::Bool, "isSuccess"

    define_shape_methods
  end

  # The type of verification message to send.
  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::DeliveryMethod, DeliveryMethod,
    {Email, "EMAIL", ""},
    {Sms, "SMS", ""},
  )

  # The configuration for the email sent when an app user forgets their
  # password.
  class EmailSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The contents of the email message.
    member email_message : ::String, "emailMessage"

    # The contents of the subject line of the email message.
    member email_subject : ::String, "emailSubject"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email_message="
      io << "[REDACTED]"
      io << ", email_subject="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct GatewayTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error message to inform that the request failed.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error returned if there's a temporary issue with the service.
  class GatewayTimeoutException < ServiceError
    json_error GatewayTimeoutExceptionPayload, message: message, message_key: "message"
  end

  # The request body for GenerateBackendAPIModels.
  class GenerateBackendAPIModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class GenerateBackendAPIModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # The request body for GetBackendAPIModels.
  class GetBackendAPIModelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class GetBackendAPIModelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Stringified JSON of the datastore model.
    member models : ::String, "models"

    # The current status of the request.
    member status : (AWS::AmplifyBackend::Status | ::String), "status", converter: AWS::AmplifyBackend::Converters::Status

    # Stringified JSON of the model introspection schema for an existing
    # backend API resource.
    member model_introspection_schema : ::String, "modelIntrospectionSchema"

    define_shape_methods
  end

  # The request body for GetBackendAPI.
  class GetBackendAPIRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # Defines the resource configuration for the data model in your Amplify
    # project.
    member resource_config : AWS::AmplifyBackend::BackendAPIResourceConfig, "resourceConfig"

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class GetBackendAPIResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The resource configuration for this response object.
    member resource_config : AWS::AmplifyBackend::BackendAPIResourceConfig, "resourceConfig"

    # The name of this resource.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # The request body for GetBackendAuth.
  class GetBackendAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class GetBackendAuthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The resource configuration for authorization requests to the backend
    # of your Amplify project.
    member resource_config : AWS::AmplifyBackend::CreateBackendAuthResourceConfig, "resourceConfig"

    # The name of this resource.
    member resource_name : ::String, "resourceName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", backend_environment_name="
      @backend_environment_name.inspect(io)
      io << ", error="
      @error.inspect(io)
      io << ", resource_config="
      io << "[REDACTED]"
      io << ", resource_name="
      @resource_name.inspect(io)
      io << ">"
    end
  end

  class GetBackendJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The ID for the job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class GetBackendJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # The time when the job was created.
    member create_time : ::String, "createTime"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    # The time when the job was last updated.
    member update_time : ::String, "updateTime"

    define_shape_methods
  end

  # The request body for GetBackend.
  class GetBackendRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    define_shape_methods
  end

  class GetBackendResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A stringified version of the cli.json file for your Amplify project.
    member amplify_feature_flags : ::String, "amplifyFeatureFlags"

    # A stringified version of the current configs for your Amplify project.
    member amplify_meta_config : ::String, "amplifyMetaConfig"

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the app.
    member app_name : ::String, "appName"

    # A list of backend environments in an array.
    member backend_environment_list : ::Array(::String), "backendEnvironmentList"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request failed, this is the returned error.
    member error : ::String, "error"

    define_shape_methods
  end

  # The request body for GetBackendStorage.
  class GetBackendStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The name of the storage resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  # The details for a backend storage resource.
  class GetBackendStorageResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the S3 bucket.
    member bucket_name : ::String, "bucketName"

    # **Required.**
    # Returns True if the storage resource has been imported.
    member imported : ::Bool, "imported", required: true

    # The authorization configuration for the storage S3 bucket.
    member permissions : AWS::AmplifyBackend::BackendStoragePermissions, "permissions"

    # **Required.**
    # The name of the storage service.
    member service_name : (AWS::AmplifyBackend::ServiceName | ::String), "serviceName", converter: AWS::AmplifyBackend::Converters::ServiceName, required: true

    define_shape_methods
  end

  class GetBackendStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # The resource configuration for the backend storage resource.
    member resource_config : AWS::AmplifyBackend::GetBackendStorageResourceConfig, "resourceConfig"

    # The name of the storage resource.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  class GetTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    define_shape_methods
  end

  class GetTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The one-time challenge code for authenticating into the Amplify Admin
    # UI.
    member challenge_code : ::String, "challengeCode"

    # A unique ID provided when creating a new challenge token.
    member session_id : ::String, "sessionId"

    # The expiry time for the one-time generated token code.
    member ttl : ::String, "ttl"

    define_shape_methods
  end

  # The request body for ImportBackendAuth.
  class ImportBackendAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # The ID of the Amazon Cognito identity pool.
    member identity_pool_id : ::String, "identityPoolId"

    # **Required.**
    # The ID of the Amazon Cognito native client.
    member native_client_id : ::String, "nativeClientId", required: true

    # **Required.**
    # The ID of the Amazon Cognito user pool.
    member user_pool_id : ::String, "userPoolId", required: true

    # **Required.**
    # The ID of the Amazon Cognito web client.
    member web_client_id : ::String, "webClientId", required: true

    define_shape_methods
  end

  class ImportBackendAuthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # The request body for ImportBackendStorage.
  class ImportBackendStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # The name of the S3 bucket.
    member bucket_name : ::String, "bucketName"

    # **Required.**
    # The name of the storage service.
    member service_name : (AWS::AmplifyBackend::ServiceName | ::String), "serviceName", converter: AWS::AmplifyBackend::Converters::ServiceName, required: true

    define_shape_methods
  end

  class ImportBackendStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # The request body for ListBackendJobs.
  class ListBackendJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The maximum number of results that you want in the response.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    # Filters the list of response objects to include only those with the
    # specified operation name.
    member operation : ::String, "operation"

    # Filters the list of response objects to include only those with the
    # specified status.
    member status : ::String, "status"

    define_shape_methods
  end

  class ListBackendJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of jobs and their properties.
    member jobs : ::Array(AWS::AmplifyBackend::BackendJobRespObj), "jobs"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request body for S3Buckets.
  class ListS3BucketsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Reserved for future use.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListS3BucketsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of S3 buckets.
    member buckets : ::Array(AWS::AmplifyBackend::S3BucketInfo), "buckets"

    # Reserved for future use.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request object for this operation.
  class LoginAuthConfigReqObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Cognito identity pool ID used for the Amplify Admin UI
    # login authorization.
    member aws_cognito_identity_pool_id : ::String, "aws_cognito_identity_pool_id"

    # The AWS Region for the Amplify Admin UI login.
    member aws_cognito_region : ::String, "aws_cognito_region"

    # The Amazon Cognito user pool ID used for Amplify Admin UI login
    # authentication.
    member aws_user_pools_id : ::String, "aws_user_pools_id"

    # The web client ID for the Amazon Cognito user pools.
    member aws_user_pools_web_client_id : ::String, "aws_user_pools_web_client_id"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::MFAMode, MFAMode,
    {On, "ON", ""},
    {Off, "OFF", ""},
    {Optional, "OPTIONAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::MfaTypesElement, MfaTypesElement,
    {Sms, "SMS", ""},
    {Totp, "TOTP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::Mode, Mode,
    {ApiKey, "API_KEY", ""},
    {AwsIam, "AWS_IAM", ""},
    {AmazonCognitoUserPools, "AMAZON_COGNITO_USER_POOLS", ""},
    {OpenidConnect, "OPENID_CONNECT", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An error message to inform that the request has failed.
    member message : ::String, "message"

    # The type of resource that is not found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # An error returned when a specific resource type is not found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::OAuthGrantType, OAuthGrantType,
    {Code, "CODE", ""},
    {Implicit, "IMPLICIT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::OAuthScopesElement, OAuthScopesElement,
    {Phone, "PHONE", ""},
    {Email, "EMAIL", ""},
    {Openid, "OPENID", ""},
    {Profile, "PROFILE", ""},
    {AwsCognitoSigninUserAdmin, "AWS_COGNITO_SIGNIN_USER_ADMIN", ""},
  )

  # The request body for RemoveAllBackends.
  class RemoveAllBackendsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # Cleans up the Amplify Console app if this value is set to true.
    member clean_amplify_app : ::Bool, "cleanAmplifyApp"

    define_shape_methods
  end

  class RemoveAllBackendsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  class RemoveBackendConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    define_shape_methods
  end

  class RemoveBackendConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the request fails, this error is returned.
    member error : ::String, "error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::RequiredSignUpAttributesElement, RequiredSignUpAttributesElement,
    {Address, "ADDRESS", ""},
    {Birthdate, "BIRTHDATE", ""},
    {Email, "EMAIL", ""},
    {FamilyName, "FAMILY_NAME", ""},
    {Gender, "GENDER", ""},
    {GivenName, "GIVEN_NAME", ""},
    {Locale, "LOCALE", ""},
    {MiddleName, "MIDDLE_NAME", ""},
    {Name, "NAME", ""},
    {Nickname, "NICKNAME", ""},
    {PhoneNumber, "PHONE_NUMBER", ""},
    {Picture, "PICTURE", ""},
    {PreferredUsername, "PREFERRED_USERNAME", ""},
    {Profile, "PROFILE", ""},
    {UpdatedAt, "UPDATED_AT", ""},
    {Website, "WEBSITE", ""},
    {ZoneInfo, "ZONE_INFO", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::ResolutionStrategy, ResolutionStrategy,
    {OptimisticConcurrency, "OPTIMISTIC_CONCURRENCY", ""},
    {Lambda, "LAMBDA", ""},
    {Automerge, "AUTOMERGE", ""},
    {None, "NONE", ""},
  )

  # Defines the resource configuration for the data model in your Amplify
  # project.
  class ResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Describes the metadata of the S3 bucket.
  class S3BucketInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The creation date of the S3 bucket.
    member creation_date : ::String, "creationDate"

    # The name of the S3 bucket.
    member name : ::String, "name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::Service, Service,
    {Cognito, "COGNITO", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::ServiceName, ServiceName,
    {S3, "S3", ""},
  )

  # The settings of your MFA configuration for the backend of your Amplify
  # project.
  class Settings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The supported MFA types.
    member mfa_types : ::Array((AWS::AmplifyBackend::MfaTypesElement | ::String)), "mfaTypes", converter: ::JSON::ArrayConverter(AWS::AmplifyBackend::Converters::MfaTypesElement)

    # The body of the SMS message.
    member sms_message : ::String, "smsMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::SignInMethod, SignInMethod,
    {Email, "EMAIL", ""},
    {EmailAndPhoneNumber, "EMAIL_AND_PHONE_NUMBER", ""},
    {PhoneNumber, "PHONE_NUMBER", ""},
    {Username, "USERNAME", ""},
  )

  # SMS settings for authentication.
  class SmsSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The contents of the SMS message.
    member sms_message : ::String, "smsMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sms_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The settings for using the social identity providers for access to your
  # Amplify app.
  class SocialProviderSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member facebook : AWS::AmplifyBackend::BackendAuthSocialProviderConfig, "Facebook"

    member google : AWS::AmplifyBackend::BackendAuthSocialProviderConfig, "Google"

    member login_with_amazon : AWS::AmplifyBackend::BackendAuthSocialProviderConfig, "LoginWithAmazon"

    member sign_in_with_apple : AWS::AmplifyBackend::BackendAuthAppleProviderConfig, "SignInWithApple"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " facebook="
      io << "[REDACTED]"
      io << ", google="
      io << "[REDACTED]"
      io << ", login_with_amazon="
      io << "[REDACTED]"
      io << ", sign_in_with_apple="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::Status, Status,
    {Latest, "LATEST", ""},
    {Stale, "STALE", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of limit that was exceeded.
    member limit_type : ::String, "limitType"

    # An error message to inform that the request has failed.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error that is returned when a limit of a specific type has been
  # exceeded.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyBackend::UnAuthenticatedElement, UnAuthenticatedElement,
    {Read, "READ", ""},
    {CreateAndUpdate, "CREATE_AND_UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  # The request body for UpdateBackendAPI.
  class UpdateBackendAPIRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # Defines the resource configuration for the data model in your Amplify
    # project.
    member resource_config : AWS::AmplifyBackend::BackendAPIResourceConfig, "resourceConfig"

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  class UpdateBackendAPIResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # **(DEPRECATED)** Describes the forgot password policy for authenticating
  # into the Amplify app.
  class UpdateBackendAuthForgotPasswordConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **(DEPRECATED)** Describes which mode to use (either SMS or email) to
    # deliver messages to app users that want to recover their password.
    member delivery_method : (AWS::AmplifyBackend::DeliveryMethod | ::String), "deliveryMethod", converter: AWS::AmplifyBackend::Converters::DeliveryMethod

    # **(DEPRECATED)** The configuration for the email sent when an app user
    # forgets their password.
    member email_settings : AWS::AmplifyBackend::EmailSettings, "emailSettings"

    # **(DEPRECATED)** The configuration for the SMS message sent when an
    # Amplify app user forgets their password.
    member sms_settings : AWS::AmplifyBackend::SmsSettings, "smsSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_method="
      @delivery_method.inspect(io)
      io << ", email_settings="
      io << "[REDACTED]"
      io << ", sms_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the authorization configuration for the Amazon Cognito
  # identity pool, provisioned as a part of your auth resource in the
  # Amplify project.
  class UpdateBackendAuthIdentityPoolConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A boolean value that can be set to allow or disallow guest-level
    # authorization into your Amplify app.
    member unauthenticated_login : ::Bool, "unauthenticatedLogin"

    define_shape_methods
  end

  # Updates the multi-factor authentication (MFA) configuration for the
  # backend of your Amplify project.
  class UpdateBackendAuthMFAConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The MFA mode for the backend of your Amplify project.
    member mfa_mode : (AWS::AmplifyBackend::MFAMode | ::String), "MFAMode", converter: AWS::AmplifyBackend::Converters::MFAMode

    # The settings of your MFA configuration for the backend of your Amplify
    # project.
    member settings : AWS::AmplifyBackend::Settings, "settings"

    define_shape_methods
  end

  # The OAuth configurations for authenticating users into your Amplify app.
  class UpdateBackendAuthOAuthConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Cognito domain prefix used to create a hosted UI for
    # authentication.
    member domain_prefix : ::String, "domainPrefix"

    # The OAuth grant type to allow app users to authenticate from your
    # Amplify app.
    member o_auth_grant_type : (AWS::AmplifyBackend::OAuthGrantType | ::String), "oAuthGrantType", converter: AWS::AmplifyBackend::Converters::OAuthGrantType

    # The list of OAuth-related flows that can allow users to authenticate
    # from your Amplify app.
    member o_auth_scopes : ::Array((AWS::AmplifyBackend::OAuthScopesElement | ::String)), "oAuthScopes", converter: ::JSON::ArrayConverter(AWS::AmplifyBackend::Converters::OAuthScopesElement)

    # Redirect URLs that OAuth uses when a user signs in to an Amplify app.
    member redirect_sign_in_ur_is : ::Array(::String), "redirectSignInURIs"

    # Redirect URLs that OAuth uses when a user signs out of an Amplify app.
    member redirect_sign_out_ur_is : ::Array(::String), "redirectSignOutURIs"

    # Describes third-party social federation configurations for allowing
    # your users to sign in with OAuth.
    member social_provider_settings : AWS::AmplifyBackend::SocialProviderSettings, "socialProviderSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_prefix="
      @domain_prefix.inspect(io)
      io << ", o_auth_grant_type="
      @o_auth_grant_type.inspect(io)
      io << ", o_auth_scopes="
      @o_auth_scopes.inspect(io)
      io << ", redirect_sign_in_ur_is="
      @redirect_sign_in_ur_is.inspect(io)
      io << ", redirect_sign_out_ur_is="
      @redirect_sign_out_ur_is.inspect(io)
      io << ", social_provider_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes the password policy for your Amazon Cognito user pool
  # configured as a part of your Amplify project.
  class UpdateBackendAuthPasswordPolicyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes additional constraints on password requirements to sign in
    # to the auth resource, configured as a part of your Amplify project.
    member additional_constraints : ::Array((AWS::AmplifyBackend::AdditionalConstraintsElement | ::String)), "additionalConstraints", converter: ::JSON::ArrayConverter(AWS::AmplifyBackend::Converters::AdditionalConstraintsElement)

    # Describes the minimum length of the password required to sign in to
    # the auth resource, configured as a part of your Amplify project.
    member minimum_length : ::Float64, "minimumLength", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The request body for UpdateBackendAuth.
  class UpdateBackendAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The resource configuration for this request object.
    member resource_config : AWS::AmplifyBackend::UpdateBackendAuthResourceConfig, "resourceConfig", required: true

    # **Required.**
    # The name of this resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", backend_environment_name="
      @backend_environment_name.inspect(io)
      io << ", resource_config="
      io << "[REDACTED]"
      io << ", resource_name="
      @resource_name.inspect(io)
      io << ">"
    end
  end

  # Defines the resource configuration when updating an authentication
  # resource in your Amplify project.
  class UpdateBackendAuthResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the service name to use when configuring an authentication
    # resource in your Amplify project.
    member auth_resources : (AWS::AmplifyBackend::AuthResources | ::String), "authResources", converter: AWS::AmplifyBackend::Converters::AuthResources, required: true

    # Describes the authorization configuration for the Amazon Cognito
    # identity pool, provisioned as a part of your auth resource in the
    # Amplify project.
    member identity_pool_configs : AWS::AmplifyBackend::UpdateBackendAuthIdentityPoolConfig, "identityPoolConfigs"

    # **Required.**
    # Defines the service name to use when configuring an authentication
    # resource in your Amplify project.
    member service : (AWS::AmplifyBackend::Service | ::String), "service", converter: AWS::AmplifyBackend::Converters::Service, required: true

    # **Required.**
    # Describes the authentication configuration for the Amazon Cognito user
    # pool, provisioned as a part of your auth resource in the Amplify
    # project.
    member user_pool_configs : AWS::AmplifyBackend::UpdateBackendAuthUserPoolConfig, "userPoolConfigs", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_resources="
      @auth_resources.inspect(io)
      io << ", identity_pool_configs="
      @identity_pool_configs.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", user_pool_configs="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBackendAuthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end

  # Describes the Amazon Cognito user pool configuration for the
  # authorization resource to be configured for your Amplify project on an
  # update.
  class UpdateBackendAuthUserPoolConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **(DEPRECATED)** Describes the forgot password policy for your Amazon
    # Cognito user pool, configured as a part of your Amplify project.
    member forgot_password : AWS::AmplifyBackend::UpdateBackendAuthForgotPasswordConfig, "forgotPassword"

    # Describes whether to apply multi-factor authentication policies for
    # your Amazon Cognito user pool configured as a part of your Amplify
    # project.
    member mfa : AWS::AmplifyBackend::UpdateBackendAuthMFAConfig, "mfa"

    # Describes the OAuth policy and rules for your Amazon Cognito user
    # pool, configured as a part of your Amplify project.
    member o_auth : AWS::AmplifyBackend::UpdateBackendAuthOAuthConfig, "oAuth"

    # Describes the password policy for your Amazon Cognito user pool,
    # configured as a part of your Amplify project.
    member password_policy : AWS::AmplifyBackend::UpdateBackendAuthPasswordPolicyConfig, "passwordPolicy"

    # Describes the email or SMS verification message for your Amazon
    # Cognito user pool, configured as a part of your Amplify project.
    member verification_message : AWS::AmplifyBackend::UpdateBackendAuthVerificationMessageConfig, "verificationMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " forgot_password="
      io << "[REDACTED]"
      io << ", mfa="
      @mfa.inspect(io)
      io << ", o_auth="
      io << "[REDACTED]"
      io << ", password_policy="
      @password_policy.inspect(io)
      io << ", verification_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Updates the configuration of the email or SMS message for the auth
  # resource configured for your Amplify project.
  class UpdateBackendAuthVerificationMessageConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of verification message to send.
    member delivery_method : (AWS::AmplifyBackend::DeliveryMethod | ::String), "deliveryMethod", converter: AWS::AmplifyBackend::Converters::DeliveryMethod, required: true

    # The settings for the email message.
    member email_settings : AWS::AmplifyBackend::EmailSettings, "emailSettings"

    # The settings for the SMS message.
    member sms_settings : AWS::AmplifyBackend::SmsSettings, "smsSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_method="
      @delivery_method.inspect(io)
      io << ", email_settings="
      io << "[REDACTED]"
      io << ", sms_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request body for UpdateBackendConfig.
  class UpdateBackendConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # Describes the Amazon Cognito configuration for Admin UI access.
    member login_auth_config : AWS::AmplifyBackend::LoginAuthConfigReqObj, "loginAuthConfig"

    define_shape_methods
  end

  class UpdateBackendConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The app ID for the backend manager.
    member backend_manager_app_id : ::String, "backendManagerAppId"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # Describes the Amazon Cognito configurations for the Admin UI auth
    # resource to log in with.
    member login_auth_config : AWS::AmplifyBackend::LoginAuthConfigReqObj, "loginAuthConfig"

    define_shape_methods
  end

  # The request body for GetBackendJob.
  class UpdateBackendJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The ID for the job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    # Filters the list of response objects to include only those with the
    # specified operation name.
    member operation : ::String, "operation"

    # Filters the list of response objects to include only those with the
    # specified status.
    member status : ::String, "status"

    define_shape_methods
  end

  class UpdateBackendJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # The time when the job was created.
    member create_time : ::String, "createTime"

    # If the request fails, this error is returned.
    member error : ::String, "error"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The name of the operation.
    member operation : ::String, "operation"

    # The current status of the request.
    member status : ::String, "status"

    # The time when the job was last updated.
    member update_time : ::String, "updateTime"

    define_shape_methods
  end

  # The request body for UpdateBackendStorage.
  class UpdateBackendStorageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The app ID.
    member app_id : ::String, "AppId", ignore_serialize: true, required: true, http: {location: :label, wire: "AppId"}

    # **Required.**
    # The name of the backend environment.
    member backend_environment_name : ::String, "BackendEnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "BackendEnvironmentName"}

    # **Required.**
    # The resource configuration for updating backend storage.
    member resource_config : AWS::AmplifyBackend::UpdateBackendStorageResourceConfig, "resourceConfig", required: true

    # **Required.**
    # The name of the storage resource.
    member resource_name : ::String, "resourceName", required: true

    define_shape_methods
  end

  # The resource configuration for updating backend storage.
  class UpdateBackendStorageResourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization configuration for the storage S3 bucket.
    member permissions : AWS::AmplifyBackend::BackendStoragePermissions, "permissions", required: true

    # **Required.**
    # The name of the storage service.
    member service_name : (AWS::AmplifyBackend::ServiceName | ::String), "serviceName", converter: AWS::AmplifyBackend::Converters::ServiceName, required: true

    define_shape_methods
  end

  class UpdateBackendStorageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The app ID.
    member app_id : ::String, "appId"

    # The name of the backend environment.
    member backend_environment_name : ::String, "backendEnvironmentName"

    # The ID for the job.
    member job_id : ::String, "jobId"

    # The current status of the request.
    member status : ::String, "status"

    define_shape_methods
  end
end
