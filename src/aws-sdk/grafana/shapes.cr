require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Grafana
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::AccountAccessType, AccountAccessType,
    {CurrentAccount, "CURRENT_ACCOUNT", "Indicates that the customer is using Grafana to monitor resources in their\ncurrent account."},
    {Organization, "ORGANIZATION", "Indicates that the customer is using Grafana to monitor resources in\norganizational units."},
  )

  # A structure that defines which attributes in the IdP assertion are to be
  # used to define information about the users authenticated by the IdP to
  # use the workspace.
  class AssertionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the attribute within the SAML assertion to use as the user
    # full "friendly" names for SAML users.
    member name : ::String, "name"

    # The name of the attribute within the SAML assertion to use as the
    # login names for SAML users.
    member login : ::String, "login"

    # The name of the attribute within the SAML assertion to use as the
    # email names for SAML users.
    member email : ::String, "email"

    # The name of the attribute within the SAML assertion to use as the user
    # full "friendly" names for user groups.
    member groups : ::String, "groups"

    # The name of the attribute within the SAML assertion to use as the user
    # roles.
    member role : ::String, "role"

    # The name of the attribute within the SAML assertion to use as the user
    # full "friendly" names for the users' organizations.
    member org : ::String, "org"

    define_shape_methods
  end

  class AssociateLicenseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to associate the license with.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The type of license to associate with the workspace.
    #
    # **Note:**
    #
    # Amazon Managed Grafana workspaces no longer support Grafana Enterprise
    # free trials.
    member license_type : (AWS::Grafana::LicenseType | ::String), "licenseType", converter: AWS::Grafana::Converters::LicenseType, ignore_serialize: true, required: true, http: {location: :label, wire: "licenseType"}

    # A token from Grafana Labs that ties your Amazon Web Services account
    # with a Grafana Labs account. For more information, see [Link your
    # account with Grafana
    # Labs](https://docs.aws.amazon.com/grafana/latest/userguide/upgrade-to-Grafana-Enterprise.html#AMG-workspace-register-enterprise).
    member grafana_token : ::String, "grafanaToken", ignore_serialize: true, http: {location: :header, wire: "Grafana-Token"}

    define_shape_methods
  end

  class AssociateLicenseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing data about the workspace.
    member workspace : AWS::Grafana::WorkspaceDescription, "workspace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure containing information about the user authentication methods
  # used by the workspace.
  class AuthenticationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether this workspace uses IAM Identity Center, SAML, or
    # both methods to authenticate users to use the Grafana console in the
    # Amazon Managed Grafana workspace.
    member providers : ::Array((AWS::Grafana::AuthenticationProviderTypes | ::String)), "providers", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::AuthenticationProviderTypes), required: true

    # A structure containing information about how this workspace works with
    # SAML, including what attributes within the assertion are to be mapped
    # to user information in the workspace.
    member saml : AWS::Grafana::SamlAuthentication, "saml"

    # A structure containing information about how this workspace works with
    # IAM Identity Center.
    member aws_sso : AWS::Grafana::AwsSsoAuthentication, "awsSso"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " providers="
      @providers.inspect(io)
      io << ", saml="
      io << "[REDACTED]"
      io << ", aws_sso="
      @aws_sso.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::AuthenticationProviderTypes, AuthenticationProviderTypes,
    {AwsSso, "AWS_SSO", "Indicates that AMG workspace has AWS SSO enabled as its authentication\nprovider."},
    {Saml, "SAML", "Indicates that the AMG workspace has SAML enabled as its authentication\nprovider."},
  )

  # A structure that describes whether the workspace uses SAML, IAM Identity
  # Center, or both methods for user authentication, and whether that
  # authentication is fully configured.
  class AuthenticationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the workspace uses SAML, IAM Identity Center, or
    # both methods for user authentication.
    member providers : ::Array((AWS::Grafana::AuthenticationProviderTypes | ::String)), "providers", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::AuthenticationProviderTypes), required: true

    # Specifies whether the workplace's user authentication method is fully
    # configured.
    member saml_configuration_status : (AWS::Grafana::SamlConfigurationStatus | ::String), "samlConfigurationStatus", converter: AWS::Grafana::Converters::SamlConfigurationStatus

    define_shape_methods
  end

  # A structure containing information about how this workspace works with
  # IAM Identity Center.
  class AwsSsoAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the IAM Identity Center-managed application that is created
    # by Amazon Managed Grafana.
    member sso_client_id : ::String, "ssoClientId"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that is associated with the error.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that is associated with the error.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # A resource was in an inconsistent state during an update or a deletion.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateWorkspaceApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the name of the key. Keynames must be unique to the
    # workspace.
    member key_name : ::String, "keyName", required: true

    # **Required.**
    # Specifies the permission level of the key.
    #
    # Valid values: `ADMIN`|`EDITOR`|`VIEWER`
    member key_role : ::String, "keyRole", required: true

    # **Required.**
    # Specifies the time in seconds until the key expires. Keys can be valid
    # for up to 30 days.
    member seconds_to_live : ::Int32, "secondsToLive", required: true

    # **Required.**
    # The ID of the workspace to create an API key.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class CreateWorkspaceApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the key that was created.
    member key_name : ::String, "keyName", required: true

    # **Required.**
    # The key token. Use this value as a bearer token to authenticate HTTP
    # requests to the workspace.
    member key : ::String, "key", required: true

    # **Required.**
    # The ID of the workspace that the key is valid for.
    member workspace_id : ::String, "workspaceId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_name="
      @key_name.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ", workspace_id="
      @workspace_id.inspect(io)
      io << ">"
    end
  end

  class CreateWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the workspace can access Amazon Web Services
    # resources in this Amazon Web Services account only, or whether it can
    # also access Amazon Web Services resources in other accounts in the
    # same organization. If you specify `ORGANIZATION`, you must specify
    # which organizational units the workspace can access in the
    # `workspaceOrganizationalUnits` parameter.
    member account_access_type : (AWS::Grafana::AccountAccessType | ::String), "accountAccessType", converter: AWS::Grafana::Converters::AccountAccessType, required: true

    # **Required.**
    # When creating a workspace through the Amazon Web Services API, CLI or
    # Amazon Web Services CloudFormation, you must manage IAM roles and
    # provision the permissions that the workspace needs to use Amazon Web
    # Services data sources and notification channels.
    #
    # You must also specify a `workspaceRoleArn` for a role that you will
    # manage for the workspace to use when accessing those datasources and
    # notification channels.
    #
    # The ability for Amazon Managed Grafana to create and update IAM roles
    # on behalf of the user is supported only in the Amazon Managed Grafana
    # console, where this value may be set to `SERVICE_MANAGED`.
    #
    # **Note:**
    #
    # Use only the `CUSTOMER_MANAGED` permission type when creating a
    # workspace with the API, CLI or Amazon Web Services CloudFormation.
    #
    # For more information, see [Amazon Managed Grafana permissions and
    # policies for Amazon Web Services data sources and notification
    # channels](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-manage-permissions.html).
    member permission_type : (AWS::Grafana::PermissionType | ::String), "permissionType", converter: AWS::Grafana::Converters::PermissionType, required: true

    # **Required.**
    # Specifies whether this workspace uses SAML 2.0, IAM Identity Center,
    # or both to authenticate users for using the Grafana console within a
    # workspace. For more information, see [User authentication in Amazon
    # Managed
    # Grafana](https://docs.aws.amazon.com/grafana/latest/userguide/authentication-in-AMG.html).
    member authentication_providers : ::Array((AWS::Grafana::AuthenticationProviderTypes | ::String)), "authenticationProviders", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::AuthenticationProviderTypes), required: true

    # A unique, case-sensitive, user-provided identifier to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # The name of an IAM role that already exists to use with Organizations
    # to access Amazon Web Services data sources and notification channels
    # in other accounts in an organization.
    member organization_role_name : ::String, "organizationRoleName"

    # The name of the CloudFormation stack set to use to generate IAM roles
    # to be used for this workspace.
    member stack_set_name : ::String, "stackSetName"

    # This parameter is for internal use only, and should not be used.
    member workspace_data_sources : ::Array((AWS::Grafana::DataSourceType | ::String)), "workspaceDataSources", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::DataSourceType)

    # A description for the workspace. This is used only to help you
    # identify this workspace.
    #
    # Pattern: `^[\\p{L}\\p{Z}\\p{N}\\p{P}]{0,2048}$`
    member workspace_description : ::String, "workspaceDescription"

    # The name for the workspace. It does not have to be unique.
    member workspace_name : ::String, "workspaceName"

    # Specify the Amazon Web Services notification channels that you plan to
    # use in this workspace. Specifying these data sources here enables
    # Amazon Managed Grafana to create IAM roles and permissions that allow
    # Amazon Managed Grafana to use these channels.
    member workspace_notification_destinations : ::Array((AWS::Grafana::NotificationDestinationType | ::String)), "workspaceNotificationDestinations", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::NotificationDestinationType)

    # Specifies the organizational units that this workspace is allowed to
    # use data sources from, if this workspace is in an account that is part
    # of an organization.
    member workspace_organizational_units : ::Array(::String), "workspaceOrganizationalUnits"

    # Specified the IAM role that grants permissions to the Amazon Web
    # Services resources that the workspace will view data from, including
    # both data sources and notification channels. You are responsible for
    # managing the permissions for this role as new data sources or
    # notification channels are added.
    member workspace_role_arn : ::String, "workspaceRoleArn"

    # The list of tags associated with the workspace.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration settings for an Amazon VPC that contains data
    # sources for your Grafana workspace to connect to.
    #
    # **Note:**
    #
    # Connecting to a private VPC is not yet available in the Asia Pacific
    # (Seoul) Region (ap-northeast-2).
    member vpc_configuration : AWS::Grafana::VpcConfiguration, "vpcConfiguration"

    # The configuration string for the workspace that you create. For more
    # information about the format and configuration options available, see
    # [Working in your Grafana
    # workspace](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-configure-workspace.html).
    member configuration : ::String, "configuration"

    # Configuration for network access to your workspace.
    #
    # When this is configured, only listed IP addresses and VPC endpoints
    # will be able to access your workspace. Standard Grafana authentication
    # and authorization will still be required.
    #
    # If this is not configured, or is removed, then all IP addresses and
    # VPC endpoints will be allowed. Standard Grafana authentication and
    # authorization will still be required.
    member network_access_control : AWS::Grafana::NetworkAccessConfiguration, "networkAccessControl"

    # Specifies the version of Grafana to support in the new workspace. If
    # not specified, defaults to the latest version (for example, 10.4).
    #
    # To get a list of supported versions, use the `ListVersions` operation.
    member grafana_version : ::String, "grafanaVersion"

    # Specifies whether the workspace supports IPv4 only, or IPv4 and IPv6.
    # Valid values are `IPv4` and `DualStack`. For more information about IP
    # address types, see [Network access
    # control](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-configure-nac.html).
    member ip_address_type : (AWS::Grafana::IPAddressType | ::String), "ipAddressType", converter: AWS::Grafana::Converters::IPAddressType

    # The ID or ARN of the Key Management Service key to use for encrypting
    # workspace data.
    member kms_key_id : ::String, "kmsKeyId"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_access_type="
      @account_access_type.inspect(io)
      io << ", permission_type="
      @permission_type.inspect(io)
      io << ", authentication_providers="
      @authentication_providers.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", organization_role_name="
      io << "[REDACTED]"
      io << ", stack_set_name="
      @stack_set_name.inspect(io)
      io << ", workspace_data_sources="
      @workspace_data_sources.inspect(io)
      io << ", workspace_description="
      io << "[REDACTED]"
      io << ", workspace_name="
      io << "[REDACTED]"
      io << ", workspace_notification_destinations="
      @workspace_notification_destinations.inspect(io)
      io << ", workspace_organizational_units="
      io << "[REDACTED]"
      io << ", workspace_role_arn="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", vpc_configuration="
      @vpc_configuration.inspect(io)
      io << ", configuration="
      @configuration.inspect(io)
      io << ", network_access_control="
      @network_access_control.inspect(io)
      io << ", grafana_version="
      @grafana_version.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ">"
    end
  end

  class CreateWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing data about the workspace that was created.
    member workspace : AWS::Grafana::WorkspaceDescription, "workspace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateWorkspaceServiceAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the service account. The name must be unique within the
    # workspace, as it determines the ID associated with the service
    # account.
    member name : ::String, "name", required: true

    # **Required.**
    # The permission level to use for this service account.
    #
    # **Note:**
    #
    # For more information about the roles and the permissions each has, see
    # [User
    # roles](https://docs.aws.amazon.com/grafana/latest/userguide/Grafana-user-roles.html)
    # in the *Amazon Managed Grafana User Guide*.
    member grafana_role : (AWS::Grafana::Role | ::String), "grafanaRole", converter: AWS::Grafana::Converters::Role, required: true

    # **Required.**
    # The ID of the workspace within which to create the service account.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class CreateWorkspaceServiceAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the service account.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the service account.
    member name : ::String, "name", required: true

    # **Required.**
    # The permission level given to the service account.
    member grafana_role : (AWS::Grafana::Role | ::String), "grafanaRole", converter: AWS::Grafana::Converters::Role, required: true

    # **Required.**
    # The workspace with which the service account is associated.
    member workspace_id : ::String, "workspaceId", required: true

    define_shape_methods
  end

  class CreateWorkspaceServiceAccountTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the token to create.
    member name : ::String, "name", required: true

    # **Required.**
    # Sets how long the token will be valid, in seconds. You can set the
    # time up to 30 days in the future.
    member seconds_to_live : ::Int32, "secondsToLive", required: true

    # **Required.**
    # The ID of the service account for which to create a token.
    member service_account_id : ::String, "serviceAccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceAccountId"}

    # **Required.**
    # The ID of the workspace the service account resides within.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class CreateWorkspaceServiceAccountTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the created token, including the key. Be sure to
    # store the key securely.
    member service_account_token : AWS::Grafana::ServiceAccountTokenSummaryWithKey, "serviceAccountToken", required: true

    # **Required.**
    # The ID of the service account where the token was created.
    member service_account_id : ::String, "serviceAccountId", required: true

    # **Required.**
    # The ID of the workspace where the token was created.
    member workspace_id : ::String, "workspaceId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_account_token="
      io << "[REDACTED]"
      io << ", service_account_id="
      @service_account_id.inspect(io)
      io << ", workspace_id="
      @workspace_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::DataSourceType, DataSourceType,
    {AmazonOpensearchService, "AMAZON_OPENSEARCH_SERVICE", "Amazon OpenSearch Service"},
    {Cloudwatch, "CLOUDWATCH", "CloudWatch Logs"},
    {Prometheus, "PROMETHEUS", "Managed Prometheus"},
    {Xray, "XRAY", "X-Ray"},
    {Timestream, "TIMESTREAM", "Timestream"},
    {Sitewise, "SITEWISE", "IoT SiteWise"},
    {Athena, "ATHENA", "Amazon Athena"},
    {Redshift, "REDSHIFT", "Redshift"},
    {Twinmaker, "TWINMAKER", "IoT TwinMaker"},
  )

  class DeleteWorkspaceApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the API key to delete.
    member key_name : ::String, "keyName", ignore_serialize: true, required: true, http: {location: :label, wire: "keyName"}

    # **Required.**
    # The ID of the workspace to delete.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DeleteWorkspaceApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the key that was deleted.
    member key_name : ::String, "keyName", required: true

    # **Required.**
    # The ID of the workspace where the key was deleted.
    member workspace_id : ::String, "workspaceId", required: true

    define_shape_methods
  end

  class DeleteWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to delete.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DeleteWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing information about the workspace that was
    # deleted.
    member workspace : AWS::Grafana::WorkspaceDescription, "workspace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteWorkspaceServiceAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the service account to delete.
    member service_account_id : ::String, "serviceAccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceAccountId"}

    # **Required.**
    # The ID of the workspace where the service account resides.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DeleteWorkspaceServiceAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the service account deleted.
    member service_account_id : ::String, "serviceAccountId", required: true

    # **Required.**
    # The ID of the workspace where the service account was deleted.
    member workspace_id : ::String, "workspaceId", required: true

    define_shape_methods
  end

  class DeleteWorkspaceServiceAccountTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the token to delete.
    member token_id : ::String, "tokenId", ignore_serialize: true, required: true, http: {location: :label, wire: "tokenId"}

    # **Required.**
    # The ID of the service account from which to delete the token.
    member service_account_id : ::String, "serviceAccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceAccountId"}

    # **Required.**
    # The ID of the workspace from which to delete the token.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DeleteWorkspaceServiceAccountTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the token that was deleted.
    member token_id : ::String, "tokenId", required: true

    # **Required.**
    # The ID of the service account where the token was deleted.
    member service_account_id : ::String, "serviceAccountId", required: true

    # **Required.**
    # The ID of the workspace where the token was deleted.
    member workspace_id : ::String, "workspaceId", required: true

    define_shape_methods
  end

  class DescribeWorkspaceAuthenticationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to return authentication information about.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DescribeWorkspaceAuthenticationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing information about the authentication methods
    # used in the workspace.
    member authentication : AWS::Grafana::AuthenticationDescription, "authentication", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeWorkspaceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to get configuration information for.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DescribeWorkspaceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration string for the workspace that you requested. For
    # more information about the format and configuration options available,
    # see [Working in your Grafana
    # workspace](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-configure-workspace.html).
    member configuration : ::String, "configuration", required: true

    # The supported Grafana version for the workspace.
    member grafana_version : ::String, "grafanaVersion"

    define_shape_methods
  end

  class DescribeWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to display information about.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class DescribeWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing information about the workspace.
    member workspace : AWS::Grafana::WorkspaceDescription, "workspace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociateLicenseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to remove the Grafana Enterprise license from.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # The type of license to remove from the workspace.
    member license_type : (AWS::Grafana::LicenseType | ::String), "licenseType", converter: AWS::Grafana::Converters::LicenseType, ignore_serialize: true, required: true, http: {location: :label, wire: "licenseType"}

    define_shape_methods
  end

  class DisassociateLicenseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing information about the workspace.
    member workspace : AWS::Grafana::WorkspaceDescription, "workspace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::IPAddressType, IPAddressType,
    {Ipv4, "IPv4", "Indicates that connections to this workspace can only be made over IPv4."},
    {DualStack, "DualStack", "Indicates that connections to this workspace can be made over IPv4 or\nIPv6."},
  )

  # A structure containing the identity provider (IdP) metadata used to
  # integrate the identity provider with this workspace. You can specify the
  # metadata either by providing a URL to its location in the `url` parameter,
  # or by specifying the full metadata in XML format in the `xml` parameter.
  # Specifying both will cause an error.
  module IdpMetadata
    module Readers
      define_variant_readers(
        {as_url, Variants::Url, ::String},
        {as_xml, Variants::Xml, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The URL of the location containing the IdP metadata.
      class Url
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_url, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The full IdP metadata, in XML format.
      class Xml
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_xml, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Url | Variants::Xml | Unknown

    define_variant_factories(
      {url, Url, ::String},
      {xml, Xml, ::String},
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
                 when "url" then Variants::Url.new(pull)
                 when "xml" then Variants::Xml.new(pull)
                 else            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdpMetadata",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdpMetadata",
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
              in Variants::Url then "url"
              in Variants::Xml then "xml"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Grafana::IdpMetadata::Unknown"))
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
        pull.read_array { arr << ::AWS::Grafana::IdpMetadata.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Grafana::IdpMetadata.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Grafana::IdpMetadata.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Grafana::IdpMetadata.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # How long to wait before you retry this operation.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Unexpected error while processing the request. Retry the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::LicenseType, LicenseType,
    {Enterprise, "ENTERPRISE", "Grafana Enterprise License."},
    {EnterpriseFreeTrial, "ENTERPRISE_FREE_TRIAL", "Grafana Enterprise Free Trial License."},
  )

  class ListPermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to list permissions for. This parameter is
    # required.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # The maximum number of results to include in the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to use when requesting the next set of results. You received
    # this token from a previous `ListPermissions` operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # (Optional) If you specify `SSO_USER`, then only the permissions of IAM
    # Identity Center users are returned. If you specify `SSO_GROUP`, only
    # the permissions of IAM Identity Center groups are returned.
    member user_type : (AWS::Grafana::UserType | ::String), "userType", converter: AWS::Grafana::Converters::UserType, ignore_serialize: true, http: {location: :query, wire: "userType"}

    # (Optional) Limits the results to only the user that matches this ID.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # (Optional) Limits the results to only the group that matches this ID.
    member group_id : ::String, "groupId", ignore_serialize: true, http: {location: :query, wire: "groupId"}

    define_shape_methods
  end

  class ListPermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The permissions returned by the operation.
    member permissions : ::Array(AWS::Grafana::PermissionEntry), "permissions", required: true

    # The token to use in a subsequent `ListPermissions` operation to return
    # the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource the list of tags are associated with.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags that are associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to include in the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to use when requesting the next set of results. You receive
    # this token from a previous `ListVersions` operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The ID of the workspace to list the available upgrade versions. If not
    # included, lists all versions of Grafana that are supported for
    # `CreateWorkspace`.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, http: {location: :query, wire: "workspace-id"}

    define_shape_methods
  end

  class ListVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use in a subsequent `ListVersions` operation to return
    # the next set of results.
    member next_token : ::String, "nextToken"

    # The Grafana versions available to create. If a workspace ID is
    # included in the request, the Grafana versions to which this workspace
    # can be upgraded.
    member grafana_versions : ::Array(::String), "grafanaVersions"

    define_shape_methods
  end

  class ListWorkspaceServiceAccountTokensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of tokens to include in the results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of service accounts to return. (You receive
    # this token from a previous `ListWorkspaceServiceAccountTokens`
    # operation.)
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The ID of the service account for which to return tokens.
    member service_account_id : ::String, "serviceAccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceAccountId"}

    # **Required.**
    # The ID of the workspace for which to return tokens.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class ListWorkspaceServiceAccountTokensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures containing information about the tokens.
    member service_account_tokens : ::Array(AWS::Grafana::ServiceAccountTokenSummary), "serviceAccountTokens", required: true

    # **Required.**
    # The ID of the service account where the tokens reside.
    member service_account_id : ::String, "serviceAccountId", required: true

    # **Required.**
    # The ID of the workspace where the tokens reside.
    member workspace_id : ::String, "workspaceId", required: true

    # The token to use when requesting the next set of service accounts.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkspaceServiceAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of service accounts to include in the results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of service accounts to return. (You receive
    # this token from a previous `ListWorkspaceServiceAccounts` operation.)
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The workspace for which to list service accounts.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class ListWorkspaceServiceAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures containing information about the service
    # accounts.
    member service_accounts : ::Array(AWS::Grafana::ServiceAccountSummary), "serviceAccounts", required: true

    # **Required.**
    # The workspace to which the service accounts are associated.
    member workspace_id : ::String, "workspaceId", required: true

    # The token to use when requesting the next set of service accounts.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkspacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of workspaces to include in the results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of workspaces to return. (You receive this
    # token from a previous `ListWorkspaces` operation.)
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListWorkspacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures that contain some information about the
    # workspaces in the account.
    member workspaces : ::Array(AWS::Grafana::WorkspaceSummary), "workspaces", required: true

    # The token to use when requesting the next set of workspaces.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspaces="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The configuration settings for in-bound network access to your
  # workspace.
  #
  # When this is configured, only listed IP addresses and VPC endpoints will
  # be able to access your workspace. Standard Grafana authentication and
  # authorization are still required.
  #
  # Access is granted to a caller that is in either the IP address list or
  # the VPC endpoint list - they do not need to be in both.
  #
  # If this is not configured, or is removed, then all IP addresses and VPC
  # endpoints are allowed. Standard Grafana authentication and authorization
  # are still required.
  #
  # **Note:**
  #
  # While both `prefixListIds` and `vpceIds` are required, you can pass in
  # an empty array of strings for either parameter if you do not want to
  # allow any of that type.
  #
  # If both are passed as empty arrays, no traffic is allowed to the
  # workspace, because only *explicitly* allowed connections are accepted.
  class NetworkAccessConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of prefix list IDs. A prefix list is a list of CIDR ranges of
    # IP addresses. The IP addresses specified are allowed to access your
    # workspace. If the list is not included in the configuration (passed an
    # empty array) then no IP addresses are allowed to access the workspace.
    # You create a prefix list using the Amazon VPC console.
    #
    # Prefix list IDs have the format `pl-1a2b3c4d`.
    #
    # For more information about prefix lists, see [Group CIDR blocks using
    # managed prefix
    # lists](https://docs.aws.amazon.com/vpc/latest/userguide/managed-prefix-lists.html)in
    # the *Amazon Virtual Private Cloud User Guide*.
    member prefix_list_ids : ::Array(::String), "prefixListIds", required: true

    # **Required.**
    # An array of Amazon VPC endpoint IDs for the workspace. You can create
    # VPC endpoints to your Amazon Managed Grafana workspace for access from
    # within a VPC. If a `NetworkAccessConfiguration` is specified then only
    # VPC endpoints specified here are allowed to access the workspace. If
    # you pass in an empty array of strings, then no VPCs are allowed to
    # access the workspace.
    #
    # VPC endpoint IDs have the format `vpce-1a2b3c4d`.
    #
    # For more information about creating an interface VPC endpoint, see
    # [Interface VPC
    # endpoints](https://docs.aws.amazon.com/grafana/latest/userguide/VPC-endpoints)
    # in the *Amazon Managed Grafana User Guide*.
    #
    # **Note:**
    #
    # The only VPC endpoints that can be specified here are interface VPC
    # endpoints for Grafana workspaces (using the
    # `com.amazonaws.[region].grafana-workspace` service endpoint). Other
    # VPC endpoints are ignored.
    member vpce_ids : ::Array(::String), "vpceIds", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::NotificationDestinationType, NotificationDestinationType,
    {Sns, "SNS", "AWS Simple Notification Service"},
  )

  # A structure containing the identity of one user or group and the
  # `Admin`, `Editor`, or `Viewer` role that they have.
  class PermissionEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure with the ID of the user or group with this role.
    member user : AWS::Grafana::User, "user", required: true

    # **Required.**
    # Specifies whether the user or group has the `Admin`, `Editor`, or
    # `Viewer` role.
    member role : (AWS::Grafana::Role | ::String), "role", converter: AWS::Grafana::Converters::Role, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::PermissionType, PermissionType,
    {CustomerManaged, "CUSTOMER_MANAGED", "Customer Managed"},
    {ServiceManaged, "SERVICE_MANAGED", "Service Managed"},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of a parameter in the request caused an error.
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that is associated with the error.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that is associated with the error.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request references a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::Role, Role,
    {Admin, "ADMIN", "Role Admin."},
    {Editor, "EDITOR", "Role Editor."},
    {Viewer, "VIEWER", "Role Viewer."},
  )

  # This structure defines which groups defined in the SAML assertion
  # attribute are to be mapped to the Grafana `Admin` and `Editor` roles in
  # the workspace. SAML authenticated users not part of `Admin` or `Editor`
  # role groups have `Viewer` permission over the workspace.
  class RoleValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of groups from the SAML assertion attribute to grant the
    # Grafana `Editor` role to.
    member editor : ::Array(::String), "editor"

    # A list of groups from the SAML assertion attribute to grant the
    # Grafana `Admin` role to.
    member admin : ::Array(::String), "admin"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " editor="
      io << "[REDACTED]"
      io << ", admin="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure containing information about how this workspace works with
  # SAML.
  class SamlAuthentication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether the workspace's SAML configuration is complete.
    member status : (AWS::Grafana::SamlConfigurationStatus | ::String), "status", converter: AWS::Grafana::Converters::SamlConfigurationStatus, required: true

    # A structure containing details about how this workspace works with
    # SAML.
    member configuration : AWS::Grafana::SamlConfiguration, "configuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure containing information about how this workspace works with
  # SAML.
  class SamlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A structure containing the identity provider (IdP) metadata used to
    # integrate the identity provider with this workspace.
    member idp_metadata : AWS::Grafana::IdpMetadata::Type, "idpMetadata", converter: AWS::Grafana::IdpMetadata, required: true

    # A structure that defines which attributes in the SAML assertion are to
    # be used to define information about the users authenticated by that
    # IdP to use the workspace.
    member assertion_attributes : AWS::Grafana::AssertionAttributes, "assertionAttributes"

    # A structure containing arrays that map group names in the SAML
    # assertion to the Grafana `Admin` and `Editor` roles in the workspace.
    member role_values : AWS::Grafana::RoleValues, "roleValues"

    # Lists which organizations defined in the SAML assertion are allowed to
    # use the Amazon Managed Grafana workspace. If this is empty, all
    # organizations in the assertion attribute have access.
    member allowed_organizations : ::Array(::String), "allowedOrganizations"

    # How long a sign-on session by a SAML user is valid, before the user
    # has to sign on again.
    member login_validity_duration : ::Int32, "loginValidityDuration", default: 0

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " idp_metadata="
      @idp_metadata.inspect(io)
      io << ", assertion_attributes="
      @assertion_attributes.inspect(io)
      io << ", role_values="
      io << "[REDACTED]"
      io << ", allowed_organizations="
      @allowed_organizations.inspect(io)
      io << ", login_validity_duration="
      @login_validity_duration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::SamlConfigurationStatus, SamlConfigurationStatus,
    {Configured, "CONFIGURED", "Indicates that SAML on an AMG workspace is enabled and has been\nconfigured."},
    {NotConfigured, "NOT_CONFIGURED", "Indicates that SAML on an AMG workspace is enabled but has not been\nconfigured."},
  )

  # A structure that contains the information about one service account.
  class ServiceAccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the service account.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the service account.
    member name : ::String, "name", required: true

    # **Required.**
    # Returns true if the service account is disabled. Service accounts can
    # be disabled and enabled in the Amazon Managed Grafana console.
    member is_disabled : ::String, "isDisabled", required: true

    # **Required.**
    # The role of the service account, which sets the permission level used
    # when calling Grafana APIs.
    member grafana_role : (AWS::Grafana::Role | ::String), "grafanaRole", converter: AWS::Grafana::Converters::Role, required: true

    define_shape_methods
  end

  # A structure that contains the information about a service account token.
  class ServiceAccountTokenSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the service account token.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the service account token.
    member name : ::String, "name", required: true

    # **Required.**
    # When the service account token was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When the service account token will expire.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The last time the token was used to authorize a Grafana HTTP API.
    member last_used_at : ::Time, "lastUsedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A structure that contains the information about a service account token.
  #
  # This structure is returned when creating the token. It is important to
  # store the `key` that is returned, as it is not retrievable at a later
  # time.
  #
  # If you lose the key, you can delete and recreate the token, which will
  # create a new key.
  class ServiceAccountTokenSummaryWithKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the service account token.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the service account token.
    member name : ::String, "name", required: true

    # **Required.**
    # The key for the service account token. Used when making calls to the
    # Grafana HTTP APIs to authenticate and authorize the requests.
    member key : ::String, "key", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that is associated with the error.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of the resource that is associated with the error.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The value of a parameter in the request caused an error.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The ID of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource the tag is associated with.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys and values to associate with the resource. You
    # can associate tag keys only, tags (key and values) only or a
    # combination of tag keys and tags.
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
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # The ID of the service that is associated with the error.
    member service_code : ::String, "serviceCode"

    # The ID of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The value of a parameter in the request caused an error.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied because of request throttling. Retry the request.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource the tag association is removed from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The key values of the tag to be removed from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::UpdateAction, UpdateAction,
    {Add, "ADD", "Add permissions."},
    {Revoke, "REVOKE", "Revoke permissions."},
  )

  # A structure containing information about one error encountered while
  # performing an
  # [UpdatePermissions](https://docs.aws.amazon.com/grafana/latest/APIReference/API_UpdatePermissions.html)
  # operation.
  class UpdateError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code.
    member code : ::Int32, "code", required: true

    # **Required.**
    # The message for this error.
    member message : ::String, "message", required: true

    # **Required.**
    # Specifies which permission update caused the error.
    member caused_by : AWS::Grafana::UpdateInstruction, "causedBy", required: true

    define_shape_methods
  end

  # Contains the instructions for one Grafana role permission update in a
  # [UpdatePermissions](https://docs.aws.amazon.com/grafana/latest/APIReference/API_UpdatePermissions.html)
  # operation.
  class UpdateInstruction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether this update is to add or revoke role permissions.
    member action : (AWS::Grafana::UpdateAction | ::String), "action", converter: AWS::Grafana::Converters::UpdateAction, required: true

    # **Required.**
    # The role to add or revoke for the user or the group specified in
    # `users`.
    member role : (AWS::Grafana::Role | ::String), "role", converter: AWS::Grafana::Converters::Role, required: true

    # **Required.**
    # A structure that specifies the user or group to add or revoke the role
    # for.
    member users : ::Array(AWS::Grafana::User), "users", required: true

    define_shape_methods
  end

  class UpdatePermissionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of structures that contain the permission updates to make.
    member update_instruction_batch : ::Array(AWS::Grafana::UpdateInstruction), "updateInstructionBatch", required: true

    # **Required.**
    # The ID of the workspace to update.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    define_shape_methods
  end

  class UpdatePermissionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of structures that contain the errors from the operation, if
    # any.
    member errors : ::Array(AWS::Grafana::UpdateError), "errors", required: true

    define_shape_methods
  end

  class UpdateWorkspaceAuthenticationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to update the authentication for.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # **Required.**
    # Specifies whether this workspace uses SAML 2.0, IAM Identity Center,
    # or both to authenticate users for using the Grafana console within a
    # workspace. For more information, see [User authentication in Amazon
    # Managed
    # Grafana](https://docs.aws.amazon.com/grafana/latest/userguide/authentication-in-AMG.html).
    member authentication_providers : ::Array((AWS::Grafana::AuthenticationProviderTypes | ::String)), "authenticationProviders", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::AuthenticationProviderTypes), required: true

    # If the workspace uses SAML, use this structure to map SAML assertion
    # attributes to workspace user information and define which groups in
    # the assertion attribute are to have the `Admin` and `Editor` roles in
    # the workspace.
    member saml_configuration : AWS::Grafana::SamlConfiguration, "samlConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_id="
      @workspace_id.inspect(io)
      io << ", authentication_providers="
      @authentication_providers.inspect(io)
      io << ", saml_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateWorkspaceAuthenticationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure that describes the user authentication for this workspace
    # after the update is made.
    member authentication : AWS::Grafana::AuthenticationDescription, "authentication", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateWorkspaceConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The new configuration string for the workspace. For more information
    # about the format and configuration options available, see [Working in
    # your Grafana
    # workspace](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-configure-workspace.html).
    member configuration : ::String, "configuration", required: true

    # **Required.**
    # The ID of the workspace to update.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # Specifies the version of Grafana to support in the workspace. If not
    # specified, keeps the current version of the workspace.
    #
    # Can only be used to upgrade (for example, from 8.4 to 9.4), not
    # downgrade (for example, from 9.4 to 8.4).
    #
    # To know what versions are available to upgrade to for a specific
    # workspace, see the
    # [ListVersions](https://docs.aws.amazon.com/grafana/latest/APIReference/API_ListVersions.html)
    # operation.
    member grafana_version : ::String, "grafanaVersion"

    define_shape_methods
  end

  class UpdateWorkspaceConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWorkspaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the workspace to update.
    member workspace_id : ::String, "workspaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "workspaceId"}

    # Specifies whether the workspace can access Amazon Web Services
    # resources in this Amazon Web Services account only, or whether it can
    # also access Amazon Web Services resources in other accounts in the
    # same organization. If you specify `ORGANIZATION`, you must specify
    # which organizational units the workspace can access in the
    # `workspaceOrganizationalUnits` parameter.
    member account_access_type : (AWS::Grafana::AccountAccessType | ::String), "accountAccessType", converter: AWS::Grafana::Converters::AccountAccessType

    # The name of an IAM role that already exists to use to access resources
    # through Organizations. This can only be used with a workspace that has
    # the `permissionType` set to `CUSTOMER_MANAGED`.
    member organization_role_name : ::String, "organizationRoleName"

    # Use this parameter if you want to change a workspace from
    # `SERVICE_MANAGED` to `CUSTOMER_MANAGED`. This allows you to manage the
    # permissions that the workspace uses to access datasources and
    # notification channels. If the workspace is in a member Amazon Web
    # Services account of an organization, and that account is not a
    # delegated administrator account, and you want the workspace to access
    # data sources in other Amazon Web Services accounts in the
    # organization, you must choose `CUSTOMER_MANAGED`.
    #
    # If you specify this as `CUSTOMER_MANAGED`, you must also specify a
    # `workspaceRoleArn` that the workspace will use for accessing Amazon
    # Web Services resources.
    #
    # For more information on the role and permissions needed, see [Amazon
    # Managed Grafana permissions and policies for Amazon Web Services data
    # sources and notification
    # channels](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-manage-permissions.html)
    #
    # **Note:**
    #
    # Do not use this to convert a `CUSTOMER_MANAGED` workspace to
    # `SERVICE_MANAGED`. Do not include this parameter if you want to leave
    # the workspace as `SERVICE_MANAGED`.
    #
    # You can convert a `CUSTOMER_MANAGED` workspace to `SERVICE_MANAGED`
    # using the Amazon Managed Grafana console. For more information, see
    # [Managing permissions for data sources and notification
    # channels](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-datasource-and-notification.html).
    member permission_type : (AWS::Grafana::PermissionType | ::String), "permissionType", converter: AWS::Grafana::Converters::PermissionType

    # The name of the CloudFormation stack set to use to generate IAM roles
    # to be used for this workspace.
    member stack_set_name : ::String, "stackSetName"

    # This parameter is for internal use only, and should not be used.
    member workspace_data_sources : ::Array((AWS::Grafana::DataSourceType | ::String)), "workspaceDataSources", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::DataSourceType)

    # A description for the workspace. This is used only to help you
    # identify this workspace.
    member workspace_description : ::String, "workspaceDescription"

    # A new name for the workspace to update.
    member workspace_name : ::String, "workspaceName"

    # Specify the Amazon Web Services notification channels that you plan to
    # use in this workspace. Specifying these data sources here enables
    # Amazon Managed Grafana to create IAM roles and permissions that allow
    # Amazon Managed Grafana to use these channels.
    member workspace_notification_destinations : ::Array((AWS::Grafana::NotificationDestinationType | ::String)), "workspaceNotificationDestinations", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::NotificationDestinationType)

    # Specifies the organizational units that this workspace is allowed to
    # use data sources from, if this workspace is in an account that is part
    # of an organization.
    member workspace_organizational_units : ::Array(::String), "workspaceOrganizationalUnits"

    # Specifies an IAM role that grants permissions to Amazon Web Services
    # resources that the workspace accesses, such as data sources and
    # notification channels. If this workspace has `permissionType`
    # `CUSTOMER_MANAGED`, then this role is required.
    member workspace_role_arn : ::String, "workspaceRoleArn"

    # The configuration settings for an Amazon VPC that contains data
    # sources for your Grafana workspace to connect to.
    member vpc_configuration : AWS::Grafana::VpcConfiguration, "vpcConfiguration"

    # Whether to remove the VPC configuration from the workspace.
    #
    # Setting this to `true` and providing a `vpcConfiguration` to set will
    # return an error.
    member remove_vpc_configuration : ::Bool, "removeVpcConfiguration"

    # The configuration settings for network access to your workspace.
    #
    # When this is configured, only listed IP addresses and VPC endpoints
    # will be able to access your workspace. Standard Grafana authentication
    # and authorization will still be required.
    #
    # If this is not configured, or is removed, then all IP addresses and
    # VPC endpoints will be allowed. Standard Grafana authentication and
    # authorization will still be required.
    member network_access_control : AWS::Grafana::NetworkAccessConfiguration, "networkAccessControl"

    # Whether to remove the network access configuration from the workspace.
    #
    # Setting this to `true` and providing a `networkAccessControl` to set
    # will return an error.
    #
    # If you remove this configuration by setting this to `true`, then all
    # IP addresses and VPC endpoints will be allowed. Standard Grafana
    # authentication and authorization will still be required.
    member remove_network_access_configuration : ::Bool, "removeNetworkAccessConfiguration"

    # Specifies whether the workspace supports IPv4 only, or IPv4 and IPv6.
    # Valid values are `IPv4` and `DualStack`. For more information about IP
    # address types, see [Network access
    # control](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-configure-nac.html).
    member ip_address_type : (AWS::Grafana::IPAddressType | ::String), "ipAddressType", converter: AWS::Grafana::Converters::IPAddressType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace_id="
      @workspace_id.inspect(io)
      io << ", account_access_type="
      @account_access_type.inspect(io)
      io << ", organization_role_name="
      io << "[REDACTED]"
      io << ", permission_type="
      @permission_type.inspect(io)
      io << ", stack_set_name="
      @stack_set_name.inspect(io)
      io << ", workspace_data_sources="
      @workspace_data_sources.inspect(io)
      io << ", workspace_description="
      io << "[REDACTED]"
      io << ", workspace_name="
      io << "[REDACTED]"
      io << ", workspace_notification_destinations="
      @workspace_notification_destinations.inspect(io)
      io << ", workspace_organizational_units="
      io << "[REDACTED]"
      io << ", workspace_role_arn="
      io << "[REDACTED]"
      io << ", vpc_configuration="
      @vpc_configuration.inspect(io)
      io << ", remove_vpc_configuration="
      @remove_vpc_configuration.inspect(io)
      io << ", network_access_control="
      @network_access_control.inspect(io)
      io << ", remove_network_access_configuration="
      @remove_network_access_configuration.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ">"
    end
  end

  class UpdateWorkspaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A structure containing data about the workspace that was created.
    member workspace : AWS::Grafana::WorkspaceDescription, "workspace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " workspace="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure that specifies one user or group in the workspace.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the user or group.
    #
    # Pattern:
    # `^([0-9a-fA-F]{10}-|)[A-Fa-f0-9]{8}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{4}-[A-Fa-f0-9]{12}$`
    member id : ::String, "id", required: true

    # **Required.**
    # Specifies whether this is a single user or a group.
    member type_ : (AWS::Grafana::UserType | ::String), "type", converter: AWS::Grafana::Converters::UserType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::UserType, UserType,
    {SsoUser, "SSO_USER", "SSO user."},
    {SsoGroup, "SSO_GROUP", "SSO group."},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the error.
    member message : ::String, "message"

    # **Required.**
    # The reason that the operation failed.
    member reason : (AWS::Grafana::ValidationExceptionReason | ::String), "reason", converter: AWS::Grafana::Converters::ValidationExceptionReason

    # A list of fields that might be associated with the error.
    member field_list : ::Array(AWS::Grafana::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The value of a parameter in the request caused an error.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A structure that contains information about a request parameter that
  # caused an error.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that caused the validation error.
    member name : ::String, "name", required: true

    # **Required.**
    # A message describing why this field couldn't be validated.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  # The configuration settings for an Amazon VPC that contains data sources
  # for your Grafana workspace to connect to.
  #
  # **Note:**
  #
  # Provided `securityGroupIds` and `subnetIds` must be part of the same
  # VPC.
  #
  # Connecting to a private VPC is not yet available in the Asia Pacific
  # (Seoul) Region (ap-northeast-2).
  class VpcConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of Amazon EC2 security group IDs attached to the Amazon VPC
    # for your Grafana workspace to connect. Duplicates not allowed.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # **Required.**
    # The list of Amazon EC2 subnet IDs created in the Amazon VPC for your
    # Grafana workspace to connect. Duplicates not allowed.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    define_shape_methods
  end

  # A structure containing information about an Amazon Managed Grafana
  # workspace in your account.
  class WorkspaceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date that the workspace was created.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies the Amazon Web Services data sources that have been
    # configured to have IAM roles and permissions created to allow Amazon
    # Managed Grafana to read data from these sources.
    #
    # This list is only used when the workspace was created through the
    # Amazon Web Services console, and the `permissionType` is
    # `SERVICE_MANAGED`.
    member data_sources : ::Array((AWS::Grafana::DataSourceType | ::String)), "dataSources", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::DataSourceType), required: true

    # **Required.**
    # The URL that users can use to access the Grafana console in the
    # workspace.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The version of Grafana supported in this workspace.
    member grafana_version : ::String, "grafanaVersion", required: true

    # **Required.**
    # The unique ID of this workspace.
    member id : ::String, "id", required: true

    # **Required.**
    # The most recent date that the workspace was modified.
    member modified : ::Time, "modified", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the workspace.
    member status : (AWS::Grafana::WorkspaceStatus | ::String), "status", converter: AWS::Grafana::Converters::WorkspaceStatus, required: true

    # **Required.**
    # A structure that describes whether the workspace uses SAML, IAM
    # Identity Center, or both methods for user authentication.
    member authentication : AWS::Grafana::AuthenticationSummary, "authentication", required: true

    # Specifies whether the workspace can access Amazon Web Services
    # resources in this Amazon Web Services account only, or whether it can
    # also access Amazon Web Services resources in other accounts in the
    # same organization. If this is `ORGANIZATION`, the
    # `workspaceOrganizationalUnits` parameter specifies which
    # organizational units the workspace can access.
    member account_access_type : (AWS::Grafana::AccountAccessType | ::String), "accountAccessType", converter: AWS::Grafana::Converters::AccountAccessType

    # The user-defined description of the workspace.
    member description : ::String, "description"

    # The name of the workspace.
    member name : ::String, "name"

    # The name of the IAM role that is used to access resources through
    # Organizations.
    member organization_role_name : ::String, "organizationRoleName"

    # The Amazon Web Services notification channels that Amazon Managed
    # Grafana can automatically create IAM roles and permissions for, to
    # allow Amazon Managed Grafana to use these channels.
    member notification_destinations : ::Array((AWS::Grafana::NotificationDestinationType | ::String)), "notificationDestinations", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::NotificationDestinationType)

    # Specifies the organizational units that this workspace is allowed to
    # use data sources from, if this workspace is in an account that is part
    # of an organization.
    member organizational_units : ::Array(::String), "organizationalUnits"

    # If this is `SERVICE_MANAGED`, and the workplace was created through
    # the Amazon Managed Grafana console, then Amazon Managed Grafana
    # automatically creates the IAM roles and provisions the permissions
    # that the workspace needs to use Amazon Web Services data sources and
    # notification channels.
    #
    # If this is `CUSTOMER_MANAGED`, you must manage those roles and
    # permissions yourself.
    #
    # If you are working with a workspace in a member account of an
    # organization and that account is not a delegated administrator
    # account, and you want the workspace to access data sources in other
    # Amazon Web Services accounts in the organization, this parameter must
    # be set to `CUSTOMER_MANAGED`.
    #
    # For more information about converting between customer and service
    # managed, see [Managing permissions for data sources and notification
    # channels](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-datasource-and-notification.html).
    # For more information about the roles and permissions that must be
    # managed for customer managed workspaces, see [Amazon Managed Grafana
    # permissions and policies for Amazon Web Services data sources and
    # notification
    # channels](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-manage-permissions.html)
    member permission_type : (AWS::Grafana::PermissionType | ::String), "permissionType", converter: AWS::Grafana::Converters::PermissionType

    # The name of the CloudFormation stack set that is used to generate IAM
    # roles to be used for this workspace.
    member stack_set_name : ::String, "stackSetName"

    # The IAM role that grants permissions to the Amazon Web Services
    # resources that the workspace will view data from. This role must
    # already exist.
    member workspace_role_arn : ::String, "workspaceRoleArn"

    # Specifies whether this workspace has a full Grafana Enterprise
    # license.
    #
    # **Note:**
    #
    # Amazon Managed Grafana workspaces no longer support Grafana Enterprise
    # free trials.
    member license_type : (AWS::Grafana::LicenseType | ::String), "licenseType", converter: AWS::Grafana::Converters::LicenseType

    # Specifies whether this workspace has already fully used its free trial
    # for Grafana Enterprise.
    #
    # **Note:**
    #
    # Amazon Managed Grafana workspaces no longer support Grafana Enterprise
    # free trials.
    member free_trial_consumed : ::Bool, "freeTrialConsumed"

    # If this workspace has a full Grafana Enterprise license purchased
    # through Amazon Web Services Marketplace, this specifies when the
    # license ends and will need to be renewed. Purchasing the Enterprise
    # plugins option through Amazon Managed Grafana does not have an
    # expiration. It is valid until the license is removed.
    member license_expiration : ::Time, "licenseExpiration", converter: AWS::JSON::EpochSecondsConverter

    # If this workspace is currently in the free trial period for Grafana
    # Enterprise, this value specifies when that free trial ends.
    #
    # **Note:**
    #
    # Amazon Managed Grafana workspaces no longer support Grafana Enterprise
    # free trials.
    member free_trial_expiration : ::Time, "freeTrialExpiration", converter: AWS::JSON::EpochSecondsConverter

    # The list of tags associated with the workspace.
    member tags : ::Hash(::String, ::String), "tags"

    # The configuration for connecting to data sources in a private VPC
    # (Amazon Virtual Private Cloud).
    member vpc_configuration : AWS::Grafana::VpcConfiguration, "vpcConfiguration"

    # The configuration settings for network access to your workspace.
    member network_access_control : AWS::Grafana::NetworkAccessConfiguration, "networkAccessControl"

    # The token that ties this workspace to a Grafana Labs account. For more
    # information, see [Link your account with Grafana
    # Labs](https://docs.aws.amazon.com/grafana/latest/userguide/upgrade-to-Grafana-Enterprise.html#AMG-workspace-register-enterprise).
    member grafana_token : ::String, "grafanaToken"

    # The type of IP addresses supported for connection to the workspace.
    # Valid values are `IPv4` and `DualStack`.
    member ip_address_type : (AWS::Grafana::IPAddressType | ::String), "ipAddressType", converter: AWS::Grafana::Converters::IPAddressType

    # The ID or ARN of the Key Management Service key used for encrypting
    # workspace data.
    member kms_key_id : ::String, "kmsKeyId"

    # If the workspace is in the `DEGRADED` status, this field describes the
    # reason the workspace is degraded.
    member degraded_workspace_reason : ::String, "degradedWorkspaceReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " created="
      @created.inspect(io)
      io << ", data_sources="
      @data_sources.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", grafana_version="
      @grafana_version.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", modified="
      @modified.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", authentication="
      @authentication.inspect(io)
      io << ", account_access_type="
      @account_access_type.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", organization_role_name="
      io << "[REDACTED]"
      io << ", notification_destinations="
      @notification_destinations.inspect(io)
      io << ", organizational_units="
      io << "[REDACTED]"
      io << ", permission_type="
      @permission_type.inspect(io)
      io << ", stack_set_name="
      @stack_set_name.inspect(io)
      io << ", workspace_role_arn="
      io << "[REDACTED]"
      io << ", license_type="
      @license_type.inspect(io)
      io << ", free_trial_consumed="
      @free_trial_consumed.inspect(io)
      io << ", license_expiration="
      @license_expiration.inspect(io)
      io << ", free_trial_expiration="
      @free_trial_expiration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", vpc_configuration="
      @vpc_configuration.inspect(io)
      io << ", network_access_control="
      @network_access_control.inspect(io)
      io << ", grafana_token="
      @grafana_token.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", kms_key_id="
      @kms_key_id.inspect(io)
      io << ", degraded_workspace_reason="
      @degraded_workspace_reason.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Grafana::WorkspaceStatus, WorkspaceStatus,
    {Active, "ACTIVE", "Workspace is active."},
    {Creating, "CREATING", "Workspace is being created."},
    {Deleting, "DELETING", "Workspace is being deleted."},
    {Failed, "FAILED", "Workspace is in an invalid state, it can only and should be deleted."},
    {Updating, "UPDATING", "Workspace is being updated."},
    {Upgrading, "UPGRADING", "Workspace is being upgraded to enterprise."},
    {DeletionFailed, "DELETION_FAILED", "Workspace deletion failed."},
    {CreationFailed, "CREATION_FAILED", "Workspace creation failed."},
    {UpdateFailed, "UPDATE_FAILED", "Workspace update failed."},
    {UpgradeFailed, "UPGRADE_FAILED", "Workspace upgrade failed."},
    {LicenseRemovalFailed, "LICENSE_REMOVAL_FAILED", "Failed to remove enterprise license from workspace."},
    {VersionUpdating, "VERSION_UPDATING", "Workspace version is being updated."},
    {VersionUpdateFailed, "VERSION_UPDATE_FAILED", "Workspace version update failed."},
    {Degraded, "DEGRADED", "Workspace is degraded."},
  )

  # A structure that contains some information about one workspace in the
  # account.
  class WorkspaceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date that the workspace was created.
    member created : ::Time, "created", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The URL endpoint to use to access the Grafana console in the
    # workspace.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The Grafana version that the workspace is running.
    member grafana_version : ::String, "grafanaVersion", required: true

    # **Required.**
    # The unique ID of the workspace.
    member id : ::String, "id", required: true

    # **Required.**
    # The most recent date that the workspace was modified.
    member modified : ::Time, "modified", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the workspace.
    member status : (AWS::Grafana::WorkspaceStatus | ::String), "status", converter: AWS::Grafana::Converters::WorkspaceStatus, required: true

    # **Required.**
    # A structure containing information about the authentication methods
    # used in the workspace.
    member authentication : AWS::Grafana::AuthenticationSummary, "authentication", required: true

    # The customer-entered description of the workspace.
    member description : ::String, "description"

    # The name of the workspace.
    member name : ::String, "name"

    # The Amazon Web Services notification channels that Amazon Managed
    # Grafana can automatically create IAM roles and permissions for, which
    # allows Amazon Managed Grafana to use these channels.
    member notification_destinations : ::Array((AWS::Grafana::NotificationDestinationType | ::String)), "notificationDestinations", converter: ::JSON::ArrayConverter(AWS::Grafana::Converters::NotificationDestinationType)

    # The list of tags associated with the workspace.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether this workspace has a full Grafana Enterprise
    # license.
    #
    # **Note:**
    #
    # Amazon Managed Grafana workspaces no longer support Grafana Enterprise
    # free trials.
    member license_type : (AWS::Grafana::LicenseType | ::String), "licenseType", converter: AWS::Grafana::Converters::LicenseType

    # The token that ties this workspace to a Grafana Labs account. For more
    # information, see [Link your account with Grafana
    # Labs](https://docs.aws.amazon.com/grafana/latest/userguide/upgrade-to-Grafana-Enterprise.html#AMG-workspace-register-enterprise).
    member grafana_token : ::String, "grafanaToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " created="
      @created.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", grafana_version="
      @grafana_version.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", modified="
      @modified.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", authentication="
      @authentication.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", notification_destinations="
      @notification_destinations.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", license_type="
      @license_type.inspect(io)
      io << ", grafana_token="
      @grafana_token.inspect(io)
      io << ">"
    end
  end
end
