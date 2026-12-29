require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WorkSpaces
  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AGAModeForDirectoryEnum, AGAModeForDirectoryEnum,
    {EnabledAuto, "ENABLED_AUTO", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AGAModeForWorkSpaceEnum, AGAModeForWorkSpaceEnum,
    {EnabledAuto, "ENABLED_AUTO", ""},
    {Disabled, "DISABLED", ""},
    {Inherited, "INHERITED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AGAPreferredProtocolForDirectory, AGAPreferredProtocolForDirectory,
    {Tcp, "TCP", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AGAPreferredProtocolForWorkSpace, AGAPreferredProtocolForWorkSpace,
    {Tcp, "TCP", ""},
    {None, "NONE", ""},
    {Inherited, "INHERITED", ""},
  )

  class AcceptAccountLinkInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the account link.
    member link_id : ::String, "LinkId", required: true

    # A string of up to 64 ASCII characters that Amazon WorkSpaces uses to
    # ensure idempotent creation.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class AcceptAccountLinkInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the account link.
    member account_link : AWS::WorkSpaces::AccountLink, "AccountLink"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The user is not authorized to access a resource.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Describes the access type and endpoint for a WorkSpace.
  class AccessEndpoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates the type of access endpoint.
    member access_endpoint_type : (AWS::WorkSpaces::AccessEndpointType | ::String), "AccessEndpointType", converter: AWS::WorkSpaces::Converters::AccessEndpointType

    # Indicates the VPC endpoint to use for access.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    define_shape_methods
  end

  # Describes the access endpoint configuration for a WorkSpace.
  class AccessEndpointConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Indicates a list of access endpoints associated with this directory.
    member access_endpoints : ::Array(AWS::WorkSpaces::AccessEndpoint), "AccessEndpoints", required: true

    # Indicates a list of protocols that fallback to using the public
    # Internet when streaming over a VPC endpoint is not available.
    member internet_fallback_protocols : ::Array((AWS::WorkSpaces::InternetFallbackProtocol | ::String)), "InternetFallbackProtocols", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::InternetFallbackProtocol)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AccessEndpointType, AccessEndpointType,
    {StreamingWsp, "STREAMING_WSP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AccessPropertyValue, AccessPropertyValue,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  # Information about about the account link.
  class AccountLink
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the account link.
    member account_link_id : ::String, "AccountLinkId"

    # The status of the account link.
    member account_link_status : (AWS::WorkSpaces::AccountLinkStatusEnum | ::String), "AccountLinkStatus", converter: AWS::WorkSpaces::Converters::AccountLinkStatusEnum

    # The identifier of the source account.
    member source_account_id : ::String, "SourceAccountId"

    # The identifier of the target account.
    member target_account_id : ::String, "TargetAccountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AccountLinkStatusEnum, AccountLinkStatusEnum,
    {Linked, "LINKED", ""},
    {LinkingFailed, "LINKING_FAILED", ""},
    {LinkNotFound, "LINK_NOT_FOUND", ""},
    {PendingAcceptanceByTargetAccount, "PENDING_ACCEPTANCE_BY_TARGET_ACCOUNT", ""},
    {Rejected, "REJECTED", ""},
  )

  # Describes a model on your account's model list.
  class AccountModel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the model.
    member model_id : ::String, "ModelId", required: true

    # **Required.**
    # The status of the model on your account's model list.
    member status : (AWS::WorkSpaces::AccountModelStatus | ::String), "Status", converter: AWS::WorkSpaces::Converters::AccountModelStatus, required: true

    # The name of the model. This field is absent when the model is no
    # longer in the supported model catalog.
    member name : ::String, "Name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AccountModelStatus, AccountModelStatus,
    {Associated, "ASSOCIATED", ""},
  )

  # Describes a modification to the configuration of Bring Your Own License
  # (BYOL) for the specified account.
  class AccountModification
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The state of the modification to the configuration of BYOL.
    member modification_state : (AWS::WorkSpaces::DedicatedTenancyModificationStateEnum | ::String), "ModificationState", converter: AWS::WorkSpaces::Converters::DedicatedTenancyModificationStateEnum

    # The status of BYOL (whether BYOL is being enabled or disabled).
    member dedicated_tenancy_support : (AWS::WorkSpaces::DedicatedTenancySupportResultEnum | ::String), "DedicatedTenancySupport", converter: AWS::WorkSpaces::Converters::DedicatedTenancySupportResultEnum

    # The IP address range, specified as an IPv4 CIDR block, for the
    # management network interface used for the account.
    member dedicated_tenancy_management_cidr_range : ::String, "DedicatedTenancyManagementCidrRange"

    # The timestamp when the modification of the BYOL configuration was
    # started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The error code that is returned if the configuration of BYOL cannot be
    # modified.
    member error_code : ::String, "ErrorCode"

    # The text of the error message that is returned if the configuration of
    # BYOL cannot be modified.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Information about the Active Directory config.
  class ActiveDirectoryConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # Indicates the secret ARN on the service account.
    member service_account_secret_arn : ::String, "ServiceAccountSecretArn", required: true

    define_shape_methods
  end

  # Describes an agent-enforced policy.
  class AgentEnforcedPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the agent-enforced policy.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the agent-enforced policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies the policy document, in JSON format, that defines the
    # enforced policy. It can be up to 65,536 characters long.
    member policy_body : ::String, "PolicyBody", required: true

    # **Required.**
    # The time when the agent-enforced policy was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The owner of the agent-enforced policy:
    #
    # - `SELF` – Your account owns the policy.
    # - `AMAZON` – Amazon owns the policy. You can use it, but you can't
    #   change or delete it.
    member owner : (AWS::WorkSpaces::ResourceOwnerType | ::String), "Owner", converter: AWS::WorkSpaces::Converters::ResourceOwnerType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", policy_body="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", owner="
      @owner.inspect(io)
      io << ">"
    end
  end

  # Describes the agent-enforced policy associated with a WorkSpace, and
  # whether the agent has applied it.
  class AgentEnforcedPolicyAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the policy.
    member policy_id : ::String, "PolicyId", required: true

    # Whether the policy is applied:
    #
    # - `PENDING_UPDATE` – The WorkSpace hasn't confirmed the policy yet.
    # - `IN_SYNC` – The policy is applied.
    # - `FAILED` – The policy isn't applied.
    #
    # This field isn't returned if the service can't determine the status.
    # Don't treat a missing value as `IN_SYNC`.
    member sync_status : (AWS::WorkSpaces::EnforcedPolicySyncStatus | ::String), "SyncStatus", converter: AWS::WorkSpaces::Converters::EnforcedPolicySyncStatus

    # The reason that the policy wasn't applied. This field is returned only
    # when `SyncStatus` is `FAILED` because of this policy. If `SyncStatus`
    # is `FAILED` and this field isn't returned, the failure has another
    # cause.
    member error_code : (AWS::WorkSpaces::EnforcedPolicyErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::EnforcedPolicyErrorCode

    # A description of why the policy wasn't applied to the agent. This
    # field is usually returned when `ErrorCode` is returned.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Describes an agent-enforced policy that the service couldn't return.
  class AgentEnforcedPolicyError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the policy.
    member policy_id : ::String, "PolicyId", required: true

    # **Required.**
    # The reason that the service couldn't return the item. `NOT_FOUND`
    # indicates that the item doesn't exist or isn't available to your
    # account.
    member error_code : (AWS::WorkSpaces::AgentEnforcedPolicyErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::AgentEnforcedPolicyErrorCode, required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgentEnforcedPolicyErrorCode, AgentEnforcedPolicyErrorCode,
    {NotFound, "NOT_FOUND", ""},
  )

  # Summary information about an agent-enforced policy in a list.
  class AgentEnforcedPolicyListSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the agent-enforced policy.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the agent-enforced policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # The owner of the agent-enforced policy:
    #
    # - `SELF` – Your account owns the policy.
    # - `AMAZON` – Amazon owns the policy. You can use it, but you can't
    #   change or delete it.
    member owner : (AWS::WorkSpaces::ResourceOwnerType | ::String), "Owner", converter: AWS::WorkSpaces::Converters::ResourceOwnerType, required: true

    define_shape_methods
  end

  # Summary information about an agent-enforced policy.
  class AgentEnforcedPolicySummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the agent-enforced policy.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the agent-enforced policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # The time when the agent-enforced policy was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The owner of the agent-enforced policy:
    #
    # - `SELF` – Your account owns the policy.
    # - `AMAZON` – Amazon owns the policy. You can use it, but you can't
    #   change or delete it.
    member owner : (AWS::WorkSpaces::ResourceOwnerType | ::String), "Owner", converter: AWS::WorkSpaces::Converters::ResourceOwnerType, required: true

    define_shape_methods
  end

  # Describes an agent runtime.
  class AgentRuntime
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the agent runtime.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the agent runtime.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Describes an agent runtime that the service couldn't return.
  class AgentRuntimeError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the agent runtime.
    member agent_runtime_id : ::String, "AgentRuntimeId", required: true

    # **Required.**
    # The reason that the service couldn't return the item. `NOT_FOUND`
    # indicates that the item doesn't exist or isn't available to your
    # account.
    member error_code : (AWS::WorkSpaces::AgentRuntimeErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::AgentRuntimeErrorCode, required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgentRuntimeErrorCode, AgentRuntimeErrorCode,
    {NotFound, "NOT_FOUND", ""},
  )

  # Describes the agentic setup of your account in a Region.
  class AgenticAccountSetup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of the account setup. The service doesn't currently return
    # `FAILED`, `UPDATING`, or `UPDATE_FAILED`.
    member status : (AWS::WorkSpaces::AgenticAccountSetupStatus | ::String), "Status", converter: AWS::WorkSpaces::Converters::AgenticAccountSetupStatus, required: true

    # The reason that the setup failed. This field is returned only when the
    # status is `SETUP_FAILED`. The service can add values, so make sure
    # that your code handles values that aren't in the list of valid values.
    member error_code : (AWS::WorkSpaces::AgenticAccountSetupErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::AgenticAccountSetupErrorCode

    # A description of why the setup failed. This field is returned whenever
    # `ErrorCode` is returned.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticAccountSetupErrorCode, AgenticAccountSetupErrorCode,
    {InferenceProviderAccessDenied, "INFERENCE_PROVIDER_ACCESS_DENIED", ""},
    {GatewayFailed, "GATEWAY_FAILED", ""},
    {RoleNotAssumable, "ROLE_NOT_ASSUMABLE", ""},
    {InsufficientCapacity, "INSUFFICIENT_CAPACITY", ""},
    {Unknown, "UNKNOWN", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticAccountSetupStatus, AgenticAccountSetupStatus,
    {NotSetUp, "NOT_SET_UP", ""},
    {SettingUp, "SETTING_UP", ""},
    {Ready, "READY", ""},
    {SetupFailed, "SETUP_FAILED", ""},
    {Failed, "FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Describes an agentic connector: a Model Context Protocol (MCP) server
  # whose tools the agent on a WorkSpace can use.
  class AgenticConnector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connector.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # Where the connector's server runs:
    #
    # - `HOSTED` – The server is accessed through a URL.
    # - `LOCAL` – The server runs on the WorkSpace.
    member server_type : (AWS::WorkSpaces::AgenticConnectorServerType | ::String), "ServerType", converter: AWS::WorkSpaces::Converters::AgenticConnectorServerType, required: true

    # **Required.**
    # How the connector authenticates:
    #
    # - `OAUTH` – The connector uses OAuth.
    # - `API_KEY` – The connector uses an API key.
    # - `NONE` – The connector doesn't require authentication.
    member auth_type : (AWS::WorkSpaces::AgenticConnectorAuthType | ::String), "AuthType", converter: AWS::WorkSpaces::Converters::AgenticConnectorAuthType, required: true

    # **Required.**
    # The activation status of the connector for your account:
    #
    # - `ACTIVATED` – You activated the connector.
    # - `DEACTIVATED` – You deactivated the connector.
    # - `PENDING` – The service is activating the connector.
    # - `PENDING_DELETE` – The service is deactivating the connector.
    # - `ACTIVATION_ERROR` – The service couldn't activate the connector.
    # - `DEACTIVATION_ERROR` – The service couldn't deactivate the
    #   connector.
    member activation_status : (AWS::WorkSpaces::AgenticConnectorActivationStatus | ::String), "ActivationStatus", converter: AWS::WorkSpaces::Converters::AgenticConnectorActivationStatus, required: true

    # The description of the connector.
    member description : ::String, "Description"

    # The URL of a hosted connector's server.
    member url : ::String, "Url"

    # The command that starts a local connector's server.
    member command : ::String, "Command"

    # The arguments passed to a local connector's command.
    member args : ::Array(::String), "Args"

    # The OAuth settings, when `AuthType` is `OAUTH`.
    member o_auth_config : AWS::WorkSpaces::AgenticConnectorOAuthConfig, "OAuthConfig"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret that holds the API key, when `AuthType` is `API_KEY`.
    # This field is absent when `AuthType` isn't `API_KEY`.
    member api_key_secret_arn : ::String, "ApiKeySecretArn"

    # The connector tools the agent can use. If absent, all tools not in
    # `BlockedTools` are allowed.
    member allowed_tools : ::Array(::String), "AllowedTools"

    # The connector tools the agent can't use.
    member blocked_tools : ::Array(::String), "BlockedTools"

    # The creation time of the connector. You might not see this field for
    # every connector.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the connector's activation status last changed for your
    # account. Your account doesn't see this field for a connector it has
    # never activated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticConnectorActivationStatus, AgenticConnectorActivationStatus,
    {Activated, "ACTIVATED", ""},
    {Deactivated, "DEACTIVATED", ""},
    {Pending, "PENDING", ""},
    {PendingDelete, "PENDING_DELETE", ""},
    {ActivationError, "ACTIVATION_ERROR", ""},
    {DeactivationError, "DEACTIVATION_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticConnectorAuthType, AgenticConnectorAuthType,
    {Oauth, "OAUTH", ""},
    {ApiKey, "API_KEY", ""},
    {None, "NONE", ""},
  )

  # Describes an agentic connector that the service couldn't return.
  class AgenticConnectorError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connector.
    member agentic_connector_id : ::String, "AgenticConnectorId", required: true

    # **Required.**
    # The reason that the service couldn't return the item. `NOT_FOUND`
    # indicates that the item doesn't exist or isn't available to your
    # account.
    member error_code : (AWS::WorkSpaces::AgenticConnectorErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::AgenticConnectorErrorCode, required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticConnectorErrorCode, AgenticConnectorErrorCode,
    {NotFound, "NOT_FOUND", ""},
  )

  # Describes the OAuth settings of an agentic connector.
  class AgenticConnectorOAuthConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The OAuth client ID.
    member client_id : ::String, "ClientId"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Secrets
    # Manager secret that holds the OAuth client secret.
    member client_secret_arn : ::String, "ClientSecretArn"

    # The OAuth scopes to request.
    member scopes : ::Array(::String), "Scopes"

    # The OAuth authorization URL.
    member authorization_url : ::String, "AuthorizationUrl"

    # The OAuth token URL.
    member token_url : ::String, "TokenUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticConnectorServerType, AgenticConnectorServerType,
    {Hosted, "HOSTED", ""},
    {Local, "LOCAL", ""},
  )

  # Summary information about an agentic connector.
  class AgenticConnectorSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connector.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # Where the connector's server runs:
    #
    # - `HOSTED` – The server is accessed through a URL.
    # - `LOCAL` – The server runs on the WorkSpace.
    member server_type : (AWS::WorkSpaces::AgenticConnectorServerType | ::String), "ServerType", converter: AWS::WorkSpaces::Converters::AgenticConnectorServerType, required: true

    # **Required.**
    # How the connector authenticates:
    #
    # - `OAUTH` – The connector uses OAuth.
    # - `API_KEY` – The connector uses an API key.
    # - `NONE` – The connector doesn't require authentication.
    member auth_type : (AWS::WorkSpaces::AgenticConnectorAuthType | ::String), "AuthType", converter: AWS::WorkSpaces::Converters::AgenticConnectorAuthType, required: true

    # **Required.**
    # The activation status of the connector for your account:
    #
    # - `ACTIVATED` – You activated the connector.
    # - `DEACTIVATED` – You deactivated the connector.
    # - `PENDING` – The service is activating the connector.
    # - `PENDING_DELETE` – The service is deactivating the connector.
    # - `ACTIVATION_ERROR` – The service couldn't activate the connector.
    # - `DEACTIVATION_ERROR` – The service couldn't deactivate the
    #   connector.
    member activation_status : (AWS::WorkSpaces::AgenticConnectorActivationStatus | ::String), "ActivationStatus", converter: AWS::WorkSpaces::Converters::AgenticConnectorActivationStatus, required: true

    # The description of the connector.
    member description : ::String, "Description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticConnectorTargetActivationStatus, AgenticConnectorTargetActivationStatus,
    {Activated, "ACTIVATED", ""},
    {Deactivated, "DEACTIVATED", ""},
  )

  # Describes an agentic context, including its body.
  class AgenticContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the context.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the context.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the context. Valid values:
    #
    # - `STEERING` – Guidance that shapes how the agent behaves.
    # - `SKILL` – A reusable capability that the agent can use.
    # - `WORKFLOW` – A multi-step procedure that the agent follows.
    member context_type : (AWS::WorkSpaces::AgenticContextType | ::String), "ContextType", converter: AWS::WorkSpaces::Converters::AgenticContextType, required: true

    # **Required.**
    # The name of the Markdown file that the context is written to on the
    # WorkSpace, for example `code-review.md`.
    member target_file_path : ::String, "TargetFilePath", required: true

    # **Required.**
    # The time when the context was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the context was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the context.
    member description : ::String, "Description"

    # The Markdown content of the context.
    member context_body : ::String, "ContextBody"

    # The size of the context body, in UTF-8 bytes.
    member context_body_size_bytes : ::Int32, "ContextBodySizeBytes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", context_type="
      @context_type.inspect(io)
      io << ", target_file_path="
      @target_file_path.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", context_body="
      io << "[REDACTED]"
      io << ", context_body_size_bytes="
      @context_body_size_bytes.inspect(io)
      io << ">"
    end
  end

  # Describes an agentic context that the service couldn't return.
  class AgenticContextError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the context.
    member agentic_context_id : ::String, "AgenticContextId", required: true

    # **Required.**
    # The reason that the service couldn't return the item. `NOT_FOUND`
    # indicates that the item doesn't exist or isn't available to your
    # account.
    member error_code : (AWS::WorkSpaces::AgenticContextErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::AgenticContextErrorCode, required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticContextErrorCode, AgenticContextErrorCode,
    {NotFound, "NOT_FOUND", ""},
  )

  # Describes an agentic context, without its body.
  class AgenticContextMetadata
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the context.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the context.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the context. Valid values:
    #
    # - `STEERING` – Guidance that shapes how the agent behaves.
    # - `SKILL` – A reusable capability that the agent can use.
    # - `WORKFLOW` – A multi-step procedure that the agent follows.
    member context_type : (AWS::WorkSpaces::AgenticContextType | ::String), "ContextType", converter: AWS::WorkSpaces::Converters::AgenticContextType, required: true

    # **Required.**
    # The name of the Markdown file that the context is written to on the
    # WorkSpace, for example `code-review.md`.
    member target_file_path : ::String, "TargetFilePath", required: true

    # **Required.**
    # The time when the context was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the context was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the context.
    member description : ::String, "Description"

    # The size of the context body, in UTF-8 bytes.
    member context_body_size_bytes : ::Int32, "ContextBodySizeBytes"

    define_shape_methods
  end

  # Summary information about an agentic context.
  class AgenticContextSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the context.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the context.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the context. Valid values:
    #
    # - `STEERING` – Guidance that shapes how the agent behaves.
    # - `SKILL` – A reusable capability that the agent can use.
    # - `WORKFLOW` – A multi-step procedure that the agent follows.
    member context_type : (AWS::WorkSpaces::AgenticContextType | ::String), "ContextType", converter: AWS::WorkSpaces::Converters::AgenticContextType, required: true

    # The description of the context.
    member description : ::String, "Description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticContextType, AgenticContextType,
    {Steering, "STEERING", ""},
    {Skill, "SKILL", ""},
    {Workflow, "WORKFLOW", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticManagementMode, AgenticManagementMode,
    {SelfManaged, "SELF_MANAGED", ""},
    {AmazonManaged, "AMAZON_MANAGED", ""},
  )

  # Describes an agentic persona configuration, which is a template of
  # models, connectors, contexts, and enforced policies. When you create a
  # WorkSpace with a persona configuration, the WorkSpace receives a copy of
  # its settings.
  class AgenticPersonaConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the persona configuration.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the persona configuration.
    member name : ::String, "Name", required: true

    # **Required.**
    # The identifier of the agent runtime.
    member agent_runtime_id : ::String, "AgentRuntimeId", required: true

    # **Required.**
    # The identifiers of the models.
    member model_ids : ::Array(::String), "ModelIds", required: true

    # **Required.**
    # The time when the persona configuration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The description of the persona configuration.
    member description : ::String, "Description"

    # The identifiers of the connectors.
    member agentic_connector_ids : ::Array(::String), "AgenticConnectorIds"

    # The identifiers of the contexts.
    member agentic_context_ids : ::Array(::String), "AgenticContextIds"

    # The identifier of the WorkSpace-enforced policy.
    member workspace_enforced_policy_id : ::String, "WorkspaceEnforcedPolicyId"

    # The identifier of the agent-enforced policy.
    member agent_enforced_policy_id : ::String, "AgentEnforcedPolicyId"

    # The management mode of the persona configuration: `AMAZON_MANAGED` or
    # `SELF_MANAGED`. For what each value means, see
    # `CreateAgenticPersonaConfiguration`.
    member agentic_management_mode : (AWS::WorkSpaces::AgenticManagementMode | ::String), "AgenticManagementMode", converter: AWS::WorkSpaces::Converters::AgenticManagementMode

    define_shape_methods
  end

  # Describes an agentic persona configuration that the service couldn't
  # return.
  class AgenticPersonaConfigurationError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the persona configuration.
    member agentic_persona_configuration_id : ::String, "AgenticPersonaConfigurationId", required: true

    # **Required.**
    # The reason that the service couldn't return the item. `NOT_FOUND`
    # indicates that the item doesn't exist or isn't available to your
    # account.
    member error_code : (AWS::WorkSpaces::AgenticPersonaConfigurationErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::AgenticPersonaConfigurationErrorCode, required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticPersonaConfigurationErrorCode, AgenticPersonaConfigurationErrorCode,
    {NotFound, "NOT_FOUND", ""},
  )

  # Summary information about an agentic persona configuration.
  class AgenticPersonaConfigurationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the persona configuration.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the persona configuration.
    member name : ::String, "Name", required: true

    # The description of the persona configuration.
    member description : ::String, "Description"

    # The management mode of the persona configuration.
    member agentic_management_mode : (AWS::WorkSpaces::AgenticManagementMode | ::String), "AgenticManagementMode", converter: AWS::WorkSpaces::Converters::AgenticManagementMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticRuntimeErrorCode, AgenticRuntimeErrorCode,
    {Boot, "BOOT", ""},
    {Install, "INSTALL", ""},
    {Reconcile, "RECONCILE", ""},
    {SelfUpdate, "SELF_UPDATE", ""},
    {Rollback, "ROLLBACK", ""},
    {AgentUpdateRequired, "AGENT_UPDATE_REQUIRED", ""},
    {CredentialRefreshFailing, "CREDENTIAL_REFRESH_FAILING", ""},
    {PermissionDenied, "PERMISSION_DENIED", ""},
    {SessionCapacityExhausted, "SESSION_CAPACITY_EXHAUSTED", ""},
    {BootTimedOut, "BOOT_TIMED_OUT", ""},
    {ReconcileTimedOut, "RECONCILE_TIMED_OUT", ""},
    {CodingAgentBinaryMissing, "CODING_AGENT_BINARY_MISSING", ""},
    {CodingAgentBinaryCorrupt, "CODING_AGENT_BINARY_CORRUPT", ""},
    {CredentialsExpired, "CREDENTIALS_EXPIRED", ""},
    {ConfigApplyFailed, "CONFIG_APPLY_FAILED", ""},
    {DcvChannelUnavailable, "DCV_CHANNEL_UNAVAILABLE", ""},
    {WorkspaceNotRunning, "WORKSPACE_NOT_RUNNING", ""},
    {AgentUnreachable, "AGENT_UNREACHABLE", ""},
  )

  # Describes the current health of the agent on a WorkSpace, as the agent
  # reports it.
  class AgenticRuntimeState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The health of the agent. `UNKNOWN` indicates that the service couldn't
    # determine the agent's health, for example, because the WorkSpace isn't
    # running.
    member status : (AWS::WorkSpaces::AgenticRuntimeStatus | ::String), "Status", converter: AWS::WorkSpaces::Converters::AgenticRuntimeStatus, required: true

    # The check or operation that set the agent's health status. This field
    # isn't returned when the health status is `AVAILABLE`, and might not be
    # returned for other statuses. The service can add values, so make sure
    # that your code handles values that aren't in the list of valid values.
    member error_code : (AWS::WorkSpaces::AgenticRuntimeErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::AgenticRuntimeErrorCode

    # A description of the agent's health status. This field isn't returned
    # when the health status is `AVAILABLE`. It's returned for every other
    # status, even when `ErrorCode` isn't returned.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AgenticRuntimeStatus, AgenticRuntimeStatus,
    {Available, "AVAILABLE", ""},
    {Pending, "PENDING", ""},
    {Impaired, "IMPAIRED", ""},
    {Error, "ERROR", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Describes the agentic configuration of a WorkSpace.
  class AgenticWorkspaceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The models associated with the WorkSpace.
    member models : ::Array(AWS::WorkSpaces::WorkspaceModel), "Models", required: true

    # **Required.**
    # The agent runtime of the WorkSpace.
    member agent_runtime : AWS::WorkSpaces::WorkspaceAgentRuntime, "AgentRuntime", required: true

    # The connectors associated with the WorkSpace.
    member connectors : ::Array(AWS::WorkSpaces::WorkspaceAgenticConnector), "Connectors"

    # The contexts associated with the WorkSpace.
    member contexts : ::Array(AWS::WorkSpaces::WorkspaceAgenticContext), "Contexts"

    # The WorkSpace-enforced policy associated with the WorkSpace. This
    # field is absent if none is associated.
    member workspace_enforced_policy : AWS::WorkSpaces::WorkspaceEnforcedPolicyAssociation, "WorkspaceEnforcedPolicy"

    # The agent-enforced policy associated with the WorkSpace. This field is
    # absent if none is associated.
    member agent_enforced_policy : AWS::WorkSpaces::AgentEnforcedPolicyAssociation, "AgentEnforcedPolicy"

    # The health of the agent on the WorkSpace. This field isn't returned if
    # the service can't get the agent's health.
    member agentic_runtime_state : AWS::WorkSpaces::AgenticRuntimeState, "AgenticRuntimeState"

    # The management mode of the persona configuration that the WorkSpace
    # was created from.
    member agentic_management_mode : (AWS::WorkSpaces::AgenticManagementMode | ::String), "AgenticManagementMode", converter: AWS::WorkSpaces::Converters::AgenticManagementMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::Application, Application,
    {MicrosoftOffice2016, "Microsoft_Office_2016", ""},
    {MicrosoftOffice2019, "Microsoft_Office_2019", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ApplicationAssociatedResourceType, ApplicationAssociatedResourceType,
    {Workspace, "WORKSPACE", ""},
    {Bundle, "BUNDLE", ""},
    {Image, "IMAGE", ""},
  )

  struct ApplicationNotSupportedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The specified application is not supported.
  class ApplicationNotSupportedException < ServiceError
    cbor_error ApplicationNotSupportedExceptionPayload
  end

  # Describes the association between an application and an application
  # resource.
  class ApplicationResourceAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the application.
    member application_id : ::String, "ApplicationId"

    # The identifier of the associated resource.
    member associated_resource_id : ::String, "AssociatedResourceId"

    # The resource type of the associated resource.
    member associated_resource_type : (AWS::WorkSpaces::ApplicationAssociatedResourceType | ::String), "AssociatedResourceType", converter: AWS::WorkSpaces::Converters::ApplicationAssociatedResourceType

    # The time the association was created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The time the association status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the application resource association.
    member state : (AWS::WorkSpaces::AssociationState | ::String), "State", converter: AWS::WorkSpaces::Converters::AssociationState

    # The reason the association deployment failed.
    member state_reason : AWS::WorkSpaces::AssociationStateReason, "StateReason"

    define_shape_methods
  end

  # The persistent application settings for WorkSpaces Pools users.
  class ApplicationSettingsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Enables or disables persistent application settings for users during
    # their pool sessions.
    member status : (AWS::WorkSpaces::ApplicationSettingsStatusEnum | ::String), "Status", converter: AWS::WorkSpaces::Converters::ApplicationSettingsStatusEnum, required: true

    # The path prefix for the S3 bucket where users’ persistent
    # application settings are stored. You can allow the same persistent
    # application settings to be used across multiple pools by specifying
    # the same settings group for each pool.
    member settings_group : ::String, "SettingsGroup"

    define_shape_methods
  end

  # Describes the persistent application settings for WorkSpaces Pools
  # users.
  class ApplicationSettingsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Specifies whether persistent application settings are enabled for
    # users during their pool sessions.
    member status : (AWS::WorkSpaces::ApplicationSettingsStatusEnum | ::String), "Status", converter: AWS::WorkSpaces::Converters::ApplicationSettingsStatusEnum, required: true

    # The path prefix for the S3 bucket where users’ persistent
    # application settings are stored.
    member settings_group : ::String, "SettingsGroup"

    # The S3 bucket where users’ persistent application settings are
    # stored. When persistent application settings are enabled for the first
    # time for an account in an Amazon Web Services Region, an S3 bucket is
    # created. The bucket is unique to the Amazon Web Services account and
    # the Region.
    member s3_bucket_name : ::String, "S3BucketName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ApplicationSettingsStatusEnum, ApplicationSettingsStatusEnum,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  class AssociateAccountModelsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the models to add to your account's model list.
    member model_ids : ::Array(::String), "ModelIds", required: true

    define_shape_methods
  end

  class AssociateAccountModelsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateAgentEnforcedPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifier of the policy.
    member policy_id : ::String, "PolicyId", required: true

    define_shape_methods
  end

  class AssociateAgentEnforcedPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateConnectionAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connection alias.
    member alias_id : ::String, "AliasId", required: true

    # **Required.**
    # The identifier of the directory to associate the connection alias
    # with.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class AssociateConnectionAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the connection alias association. You use the
    # connection identifier in the DNS TXT record when you're configuring
    # your DNS routing policies.
    member connection_identifier : ::String, "ConnectionIdentifier"

    define_shape_methods
  end

  class AssociateIpGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The identifiers of one or more IP access control groups.
    member group_ids : ::Array(::String), "GroupIds", required: true

    define_shape_methods
  end

  class AssociateIpGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateWorkspaceAgenticConnectorsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifiers of the connectors to associate.
    member agentic_connector_ids : ::Array(::String), "AgenticConnectorIds", required: true

    define_shape_methods
  end

  class AssociateWorkspaceAgenticConnectorsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateWorkspaceAgenticContextsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifiers of the contexts to associate.
    member agentic_context_ids : ::Array(::String), "AgenticContextIds", required: true

    define_shape_methods
  end

  class AssociateWorkspaceAgenticContextsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateWorkspaceApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifier of the application.
    member application_id : ::String, "ApplicationId", required: true

    define_shape_methods
  end

  class AssociateWorkspaceApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the association between the specified WorkSpace and
    # the specified application.
    member association : AWS::WorkSpaces::WorkspaceResourceAssociation, "Association"

    define_shape_methods
  end

  class AssociateWorkspaceEnforcedPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifier of the policy.
    member policy_id : ::String, "PolicyId", required: true

    define_shape_methods
  end

  class AssociateWorkspaceEnforcedPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateWorkspaceModelsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifiers of the models to associate.
    member model_ids : ::Array(::String), "ModelIds", required: true

    define_shape_methods
  end

  class AssociateWorkspaceModelsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AssociationErrorCode, AssociationErrorCode,
    {InsufficientDiskspace, "ValidationError.InsufficientDiskSpace", ""},
    {InsufficientMemory, "ValidationError.InsufficientMemory", ""},
    {UnsupportedOperatingSystem, "ValidationError.UnsupportedOperatingSystem", ""},
    {InternalServerError, "DeploymentError.InternalServerError", ""},
    {WorkspaceUnreachable, "DeploymentError.WorkspaceUnreachable", ""},
    {ApplicationOldversionexistFailure, "ValidationError.ApplicationOldVersionExists", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AssociationState, AssociationState,
    {PendingInstall, "PENDING_INSTALL", ""},
    {PendingInstallDeployment, "PENDING_INSTALL_DEPLOYMENT", ""},
    {PendingUninstall, "PENDING_UNINSTALL", ""},
    {PendingUninstallDeployment, "PENDING_UNINSTALL_DEPLOYMENT", ""},
    {Installing, "INSTALLING", ""},
    {Uninstalling, "UNINSTALLING", ""},
    {Error, "ERROR", ""},
    {Completed, "COMPLETED", ""},
    {Removed, "REMOVED", ""},
  )

  # Indicates the reason that the association deployment failed, including
  # the error code and error message.
  class AssociationStateReason
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code of the association deployment failure.
    member error_code : (AWS::WorkSpaces::AssociationErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::AssociationErrorCode

    # The error message of the association deployment failure.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AssociationStatus, AssociationStatus,
    {NotAssociated, "NOT_ASSOCIATED", ""},
    {AssociatedWithOwnerAccount, "ASSOCIATED_WITH_OWNER_ACCOUNT", ""},
    {AssociatedWithSharedAccount, "ASSOCIATED_WITH_SHARED_ACCOUNT", ""},
    {PendingAssociation, "PENDING_ASSOCIATION", ""},
    {PendingDisassociation, "PENDING_DISASSOCIATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::AuthenticationType, AuthenticationType,
    {Saml, "SAML", ""},
  )

  class AuthorizeIpRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the group.
    member group_id : ::String, "GroupId", required: true

    # **Required.**
    # The rules to add to the group.
    member user_rules : ::Array(AWS::WorkSpaces::IpRuleItem), "UserRules", required: true

    define_shape_methods
  end

  class AuthorizeIpRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class BatchGetAgentEnforcedPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the policies to describe. If you specify an
    # identifier more than once, the response includes it only once.
    member policy_ids : ::Array(::String), "PolicyIds", required: true

    define_shape_methods
  end

  class BatchGetAgentEnforcedPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The policies.
    member policies : ::Array(AWS::WorkSpaces::AgentEnforcedPolicy), "Policies", required: true

    # **Required.**
    # The identifiers that the service couldn't return, with the reason for
    # each.
    member errors : ::Array(AWS::WorkSpaces::AgentEnforcedPolicyError), "Errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policies="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  class BatchGetAgentRuntimeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the agent runtimes to describe. If you specify an
    # identifier more than once, the response includes it only once.
    member agent_runtime_ids : ::Array(::String), "AgentRuntimeIds", required: true

    define_shape_methods
  end

  class BatchGetAgentRuntimeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agent runtimes.
    member agent_runtimes : ::Array(AWS::WorkSpaces::AgentRuntime), "AgentRuntimes", required: true

    # **Required.**
    # The identifiers that the service couldn't return, with the reason for
    # each.
    member errors : ::Array(AWS::WorkSpaces::AgentRuntimeError), "Errors", required: true

    define_shape_methods
  end

  class BatchGetAgenticConnectorRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the connectors to describe. If you specify an
    # identifier more than once, the response includes it only once.
    member agentic_connector_ids : ::Array(::String), "AgenticConnectorIds", required: true

    define_shape_methods
  end

  class BatchGetAgenticConnectorResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connectors.
    member connectors : ::Array(AWS::WorkSpaces::AgenticConnector), "Connectors", required: true

    # **Required.**
    # The identifiers that the service couldn't return, with the reason for
    # each.
    member errors : ::Array(AWS::WorkSpaces::AgenticConnectorError), "Errors", required: true

    define_shape_methods
  end

  class BatchGetAgenticContextMetadataRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the contexts to describe. If you specify an
    # identifier more than once, the response includes it only once.
    member agentic_context_ids : ::Array(::String), "AgenticContextIds", required: true

    define_shape_methods
  end

  class BatchGetAgenticContextMetadataResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic context metadata.
    member agentic_context_metadata : ::Array(AWS::WorkSpaces::AgenticContextMetadata), "AgenticContextMetadata", required: true

    # **Required.**
    # The identifiers that the service couldn't return, with the reason for
    # each.
    member errors : ::Array(AWS::WorkSpaces::AgenticContextError), "Errors", required: true

    define_shape_methods
  end

  class BatchGetAgenticPersonaConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the persona configurations to describe. If you
    # specify an identifier more than once, the response includes it only
    # once.
    member agentic_persona_configuration_ids : ::Array(::String), "AgenticPersonaConfigurationIds", required: true

    define_shape_methods
  end

  class BatchGetAgenticPersonaConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic persona configurations.
    member agentic_persona_configurations : ::Array(AWS::WorkSpaces::AgenticPersonaConfiguration), "AgenticPersonaConfigurations", required: true

    # **Required.**
    # The identifiers that the service couldn't return, with the reason for
    # each.
    member errors : ::Array(AWS::WorkSpaces::AgenticPersonaConfigurationError), "Errors", required: true

    define_shape_methods
  end

  class BatchGetModelRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the models to describe. If you specify an
    # identifier more than once, the response includes it only once.
    member model_ids : ::Array(::String), "ModelIds", required: true

    define_shape_methods
  end

  class BatchGetModelResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The models.
    member models : ::Array(AWS::WorkSpaces::Model), "Models", required: true

    # **Required.**
    # The identifiers that the service couldn't return, with the reason for
    # each.
    member errors : ::Array(AWS::WorkSpaces::ModelError), "Errors", required: true

    define_shape_methods
  end

  class BatchGetWorkspaceEnforcedPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the policies to describe. If you specify an
    # identifier more than once, the response includes it only once.
    member policy_ids : ::Array(::String), "PolicyIds", required: true

    define_shape_methods
  end

  class BatchGetWorkspaceEnforcedPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The policies.
    member policies : ::Array(AWS::WorkSpaces::WorkspaceEnforcedPolicy), "Policies", required: true

    # **Required.**
    # The identifiers that the service couldn't return, with the reason for
    # each.
    member errors : ::Array(AWS::WorkSpaces::WorkspaceEnforcedPolicyError), "Errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policies="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::BundleAssociatedResourceType, BundleAssociatedResourceType,
    {Application, "APPLICATION", ""},
  )

  # Describes the association between an application and a bundle resource.
  class BundleResourceAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the associated resource.
    member associated_resource_id : ::String, "AssociatedResourceId"

    # The resource type of the associated resources.
    member associated_resource_type : (AWS::WorkSpaces::BundleAssociatedResourceType | ::String), "AssociatedResourceType", converter: AWS::WorkSpaces::Converters::BundleAssociatedResourceType

    # The identifier of the bundle.
    member bundle_id : ::String, "BundleId"

    # The time the association is created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The time the association status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the bundle resource association.
    member state : (AWS::WorkSpaces::AssociationState | ::String), "State", converter: AWS::WorkSpaces::Converters::AssociationState

    # The reason the association deployment failed.
    member state_reason : AWS::WorkSpaces::AssociationStateReason, "StateReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::BundleType, BundleType,
    {Regular, "REGULAR", ""},
    {Standby, "STANDBY", ""},
  )

  # Describes the user capacity for a pool of WorkSpaces.
  class Capacity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The desired number of user sessions for the WorkSpaces in the pool.
    member desired_user_sessions : ::Int32, "DesiredUserSessions", required: true

    define_shape_methods
  end

  # Describes the capacity status for a pool of WorkSpaces.
  class CapacityStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of user sessions currently available for streaming from
    # your pool.
    #
    # AvailableUserSessions = ActualUserSessions - ActiveUserSessions
    member available_user_sessions : ::Int32, "AvailableUserSessions", required: true

    # **Required.**
    # The total number of sessions slots that are either running or pending.
    # This represents the total number of concurrent streaming sessions your
    # pool can support in a steady state.
    member desired_user_sessions : ::Int32, "DesiredUserSessions", required: true

    # **Required.**
    # The total number of user sessions that are available for streaming or
    # are currently streaming in your pool.
    #
    # ActualUserSessions = AvailableUserSessions + ActiveUserSessions
    member actual_user_sessions : ::Int32, "ActualUserSessions", required: true

    # **Required.**
    # The number of user sessions currently being used for your pool.
    member active_user_sessions : ::Int32, "ActiveUserSessions", required: true

    define_shape_methods
  end

  # Describes the properties of the certificate-based authentication you
  # want to use with your WorkSpaces.
  class CertificateBasedAuthProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the certificate-based authentication properties.
    member status : (AWS::WorkSpaces::CertificateBasedAuthStatusEnum | ::String), "Status", converter: AWS::WorkSpaces::Converters::CertificateBasedAuthStatusEnum

    # The Amazon Resource Name (ARN) of the Amazon Web Services Certificate
    # Manager Private CA resource.
    member certificate_authority_arn : ::String, "CertificateAuthorityArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::CertificateBasedAuthStatusEnum, CertificateBasedAuthStatusEnum,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ClientDeviceType, ClientDeviceType,
    {DeviceTypeWindows, "DeviceTypeWindows", ""},
    {DeviceTypeOsx, "DeviceTypeOsx", ""},
    {DeviceTypeAndroid, "DeviceTypeAndroid", ""},
    {DeviceTypeIos, "DeviceTypeIos", ""},
    {DeviceTypeLinux, "DeviceTypeLinux", ""},
    {DeviceTypeWeb, "DeviceTypeWeb", ""},
  )

  # Describes an Amazon WorkSpaces client.
  class ClientProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether users can cache their credentials on the Amazon
    # WorkSpaces client. When enabled, users can choose to reconnect to
    # their WorkSpaces without re-entering their credentials.
    member reconnect_enabled : (AWS::WorkSpaces::ReconnectEnum | ::String), "ReconnectEnabled", converter: AWS::WorkSpaces::Converters::ReconnectEnum

    # Specifies whether users can upload diagnostic log files of Amazon
    # WorkSpaces client directly to WorkSpaces to troubleshoot issues when
    # using the WorkSpaces client. When enabled, the log files will be sent
    # to WorkSpaces automatically and will be applied to all users in the
    # specified directory.
    member log_upload_enabled : (AWS::WorkSpaces::LogUploadEnum | ::String), "LogUploadEnabled", converter: AWS::WorkSpaces::Converters::LogUploadEnum

    # The client experience policy that determines which client experience
    # the user sees. Administrators can set this policy to control the
    # client experience for users in a directory. Valid values include
    # `FORCE_CLASSIC`, `FORCE_UI_2026`, and `USER_CHOICE`.
    member client_experience_policy : ::String, "ClientExperiencePolicy"

    define_shape_methods
  end

  # Information about the Amazon WorkSpaces client.
  class ClientPropertiesResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resource identifier, in the form of a directory ID.
    member resource_id : ::String, "ResourceId"

    # Information about the Amazon WorkSpaces client.
    member client_properties : AWS::WorkSpaces::ClientProperties, "ClientProperties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::Compute, Compute,
    {Value, "VALUE", ""},
    {Standard, "STANDARD", ""},
    {Performance, "PERFORMANCE", ""},
    {Power, "POWER", ""},
    {Graphics, "GRAPHICS", ""},
    {Powerpro, "POWERPRO", ""},
    {Generalpurpose4Xlarge, "GENERALPURPOSE_4XLARGE", ""},
    {Generalpurpose8Xlarge, "GENERALPURPOSE_8XLARGE", ""},
    {Graphicspro, "GRAPHICSPRO", ""},
    {GraphicsG4Dn, "GRAPHICS_G4DN", ""},
    {GraphicsproG4Dn, "GRAPHICSPRO_G4DN", ""},
    {GraphicsG6Xlarge, "GRAPHICS_G6_XLARGE", ""},
    {GraphicsG62Xlarge, "GRAPHICS_G6_2XLARGE", ""},
    {GraphicsG64Xlarge, "GRAPHICS_G6_4XLARGE", ""},
    {GraphicsG68Xlarge, "GRAPHICS_G6_8XLARGE", ""},
    {GraphicsG616Xlarge, "GRAPHICS_G6_16XLARGE", ""},
    {GraphicsGr64Xlarge, "GRAPHICS_GR6_4XLARGE", ""},
    {GraphicsGr68Xlarge, "GRAPHICS_GR6_8XLARGE", ""},
    {GraphicsG6FLarge, "GRAPHICS_G6F_LARGE", ""},
    {GraphicsG6FXlarge, "GRAPHICS_G6F_XLARGE", ""},
    {GraphicsG6F2Xlarge, "GRAPHICS_G6F_2XLARGE", ""},
    {GraphicsG6F4Xlarge, "GRAPHICS_G6F_4XLARGE", ""},
    {GraphicsGr6F4Xlarge, "GRAPHICS_GR6F_4XLARGE", ""},
    {GraphicsG72Xlarge, "GRAPHICS_G7_2XLARGE", ""},
    {GraphicsG74Xlarge, "GRAPHICS_G7_4XLARGE", ""},
    {GraphicsG78Xlarge, "GRAPHICS_G7_8XLARGE", ""},
    {GraphicsG712Xlarge, "GRAPHICS_G7_12XLARGE", ""},
  )

  struct ComputeNotCompatibleExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The compute type of the WorkSpace is not compatible with the
  # application.
  class ComputeNotCompatibleException < ServiceError
    cbor_error ComputeNotCompatibleExceptionPayload
  end

  # Describes the compute type of the bundle.
  class ComputeType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The compute type.
    member name : (AWS::WorkSpaces::Compute | ::String), "Name", converter: AWS::WorkSpaces::Converters::Compute

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    # The identifier of the existing resource that the request conflicts
    # with. This field is present only when known.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The request conflicts with the current state of a resource, for example
  # because a name is already in use or the resource is still in use.
  # Resolve the conflict, and then retry your request.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Describes an Connect Customer client add-in.
  class ConnectClientAddIn
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The client add-in identifier.
    member add_in_id : ::String, "AddInId"

    # The directory identifier for which the client add-in is configured.
    member resource_id : ::String, "ResourceId"

    # The name of the client add in.
    member name : ::String, "Name"

    # The endpoint URL of the client add-in.
    member url : ::String, "URL"

    define_shape_methods
  end

  # Describes a connection alias. Connection aliases are used for
  # cross-Region redirection. For more information, see [Cross-Region
  # Redirection for Amazon
  # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
  class ConnectionAlias
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The connection string specified for the connection alias. The
    # connection string must be in the form of a fully qualified domain name
    # (FQDN), such as `www.example.com`.
    member connection_string : ::String, "ConnectionString"

    # The identifier of the connection alias.
    member alias_id : ::String, "AliasId"

    # The current state of the connection alias.
    member state : (AWS::WorkSpaces::ConnectionAliasState | ::String), "State", converter: AWS::WorkSpaces::Converters::ConnectionAliasState

    # The identifier of the Amazon Web Services account that owns the
    # connection alias.
    member owner_account_id : ::String, "OwnerAccountId"

    # The association status of the connection alias.
    member associations : ::Array(AWS::WorkSpaces::ConnectionAliasAssociation), "Associations"

    define_shape_methods
  end

  # Describes a connection alias association that is used for cross-Region
  # redirection. For more information, see [Cross-Region Redirection for
  # Amazon
  # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
  class ConnectionAliasAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The association status of the connection alias.
    member association_status : (AWS::WorkSpaces::AssociationStatus | ::String), "AssociationStatus", converter: AWS::WorkSpaces::Converters::AssociationStatus

    # The identifier of the Amazon Web Services account that associated the
    # connection alias with a directory.
    member associated_account_id : ::String, "AssociatedAccountId"

    # The identifier of the directory associated with a connection alias.
    member resource_id : ::String, "ResourceId"

    # The identifier of the connection alias association. You use the
    # connection identifier in the DNS TXT record when you're configuring
    # your DNS routing policies.
    member connection_identifier : ::String, "ConnectionIdentifier"

    define_shape_methods
  end

  # Describes the permissions for a connection alias. Connection aliases are
  # used for cross-Region redirection. For more information, see
  # [Cross-Region Redirection for Amazon
  # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/cross-region-redirection.html).
  class ConnectionAliasPermission
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the Amazon Web Services account that the connection
    # alias is shared with.
    member shared_account_id : ::String, "SharedAccountId", required: true

    # **Required.**
    # Indicates whether the specified Amazon Web Services account is allowed
    # to associate the connection alias with a directory.
    member allow_association : ::Bool, "AllowAssociation", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ConnectionAliasState, ConnectionAliasState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ConnectionState, ConnectionState,
    {Connected, "CONNECTED", ""},
    {Disconnected, "DISCONNECTED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  class CopyWorkspaceImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the image.
    member name : ::String, "Name", required: true

    # A description of the image.
    member description : ::String, "Description"

    # **Required.**
    # The identifier of the source image.
    member source_image_id : ::String, "SourceImageId", required: true

    # **Required.**
    # The identifier of the source Region.
    member source_region : ::String, "SourceRegion", required: true

    # The tags for the image.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods
  end

  class CopyWorkspaceImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the image.
    member image_id : ::String, "ImageId"

    define_shape_methods
  end

  class CreateAccountLinkInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the target account.
    member target_account_id : ::String, "TargetAccountId", required: true

    # A string of up to 64 ASCII characters that Amazon WorkSpaces uses to
    # ensure idempotent creation.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class CreateAccountLinkInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the account link.
    member account_link : AWS::WorkSpaces::AccountLink, "AccountLink"

    define_shape_methods
  end

  class CreateAgentEnforcedPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request with the same parameters, the service returns the
    # result of that request and doesn't create another agent-enforced
    # policy.
    #
    # If you reuse the token with different parameters, the operation
    # returns `ValidationException`. If you deleted the policy created with
    # this token, the operation returns `ConflictException`.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the agent-enforced policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies the policy document, in JSON format, that defines the
    # enforced policy. It can be up to 65,536 characters long and can't
    # contain control characters other than tab, line feed, and carriage
    # return.
    member policy_body : ::String, "PolicyBody", required: true

    # The tags to add to the agent-enforced policy. Each tag key can appear
    # only once.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", policy_body="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAgentEnforcedPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Summary information about the new policy. The response doesn't include
    # the policy document.
    member policy_summary : AWS::WorkSpaces::AgentEnforcedPolicySummary, "PolicySummary", required: true

    define_shape_methods
  end

  class CreateAgenticContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request with the same parameters, the service returns the
    # result of that request and doesn't create another context.
    #
    # If you reuse the token with different parameters, the operation
    # returns `ValidationException`. If you deleted the context created with
    # this token, the operation returns `ResourceNotFoundException`.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the context.
    member name : ::String, "Name", required: true

    # The description of the context.
    member description : ::String, "Description"

    # **Required.**
    # The type of the context. Valid values:
    #
    # - `STEERING` – Guidance that shapes how the agent behaves.
    # - `SKILL` – A reusable capability that the agent can use.
    # - `WORKFLOW` – A multi-step procedure that the agent follows.
    member context_type : (AWS::WorkSpaces::AgenticContextType | ::String), "ContextType", converter: AWS::WorkSpaces::Converters::AgenticContextType, required: true

    # **Required.**
    # The name of the Markdown file that the context is written to on the
    # WorkSpace, for example `code-review.md`. This is a file name, not a
    # path. It can contain letters, digits, periods (.), underscores (_),
    # and hyphens (-), can be 1–255 characters long, and can't be `.` or
    # `..`.
    member target_file_path : ::String, "TargetFilePath", required: true

    # The Markdown content of the context, up to 1 MiB of UTF-8 text.
    # Currently, you must specify this field.
    member context_body : ::String, "ContextBody"

    # The tags to add to the context. Each tag key can appear only once.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", context_type="
      @context_type.inspect(io)
      io << ", target_file_path="
      @target_file_path.inspect(io)
      io << ", context_body="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAgenticContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the context.
    member agentic_context_id : ::String, "AgenticContextId", required: true

    define_shape_methods
  end

  class CreateAgenticPersonaConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request with the same parameters, the service returns the
    # result of that request and doesn't create another persona
    # configuration.
    #
    # If you reuse the token with different parameters, the operation
    # returns `ValidationException`. If you deleted the persona
    # configuration created with this token, the operation returns
    # `ResourceNotFoundException`.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the persona configuration.
    member name : ::String, "Name", required: true

    # The description of the persona configuration.
    member description : ::String, "Description"

    # **Required.**
    # The identifiers of the models that WorkSpaces created with this
    # configuration can use. Specify 1–25 models. The models must be on
    # your account's model list.
    member model_ids : ::Array(::String), "ModelIds", required: true

    # The identifiers of the connectors to add to WorkSpaces created with
    # this configuration. The connectors must be activated for your account.
    member agentic_connector_ids : ::Array(::String), "AgenticConnectorIds"

    # The identifiers of the contexts to add to WorkSpaces created with this
    # configuration.
    member agentic_context_ids : ::Array(::String), "AgenticContextIds"

    # The identifier of the WorkSpace-enforced policy to apply to WorkSpaces
    # created with this configuration.
    member workspace_enforced_policy_id : ::String, "WorkspaceEnforcedPolicyId"

    # The identifier of the agent-enforced policy to apply to WorkSpaces
    # created with this configuration.
    member agent_enforced_policy_id : ::String, "AgentEnforcedPolicyId"

    # The management mode of WorkSpaces that you create with this persona
    # configuration. The management mode specifies who manages the agent.
    # Valid values:
    #
    # - `AMAZON_MANAGED` – WorkSpaces applies the configuration's models,
    #   connectors, contexts, and policies to the WorkSpace, and routes the
    #   agent's model requests through the WorkSpaces gateway.
    # - `SELF_MANAGED` – You manage how the agent is configured and used,
    #   and users sign in with the methods that you allow. WorkSpaces stores
    #   the configuration but doesn't apply any of it or use the WorkSpaces
    #   gateway. WorkSpaces that you create with this configuration don't
    #   enforce its WorkSpace-enforced or agent-enforced policies.
    #
    # If you don't specify a management mode, the persona configuration is
    # `AMAZON_MANAGED`.
    #
    # You can't change the management mode after you create the
    # configuration.
    member agentic_management_mode : (AWS::WorkSpaces::AgenticManagementMode | ::String), "AgenticManagementMode", converter: AWS::WorkSpaces::Converters::AgenticManagementMode

    # The tags to add to the persona configuration.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAgenticPersonaConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the persona configuration.
    member agentic_persona_configuration_id : ::String, "AgenticPersonaConfigurationId", required: true

    define_shape_methods
  end

  class CreateConnectClientAddInRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier for which to configure the client add-in.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The name of the client add-in.
    member name : ::String, "Name", required: true

    # **Required.**
    # The endpoint URL of the Connect Customer client add-in.
    member url : ::String, "URL", required: true

    define_shape_methods
  end

  class CreateConnectClientAddInResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The client add-in identifier.
    member add_in_id : ::String, "AddInId"

    define_shape_methods
  end

  class CreateConnectionAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A connection string in the form of a fully qualified domain name
    # (FQDN), such as `www.example.com`.
    #
    # **Important:**
    #
    # After you create a connection string, it is always associated to your
    # Amazon Web Services account. You cannot recreate the same connection
    # string with a different account, even if you delete all instances of
    # it from the original account. The connection string is globally
    # reserved for your account.
    member connection_string : ::String, "ConnectionString", required: true

    # The tags to associate with the connection alias.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods
  end

  class CreateConnectionAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the connection alias.
    member alias_id : ::String, "AliasId"

    define_shape_methods
  end

  class CreateIpGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the group.
    member group_name : ::String, "GroupName", required: true

    # The description of the group.
    member group_desc : ::String, "GroupDesc"

    # The rules to add to the group.
    member user_rules : ::Array(AWS::WorkSpaces::IpRuleItem), "UserRules"

    # The tags. Each WorkSpaces resource can have a maximum of 50 tags.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods
  end

  class CreateIpGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the group.
    member group_id : ::String, "GroupId"

    define_shape_methods
  end

  class CreateStandbyWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Region of the primary WorkSpace.
    member primary_region : ::String, "PrimaryRegion", required: true

    # **Required.**
    # Information about the standby WorkSpace to be created.
    member standby_workspaces : ::Array(AWS::WorkSpaces::StandbyWorkspace), "StandbyWorkspaces", required: true

    define_shape_methods
  end

  class CreateStandbyWorkspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the standby WorkSpace that could not be created.
    member failed_standby_requests : ::Array(AWS::WorkSpaces::FailedCreateStandbyWorkspacesRequest), "FailedStandbyRequests"

    # Information about the standby WorkSpace that was created.
    member pending_standby_requests : ::Array(AWS::WorkSpaces::PendingCreateStandbyWorkspacesRequest), "PendingStandbyRequests"

    define_shape_methods
  end

  class CreateTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpaces resource. The supported resource
    # types are WorkSpaces, registered directories, images, custom bundles,
    # IP access control groups, connection aliases, agentic persona
    # configurations, agentic contexts (Markdown content files for agents),
    # WorkSpace-enforced policies, and agent-enforced policies.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The tags. Each WorkSpaces resource can have a maximum of 50 tags.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags", required: true

    define_shape_methods
  end

  class CreateTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateUpdatedWorkspaceImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the new updated WorkSpace image.
    member name : ::String, "Name", required: true

    # **Required.**
    # A description of whether updates for the WorkSpace image are
    # available.
    member description : ::String, "Description", required: true

    # **Required.**
    # The identifier of the source WorkSpace image.
    member source_image_id : ::String, "SourceImageId", required: true

    # The tags that you want to add to the new updated WorkSpace image.
    #
    # **Note:**
    #
    # To add tags at the same time when you're creating the updated image,
    # you must create an IAM policy that grants your IAM user permissions to
    # use `workspaces:CreateTags`.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods
  end

  class CreateUpdatedWorkspaceImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the new updated WorkSpace image.
    member image_id : ::String, "ImageId"

    define_shape_methods
  end

  class CreateWorkspaceBundleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the bundle.
    member bundle_name : ::String, "BundleName", required: true

    # **Required.**
    # The description of the bundle.
    member bundle_description : ::String, "BundleDescription", required: true

    # **Required.**
    # The identifier of the image that is used to create the bundle.
    member image_id : ::String, "ImageId", required: true

    # **Required.**
    member compute_type : AWS::WorkSpaces::ComputeType, "ComputeType", required: true

    # **Required.**
    member user_storage : AWS::WorkSpaces::UserStorage, "UserStorage", required: true

    member root_storage : AWS::WorkSpaces::RootStorage, "RootStorage"

    # The tags associated with the bundle.
    #
    # **Note:**
    #
    # To add tags at the same time when you're creating the bundle, you must
    # create an IAM policy that grants your IAM user permissions to use
    # `workspaces:CreateTags`.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods
  end

  class CreateWorkspaceBundleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member workspace_bundle : AWS::WorkSpaces::WorkspaceBundle, "WorkspaceBundle"

    define_shape_methods
  end

  class CreateWorkspaceEnforcedPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If this token matches a
    # previous request with the same parameters, the service returns the
    # result of that request and doesn't create another WorkSpace-enforced
    # policy.
    #
    # If you reuse the token with different parameters, the operation
    # returns `ValidationException`. If you deleted the policy created with
    # this token, the operation returns `ConflictException`.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the WorkSpace-enforced policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies the policy document, in JSON format, that defines the
    # enforced policy. It can be up to 65,536 characters long and can't
    # contain control characters other than tab, line feed, and carriage
    # return.
    member policy_body : ::String, "PolicyBody", required: true

    # The tags to add to the WorkSpace-enforced policy. Each tag key can
    # appear only once.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", policy_body="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateWorkspaceEnforcedPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Summary information about the new policy. The response doesn't include
    # the policy document.
    member policy_summary : AWS::WorkSpaces::WorkspaceEnforcedPolicySummary, "PolicySummary", required: true

    define_shape_methods
  end

  class CreateWorkspaceImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the new WorkSpace image.
    member name : ::String, "Name", required: true

    # **Required.**
    # The description of the new WorkSpace image.
    member description : ::String, "Description", required: true

    # **Required.**
    # The identifier of the source WorkSpace
    member workspace_id : ::String, "WorkspaceId", required: true

    # The tags that you want to add to the new WorkSpace image. To add tags
    # when you're creating the image, you must create an IAM policy that
    # grants your IAM user permission to use `workspaces:CreateTags`.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    define_shape_methods
  end

  class CreateWorkspaceImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the new WorkSpace image.
    member image_id : ::String, "ImageId"

    # The name of the image.
    member name : ::String, "Name"

    # The description of the image.
    member description : ::String, "Description"

    # The operating system that the image is running.
    member operating_system : AWS::WorkSpaces::OperatingSystem, "OperatingSystem"

    # The availability status of the image.
    member state : (AWS::WorkSpaces::WorkspaceImageState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspaceImageState

    # Specifies whether the image is running on dedicated hardware. When
    # Bring Your Own License (BYOL) is enabled, this value is set to
    # DEDICATED. For more information, see [Bring Your Own Windows Desktop
    # Images.](https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.htm).
    member required_tenancy : (AWS::WorkSpaces::WorkspaceImageRequiredTenancy | ::String), "RequiredTenancy", converter: AWS::WorkSpaces::Converters::WorkspaceImageRequiredTenancy

    # The date when the image was created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the Amazon Web Services account that owns the image.
    member owner_account_id : ::String, "OwnerAccountId"

    define_shape_methods
  end

  class CreateWorkspacesPoolRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pool.
    member pool_name : ::String, "PoolName", required: true

    # **Required.**
    # The pool description.
    member description : ::String, "Description", required: true

    # **Required.**
    # The identifier of the bundle for the pool.
    member bundle_id : ::String, "BundleId", required: true

    # **Required.**
    # The identifier of the directory for the pool.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The user capacity of the pool.
    member capacity : AWS::WorkSpaces::Capacity, "Capacity", required: true

    # The tags for the pool.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    # Indicates the application settings of the pool.
    member application_settings : AWS::WorkSpaces::ApplicationSettingsRequest, "ApplicationSettings"

    # Indicates the timeout settings of the pool.
    member timeout_settings : AWS::WorkSpaces::TimeoutSettings, "TimeoutSettings"

    # The running mode for the pool.
    member running_mode : (AWS::WorkSpaces::PoolsRunningMode | ::String), "RunningMode", converter: AWS::WorkSpaces::Converters::PoolsRunningMode

    define_shape_methods
  end

  class CreateWorkspacesPoolResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates the pool to create.
    member workspaces_pool : AWS::WorkSpaces::WorkspacesPool, "WorkspacesPool"

    define_shape_methods
  end

  class CreateWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The WorkSpaces to create. You can specify up to 25 WorkSpaces.
    member workspaces : ::Array(AWS::WorkSpaces::WorkspaceRequest), "Workspaces", required: true

    define_shape_methods
  end

  class CreateWorkspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpaces that could not be created.
    member failed_requests : ::Array(AWS::WorkSpaces::FailedCreateWorkspaceRequest), "FailedRequests"

    # Information about the WorkSpaces that were created.
    #
    # Because this operation is asynchronous, the identifier returned is not
    # immediately available for use with other operations. For example, if
    # you call DescribeWorkspaces before the WorkSpace is created, the
    # information returned can be incomplete.
    member pending_requests : ::Array(AWS::WorkSpaces::Workspace), "PendingRequests"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::CustomImageProtocol, CustomImageProtocol,
    {Pcoip, "PCOIP", ""},
    {Dcv, "DCV", ""},
    {Byop, "BYOP", ""},
  )

  # Describes in-depth details about the error. These details include the
  # possible causes of the error and troubleshooting information.
  class CustomWorkspaceImageImportErrorDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code that is returned for the image import.
    member error_code : ::String, "ErrorCode"

    # The text of the error message that is returned for the image import.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::CustomWorkspaceImageImportState, CustomWorkspaceImageImportState,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {ProcessingSourceImage, "PROCESSING_SOURCE_IMAGE", ""},
    {ImageTestingStart, "IMAGE_TESTING_START", ""},
    {UpdatingOperatingSystem, "UPDATING_OPERATING_SYSTEM", ""},
    {ImageCompatibilityChecking, "IMAGE_COMPATIBILITY_CHECKING", ""},
    {ImageTestingGeneralization, "IMAGE_TESTING_GENERALIZATION", ""},
    {CreatingTestInstance, "CREATING_TEST_INSTANCE", ""},
    {InstallingComponents, "INSTALLING_COMPONENTS", ""},
    {Generalizing, "GENERALIZING", ""},
    {Validating, "VALIDATING", ""},
    {Publishing, "PUBLISHING", ""},
    {Completed, "COMPLETED", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DataReplication, DataReplication,
    {NoReplication, "NO_REPLICATION", ""},
    {PrimaryAsSource, "PRIMARY_AS_SOURCE", ""},
  )

  # Describes the data replication settings.
  class DataReplicationSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether data replication is enabled, and if enabled, the
    # type of data replication.
    member data_replication : (AWS::WorkSpaces::DataReplication | ::String), "DataReplication", converter: AWS::WorkSpaces::Converters::DataReplication

    # The date and time at which the last successful snapshot was taken of
    # the primary WorkSpace used for replicating data.
    member recovery_snapshot_time : ::Time, "RecoverySnapshotTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DedicatedTenancyAccountType, DedicatedTenancyAccountType,
    {SourceAccount, "SOURCE_ACCOUNT", ""},
    {TargetAccount, "TARGET_ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DedicatedTenancyModificationStateEnum, DedicatedTenancyModificationStateEnum,
    {Pending, "PENDING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DedicatedTenancySupportEnum, DedicatedTenancySupportEnum,
    {Enabled, "ENABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DedicatedTenancySupportResultEnum, DedicatedTenancySupportResultEnum,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Returns default client branding attributes that were imported. These
  # attributes display on the client login screen.
  #
  # **Important:**
  #
  # Client branding attributes are public facing. Ensure that you don't
  # include sensitive information.
  class DefaultClientBrandingAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The logo. The only image format accepted is a binary data object that
    # is converted from a `.png` file.
    member logo_url : ::String, "LogoUrl"

    # The support email. The company's customer support email address.
    #
    # **Note:**
    #
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive. You can specify one parameter for
    #   each platform type, but not both.
    # - The default email is `workspaces-feedback@amazon.com`.
    member support_email : ::String, "SupportEmail"

    # The support link. The link for the company's customer support page for
    # their WorkSpace.
    #
    # **Note:**
    #
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive.You can specify one parameter for
    #   each platform type, but not both.
    # - The default support link is `workspaces-feedback@amazon.com`.
    member support_link : ::String, "SupportLink"

    # The forgotten password link. This is the web address that users can go
    # to if they forget the password for their WorkSpace.
    member forgot_password_link : ::String, "ForgotPasswordLink"

    # The login message. Specified as a key value pair, in which the key is
    # a locale and the value is the localized message for that locale. The
    # only key supported is `en_US`. The HTML tags supported include the
    # following: `a, b, blockquote, br, cite, code, dd, dl, dt, div, em, i,
    # li, ol, p, pre, q, small, span, strike, strong, sub, sup, u, ul`.
    member login_message : ::Hash(::String, ::String), "LoginMessage"

    define_shape_methods
  end

  # The default client branding attributes to be imported. These attributes
  # display on the client login screen.
  #
  # **Important:**
  #
  # Client branding attributes are public facing. Ensure that you do not
  # include sensitive information.
  class DefaultImportClientBrandingAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The logo. The only image format accepted is a binary data object that
    # is converted from a `.png` file.
    member logo : ::Bytes, "Logo", converter: AWS::JSON::Base64Converter

    # The support email. The company's customer support email address.
    #
    # **Note:**
    #
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive. You can specify one parameter for
    #   each platform type, but not both.
    # - The default email is `workspaces-feedback@amazon.com`.
    member support_email : ::String, "SupportEmail"

    # The support link. The link for the company's customer support page for
    # their WorkSpace.
    #
    # **Note:**
    #
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive. You can specify one parameter for
    #   each platform type, but not both.
    # - The default support link is `workspaces-feedback@amazon.com`.
    member support_link : ::String, "SupportLink"

    # The forgotten password link. This is the web address that users can go
    # to if they forget the password for their WorkSpace.
    member forgot_password_link : ::String, "ForgotPasswordLink"

    # The login message. Specified as a key value pair, in which the key is
    # a locale and the value is the localized message for that locale. The
    # only key supported is `en_US`. The HTML tags supported include the
    # following: `a, b, blockquote, br, cite, code, dd, dl, dt, div, em, i,
    # li, ol, p, pre, q, small, span, strike, strong, sub, sup, u, ul`.
    member login_message : ::Hash(::String, ::String), "LoginMessage"

    define_shape_methods
  end

  # Describes the default values that are used to create WorkSpaces. For
  # more information, see [Update Directory Details for Your
  # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/update-directory-details.html).
  class DefaultWorkspaceCreationProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether to automatically assign an Elastic public IP address
    # to WorkSpaces in this directory by default. If enabled, the Elastic
    # public IP address allows outbound internet access from your WorkSpaces
    # when you’re using an internet gateway in the Amazon VPC in which
    # your WorkSpaces are located. If you're using a Network Address
    # Translation (NAT) gateway for outbound internet access from your VPC,
    # or if your WorkSpaces are in public subnets and you manually assign
    # them Elastic IP addresses, you should disable this setting. This
    # setting applies to new WorkSpaces that you launch or to existing
    # WorkSpaces that you rebuild. For more information, see [Configure a
    # VPC for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/amazon-workspaces-vpc.html).
    member enable_internet_access : ::Bool, "EnableInternetAccess"

    # The organizational unit (OU) in the directory for the WorkSpace
    # machine accounts.
    member default_ou : ::String, "DefaultOu"

    # The identifier of the default security group to apply to WorkSpaces
    # when they are created. For more information, see [Security Groups for
    # Your
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/amazon-workspaces-security-groups.html).
    member custom_security_group_id : ::String, "CustomSecurityGroupId"

    # Specifies whether WorkSpace users are local administrators on their
    # WorkSpaces.
    member user_enabled_as_local_administrator : ::Bool, "UserEnabledAsLocalAdministrator"

    # Specifies whether maintenance mode is enabled for WorkSpaces. For more
    # information, see [WorkSpace
    # Maintenance](https://docs.aws.amazon.com/workspaces/latest/adminguide/workspace-maintenance.html).
    member enable_maintenance_mode : ::Bool, "EnableMaintenanceMode"

    # Indicates the IAM role ARN of the instance.
    member instance_iam_role_arn : ::String, "InstanceIamRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DeletableCertificateBasedAuthProperty, DeletableCertificateBasedAuthProperty,
    {CertificateBasedAuthPropertiesCertificateAuthorityArn, "CERTIFICATE_BASED_AUTH_PROPERTIES_CERTIFICATE_AUTHORITY_ARN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DeletableIamProperty, DeletableIamProperty,
    {WorkspaceIamRoleArn, "WORKSPACE_IAM_ROLE_ARN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DeletableSamlProperty, DeletableSamlProperty,
    {SamlPropertiesUserAccessUrl, "SAML_PROPERTIES_USER_ACCESS_URL", ""},
    {SamlPropertiesRelayStateParameterName, "SAML_PROPERTIES_RELAY_STATE_PARAMETER_NAME", ""},
  )

  class DeleteAccountLinkInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the account link.
    member link_id : ::String, "LinkId", required: true

    # A string of up to 64 ASCII characters that Amazon WorkSpaces uses to
    # ensure idempotent creation.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class DeleteAccountLinkInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the account link.
    member account_link : AWS::WorkSpaces::AccountLink, "AccountLink"

    define_shape_methods
  end

  class DeleteAgentEnforcedPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the policy.
    member policy_id : ::String, "PolicyId", required: true

    define_shape_methods
  end

  class DeleteAgentEnforcedPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAgenticContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the context.
    member agentic_context_id : ::String, "AgenticContextId", required: true

    define_shape_methods
  end

  class DeleteAgenticContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteAgenticPersonaConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the persona configuration.
    member agentic_persona_configuration_id : ::String, "AgenticPersonaConfigurationId", required: true

    define_shape_methods
  end

  class DeleteAgenticPersonaConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteClientBrandingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier of the WorkSpace for which you want to delete
    # client branding.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The device type for which you want to delete client branding.
    member platforms : ::Array((AWS::WorkSpaces::ClientDeviceType | ::String)), "Platforms", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::ClientDeviceType), required: true

    define_shape_methods
  end

  class DeleteClientBrandingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteConnectClientAddInRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the client add-in to delete.
    member add_in_id : ::String, "AddInId", required: true

    # **Required.**
    # The directory identifier for which the client add-in is configured.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class DeleteConnectClientAddInResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteConnectionAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connection alias to delete.
    member alias_id : ::String, "AliasId", required: true

    define_shape_methods
  end

  class DeleteConnectionAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteIpGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the IP access control group.
    member group_id : ::String, "GroupId", required: true

    define_shape_methods
  end

  class DeleteIpGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpaces resource. The supported resource
    # types are WorkSpaces, registered directories, images, custom bundles,
    # IP access control groups, connection aliases, agentic persona
    # configurations, agentic contexts (Markdown content files for agents),
    # WorkSpace-enforced policies, and agent-enforced policies.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class DeleteTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteWorkspaceBundleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the bundle.
    member bundle_id : ::String, "BundleId"

    define_shape_methods
  end

  class DeleteWorkspaceBundleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteWorkspaceEnforcedPolicyRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the policy.
    member policy_id : ::String, "PolicyId", required: true

    define_shape_methods
  end

  class DeleteWorkspaceEnforcedPolicyResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteWorkspaceImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the image.
    member image_id : ::String, "ImageId", required: true

    define_shape_methods
  end

  class DeleteWorkspaceImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeployWorkspaceApplicationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # Indicates whether the force flag is applied for the specified
    # WorkSpace. When the force flag is enabled, it allows previously failed
    # deployments to be retried.
    member force : ::Bool, "Force"

    define_shape_methods
  end

  class DeployWorkspaceApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of deployed associations and information about them.
    member deployment : AWS::WorkSpaces::WorkSpaceApplicationDeployment, "Deployment"

    define_shape_methods
  end

  class DeregisterWorkspaceDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory. If any WorkSpaces are registered to
    # this directory, you must remove them before you deregister the
    # directory, or you will receive an OperationNotSupportedException
    # error.
    member directory_id : ::String, "DirectoryId", required: true

    define_shape_methods
  end

  class DeregisterWorkspaceDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeAccountModificationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAccountModificationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of modifications to the configuration of BYOL.
    member account_modifications : ::Array(AWS::WorkSpaces::AccountModification), "AccountModifications"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeAccountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of BYOL (whether BYOL is enabled or disabled).
    member dedicated_tenancy_support : (AWS::WorkSpaces::DedicatedTenancySupportResultEnum | ::String), "DedicatedTenancySupport", converter: AWS::WorkSpaces::Converters::DedicatedTenancySupportResultEnum

    # The IP address range, specified as an IPv4 CIDR block, used for the
    # management network interface.
    #
    # The management network interface is connected to a secure Amazon
    # WorkSpaces management network. It is used for interactive streaming of
    # the WorkSpace desktop to Amazon WorkSpaces clients, and to allow
    # Amazon WorkSpaces to manage the WorkSpace.
    member dedicated_tenancy_management_cidr_range : ::String, "DedicatedTenancyManagementCidrRange"

    # The type of linked account.
    member dedicated_tenancy_account_type : (AWS::WorkSpaces::DedicatedTenancyAccountType | ::String), "DedicatedTenancyAccountType", converter: AWS::WorkSpaces::Converters::DedicatedTenancyAccountType

    # The text message to describe the status of BYOL.
    member message : ::String, "Message"

    define_shape_methods
  end

  class DescribeApplicationAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of associations to return.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The identifier of the specified application.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The resource type of the associated resources.
    member associated_resource_types : ::Array((AWS::WorkSpaces::ApplicationAssociatedResourceType | ::String)), "AssociatedResourceTypes", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::ApplicationAssociatedResourceType), required: true

    define_shape_methods
  end

  class DescribeApplicationAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of associations and information about them.
    member associations : ::Array(AWS::WorkSpaces::ApplicationResourceAssociation), "Associations"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeApplicationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of one or more applications.
    member application_ids : ::Array(::String), "ApplicationIds"

    # The compute types supported by the applications.
    member compute_type_names : ::Array((AWS::WorkSpaces::Compute | ::String)), "ComputeTypeNames", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::Compute)

    # The license availability for the applications.
    member license_type : (AWS::WorkSpaces::WorkSpaceApplicationLicenseType | ::String), "LicenseType", converter: AWS::WorkSpaces::Converters::WorkSpaceApplicationLicenseType

    # The operating systems supported by the applications.
    member operating_system_names : ::Array((AWS::WorkSpaces::OperatingSystemName | ::String)), "OperatingSystemNames", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::OperatingSystemName)

    # The owner of the applications.
    member owner : ::String, "Owner"

    # The maximum number of applications to return.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeApplicationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of information about the specified applications.
    member applications : ::Array(AWS::WorkSpaces::WorkSpaceApplication), "Applications"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeBundleAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the bundle.
    member bundle_id : ::String, "BundleId", required: true

    # **Required.**
    # The resource types of the associated resource.
    member associated_resource_types : ::Array((AWS::WorkSpaces::BundleAssociatedResourceType | ::String)), "AssociatedResourceTypes", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::BundleAssociatedResourceType), required: true

    define_shape_methods
  end

  class DescribeBundleAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of information about the specified associations.
    member associations : ::Array(AWS::WorkSpaces::BundleResourceAssociation), "Associations"

    define_shape_methods
  end

  class DescribeClientBrandingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier of the WorkSpace for which you want to view
    # client branding information.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class DescribeClientBrandingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The branding information for Windows devices.
    member device_type_windows : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeWindows"

    # The branding information for macOS devices.
    member device_type_osx : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeOsx"

    # The branding information for Android devices.
    member device_type_android : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeAndroid"

    # The branding information for iOS devices.
    member device_type_ios : AWS::WorkSpaces::IosClientBrandingAttributes, "DeviceTypeIos"

    # The branding information for Linux devices.
    member device_type_linux : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeLinux"

    # The branding information for Web access.
    member device_type_web : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeWeb"

    define_shape_methods
  end

  class DescribeClientPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource identifier, in the form of directory IDs.
    member resource_ids : ::Array(::String), "ResourceIds", required: true

    define_shape_methods
  end

  class DescribeClientPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the specified Amazon WorkSpaces clients.
    member client_properties_list : ::Array(AWS::WorkSpaces::ClientPropertiesResult), "ClientPropertiesList"

    define_shape_methods
  end

  class DescribeConnectClientAddInsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier for which the client add-in is configured.
    member resource_id : ::String, "ResourceId", required: true

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeConnectClientAddInsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about client add-ins.
    member add_ins : ::Array(AWS::WorkSpaces::ConnectClientAddIn), "AddIns"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConnectionAliasPermissionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connection alias.
    member alias_id : ::String, "AliasId", required: true

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeConnectionAliasPermissionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the connection alias.
    member alias_id : ::String, "AliasId"

    # The permissions associated with a connection alias.
    member connection_alias_permissions : ::Array(AWS::WorkSpaces::ConnectionAliasPermission), "ConnectionAliasPermissions"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConnectionAliasesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of the connection aliases to describe.
    member alias_ids : ::Array(::String), "AliasIds"

    # The identifier of the directory associated with the connection alias.
    member resource_id : ::String, "ResourceId"

    # The maximum number of connection aliases to return.
    member limit : ::Int32, "Limit"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConnectionAliasesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the specified connection aliases.
    member connection_aliases : ::Array(AWS::WorkSpaces::ConnectionAlias), "ConnectionAliases"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeCustomWorkspaceImageImportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace image.
    member image_id : ::String, "ImageId", required: true

    define_shape_methods
  end

  class DescribeCustomWorkspaceImageImportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpace image.
    member image_id : ::String, "ImageId"

    # The infrastructure configuration ARN that specifies how the WorkSpace
    # image is built.
    member infrastructure_configuration_arn : ::String, "InfrastructureConfigurationArn"

    # The state of the WorkSpace image.
    member state : (AWS::WorkSpaces::CustomWorkspaceImageImportState | ::String), "State", converter: AWS::WorkSpaces::Converters::CustomWorkspaceImageImportState

    # The state message of the WorkSpace image import workflow.
    member state_message : ::String, "StateMessage"

    # The estimated progress percentage of the WorkSpace image import
    # workflow.
    member progress_percentage : ::Int32, "ProgressPercentage"

    # The timestamp when the WorkSpace image import was created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the WorkSpace image import was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Describes the image import source.
    member image_source : AWS::WorkSpaces::ImageSourceIdentifier::Type, "ImageSource", converter: AWS::WorkSpaces::ImageSourceIdentifier

    # The image builder instance ID of the WorkSpace image.
    member image_builder_instance_id : ::String, "ImageBuilderInstanceId"

    # Describes in-depth details about the error. These details include the
    # possible causes of the error and troubleshooting information.
    member error_details : ::Array(AWS::WorkSpaces::CustomWorkspaceImageImportErrorDetails), "ErrorDetails"

    define_shape_methods
  end

  class DescribeImageAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the image.
    member image_id : ::String, "ImageId", required: true

    # **Required.**
    # The resource types of the associated resource.
    member associated_resource_types : ::Array((AWS::WorkSpaces::ImageAssociatedResourceType | ::String)), "AssociatedResourceTypes", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::ImageAssociatedResourceType), required: true

    define_shape_methods
  end

  class DescribeImageAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of information about the specified associations.
    member associations : ::Array(AWS::WorkSpaces::ImageResourceAssociation), "Associations"

    define_shape_methods
  end

  class DescribeIpGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of one or more IP access control groups.
    member group_ids : ::Array(::String), "GroupIds"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeIpGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the IP access control groups.
    member result : ::Array(AWS::WorkSpaces::WorkspacesIpGroup), "Result"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpaces resource. The supported resource
    # types are WorkSpaces, registered directories, images, custom bundles,
    # IP access control groups, connection aliases, agentic persona
    # configurations, agentic contexts (Markdown content files for agents),
    # WorkSpace-enforced policies, and agent-enforced policies.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class DescribeTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags.
    member tag_list : ::Array(AWS::WorkSpaces::Tag), "TagList"

    define_shape_methods
  end

  class DescribeWorkspaceAssociationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The resource types of the associated resources.
    member associated_resource_types : ::Array((AWS::WorkSpaces::WorkSpaceAssociatedResourceType | ::String)), "AssociatedResourceTypes", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::WorkSpaceAssociatedResourceType), required: true

    define_shape_methods
  end

  class DescribeWorkspaceAssociationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of information about the specified associations.
    member associations : ::Array(AWS::WorkSpaces::WorkspaceResourceAssociation), "Associations"

    define_shape_methods
  end

  class DescribeWorkspaceBundlesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of the bundles. You cannot combine this parameter with
    # any other filter.
    member bundle_ids : ::Array(::String), "BundleIds"

    # The owner of the bundles. You cannot combine this parameter with any
    # other filter.
    #
    # To describe the bundles provided by Amazon Web Services, specify
    # `AMAZON`. To describe the bundles that belong to your account, don't
    # specify a value.
    member owner : ::String, "Owner"

    # The token for the next set of results. (You received this token from a
    # previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspaceBundlesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the bundles.
    member bundles : ::Array(AWS::WorkSpaces::WorkspaceBundle), "Bundles"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return. This token is valid for
    # one day and must be used within that time frame.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes the filter conditions for the WorkSpaces to return.
  class DescribeWorkspaceDirectoriesFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the WorkSpaces to filter.
    member name : (AWS::WorkSpaces::DescribeWorkspaceDirectoriesFilterName | ::String), "Name", converter: AWS::WorkSpaces::Converters::DescribeWorkspaceDirectoriesFilterName, required: true

    # **Required.**
    # The values for filtering WorkSpaces
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DescribeWorkspaceDirectoriesFilterName, DescribeWorkspaceDirectoriesFilterName,
    {UserIdentityType, "USER_IDENTITY_TYPE", ""},
    {WorkspaceType, "WORKSPACE_TYPE", ""},
  )

  class DescribeWorkspaceDirectoriesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of the directories. If the value is null, all
    # directories are retrieved.
    member directory_ids : ::Array(::String), "DirectoryIds"

    # The names of the WorkSpace directories.
    member workspace_directory_names : ::Array(::String), "WorkspaceDirectoryNames"

    # The maximum number of directories to return.
    member limit : ::Int32, "Limit"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The filter condition for the WorkSpaces.
    member filters : ::Array(AWS::WorkSpaces::DescribeWorkspaceDirectoriesFilter), "Filters"

    define_shape_methods
  end

  class DescribeWorkspaceDirectoriesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the directories.
    member directories : ::Array(AWS::WorkSpaces::WorkspaceDirectory), "Directories"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspaceImagePermissionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the image.
    member image_id : ::String, "ImageId", required: true

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeWorkspaceImagePermissionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the image.
    member image_id : ::String, "ImageId"

    # The identifiers of the Amazon Web Services accounts that the image has
    # been shared with.
    member image_permissions : ::Array(AWS::WorkSpaces::ImagePermission), "ImagePermissions"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspaceImagesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the image.
    member image_ids : ::Array(::String), "ImageIds"

    # The type (owned or shared) of the image.
    member image_type : (AWS::WorkSpaces::ImageType | ::String), "ImageType", converter: AWS::WorkSpaces::Converters::ImageType

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeWorkspaceImagesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the images.
    member images : ::Array(AWS::WorkSpaces::WorkspaceImage), "Images"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspaceSnapshotsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    define_shape_methods
  end

  class DescribeWorkspaceSnapshotsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the snapshots that can be used to rebuild a
    # WorkSpace. These snapshots include the user volume.
    member rebuild_snapshots : ::Array(AWS::WorkSpaces::Snapshot), "RebuildSnapshots"

    # Information about the snapshots that can be used to restore a
    # WorkSpace. These snapshots include both the root volume and the user
    # volume.
    member restore_snapshots : ::Array(AWS::WorkSpaces::Snapshot), "RestoreSnapshots"

    define_shape_methods
  end

  class DescribeWorkspacesConnectionStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of the WorkSpaces. You can specify up to 25
    # WorkSpaces.
    member workspace_ids : ::Array(::String), "WorkspaceIds"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspacesConnectionStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the connection status of the WorkSpace.
    member workspaces_connection_status : ::Array(AWS::WorkSpaces::WorkspaceConnectionStatus), "WorkspacesConnectionStatus"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspacesPoolSessionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the pool.
    member pool_id : ::String, "PoolId", required: true

    # The identifier of the user.
    member user_id : ::String, "UserId"

    # The maximum size of each page of results. The default value is 20 and
    # the maximum value is 50.
    member limit : ::Int32, "Limit"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspacesPoolSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the pool sessions.
    member sessions : ::Array(AWS::WorkSpaces::WorkspacesPoolSession), "Sessions"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Describes the filter conditions for WorkSpaces Pools to return.
  class DescribeWorkspacesPoolsFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the pool to filter.
    member name : (AWS::WorkSpaces::DescribeWorkspacesPoolsFilterName | ::String), "Name", converter: AWS::WorkSpaces::Converters::DescribeWorkspacesPoolsFilterName, required: true

    # **Required.**
    # The values for filtering WorkSpaces Pools.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The operator values for filtering WorkSpaces Pools.
    member operator : (AWS::WorkSpaces::DescribeWorkspacesPoolsFilterOperator | ::String), "Operator", converter: AWS::WorkSpaces::Converters::DescribeWorkspacesPoolsFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DescribeWorkspacesPoolsFilterName, DescribeWorkspacesPoolsFilterName,
    {Poolname, "PoolName", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::DescribeWorkspacesPoolsFilterOperator, DescribeWorkspacesPoolsFilterOperator,
    {Equals, "EQUALS", ""},
    {Notequals, "NOTEQUALS", ""},
    {Contains, "CONTAINS", ""},
    {Notcontains, "NOTCONTAINS", ""},
  )

  class DescribeWorkspacesPoolsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpaces Pools.
    member pool_ids : ::Array(::String), "PoolIds"

    # The filter conditions for the WorkSpaces Pool to return.
    member filters : ::Array(AWS::WorkSpaces::DescribeWorkspacesPoolsFilter), "Filters"

    # The maximum number of items to return.
    member limit : ::Int32, "Limit"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspacesPoolsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpaces Pools.
    member workspaces_pools : ::Array(AWS::WorkSpaces::WorkspacesPool), "WorkspacesPools"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifiers of the WorkSpaces. You cannot combine this parameter
    # with any other filter.
    #
    # Because the CreateWorkspaces operation is asynchronous, the identifier
    # it returns is not immediately available. If you immediately call
    # DescribeWorkspaces with this identifier, no information is returned.
    member workspace_ids : ::Array(::String), "WorkspaceIds"

    # The identifier of the directory. In addition, you can optionally
    # specify a specific directory user (see `UserName`). You cannot combine
    # this parameter with any other filter.
    member directory_id : ::String, "DirectoryId"

    # The name of the directory user. You must specify this parameter with
    # `DirectoryId`.
    member user_name : ::String, "UserName"

    # The identifier of the bundle. All WorkSpaces that are created from
    # this bundle are retrieved. You cannot combine this parameter with any
    # other filter.
    member bundle_id : ::String, "BundleId"

    # The maximum number of items to return.
    member limit : ::Int32, "Limit"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    # The name of the user-decoupled WorkSpace.
    member workspace_name : ::String, "WorkspaceName"

    define_shape_methods
  end

  class DescribeWorkspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpaces.
    #
    # Because CreateWorkspaces is an asynchronous operation, some of the
    # returned information could be incomplete.
    member workspaces : ::Array(AWS::WorkSpaces::Workspace), "Workspaces"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DisassociateAccountModelsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifiers of the models to remove from your account's model
    # list.
    member model_ids : ::Array(::String), "ModelIds", required: true

    define_shape_methods
  end

  class DisassociateAccountModelsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateConnectionAliasRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connection alias to disassociate.
    member alias_id : ::String, "AliasId", required: true

    define_shape_methods
  end

  class DisassociateConnectionAliasResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateIpGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The identifiers of one or more IP access control groups.
    member group_ids : ::Array(::String), "GroupIds", required: true

    define_shape_methods
  end

  class DisassociateIpGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateWorkspaceAgenticConnectorsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifiers of the connectors to disassociate.
    member agentic_connector_ids : ::Array(::String), "AgenticConnectorIds", required: true

    define_shape_methods
  end

  class DisassociateWorkspaceAgenticConnectorsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateWorkspaceAgenticContextsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifiers of the contexts to disassociate.
    member agentic_context_ids : ::Array(::String), "AgenticContextIds", required: true

    define_shape_methods
  end

  class DisassociateWorkspaceAgenticContextsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateWorkspaceApplicationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifier of the application.
    member application_id : ::String, "ApplicationId", required: true

    define_shape_methods
  end

  class DisassociateWorkspaceApplicationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the targeted association.
    member association : AWS::WorkSpaces::WorkspaceResourceAssociation, "Association"

    define_shape_methods
  end

  class DisassociateWorkspaceModelsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The identifiers of the models to disassociate.
    member model_ids : ::Array(::String), "ModelIds", required: true

    define_shape_methods
  end

  class DisassociateWorkspaceModelsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::EndpointEncryptionMode, EndpointEncryptionMode,
    {StandardTls, "STANDARD_TLS", ""},
    {FipsValidated, "FIPS_VALIDATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::EnforcedPolicyErrorCode, EnforcedPolicyErrorCode,
    {PolicyApplyFailed, "POLICY_APPLY_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::EnforcedPolicySyncStatus, EnforcedPolicySyncStatus,
    {PendingUpdate, "PENDING_UPDATE", ""},
    {InSync, "IN_SYNC", ""},
    {Failed, "FAILED", ""},
  )

  # Describes in-depth details about the error. These details include the
  # possible causes of the error and troubleshooting information.
  class ErrorDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates the error code returned.
    member error_code : (AWS::WorkSpaces::WorkspaceImageErrorDetailCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::WorkspaceImageErrorDetailCode

    # The text of the error message related the error code.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Describes the standby WorkSpace that could not be created.
  class FailedCreateStandbyWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the standby WorkSpace that could not be created.
    member standby_workspace_request : AWS::WorkSpaces::StandbyWorkspace, "StandbyWorkspaceRequest"

    # The error code that is returned if the standby WorkSpace could not be
    # created.
    member error_code : ::String, "ErrorCode"

    # The text of the error message that is returned if the standby
    # WorkSpace could not be created.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Describes a WorkSpace that cannot be created.
  class FailedCreateWorkspaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpace.
    member workspace_request : AWS::WorkSpaces::WorkspaceRequest, "WorkspaceRequest"

    # The error code that is returned if the WorkSpace cannot be created.
    member error_code : ::String, "ErrorCode"

    # The text of the error message that is returned if the WorkSpace cannot
    # be created.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Describes a WorkSpace that could not be rebooted. (RebootWorkspaces),
  # rebuilt (RebuildWorkspaces), restored (RestoreWorkspace), terminated
  # (TerminateWorkspaces), started (StartWorkspaces), or stopped
  # (StopWorkspaces).
  class FailedWorkspaceChangeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId"

    # The error code that is returned if the WorkSpace cannot be rebooted.
    member error_code : ::String, "ErrorCode"

    # The text of the error message that is returned if the WorkSpace cannot
    # be rebooted.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class GetAccountLinkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the account to link.
    member link_id : ::String, "LinkId"

    # The identifier of the account link
    member linked_account_id : ::String, "LinkedAccountId"

    define_shape_methods
  end

  class GetAccountLinkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The account link of the account link to retrieve.
    member account_link : AWS::WorkSpaces::AccountLink, "AccountLink"

    define_shape_methods
  end

  class GetAgenticAccountSetupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetAgenticAccountSetupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic account setup.
    member agentic_account_setup : AWS::WorkSpaces::AgenticAccountSetup, "AgenticAccountSetup", required: true

    define_shape_methods
  end

  class GetAgenticContextRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the context.
    member agentic_context_id : ::String, "AgenticContextId", required: true

    define_shape_methods
  end

  class GetAgenticContextResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic context.
    member agentic_context : AWS::WorkSpaces::AgenticContext, "AgenticContext", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agentic_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgenticWorkspaceConfigurationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    define_shape_methods
  end

  class GetAgenticWorkspaceConfigurationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic configuration of the WorkSpace.
    member agentic_workspace_configuration : AWS::WorkSpaces::AgenticWorkspaceConfiguration, "AgenticWorkspaceConfiguration", required: true

    define_shape_methods
  end

  # Describes the Global Accelerator for directory
  class GlobalAcceleratorForDirectory
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Indicates if Global Accelerator for directory is enabled or disabled.
    member mode : (AWS::WorkSpaces::AGAModeForDirectoryEnum | ::String), "Mode", converter: AWS::WorkSpaces::Converters::AGAModeForDirectoryEnum, required: true

    # Indicates the preferred protocol for Global Accelerator.
    member preferred_protocol : (AWS::WorkSpaces::AGAPreferredProtocolForDirectory | ::String), "PreferredProtocol", converter: AWS::WorkSpaces::Converters::AGAPreferredProtocolForDirectory

    define_shape_methods
  end

  # Describes the Global Accelerator for WorkSpaces.
  class GlobalAcceleratorForWorkSpace
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Indicates if Global Accelerator for WorkSpaces is enabled, disabled,
    # or the same mode as the associated directory.
    member mode : (AWS::WorkSpaces::AGAModeForWorkSpaceEnum | ::String), "Mode", converter: AWS::WorkSpaces::Converters::AGAModeForWorkSpaceEnum, required: true

    # Indicates the preferred protocol for Global Accelerator.
    member preferred_protocol : (AWS::WorkSpaces::AGAPreferredProtocolForWorkSpace | ::String), "PreferredProtocol", converter: AWS::WorkSpaces::Converters::AGAPreferredProtocolForWorkSpace

    define_shape_methods
  end

  # Specifies the configurations of the identity center.
  class IDCConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the identity center instance.
    member instance_arn : ::String, "InstanceArn"

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationArn"

    define_shape_methods
  end

  # Describes the IAM role that a WorkSpace uses to obtain short-lived
  # credentials.
  class IamProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the IAM role that the WorkSpace assumes to obtain
    # short-lived credentials.
    member workspace_iam_role_arn : ::String, "WorkspaceIamRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ImageAssociatedResourceType, ImageAssociatedResourceType,
    {Application, "APPLICATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ImageComputeType, ImageComputeType,
    {Base, "BASE", ""},
    {GraphicsG4Dn, "GRAPHICS_G4DN", ""},
    {GraphicsG6, "GRAPHICS_G6", ""},
    {GraphicsG7, "GRAPHICS_G7", ""},
  )

  # Describes the Amazon Web Services accounts that have been granted
  # permission to use a shared image. For more information about sharing
  # images, see [Share or Unshare a Custom WorkSpaces
  # Image](https://docs.aws.amazon.com/workspaces/latest/adminguide/share-custom-image.html).
  class ImagePermission
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the Amazon Web Services account that an image has
    # been shared with.
    member shared_account_id : ::String, "SharedAccountId"

    define_shape_methods
  end

  # Describes the association between an application and an image resource.
  class ImageResourceAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the associated resource.
    member associated_resource_id : ::String, "AssociatedResourceId"

    # The resource type of the associated resources.
    member associated_resource_type : (AWS::WorkSpaces::ImageAssociatedResourceType | ::String), "AssociatedResourceType", converter: AWS::WorkSpaces::Converters::ImageAssociatedResourceType

    # The time the association is created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The time the association status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the image.
    member image_id : ::String, "ImageId"

    # The status of the image resource association.
    member state : (AWS::WorkSpaces::AssociationState | ::String), "State", converter: AWS::WorkSpaces::Converters::AssociationState

    # The reason the association deployment failed.
    member state_reason : AWS::WorkSpaces::AssociationStateReason, "StateReason"

    define_shape_methods
  end

  # Describes the image import source.
  module ImageSourceIdentifier
    module Readers
      define_variant_readers(
        {as_ec2_import_task_id, Variants::Ec2ImportTaskId, ::String},
        {as_image_build_version_arn, Variants::ImageBuildVersionArn, ::String},
        {as_ec2_image_id, Variants::Ec2ImageId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The EC2 import task ID to import the image from the Amazon EC2 VM
      # import process.
      class Ec2ImportTaskId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_ec2_import_task_id, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Ec2ImportTaskId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The ARN of the EC2 Image Builder image.
      class ImageBuildVersionArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_image_build_version_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("ImageBuildVersionArn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The identifier of the EC2 image.
      class Ec2ImageId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_ec2_image_id, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("Ec2ImageId")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Ec2ImportTaskId | Variants::ImageBuildVersionArn | Variants::Ec2ImageId | Unknown

    define_variant_factories(
      {ec2_import_task_id, Ec2ImportTaskId, ::String},
      {image_build_version_arn, ImageBuildVersionArn, ::String},
      {ec2_image_id, Ec2ImageId, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "Ec2ImportTaskId"      then Variants::Ec2ImportTaskId.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "ImageBuildVersionArn" then Variants::ImageBuildVersionArn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "Ec2ImageId"           then Variants::Ec2ImageId.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                             (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ImageSourceIdentifier", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ImageSourceIdentifier", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ImageType, ImageType,
    {Owned, "OWNED", ""},
    {Shared, "SHARED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ImageValidationMode, ImageValidationMode,
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
    {ServiceManaged, "SERVICE_MANAGED", ""},
  )

  class ImportClientBrandingRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier of the WorkSpace for which you want to import
    # client branding.
    member resource_id : ::String, "ResourceId", required: true

    # The branding information to import for Windows devices.
    member device_type_windows : AWS::WorkSpaces::DefaultImportClientBrandingAttributes, "DeviceTypeWindows"

    # The branding information to import for macOS devices.
    member device_type_osx : AWS::WorkSpaces::DefaultImportClientBrandingAttributes, "DeviceTypeOsx"

    # The branding information to import for Android devices.
    member device_type_android : AWS::WorkSpaces::DefaultImportClientBrandingAttributes, "DeviceTypeAndroid"

    # The branding information to import for iOS devices.
    member device_type_ios : AWS::WorkSpaces::IosImportClientBrandingAttributes, "DeviceTypeIos"

    # The branding information to import for Linux devices.
    member device_type_linux : AWS::WorkSpaces::DefaultImportClientBrandingAttributes, "DeviceTypeLinux"

    # The branding information to import for web access.
    member device_type_web : AWS::WorkSpaces::DefaultImportClientBrandingAttributes, "DeviceTypeWeb"

    define_shape_methods
  end

  class ImportClientBrandingResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The branding information configured for Windows devices.
    member device_type_windows : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeWindows"

    # The branding information configured for macOS devices.
    member device_type_osx : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeOsx"

    # The branding information configured for Android devices.
    member device_type_android : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeAndroid"

    # The branding information configured for iOS devices.
    member device_type_ios : AWS::WorkSpaces::IosClientBrandingAttributes, "DeviceTypeIos"

    # The branding information configured for Linux devices.
    member device_type_linux : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeLinux"

    # The branding information configured for web access.
    member device_type_web : AWS::WorkSpaces::DefaultClientBrandingAttributes, "DeviceTypeWeb"

    define_shape_methods
  end

  class ImportCustomWorkspaceImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the WorkSpace image.
    member image_name : ::String, "ImageName", required: true

    # **Required.**
    # The description of the WorkSpace image.
    member image_description : ::String, "ImageDescription", required: true

    # **Required.**
    # The supported compute type for the WorkSpace image.
    member compute_type : (AWS::WorkSpaces::ImageComputeType | ::String), "ComputeType", converter: AWS::WorkSpaces::Converters::ImageComputeType, required: true

    # **Required.**
    # The supported protocol for the WorkSpace image. Windows 11 does not
    # support PCOIP protocol.
    member protocol : (AWS::WorkSpaces::CustomImageProtocol | ::String), "Protocol", converter: AWS::WorkSpaces::Converters::CustomImageProtocol, required: true

    # **Required.**
    # The options for image import source.
    member image_source : AWS::WorkSpaces::ImageSourceIdentifier::Type, "ImageSource", converter: AWS::WorkSpaces::ImageSourceIdentifier, required: true

    # **Required.**
    # The infrastructure configuration ARN that specifies how the WorkSpace
    # image is built.
    member infrastructure_configuration_arn : ::String, "InfrastructureConfigurationArn", required: true

    # **Required.**
    # The platform for the WorkSpace image source.
    member platform : (AWS::WorkSpaces::Platform | ::String), "Platform", converter: AWS::WorkSpaces::Converters::Platform, required: true

    # **Required.**
    # The OS version for the WorkSpace image source.
    member os_version : (AWS::WorkSpaces::OSVersion | ::String), "OsVersion", converter: AWS::WorkSpaces::Converters::OSVersion, required: true

    # The resource tags. Each WorkSpaces resource can have a maximum of 50
    # tags.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    # The image validation mode for the WorkSpace image import.
    member image_validation_mode : (AWS::WorkSpaces::ImageValidationMode | ::String), "ImageValidationMode", converter: AWS::WorkSpaces::Converters::ImageValidationMode

    define_shape_methods
  end

  class ImportCustomWorkspaceImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpace image.
    member image_id : ::String, "ImageId"

    # The state of the WorkSpace image.
    member state : (AWS::WorkSpaces::CustomWorkspaceImageImportState | ::String), "State", converter: AWS::WorkSpaces::Converters::CustomWorkspaceImageImportState

    define_shape_methods
  end

  class ImportWorkspaceImageRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the EC2 image.
    member ec2_image_id : ::String, "Ec2ImageId", required: true

    # **Required.**
    # The ingestion process to be used when importing the image, depending
    # on which protocol you want to use for your BYOL Workspace image,
    # either PCoIP, WSP, or bring your own protocol (BYOP). To use DCV,
    # specify a value that ends in `_WSP`. To use PCoIP, specify a value
    # that does not end in `_WSP`. To use BYOP, specify a value that ends in
    # `_BYOP`.
    #
    # For non-GPU-enabled bundles (bundles other than Graphics or
    # GraphicsPro), specify `BYOL_REGULAR`, `BYOL_REGULAR_WSP`, or
    # `BYOL_REGULAR_BYOP`, depending on the protocol.
    #
    # **Note:**
    #
    # The `BYOL_REGULAR_BYOP` and `BYOL_GRAPHICS_G4DN_BYOP` values are only
    # supported by Amazon WorkSpaces Core. Contact your account team to be
    # allow-listed to use these values. For more information, see [Amazon
    # WorkSpaces Core](http://aws.amazon.com/workspaces/core/).
    member ingestion_process : (AWS::WorkSpaces::WorkspaceImageIngestionProcess | ::String), "IngestionProcess", converter: AWS::WorkSpaces::Converters::WorkspaceImageIngestionProcess, required: true

    # **Required.**
    # The name of the WorkSpace image.
    member image_name : ::String, "ImageName", required: true

    # **Required.**
    # The description of the WorkSpace image.
    member image_description : ::String, "ImageDescription", required: true

    # The tags. Each WorkSpaces resource can have a maximum of 50 tags.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    # If specified, the version of Microsoft Office to subscribe to. Valid
    # only for Windows 10 and 11 BYOL images. For more information about
    # subscribing to Office for BYOL images, see [Bring Your Own Windows
    # Desktop
    # Licenses](https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html).
    #
    # **Note:**
    #
    # - Although this parameter is an array, only one item is allowed at
    #   this time.
    # - During the image import process, non-GPU DCV (formerly WSP)
    #   WorkSpaces with Windows 11 support only `Microsoft_Office_2019`. GPU
    #   DCV (formerly WSP) WorkSpaces with Windows 11 do not support Office
    #   installation.
    member applications : ::Array((AWS::WorkSpaces::Application | ::String)), "Applications", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::Application)

    define_shape_methods
  end

  class ImportWorkspaceImageResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpace image.
    member image_id : ::String, "ImageId"

    define_shape_methods
  end

  struct IncompatibleApplicationsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The specified application is not compatible with the resource.
  class IncompatibleApplicationsException < ServiceError
    cbor_error IncompatibleApplicationsExceptionPayload
  end

  # Describes the applications that differ between a snapshot and the
  # WorkSpace as it is now.
  class InstalledApplicationsDifference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The applications that were installed when the snapshot was taken and
    # aren't installed on the WorkSpace now. Restoring the snapshot restores
    # the files of these applications, but it doesn't update the WorkSpaces
    # application metadata. Associate and deploy each application again
    # before you use it.
    member removed_applications : ::Array(AWS::WorkSpaces::WorkSpaceApplicationSummary), "RemovedApplications"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected server error occurred. Retry your request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::InternetFallbackProtocol, InternetFallbackProtocol,
    {Pcoip, "PCOIP", ""},
  )

  struct InvalidParameterCombinationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The exception error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Two or more of the selected parameter values cannot be used together.
  class InvalidParameterCombinationException < ServiceError
    cbor_error InvalidParameterCombinationExceptionPayload, message: message
  end

  struct InvalidParameterValuesExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The exception error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # One or more parameter values are not valid.
  class InvalidParameterValuesException < ServiceError
    cbor_error InvalidParameterValuesExceptionPayload, message: message
  end

  struct InvalidResourceStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The state of the resource is not valid for this operation.
  class InvalidResourceStateException < ServiceError
    cbor_error InvalidResourceStateExceptionPayload, message: message
  end

  # The client branding attributes for iOS device types. These attributes
  # are displayed on the iOS client login screen only.
  #
  # **Important:**
  #
  # Client branding attributes are public facing. Ensure you do not include
  # sensitive information.
  class IosClientBrandingAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The logo. This is the standard-resolution display that has a 1:1 pixel
    # density (or @1x), where one pixel is equal to one point. The only
    # image format accepted is a binary data object that is converted from a
    # `.png` file.
    member logo_url : ::String, "LogoUrl"

    # The @2x version of the logo. This is the higher resolution display
    # that offers a scale factor of 2.0 (or @2x). The only image format
    # accepted is a binary data object that is converted from a `.png` file.
    #
    # **Note:**
    #
    # For more information about iOS image size and resolution, see [Image
    # Size and
    # Resolution](https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/image-size-and-resolution/)
    # in the *Apple Human Interface Guidelines*.
    member logo2x_url : ::String, "Logo2xUrl"

    # The @3x version of the logo. This is the higher resolution display
    # that offers a scale factor of 3.0 (or @3x).The only image format
    # accepted is a binary data object that is converted from a `.png` file.
    #
    # **Note:**
    #
    # For more information about iOS image size and resolution, see [Image
    # Size and
    # Resolution](https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/image-size-and-resolution/)
    # in the *Apple Human Interface Guidelines*.
    member logo3x_url : ::String, "Logo3xUrl"

    # The support email. The company's customer support email address.
    #
    # **Note:**
    #
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive. You can specify one parameter for
    #   each platform type, but not both.
    # - The default email is `workspaces-feedback@amazon.com`.
    member support_email : ::String, "SupportEmail"

    # The support link. The link for the company's customer support page for
    # their WorkSpace.
    #
    # **Note:**
    #
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive. You can specify one parameter for
    #   each platform type, but not both.
    # - The default support link is `workspaces-feedback@amazon.com`.
    member support_link : ::String, "SupportLink"

    # The forgotten password link. This is the web address that users can go
    # to if they forget the password for their WorkSpace.
    member forgot_password_link : ::String, "ForgotPasswordLink"

    # The login message. Specified as a key value pair, in which the key is
    # a locale and the value is the localized message for that locale. The
    # only key supported is `en_US`. The HTML tags supported include the
    # following: `a, b, blockquote, br, cite, code, dd, dl, dt, div, em, i,
    # li, ol, p, pre, q, small, span, strike, strong, sub, sup, u, ul`.
    member login_message : ::Hash(::String, ::String), "LoginMessage"

    define_shape_methods
  end

  # The client branding attributes to import for iOS device types. These
  # attributes are displayed on the iOS client login screen.
  #
  # **Important:**
  #
  # Client branding attributes are public facing. Ensure you do not include
  # sensitive information.
  class IosImportClientBrandingAttributes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The logo. This is the standard-resolution display that has a 1:1 pixel
    # density (or @1x), where one pixel is equal to one point. The only
    # image format accepted is a binary data object that is converted from a
    # `.png` file.
    member logo : ::Bytes, "Logo", converter: AWS::JSON::Base64Converter

    # The @2x version of the logo. This is the higher resolution display
    # that offers a scale factor of 2.0 (or @2x). The only image format
    # accepted is a binary data object that is converted from a `.png` file.
    #
    # **Note:**
    #
    # For more information about iOS image size and resolution, see [Image
    # Size and
    # Resolution](https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/image-size-and-resolution/)
    # in the *Apple Human Interface Guidelines*.
    member logo2x : ::Bytes, "Logo2x", converter: AWS::JSON::Base64Converter

    # The @3x version of the logo. This is the higher resolution display
    # that offers a scale factor of 3.0 (or @3x). The only image format
    # accepted is a binary data object that is converted from a `.png` file.
    #
    # **Note:**
    #
    # For more information about iOS image size and resolution, see [Image
    # Size and
    # Resolution](https://developer.apple.com/design/human-interface-guidelines/ios/icons-and-images/image-size-and-resolution/)
    # in the *Apple Human Interface Guidelines*.
    member logo3x : ::Bytes, "Logo3x", converter: AWS::JSON::Base64Converter

    # The support email. The company's customer support email address.
    #
    # **Note:**
    #
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive. You can specify one parameter for
    #   each platform type, but not both.
    # - The default email is `workspaces-feedback@amazon.com`.
    member support_email : ::String, "SupportEmail"

    # The support link. The link for the company's customer support page for
    # their WorkSpace.
    #
    # **Note:**
    #
    # - In each platform type, the `SupportEmail` and `SupportLink`
    #   parameters are mutually exclusive. You can specify one parameter for
    #   each platform type, but not both.
    # - The default support link is `workspaces-feedback@amazon.com`.
    member support_link : ::String, "SupportLink"

    # The forgotten password link. This is the web address that users can go
    # to if they forget the password for their WorkSpace.
    member forgot_password_link : ::String, "ForgotPasswordLink"

    # The login message. Specified as a key value pair, in which the key is
    # a locale and the value is the localized message for that locale. The
    # only key supported is `en_US`. The HTML tags supported include the
    # following: `a, b, blockquote, br, cite, code, dd, dl, dt, div, em, i,
    # li, ol, p, pre, q, small, span, strike, strong, sub, sup, u, ul`.
    member login_message : ::Hash(::String, ::String), "LoginMessage"

    define_shape_methods
  end

  # Describes a rule for an IP access control group.
  class IpRuleItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IP address range, in CIDR notation.
    member ip_rule : ::String, "ipRule"

    # The description.
    member rule_desc : ::String, "ruleDesc"

    define_shape_methods
  end

  class ListAccountLinksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Filters the account based on their link status.
    member link_status_filter : ::Array((AWS::WorkSpaces::AccountLinkStatusEnum | ::String)), "LinkStatusFilter", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::AccountLinkStatusEnum)

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    # The maximum number of accounts to return.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAccountLinksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the account links.
    member account_links : ::Array(AWS::WorkSpaces::AccountLink), "AccountLinks"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountModelsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of items to return. Valid range: 1–100.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAccountModelsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The models.
    member models : ::Array(AWS::WorkSpaces::AccountModel), "Models", required: true

    # The token to use to retrieve the next page of results, or null if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgentEnforcedPoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you specify this field, the operation returns only policies with
    # this owner: `SELF` or `AMAZON`. Omit it to return both.
    member owner : (AWS::WorkSpaces::ResourceOwnerType | ::String), "Owner", converter: AWS::WorkSpaces::Converters::ResourceOwnerType

    # The maximum number of items to return. Valid range: 1–100.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgentEnforcedPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The policy summaries.
    member policy_summaries : ::Array(AWS::WorkSpaces::AgentEnforcedPolicyListSummary), "PolicySummaries", required: true

    # The token to use to retrieve the next page of results, or null if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgenticConnectorsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you specify this field, the operation returns only connectors with
    # this activation status. Omit it to return connectors in every status.
    member activation_status : (AWS::WorkSpaces::AgenticConnectorActivationStatus | ::String), "ActivationStatus", converter: AWS::WorkSpaces::Converters::AgenticConnectorActivationStatus

    # The maximum number of items to return. Valid range: 1–25. The
    # default is 25.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgenticConnectorsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic connector summaries.
    member agentic_connector_summaries : ::Array(AWS::WorkSpaces::AgenticConnectorSummary), "AgenticConnectorSummaries", required: true

    # The token to use to retrieve the next page of results, or null if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgenticContextsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you specify this field, the operation returns only contexts of this
    # type. Omit it to return contexts of every type. When you filter by
    # type, a page can contain fewer than `MaxResults` items, or none, even
    # when more results are available. Continue to call the operation until
    # the response doesn't include a `NextToken`.
    member context_type : (AWS::WorkSpaces::AgenticContextType | ::String), "ContextType", converter: AWS::WorkSpaces::Converters::AgenticContextType

    # The maximum number of items to return. Valid range: 1–100.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgenticContextsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic context summaries.
    member agentic_context_summaries : ::Array(AWS::WorkSpaces::AgenticContextSummary), "AgenticContextSummaries", required: true

    # The token to use to retrieve the next page of results, or null if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgenticPersonaConfigurationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of items to return. Valid range: 1–100.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAgenticPersonaConfigurationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic persona configuration summaries.
    member agentic_persona_configuration_summaries : ::Array(AWS::WorkSpaces::AgenticPersonaConfigurationSummary), "AgenticPersonaConfigurationSummaries", required: true

    # The token to use to retrieve the next page of results, or null if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAvailableManagementCidrRangesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The IP address range to search. Specify an IP address range that is
    # compatible with your network and in CIDR notation (that is, specify
    # the range as an IPv4 CIDR block).
    member management_cidr_range_constraint : ::String, "ManagementCidrRangeConstraint", required: true

    # The maximum number of items to return.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAvailableManagementCidrRangesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of available IP address ranges, specified as IPv4 CIDR
    # blocks.
    member management_cidr_ranges : ::Array(::String), "ManagementCidrRanges"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSupportedModelsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of items to return. Valid range: 1–100.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSupportedModelsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The model summaries.
    member model_summaries : ::Array(AWS::WorkSpaces::ModelSummary), "ModelSummaries", required: true

    # The token to use to retrieve the next page of results, or null if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkspaceEnforcedPoliciesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If you specify this field, the operation returns only policies with
    # this owner: `SELF` or `AMAZON`. Omit it to return both.
    member owner : (AWS::WorkSpaces::ResourceOwnerType | ::String), "Owner", converter: AWS::WorkSpaces::Converters::ResourceOwnerType

    # The maximum number of items to return. Valid range: 1–100.
    member max_results : ::Int32, "MaxResults"

    # If you received a `NextToken` from a previous call that was paginated,
    # provide this token to receive the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkspaceEnforcedPoliciesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The policy summaries.
    member policy_summaries : ::Array(AWS::WorkSpaces::WorkspaceEnforcedPolicyListSummary), "PolicySummaries", required: true

    # The token to use to retrieve the next page of results, or null if
    # there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::LogUploadEnum, LogUploadEnum,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies the configurations of the Microsoft Entra.
  class MicrosoftEntraConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the tenant.
    member tenant_id : ::String, "TenantId"

    # The Amazon Resource Name (ARN) of the application config.
    member application_config_secret_arn : ::String, "ApplicationConfigSecretArn"

    define_shape_methods
  end

  class MigrateWorkspaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace to migrate from.
    member source_workspace_id : ::String, "SourceWorkspaceId", required: true

    # **Required.**
    # The identifier of the target bundle type to migrate the WorkSpace to.
    member bundle_id : ::String, "BundleId", required: true

    define_shape_methods
  end

  class MigrateWorkspaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The original identifier of the WorkSpace that is being migrated.
    member source_workspace_id : ::String, "SourceWorkspaceId"

    # The new identifier of the WorkSpace that is being migrated. If the
    # migration does not succeed, the target WorkSpace ID will not be used,
    # and the WorkSpace will still have the original WorkSpace ID.
    member target_workspace_id : ::String, "TargetWorkspaceId"

    define_shape_methods
  end

  # Describes a model from the supported model catalog.
  class Model
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the model.
    member model_id : ::String, "ModelId", required: true

    # **Required.**
    # The name of the model.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Describes a model that the service couldn't return.
  class ModelError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the model.
    member model_id : ::String, "ModelId", required: true

    # **Required.**
    # The reason that the service couldn't return the item. `NOT_FOUND`
    # indicates that the item doesn't exist or isn't available to your
    # account.
    member error_code : (AWS::WorkSpaces::ModelErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::ModelErrorCode, required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ModelErrorCode, ModelErrorCode,
    {NotFound, "NOT_FOUND", ""},
  )

  # Summary information about a model in the supported model catalog.
  class ModelSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the model.
    member model_id : ::String, "ModelId", required: true

    # **Required.**
    # The name of the model.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ModificationResourceEnum, ModificationResourceEnum,
    {RootVolume, "ROOT_VOLUME", ""},
    {UserVolume, "USER_VOLUME", ""},
    {ComputeType, "COMPUTE_TYPE", ""},
    {Protocol, "PROTOCOL", ""},
    {NestedVirtualization, "NESTED_VIRTUALIZATION", ""},
  )

  # Describes a WorkSpace modification.
  class ModificationState
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The WorkSpace property being modified.
    member resource : (AWS::WorkSpaces::ModificationResourceEnum | ::String), "Resource", converter: AWS::WorkSpaces::Converters::ModificationResourceEnum

    # The modification state.
    member state : (AWS::WorkSpaces::ModificationStateEnum | ::String), "State", converter: AWS::WorkSpaces::Converters::ModificationStateEnum

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ModificationStateEnum, ModificationStateEnum,
    {UpdateInitiated, "UPDATE_INITIATED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  class ModifyAccountRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of BYOL.
    member dedicated_tenancy_support : (AWS::WorkSpaces::DedicatedTenancySupportEnum | ::String), "DedicatedTenancySupport", converter: AWS::WorkSpaces::Converters::DedicatedTenancySupportEnum

    # The IP address range, specified as an IPv4 CIDR block, for the
    # management network interface. Specify an IP address range that is
    # compatible with your network and in CIDR notation (that is, specify
    # the range as an IPv4 CIDR block). The CIDR block size must be /16 (for
    # example, 203.0.113.25/16). It must also be specified as available by
    # the `ListAvailableManagementCidrRanges` operation.
    member dedicated_tenancy_management_cidr_range : ::String, "DedicatedTenancyManagementCidrRange"

    define_shape_methods
  end

  class ModifyAccountResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The text message to describe the status of BYOL modification.
    member message : ::String, "Message"

    define_shape_methods
  end

  class ModifyCertificateBasedAuthPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource identifiers, in the form of directory IDs.
    member resource_id : ::String, "ResourceId", required: true

    # The properties of the certificate-based authentication.
    member certificate_based_auth_properties : AWS::WorkSpaces::CertificateBasedAuthProperties, "CertificateBasedAuthProperties"

    # The properties of the certificate-based authentication you want to
    # delete.
    member properties_to_delete : ::Array((AWS::WorkSpaces::DeletableCertificateBasedAuthProperty | ::String)), "PropertiesToDelete", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::DeletableCertificateBasedAuthProperty)

    define_shape_methods
  end

  class ModifyCertificateBasedAuthPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifyClientPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource identifiers, in the form of directory IDs.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # Information about the Amazon WorkSpaces client.
    member client_properties : AWS::WorkSpaces::ClientProperties, "ClientProperties", required: true

    define_shape_methods
  end

  class ModifyClientPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifyEndpointEncryptionModeRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The encryption mode used for endpoint connections when streaming to
    # WorkSpaces Personal or WorkSpace Pools.
    member endpoint_encryption_mode : (AWS::WorkSpaces::EndpointEncryptionMode | ::String), "EndpointEncryptionMode", converter: AWS::WorkSpaces::Converters::EndpointEncryptionMode, required: true

    define_shape_methods
  end

  class ModifyEndpointEncryptionModeResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifySamlPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The directory identifier for which you want to configure SAML
    # properties.
    member resource_id : ::String, "ResourceId", required: true

    # The properties for configuring SAML 2.0 authentication.
    member saml_properties : AWS::WorkSpaces::SamlProperties, "SamlProperties"

    # The SAML properties to delete as part of your request.
    #
    # Specify one of the following options:
    #
    # - `SAML_PROPERTIES_USER_ACCESS_URL` to delete the user access URL.
    # - `SAML_PROPERTIES_RELAY_STATE_PARAMETER_NAME` to delete the relay
    #   state parameter name.
    member properties_to_delete : ::Array((AWS::WorkSpaces::DeletableSamlProperty | ::String)), "PropertiesToDelete", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::DeletableSamlProperty)

    define_shape_methods
  end

  class ModifySamlPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifySelfservicePermissionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The permissions to enable or disable self-service capabilities.
    member selfservice_permissions : AWS::WorkSpaces::SelfservicePermissions, "SelfservicePermissions", required: true

    define_shape_methods
  end

  class ModifySelfservicePermissionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifyStreamingPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the resource.
    member resource_id : ::String, "ResourceId", required: true

    # The streaming properties to configure.
    member streaming_properties : AWS::WorkSpaces::StreamingProperties, "StreamingProperties"

    define_shape_methods
  end

  class ModifyStreamingPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifyWorkspaceAccessPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The device types and operating systems to enable or disable for
    # access.
    member workspace_access_properties : AWS::WorkSpaces::WorkspaceAccessProperties, "WorkspaceAccessProperties", required: true

    define_shape_methods
  end

  class ModifyWorkspaceAccessPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifyWorkspaceCreationPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the directory.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The default properties for creating WorkSpaces.
    member workspace_creation_properties : AWS::WorkSpaces::WorkspaceCreationProperties, "WorkspaceCreationProperties", required: true

    define_shape_methods
  end

  class ModifyWorkspaceCreationPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifyWorkspaceIamPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace or of the WorkSpace directory.
    member resource_id : ::String, "ResourceId", required: true

    # The ARN of the IAM role to associate. Omit this member when you are
    # removing the role with `PropertiesToDelete`.
    member workspace_iam_role_arn : ::String, "WorkspaceIamRoleArn"

    # The IAM properties to remove.
    member properties_to_delete : ::Array((AWS::WorkSpaces::DeletableIamProperty | ::String)), "PropertiesToDelete", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::DeletableIamProperty)

    define_shape_methods
  end

  class ModifyWorkspaceIamPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifyWorkspacePropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # The properties of the WorkSpace.
    member workspace_properties : AWS::WorkSpaces::WorkspaceProperties, "WorkspaceProperties"

    # Indicates the data replication status.
    member data_replication : (AWS::WorkSpaces::DataReplication | ::String), "DataReplication", converter: AWS::WorkSpaces::Converters::DataReplication

    define_shape_methods
  end

  class ModifyWorkspacePropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class ModifyWorkspaceStateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # **Required.**
    # The WorkSpace state.
    member workspace_state : (AWS::WorkSpaces::TargetWorkspaceState | ::String), "WorkspaceState", converter: AWS::WorkSpaces::Converters::TargetWorkspaceState, required: true

    define_shape_methods
  end

  class ModifyWorkspaceStateResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Describes the network details of a WorkSpaces Pool.
  class NetworkAccessConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The private IP address of the elastic network interface that is
    # attached to instances in your VPC.
    member eni_private_ip_address : ::String, "EniPrivateIpAddress"

    # The resource identifier of the elastic network interface that is
    # attached to instances in your VPC. All network interfaces have the
    # eni-xxxxxxxx resource identifier.
    member eni_id : ::String, "EniId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::OSVersion, OSVersion,
    {Windows10, "Windows_10", ""},
    {Windows11, "Windows_11", ""},
  )

  # The operating system that the image is running.
  class OperatingSystem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The operating system.
    member type_ : (AWS::WorkSpaces::OperatingSystemType | ::String), "Type", converter: AWS::WorkSpaces::Converters::OperatingSystemType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::OperatingSystemName, OperatingSystemName,
    {AmazonLinux2, "AMAZON_LINUX_2", ""},
    {Ubuntu1804, "UBUNTU_18_04", ""},
    {Ubuntu2004, "UBUNTU_20_04", ""},
    {Ubuntu2204, "UBUNTU_22_04", ""},
    {Unknown, "UNKNOWN", ""},
    {Windows10, "WINDOWS_10", ""},
    {Windows11, "WINDOWS_11", ""},
    {Windows7, "WINDOWS_7", ""},
    {WindowsServer2016, "WINDOWS_SERVER_2016", ""},
    {WindowsServer2019, "WINDOWS_SERVER_2019", ""},
    {WindowsServer2022, "WINDOWS_SERVER_2022", ""},
    {WindowsServer2025, "WINDOWS_SERVER_2025", ""},
    {Rhel8, "RHEL_8", ""},
    {Rocky8, "ROCKY_8", ""},
    {Ubuntu2404, "UBUNTU_24_04", ""},
    {Rhel9, "RHEL_9", ""},
    {Rocky9, "ROCKY_9", ""},
    {Ubuntu2604, "UBUNTU_26_04", ""},
    {Rhel10, "RHEL_10", ""},
    {Rocky10, "ROCKY_10", ""},
  )

  struct OperatingSystemNotCompatibleExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The operating system of the WorkSpace is not compatible with the
  # application.
  class OperatingSystemNotCompatibleException < ServiceError
    cbor_error OperatingSystemNotCompatibleExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::OperatingSystemType, OperatingSystemType,
    {Windows, "WINDOWS", ""},
    {Linux, "LINUX", ""},
  )

  struct OperationInProgressExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The properties of this WorkSpace are currently being modified. Try again
  # in a moment.
  class OperationInProgressException < ServiceError
    cbor_error OperationInProgressExceptionPayload, message: message
  end

  struct OperationNotSupportedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The exception error message.
    member message : ::String, "message"

    # The exception error reason.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # This operation is not supported.
  class OperationNotSupportedException < ServiceError
    cbor_error OperationNotSupportedExceptionPayload, message: message
  end

  # Information about the standby WorkSpace.
  class PendingCreateStandbyWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the standby WorkSpace that was created.
    #
    # Because this operation is asynchronous, the identifier returned is not
    # immediately available for use with other operations. For example, if
    # you call
    # [DescribeWorkspaces](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaces.html)
    # before the WorkSpace is created, the information returned can be
    # incomplete.
    member user_name : ::String, "UserName"

    # The identifier of the directory for the standby WorkSpace.
    member directory_id : ::String, "DirectoryId"

    # The operational state of the standby WorkSpace.
    member state : (AWS::WorkSpaces::WorkspaceState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspaceState

    # The identifier of the standby WorkSpace.
    member workspace_id : ::String, "WorkspaceId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::Platform, Platform,
    {Windows, "WINDOWS", ""},
  )

  struct PolicyApplyFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The exception error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service associated the enforced policy, but it couldn't apply it:
  # the WorkSpace or its agent rejected it, or the service couldn't deliver
  # it to the WorkSpace. Don't retry. Fix the policy and associate it again.
  # To see why, call `GetAgenticWorkspaceConfiguration`.
  class PolicyApplyFailedException < ServiceError
    cbor_error PolicyApplyFailedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::PoolsRunningMode, PoolsRunningMode,
    {AutoStop, "AUTO_STOP", ""},
    {AlwaysOn, "ALWAYS_ON", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::Protocol, Protocol,
    {Pcoip, "PCOIP", ""},
    {Wsp, "WSP", ""},
  )

  # Describes the information used to reboot a WorkSpace.
  class RebootRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    define_shape_methods
  end

  class RebootWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The WorkSpaces to reboot. You can specify up to 25 WorkSpaces.
    member reboot_workspace_requests : ::Array(AWS::WorkSpaces::RebootRequest), "RebootWorkspaceRequests", required: true

    define_shape_methods
  end

  class RebootWorkspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpaces that could not be rebooted.
    member failed_requests : ::Array(AWS::WorkSpaces::FailedWorkspaceChangeRequest), "FailedRequests"

    define_shape_methods
  end

  # Describes the information used to rebuild a WorkSpace.
  class RebuildRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # The time of the snapshot to rebuild the WorkSpace from. Use a
    # `SnapshotTime` value from `RebuildSnapshots` in the
    # `DescribeWorkspaceSnapshots` response. If you don't specify a time,
    # WorkSpaces rebuilds the WorkSpace from its most recent snapshot.
    member selected_snapshot_timestamp : ::Time, "SelectedSnapshotTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class RebuildWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The WorkSpace to rebuild. You can specify a single WorkSpace.
    member rebuild_workspace_requests : ::Array(AWS::WorkSpaces::RebuildRequest), "RebuildWorkspaceRequests", required: true

    define_shape_methods
  end

  class RebuildWorkspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpace that could not be rebuilt.
    member failed_requests : ::Array(AWS::WorkSpaces::FailedWorkspaceChangeRequest), "FailedRequests"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ReconnectEnum, ReconnectEnum,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class RegisterWorkspaceDirectoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory. You cannot register a directory if it
    # does not have a status of Active. If the directory does not have a
    # status of Active, you will receive an InvalidResourceStateException
    # error. If you have already registered the maximum number of
    # directories that you can register with Amazon WorkSpaces, you will
    # receive a ResourceLimitExceededException error. Deregister directories
    # that you are not using for WorkSpaces, and try again.
    member directory_id : ::String, "DirectoryId"

    # The identifiers of the subnets for your virtual private cloud (VPC).
    # Make sure that the subnets are in supported Availability Zones. The
    # subnets must also be in separate Availability Zones. If these
    # conditions are not met, you will receive an
    # OperationNotSupportedException error.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # Indicates whether self-service capabilities are enabled or disabled.
    member enable_self_service : ::Bool, "EnableSelfService"

    # Indicates whether your WorkSpace directory is dedicated or shared. To
    # use Bring Your Own License (BYOL) images, this value must be set to
    # `DEDICATED` and your Amazon Web Services account must be enabled for
    # BYOL. If your account has not been enabled for BYOL, you will receive
    # an InvalidParameterValuesException error. For more information about
    # BYOL images, see [Bring Your Own Windows Desktop
    # Images](https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html).
    member tenancy : (AWS::WorkSpaces::Tenancy | ::String), "Tenancy", converter: AWS::WorkSpaces::Converters::Tenancy

    # The tags associated with the directory.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    # The name of the directory to register.
    member workspace_directory_name : ::String, "WorkspaceDirectoryName"

    # Description of the directory to register.
    member workspace_directory_description : ::String, "WorkspaceDirectoryDescription"

    # The type of identity management the user is using.
    member user_identity_type : (AWS::WorkSpaces::UserIdentityType | ::String), "UserIdentityType", converter: AWS::WorkSpaces::Converters::UserIdentityType

    # Indicates how users are set up on the WorkSpace operating system. To
    # use local users with an AWS IAM Identity Center directory, specify
    # `LOCAL_USER`.
    member workspace_os_user_mode : (AWS::WorkSpaces::WorkspaceOSUserMode | ::String), "WorkspaceOsUserMode", converter: AWS::WorkSpaces::Converters::WorkspaceOSUserMode

    # The Amazon Resource Name (ARN) of the identity center instance.
    member idc_instance_arn : ::String, "IdcInstanceArn"

    # The details about Microsoft Entra config.
    member microsoft_entra_config : AWS::WorkSpaces::MicrosoftEntraConfig, "MicrosoftEntraConfig"

    # Indicates whether the directory's WorkSpace type is personal or pools.
    member workspace_type : (AWS::WorkSpaces::WorkspaceType | ::String), "WorkspaceType", converter: AWS::WorkSpaces::Converters::WorkspaceType

    # The active directory config of the directory.
    member active_directory_config : AWS::WorkSpaces::ActiveDirectoryConfig, "ActiveDirectoryConfig"

    define_shape_methods
  end

  class RegisterWorkspaceDirectoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId"

    # The registration status of the WorkSpace directory.
    member state : (AWS::WorkSpaces::WorkspaceDirectoryState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspaceDirectoryState

    define_shape_methods
  end

  class RejectAccountLinkInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the account link
    member link_id : ::String, "LinkId", required: true

    # The client token of the account link invitation to reject.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class RejectAccountLinkInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the account link.
    member account_link : AWS::WorkSpaces::AccountLink, "AccountLink"

    define_shape_methods
  end

  # Describes the related WorkSpace. The related WorkSpace could be a
  # standby WorkSpace or primary WorkSpace related to the specified
  # WorkSpace.
  class RelatedWorkspaceProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the related WorkSpace.
    member workspace_id : ::String, "WorkspaceId"

    # The Region of the related WorkSpace.
    member region : ::String, "Region"

    # Indicates the state of the WorkSpace.
    member state : (AWS::WorkSpaces::WorkspaceState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspaceState

    # Indicates the type of WorkSpace.
    member type_ : (AWS::WorkSpaces::StandbyWorkspaceRelationshipType | ::String), "Type", converter: AWS::WorkSpaces::Converters::StandbyWorkspaceRelationshipType

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource already exists.
  class ResourceAlreadyExistsException < ServiceError
    cbor_error ResourceAlreadyExistsExceptionPayload, message: message
  end

  struct ResourceAssociatedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is associated with a directory.
  class ResourceAssociatedException < ServiceError
    cbor_error ResourceAssociatedExceptionPayload, message: message
  end

  struct ResourceCreationFailedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource could not be created.
  class ResourceCreationFailedException < ServiceError
    cbor_error ResourceCreationFailedExceptionPayload, message: message
  end

  struct ResourceInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    # The ID of the resource that is in use.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The specified resource is currently in use.
  class ResourceInUseException < ServiceError
    cbor_error ResourceInUseExceptionPayload, message: message
  end

  struct ResourceLimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The exception error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # Your resource limits have been exceeded.
  class ResourceLimitExceededException < ServiceError
    cbor_error ResourceLimitExceededExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resource could not be found.
    member message : ::String, "message"

    # The ID of the resource that could not be found.
    member resource_id : ::String, "ResourceId"

    # The type of the resource that wasn't found. This field is present only
    # when known.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The resource could not be found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::ResourceOwnerType, ResourceOwnerType,
    {Self, "SELF", ""},
    {Amazon, "AMAZON", ""},
  )

  struct ResourceUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The exception error message.
    member message : ::String, "message"

    # The identifier of the resource that is not available.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The specified resource is not available.
  class ResourceUnavailableException < ServiceError
    cbor_error ResourceUnavailableExceptionPayload, message: message
  end

  class RestoreWorkspaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    # The time of the snapshot to restore the WorkSpace from. Use a
    # `SnapshotTime` value from `RestoreSnapshots` in the
    # `DescribeWorkspaceSnapshots` response. If you don't specify a time,
    # WorkSpaces restores the WorkSpace to its last known healthy state.
    member selected_snapshot_timestamp : ::Time, "SelectedSnapshotTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class RestoreWorkspaceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class RevokeIpRulesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the group.
    member group_id : ::String, "GroupId", required: true

    # **Required.**
    # The rules to remove from the group.
    member user_rules : ::Array(::String), "UserRules", required: true

    define_shape_methods
  end

  class RevokeIpRulesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Describes the root volume for a WorkSpace bundle.
  class RootStorage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The size of the root volume.
    member capacity : ::String, "Capacity", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::RunningMode, RunningMode,
    {AutoStop, "AUTO_STOP", ""},
    {AlwaysOn, "ALWAYS_ON", ""},
    {Manual, "MANUAL", ""},
  )

  # Describes the enablement status, user access URL, and relay state
  # parameter name that are used for configuring federation with an SAML 2.0
  # identity provider.
  class SamlProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates the status of SAML 2.0 authentication. These statuses
    # include the following.
    #
    # - If the setting is `DISABLED`, end users will be directed to login
    #   with their directory credentials.
    # - If the setting is `ENABLED`, end users will be directed to login via
    #   the user access URL. Users attempting to connect to WorkSpaces from
    #   a client application that does not support SAML 2.0 authentication
    #   will not be able to connect.
    # - If the setting is `ENABLED_WITH_DIRECTORY_LOGIN_FALLBACK`, end users
    #   will be directed to login via the user access URL on supported
    #   client applications, but will not prevent clients that do not
    #   support SAML 2.0 authentication from connecting as if SAML 2.0
    #   authentication was disabled.
    member status : (AWS::WorkSpaces::SamlStatusEnum | ::String), "Status", converter: AWS::WorkSpaces::Converters::SamlStatusEnum

    # The SAML 2.0 identity provider (IdP) user access URL is the URL a user
    # would navigate to in their web browser in order to federate from the
    # IdP and directly access the application, without any SAML 2.0 service
    # provider (SP) bindings.
    member user_access_url : ::String, "UserAccessUrl"

    # The relay state parameter name supported by the SAML 2.0 identity
    # provider (IdP). When the end user is redirected to the user access URL
    # from the WorkSpaces client application, this relay state parameter
    # name is appended as a query parameter to the URL along with the relay
    # state endpoint to return the user to the client application session.
    #
    # To use SAML 2.0 authentication with WorkSpaces, the IdP must support
    # IdP-initiated deep linking for the relay state URL. Consult your IdP
    # documentation for more information.
    member relay_state_parameter_name : ::String, "RelayStateParameterName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::SamlStatusEnum, SamlStatusEnum,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
    {EnabledWithDirectoryLoginFallback, "ENABLED_WITH_DIRECTORY_LOGIN_FALLBACK", ""},
  )

  # Describes the self-service permissions for a directory. For more
  # information, see [Enable Self-Service WorkSpace Management Capabilities
  # for Your
  # Users](https://docs.aws.amazon.com/workspaces/latest/adminguide/enable-user-self-service-workspace-management.html).
  class SelfservicePermissions
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies whether users can restart their WorkSpace.
    member restart_workspace : (AWS::WorkSpaces::ReconnectEnum | ::String), "RestartWorkspace", converter: AWS::WorkSpaces::Converters::ReconnectEnum

    # Specifies whether users can increase the volume size of the drives on
    # their WorkSpace.
    member increase_volume_size : (AWS::WorkSpaces::ReconnectEnum | ::String), "IncreaseVolumeSize", converter: AWS::WorkSpaces::Converters::ReconnectEnum

    # Specifies whether users can change the compute type (bundle) for their
    # WorkSpace.
    member change_compute_type : (AWS::WorkSpaces::ReconnectEnum | ::String), "ChangeComputeType", converter: AWS::WorkSpaces::Converters::ReconnectEnum

    # Specifies whether users can switch the running mode of their
    # WorkSpace.
    member switch_running_mode : (AWS::WorkSpaces::ReconnectEnum | ::String), "SwitchRunningMode", converter: AWS::WorkSpaces::Converters::ReconnectEnum

    # Specifies whether users can rebuild the operating system of a
    # WorkSpace to its original state.
    member rebuild_workspace : (AWS::WorkSpaces::ReconnectEnum | ::String), "RebuildWorkspace", converter: AWS::WorkSpaces::Converters::ReconnectEnum

    # Specifies whether users can enable or disable nested virtualization on
    # their WorkSpace. The default value is `DISABLED`. For more
    # information, see [Nested virtualization for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/nested-virtualization.html).
    member nested_virtualization : (AWS::WorkSpaces::ReconnectEnum | ::String), "NestedVirtualization", converter: AWS::WorkSpaces::Converters::ReconnectEnum

    # Specifies whether users can use End User Advisor in the WorkSpaces
    # client for Windows to see their session health and get recommended
    # actions for common issues. The default value is `ENABLED`. For more
    # information, see Proactive troubleshooting for your WorkSpaces users.
    member enable_end_user_advisor : (AWS::WorkSpaces::ReconnectEnum | ::String), "EnableEndUserAdvisor", converter: AWS::WorkSpaces::Converters::ReconnectEnum

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The exception error message.
    member message : ::String, "message"

    # The identifier of the resource whose quota would be exceeded. This
    # field is present only when known.
    member resource_id : ::String, "ResourceId"

    # The type of the resource whose quota would be exceeded. This field is
    # present only when known.
    member resource_type : ::String, "ResourceType"

    # The code of the service that owns the quota. This field is present
    # only when known.
    member service_code : ::String, "ServiceCode"

    # The code of the quota that would be exceeded. This field is present
    # only when known.
    member quota_code : ::String, "QuotaCode"

    define_shape_methods
  end

  # The request would exceed a service quota. Request a quota increase or
  # reduce the number of resources in your request.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::SessionConnectionState, SessionConnectionState,
    {Connected, "CONNECTED", ""},
    {NotConnected, "NOT_CONNECTED", ""},
  )

  # Describes a snapshot.
  class Snapshot
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time when the snapshot was created.
    member snapshot_time : ::Time, "SnapshotTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the snapshot expires. After this time, you can't use the
    # snapshot to restore or rebuild the WorkSpace.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # The properties of the snapshot, including how it differs from the
    # WorkSpace as it is now.
    member snapshot_properties : AWS::WorkSpaces::SnapshotProperties, "SnapshotProperties"

    define_shape_methods
  end

  # Describes the properties of a snapshot.
  class SnapshotProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The differences between the snapshot and the WorkSpace as it is now.
    member property_differences : ::Array(AWS::WorkSpaces::SnapshotPropertyDifference), "PropertyDifferences"

    define_shape_methods
  end

  # Describes a difference between a snapshot and the WorkSpace as it is
  # now.
  class SnapshotPropertyDifference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The property that differs. The possible values are:
    #
    # - `INSTALLED_APPLICATIONS` means that applications installed when the
    #   snapshot was taken aren't installed on the WorkSpace now.
    # - `PROTOCOL_COMPATIBILITY` means that the streaming protocol of the
    #   WorkSpace changed after the snapshot was taken. You can use the
    #   snapshot only to rebuild the WorkSpace.
    # - `FIRMWARE_COMPATIBILITY` means that the firmware of the WorkSpace
    #   changed after the snapshot was taken. You can use the snapshot only
    #   to rebuild the WorkSpace.
    member property_name : (AWS::WorkSpaces::SnapshotPropertyName | ::String), "PropertyName", converter: AWS::WorkSpaces::Converters::SnapshotPropertyName

    # The details of the difference that `PropertyName` names. This member
    # is absent when the property has no details to report.
    member details : AWS::WorkSpaces::SnapshotPropertyDifferenceDetails, "Details"

    define_shape_methods
  end

  # Describes the details of a snapshot property difference. At most one
  # member is set, and it matches `PropertyName`. No member exists for
  # `PROTOCOL_COMPATIBILITY` or `FIRMWARE_COMPATIBILITY`.
  class SnapshotPropertyDifferenceDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of an `INSTALLED_APPLICATIONS` difference.
    member installed_applications : AWS::WorkSpaces::InstalledApplicationsDifference, "InstalledApplications"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::SnapshotPropertyName, SnapshotPropertyName,
    {InstalledApplications, "INSTALLED_APPLICATIONS", ""},
    {ProtocolCompatibility, "PROTOCOL_COMPATIBILITY", ""},
    {FirmwareCompatibility, "FIRMWARE_COMPATIBILITY", ""},
  )

  # Describes a standby WorkSpace.
  class StandbyWorkspace
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the standby WorkSpace.
    member primary_workspace_id : ::String, "PrimaryWorkspaceId", required: true

    # **Required.**
    # The identifier of the directory for the standby WorkSpace.
    member directory_id : ::String, "DirectoryId", required: true

    # The volume encryption key of the standby WorkSpace.
    member volume_encryption_key : ::String, "VolumeEncryptionKey"

    # The tags associated with the standby WorkSpace.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    # Indicates whether data replication is enabled, and if enabled, the
    # type of data replication.
    member data_replication : (AWS::WorkSpaces::DataReplication | ::String), "DataReplication", converter: AWS::WorkSpaces::Converters::DataReplication

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::StandbyWorkspaceRelationshipType, StandbyWorkspaceRelationshipType,
    {Primary, "PRIMARY", ""},
    {Standby, "STANDBY", ""},
  )

  # Describes the properties of the related standby WorkSpaces.
  class StandbyWorkspacesProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the standby WorkSpace
    member standby_workspace_id : ::String, "StandbyWorkspaceId"

    # Indicates whether data replication is enabled, and if enabled, the
    # type of data replication.
    member data_replication : (AWS::WorkSpaces::DataReplication | ::String), "DataReplication", converter: AWS::WorkSpaces::Converters::DataReplication

    # The date and time at which the last successful snapshot was taken of
    # the primary WorkSpace used for replicating data.
    member recovery_snapshot_time : ::Time, "RecoverySnapshotTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StartAgenticAccountSetupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to make the
    # request idempotent. A new token starts setup only when the status is
    # `NOT_SET_UP` or `SETUP_FAILED`; otherwise the current setup is
    # returned.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartAgenticAccountSetupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic account setup.
    member agentic_account_setup : AWS::WorkSpaces::AgenticAccountSetup, "AgenticAccountSetup", required: true

    define_shape_methods
  end

  # Information used to start a WorkSpace.
  class StartRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId"

    define_shape_methods
  end

  class StartWorkspacesPoolRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the pool.
    member pool_id : ::String, "PoolId", required: true

    define_shape_methods
  end

  class StartWorkspacesPoolResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StartWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The WorkSpaces to start. You can specify up to 25 WorkSpaces.
    member start_workspace_requests : ::Array(AWS::WorkSpaces::StartRequest), "StartWorkspaceRequests", required: true

    define_shape_methods
  end

  class StartWorkspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpaces that could not be started.
    member failed_requests : ::Array(AWS::WorkSpaces::FailedWorkspaceChangeRequest), "FailedRequests"

    define_shape_methods
  end

  # Describes the information used to stop a WorkSpace.
  class StopRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId"

    define_shape_methods
  end

  class StopWorkspacesPoolRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the pool.
    member pool_id : ::String, "PoolId", required: true

    define_shape_methods
  end

  class StopWorkspacesPoolResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class StopWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The WorkSpaces to stop. You can specify up to 25 WorkSpaces.
    member stop_workspace_requests : ::Array(AWS::WorkSpaces::StopRequest), "StopWorkspaceRequests", required: true

    define_shape_methods
  end

  class StopWorkspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpaces that could not be stopped.
    member failed_requests : ::Array(AWS::WorkSpaces::FailedWorkspaceChangeRequest), "FailedRequests"

    define_shape_methods
  end

  # Describes the storage connector.
  class StorageConnector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of connector used to save user files.
    member connector_type : (AWS::WorkSpaces::StorageConnectorTypeEnum | ::String), "ConnectorType", converter: AWS::WorkSpaces::Converters::StorageConnectorTypeEnum, required: true

    # **Required.**
    # Indicates if the storage connetor is enabled or disabled.
    member status : (AWS::WorkSpaces::StorageConnectorStatusEnum | ::String), "Status", converter: AWS::WorkSpaces::Converters::StorageConnectorStatusEnum, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::StorageConnectorStatusEnum, StorageConnectorStatusEnum,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::StorageConnectorTypeEnum, StorageConnectorTypeEnum,
    {HomeFolder, "HOME_FOLDER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::StreamingExperiencePreferredProtocolEnum, StreamingExperiencePreferredProtocolEnum,
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
  )

  # Describes the streaming properties.
  class StreamingProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates the type of preferred protocol for the streaming experience.
    member streaming_experience_preferred_protocol : (AWS::WorkSpaces::StreamingExperiencePreferredProtocolEnum | ::String), "StreamingExperiencePreferredProtocol", converter: AWS::WorkSpaces::Converters::StreamingExperiencePreferredProtocolEnum

    # Indicates the permission settings asscoiated with the user.
    member user_settings : ::Array(AWS::WorkSpaces::UserSetting), "UserSettings"

    # Indicates the storage connector used
    member storage_connectors : ::Array(AWS::WorkSpaces::StorageConnector), "StorageConnectors"

    # Indicates the Global Accelerator properties.
    member global_accelerator : AWS::WorkSpaces::GlobalAcceleratorForDirectory, "GlobalAccelerator"

    define_shape_methods
  end

  # Describes a tag.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true

    # The value of the tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::TargetWorkspaceState, TargetWorkspaceState,
    {Available, "AVAILABLE", ""},
    {AdminMaintenance, "ADMIN_MAINTENANCE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::Tenancy, Tenancy,
    {Dedicated, "DEDICATED", ""},
    {Shared, "SHARED", ""},
  )

  # Describes the information used to terminate a WorkSpace.
  class TerminateRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId", required: true

    define_shape_methods
  end

  class TerminateWorkspacesPoolRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the pool.
    member pool_id : ::String, "PoolId", required: true

    define_shape_methods
  end

  class TerminateWorkspacesPoolResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class TerminateWorkspacesPoolSessionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the pool session.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  class TerminateWorkspacesPoolSessionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class TerminateWorkspacesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The WorkSpaces to terminate. You can specify up to 25 WorkSpaces.
    member terminate_workspace_requests : ::Array(AWS::WorkSpaces::TerminateRequest), "TerminateWorkspaceRequests", required: true

    define_shape_methods
  end

  class TerminateWorkspacesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the WorkSpaces that could not be terminated.
    member failed_requests : ::Array(AWS::WorkSpaces::FailedWorkspaceChangeRequest), "FailedRequests"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The exception error message.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled. Retry the request with exponential backoff.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  # Describes the timeout settings for a pool of WorkSpaces.
  class TimeoutSettings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the amount of time, in seconds, that a streaming session
    # remains active after users disconnect. If users try to reconnect to
    # the streaming session after a disconnection or network interruption
    # within the time set, they are connected to their previous session.
    # Otherwise, they are connected to a new session with a new streaming
    # instance.
    member disconnect_timeout_in_seconds : ::Int32, "DisconnectTimeoutInSeconds"

    # The amount of time in seconds a connection will stay active while
    # idle.
    member idle_disconnect_timeout_in_seconds : ::Int32, "IdleDisconnectTimeoutInSeconds"

    # Specifies the maximum amount of time, in seconds, that a streaming
    # session can remain active. If users are still connected to a streaming
    # instance five minutes before this limit is reached, they are prompted
    # to save any open documents before being disconnected. After this time
    # elapses, the instance is terminated and replaced by a new instance.
    member max_user_duration_in_seconds : ::Int32, "MaxUserDurationInSeconds"

    define_shape_methods
  end

  struct UnsupportedNetworkConfigurationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The configuration of this network is not supported for this operation,
  # or your network configuration conflicts with the Amazon WorkSpaces
  # management network IP range. For more information, see [Configure a VPC
  # for Amazon
  # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/amazon-workspaces-vpc.html).
  class UnsupportedNetworkConfigurationException < ServiceError
    cbor_error UnsupportedNetworkConfigurationExceptionPayload, message: message
  end

  struct UnsupportedWorkspaceConfigurationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The configuration of this WorkSpace is not supported for this operation.
  # For more information, see [Required Configuration and Service Components
  # for
  # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/required-service-components.html).
  class UnsupportedWorkspaceConfigurationException < ServiceError
    cbor_error UnsupportedWorkspaceConfigurationExceptionPayload, message: message
  end

  class UpdateAgenticConnectorActivationStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connector.
    member agentic_connector_id : ::String, "AgenticConnectorId", required: true

    # **Required.**
    # The activation status to set:
    #
    # - `ACTIVATED` – You activated the connector.
    # - `DEACTIVATED` – You deactivated the connector.
    member activation_status : (AWS::WorkSpaces::AgenticConnectorTargetActivationStatus | ::String), "ActivationStatus", converter: AWS::WorkSpaces::Converters::AgenticConnectorTargetActivationStatus, required: true

    define_shape_methods
  end

  class UpdateAgenticConnectorActivationStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The agentic connector.
    member agentic_connector : AWS::WorkSpaces::AgenticConnector, "AgenticConnector", required: true

    define_shape_methods
  end

  class UpdateConnectClientAddInRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the client add-in to update.
    member add_in_id : ::String, "AddInId", required: true

    # **Required.**
    # The directory identifier for which the client add-in is configured.
    member resource_id : ::String, "ResourceId", required: true

    # The name of the client add-in.
    member name : ::String, "Name"

    # The endpoint URL of the Connect Customer client add-in.
    member url : ::String, "URL"

    define_shape_methods
  end

  class UpdateConnectClientAddInResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateConnectionAliasPermissionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connection alias that you want to update
    # permissions for.
    member alias_id : ::String, "AliasId", required: true

    # **Required.**
    # Indicates whether to share or unshare the connection alias with the
    # specified Amazon Web Services account.
    member connection_alias_permission : AWS::WorkSpaces::ConnectionAliasPermission, "ConnectionAliasPermission", required: true

    define_shape_methods
  end

  class UpdateConnectionAliasPermissionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Describes whether a WorkSpace image needs to be updated with the latest
  # drivers and other components required by Amazon WorkSpaces.
  #
  # **Note:**
  #
  # Only Windows 10 WorkSpace images can be programmatically updated at this
  # time.
  class UpdateResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether updated drivers or other components are available
    # for the specified WorkSpace image.
    member update_available : ::Bool, "UpdateAvailable"

    # A description of whether updates for the WorkSpace image are pending
    # or available.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateRulesOfIpGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the group.
    member group_id : ::String, "GroupId", required: true

    # **Required.**
    # One or more rules.
    member user_rules : ::Array(AWS::WorkSpaces::IpRuleItem), "UserRules", required: true

    define_shape_methods
  end

  class UpdateRulesOfIpGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateWorkspaceBundleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the bundle.
    member bundle_id : ::String, "BundleId"

    # The identifier of the image.
    member image_id : ::String, "ImageId"

    define_shape_methods
  end

  class UpdateWorkspaceBundleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateWorkspaceImagePermissionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the image.
    member image_id : ::String, "ImageId", required: true

    # **Required.**
    # The permission to copy the image. This permission can be revoked only
    # after an image has been shared.
    member allow_copy_image : ::Bool, "AllowCopyImage", required: true

    # **Required.**
    # The identifier of the Amazon Web Services account to share or unshare
    # the image with.
    #
    # **Important:**
    #
    # Before sharing the image, confirm that you are sharing to the correct
    # Amazon Web Services account ID.
    member shared_account_id : ::String, "SharedAccountId", required: true

    define_shape_methods
  end

  class UpdateWorkspaceImagePermissionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateWorkspacesPoolRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the specified pool to update.
    member pool_id : ::String, "PoolId", required: true

    # Describes the specified pool to update.
    member description : ::String, "Description"

    # The identifier of the bundle.
    member bundle_id : ::String, "BundleId"

    # The identifier of the directory.
    member directory_id : ::String, "DirectoryId"

    # The desired capacity for the pool.
    member capacity : AWS::WorkSpaces::Capacity, "Capacity"

    # The persistent application settings for users in the pool.
    member application_settings : AWS::WorkSpaces::ApplicationSettingsRequest, "ApplicationSettings"

    # Indicates the timeout settings of the specified pool.
    member timeout_settings : AWS::WorkSpaces::TimeoutSettings, "TimeoutSettings"

    # The desired running mode for the pool. The running mode can only be
    # updated when the pool is in a stopped state.
    member running_mode : (AWS::WorkSpaces::PoolsRunningMode | ::String), "RunningMode", converter: AWS::WorkSpaces::Converters::PoolsRunningMode

    define_shape_methods
  end

  class UpdateWorkspacesPoolResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the specified pool.
    member workspaces_pool : AWS::WorkSpaces::WorkspacesPool, "WorkspacesPool"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::UserIdentityType, UserIdentityType,
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
    {AwsDirectoryService, "AWS_DIRECTORY_SERVICE", ""},
    {AwsIamIdentityCenter, "AWS_IAM_IDENTITY_CENTER", ""},
  )

  # Information about the user's permission settings.
  class UserSetting
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Indicates the type of action.
    member action : (AWS::WorkSpaces::UserSettingActionEnum | ::String), "Action", converter: AWS::WorkSpaces::Converters::UserSettingActionEnum, required: true

    # **Required.**
    # Indicates if the setting is enabled or disabled.
    member permission : (AWS::WorkSpaces::UserSettingPermissionEnum | ::String), "Permission", converter: AWS::WorkSpaces::Converters::UserSettingPermissionEnum, required: true

    # Indicates the maximum character length for the specified user setting.
    member maximum_length : ::Int32, "MaximumLength"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::UserSettingActionEnum, UserSettingActionEnum,
    {ClipboardCopyFromLocalDevice, "CLIPBOARD_COPY_FROM_LOCAL_DEVICE", ""},
    {ClipboardCopyToLocalDevice, "CLIPBOARD_COPY_TO_LOCAL_DEVICE", ""},
    {PrintingToLocalDevice, "PRINTING_TO_LOCAL_DEVICE", ""},
    {SmartCard, "SMART_CARD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::UserSettingPermissionEnum, UserSettingPermissionEnum,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Describes the user volume for a WorkSpace bundle.
  class UserStorage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The size of the user volume.
    member capacity : ::String, "Capacity", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request failed validation. Check the error message for the
  # parameter that isn't valid.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # Describes the WorkSpace application.
  class WorkSpaceApplication
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the application.
    member application_id : ::String, "ApplicationId"

    # The time the application is created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The description of the WorkSpace application.
    member description : ::String, "Description"

    # The license availability for the applications.
    member license_type : (AWS::WorkSpaces::WorkSpaceApplicationLicenseType | ::String), "LicenseType", converter: AWS::WorkSpaces::Converters::WorkSpaceApplicationLicenseType

    # The name of the WorkSpace application.
    member name : ::String, "Name"

    # The owner of the WorkSpace application.
    member owner : ::String, "Owner"

    # The status of WorkSpace application.
    member state : (AWS::WorkSpaces::WorkSpaceApplicationState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkSpaceApplicationState

    # The supported compute types of the WorkSpace application.
    member supported_compute_type_names : ::Array((AWS::WorkSpaces::Compute | ::String)), "SupportedComputeTypeNames", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::Compute)

    # The supported operating systems of the WorkSpace application.
    member supported_operating_system_names : ::Array((AWS::WorkSpaces::OperatingSystemName | ::String)), "SupportedOperatingSystemNames", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::OperatingSystemName)

    define_shape_methods
  end

  # Describes the WorkSpace application deployment.
  class WorkSpaceApplicationDeployment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The associations between the applications and the associated
    # resources.
    member associations : ::Array(AWS::WorkSpaces::WorkspaceResourceAssociation), "Associations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkSpaceApplicationLicenseType, WorkSpaceApplicationLicenseType,
    {Licensed, "LICENSED", ""},
    {Unlicensed, "UNLICENSED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkSpaceApplicationState, WorkSpaceApplicationState,
    {Pending, "PENDING", ""},
    {Error, "ERROR", ""},
    {Available, "AVAILABLE", ""},
    {UninstallOnly, "UNINSTALL_ONLY", ""},
  )

  # Describes a WorkSpaces application that a snapshot property difference
  # refers to.
  class WorkSpaceApplicationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpaces application. Use it to associate and
    # deploy the application again after a restore.
    member application_id : ::String, "ApplicationId", required: true

    # The display name of the application. Use `ApplicationId` to identify
    # or compare applications. This member is absent when WorkSpaces can't
    # resolve the name.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkSpaceAssociatedResourceType, WorkSpaceAssociatedResourceType,
    {Application, "APPLICATION", ""},
  )

  # Describes a WorkSpace.
  class Workspace
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId"

    # The identifier of the Directory Service directory for the WorkSpace.
    member directory_id : ::String, "DirectoryId"

    # The user for the WorkSpace.
    member user_name : ::String, "UserName"

    # The IP address of the WorkSpace.
    member ip_address : ::String, "IpAddress"

    # The IPv6 address of the WorkSpace.
    member ipv6_address : ::String, "Ipv6Address"

    # The operational state of the WorkSpace.
    #
    # - `PENDING` – The WorkSpace is in a waiting state (for example, the
    #   WorkSpace is being created).
    # - `AVAILABLE` – The WorkSpace is running and has passed the health
    #   checks.
    # - `IMPAIRED` – Refer to `UNHEALTHY` state.
    # - `UNHEALTHY` – The WorkSpace is not responding to health checks.
    # - `REBOOTING` – The WorkSpace is being rebooted (restarted).
    # - `STARTING` – The WorkSpace is starting up and health checks are
    #   being run.
    # - `REBUILDING` – The WorkSpace is being rebuilt.
    # - `RESTORING` – The WorkSpace is being restored.
    # - `MAINTENANCE` – The WorkSpace is undergoing scheduled maintenance
    #   by Amazon Web Services.
    # - `ADMIN_MAINTENANCE` – The WorkSpace is undergoing maintenance by
    #   the WorkSpaces administrator.
    # - `TERMINATING` – The WorkSpace is being deleted.
    # - `TERMINATED` – The WorkSpace has been deleted.
    # - `SUSPENDED` – The WorkSpace has been suspended for image creation.
    # - `UPDATING` – The WorkSpace is undergoing an update.
    # - `STOPPING` – The WorkSpace is being stopped.
    # - `STOPPED` – The WorkSpace has been stopped.
    # - `ERROR` – The WorkSpace is an error state (for example, an error
    #   occurred during startup).
    #
    # **Note:**
    #
    # After a WorkSpace is terminated, the `TERMINATED` state is returned
    # only briefly before the WorkSpace directory metadata is cleaned up, so
    # this state is rarely returned. To confirm that a WorkSpace is
    # terminated, check for the WorkSpace ID by using
    # [DescribeWorkSpaces](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaces.html).
    # If the WorkSpace ID isn't returned, then the WorkSpace has been
    # successfully terminated.
    member state : (AWS::WorkSpaces::WorkspaceState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspaceState

    # The identifier of the bundle used to create the WorkSpace.
    member bundle_id : ::String, "BundleId"

    # The identifier of the subnet for the WorkSpace.
    member subnet_id : ::String, "SubnetId"

    # The text of the error message that is returned if the WorkSpace cannot
    # be created.
    member error_message : ::String, "ErrorMessage"

    # The error code that is returned if the WorkSpace cannot be created.
    member error_code : ::String, "ErrorCode"

    # The name of the WorkSpace, as seen by the operating system. The format
    # of this name varies. For more information, see [Launch a
    # WorkSpace](https://docs.aws.amazon.com/workspaces/latest/adminguide/launch-workspaces-tutorials.html).
    member computer_name : ::String, "ComputerName"

    # The ARN of the symmetric KMS key used to encrypt data stored on your
    # WorkSpace. Amazon WorkSpaces does not support asymmetric KMS keys.
    member volume_encryption_key : ::String, "VolumeEncryptionKey"

    # Indicates whether the data stored on the user volume is encrypted.
    member user_volume_encryption_enabled : ::Bool, "UserVolumeEncryptionEnabled"

    # Indicates whether the data stored on the root volume is encrypted.
    member root_volume_encryption_enabled : ::Bool, "RootVolumeEncryptionEnabled"

    # The name of the user-decoupled WorkSpace.
    member workspace_name : ::String, "WorkspaceName"

    # The IAM role that is associated with the WorkSpace. This member is
    # absent when the WorkSpace has no role of its own, in which case it
    # uses the default role of its directory.
    member iam_properties : AWS::WorkSpaces::IamProperties, "IamProperties"

    # The properties of the WorkSpace.
    member workspace_properties : AWS::WorkSpaces::WorkspaceProperties, "WorkspaceProperties"

    # The modification states of the WorkSpace.
    member modification_states : ::Array(AWS::WorkSpaces::ModificationState), "ModificationStates"

    # The standby WorkSpace or primary WorkSpace related to the specified
    # WorkSpace.
    member related_workspaces : ::Array(AWS::WorkSpaces::RelatedWorkspaceProperties), "RelatedWorkspaces"

    # Indicates the settings of the data replication.
    member data_replication_settings : AWS::WorkSpaces::DataReplicationSettings, "DataReplicationSettings"

    # The properties of the standby WorkSpace
    member standby_workspaces_properties : ::Array(AWS::WorkSpaces::StandbyWorkspacesProperties), "StandbyWorkspacesProperties"

    # The category of the WorkSpace: `PERSONAL` or `AGENTIC`.
    member workspace_category : (AWS::WorkSpaces::WorkspaceCategory | ::String), "WorkspaceCategory", default: AWS::WorkSpaces::WorkspaceCategory::Personal, converter: AWS::WorkSpaces::Converters::WorkspaceCategory

    define_shape_methods
  end

  # The device types and operating systems that can be used to access a
  # WorkSpace. For more information, see [Amazon WorkSpaces Client Network
  # Requirements](https://docs.aws.amazon.com/workspaces/latest/adminguide/workspaces-network-requirements.html).
  class WorkspaceAccessProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether users can use Windows clients to access their
    # WorkSpaces.
    member device_type_windows : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeWindows", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Indicates whether users can use macOS clients to access their
    # WorkSpaces.
    member device_type_osx : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeOsx", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Indicates whether users can access their WorkSpaces through a web
    # browser.
    member device_type_web : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeWeb", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Indicates whether users can use iOS devices to access their
    # WorkSpaces.
    member device_type_ios : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeIos", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Indicates whether users can use Android and Android-compatible Chrome
    # OS devices to access their WorkSpaces.
    member device_type_android : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeAndroid", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Indicates whether users can use Chromebooks to access their
    # WorkSpaces.
    member device_type_chrome_os : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeChromeOs", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Indicates whether users can use zero client devices to access their
    # WorkSpaces.
    member device_type_zero_client : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeZeroClient", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Indicates whether users can use Linux clients to access their
    # WorkSpaces.
    member device_type_linux : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeLinux", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Indicates whether users can access their WorkSpaces through a
    # WorkSpaces Thin Client.
    member device_type_work_spaces_thin_client : (AWS::WorkSpaces::AccessPropertyValue | ::String), "DeviceTypeWorkSpacesThinClient", converter: AWS::WorkSpaces::Converters::AccessPropertyValue

    # Specifies the configuration for accessing the WorkSpace.
    member access_endpoint_config : AWS::WorkSpaces::AccessEndpointConfig, "AccessEndpointConfig"

    define_shape_methods
  end

  # Describes the agent runtime of a WorkSpace.
  class WorkspaceAgentRuntime
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the agent runtime.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the agent runtime.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Describes an agentic connector associated with a WorkSpace.
  class WorkspaceAgenticConnector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the connector.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the connector.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Describes an agentic context associated with a WorkSpace.
  class WorkspaceAgenticContext
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the context.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the context.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the context. Valid values:
    #
    # - `STEERING` – Guidance that shapes how the agent behaves.
    # - `SKILL` – A reusable capability that the agent can use.
    # - `WORKFLOW` – A multi-step procedure that the agent follows.
    member context_type : (AWS::WorkSpaces::AgenticContextType | ::String), "ContextType", converter: AWS::WorkSpaces::Converters::AgenticContextType, required: true

    # **Required.**
    # The name of the Markdown file that the context is written to on the
    # WorkSpace.
    member file_name : ::String, "FileName", required: true

    define_shape_methods
  end

  # Describes a WorkSpace bundle.
  class WorkspaceBundle
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the bundle.
    member bundle_id : ::String, "BundleId"

    # The name of the bundle.
    member name : ::String, "Name"

    # The owner of the bundle. This is the account identifier of the owner,
    # or `AMAZON` if the bundle is provided by Amazon Web Services.
    member owner : ::String, "Owner"

    # The description of the bundle.
    member description : ::String, "Description"

    # The identifier of the image that was used to create the bundle.
    member image_id : ::String, "ImageId"

    # The size of the root volume.
    member root_storage : AWS::WorkSpaces::RootStorage, "RootStorage"

    # The size of the user volume.
    member user_storage : AWS::WorkSpaces::UserStorage, "UserStorage"

    # The compute type of the bundle. For more information, see [Amazon
    # WorkSpaces
    # Bundles](http://aws.amazon.com/workspaces/details/#Amazon_WorkSpaces_Bundles).
    member compute_type : AWS::WorkSpaces::ComputeType, "ComputeType"

    # The last time that the bundle was updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the bundle was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The state of the WorkSpace bundle.
    member state : (AWS::WorkSpaces::WorkspaceBundleState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspaceBundleState

    # The type of WorkSpace bundle.
    member bundle_type : (AWS::WorkSpaces::BundleType | ::String), "BundleType", converter: AWS::WorkSpaces::Converters::BundleType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceBundleState, WorkspaceBundleState,
    {Available, "AVAILABLE", ""},
    {Pending, "PENDING", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceCategory, WorkspaceCategory,
    {Personal, "PERSONAL", ""},
    {Agentic, "AGENTIC", ""},
  )

  # Describes the connection status of a WorkSpace.
  class WorkspaceConnectionStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId"

    # The connection state of the WorkSpace. The connection state is unknown
    # if the WorkSpace is stopped.
    member connection_state : (AWS::WorkSpaces::ConnectionState | ::String), "ConnectionState", converter: AWS::WorkSpaces::Converters::ConnectionState

    # The timestamp of the connection status check.
    member connection_state_check_timestamp : ::Time, "ConnectionStateCheckTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the last known user connection.
    member last_known_user_connection_timestamp : ::Time, "LastKnownUserConnectionTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes the default properties that are used for creating WorkSpaces.
  # For more information, see [Update Directory Details for Your
  # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/update-directory-details.html).
  class WorkspaceCreationProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Indicates whether internet access is enabled for your WorkSpaces.
    member enable_internet_access : ::Bool, "EnableInternetAccess"

    # The default organizational unit (OU) for your WorkSpaces directories.
    # This string must be the full Lightweight Directory Access Protocol
    # (LDAP) distinguished name for the target domain and OU. It must be in
    # the form `"OU=value,DC=value,DC=value"`, where *value* is any string
    # of characters, and the number of domain components (DCs) is two or
    # more. For example,
    # `OU=WorkSpaces_machines,DC=machines,DC=example,DC=com`.
    #
    # **Important:**
    #
    # - To avoid errors, certain characters in the distinguished name must
    #   be escaped. For more information, see [Distinguished
    #   Names](https://docs.microsoft.com/previous-versions/windows/desktop/ldap/distinguished-names)
    #   in the Microsoft documentation.
    # - The API doesn't validate whether the OU exists.
    member default_ou : ::String, "DefaultOu"

    # The identifier of your custom security group.
    member custom_security_group_id : ::String, "CustomSecurityGroupId"

    # Indicates whether users are local administrators of their WorkSpaces.
    member user_enabled_as_local_administrator : ::Bool, "UserEnabledAsLocalAdministrator"

    # Indicates whether maintenance mode is enabled for your WorkSpaces. For
    # more information, see [WorkSpace
    # Maintenance](https://docs.aws.amazon.com/workspaces/latest/adminguide/workspace-maintenance.html).
    member enable_maintenance_mode : ::Bool, "EnableMaintenanceMode"

    # Indicates the IAM role ARN of the instance.
    member instance_iam_role_arn : ::String, "InstanceIamRoleArn"

    define_shape_methods
  end

  # Describes a directory that is used with Amazon WorkSpaces.
  class WorkspaceDirectory
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The directory identifier.
    member directory_id : ::String, "DirectoryId"

    # The directory alias.
    member alias_ : ::String, "Alias"

    # The name of the directory.
    member directory_name : ::String, "DirectoryName"

    # The registration code for the directory. This is the code that users
    # enter in their Amazon WorkSpaces client application to connect to the
    # directory.
    member registration_code : ::String, "RegistrationCode"

    # The identifiers of the subnets used with the directory.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The IP addresses of the DNS servers for the directory.
    member dns_ip_addresses : ::Array(::String), "DnsIpAddresses"

    # The IPv6 addresses of the DNS servers for the directory.
    member dns_ipv6_addresses : ::Array(::String), "DnsIpv6Addresses"

    # The user name for the service account.
    member customer_user_name : ::String, "CustomerUserName"

    # The identifier of the IAM role. This is the role that allows Amazon
    # WorkSpaces to make calls to other services, such as Amazon EC2, on
    # your behalf.
    member iam_role_id : ::String, "IamRoleId"

    # The directory type.
    member directory_type : (AWS::WorkSpaces::WorkspaceDirectoryType | ::String), "DirectoryType", converter: AWS::WorkSpaces::Converters::WorkspaceDirectoryType

    # The identifier of the security group that is assigned to new
    # WorkSpaces.
    member workspace_security_group_id : ::String, "WorkspaceSecurityGroupId"

    # The state of the directory's registration with Amazon WorkSpaces.
    # After a directory is deregistered, the `DEREGISTERED` state is
    # returned very briefly before the directory metadata is cleaned up, so
    # this state is rarely returned. To confirm that a directory is
    # deregistered, check for the directory ID by using
    # [DescribeWorkspaceDirectories](https://docs.aws.amazon.com/workspaces/latest/api/API_DescribeWorkspaceDirectories.html).
    # If the directory ID isn't returned, then the directory has been
    # successfully deregistered.
    member state : (AWS::WorkSpaces::WorkspaceDirectoryState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspaceDirectoryState

    # The default creation properties for all WorkSpaces in the directory.
    member workspace_creation_properties : AWS::WorkSpaces::DefaultWorkspaceCreationProperties, "WorkspaceCreationProperties"

    # The identifiers of the IP access control groups associated with the
    # directory.
    member ip_group_ids : ::Array(::String), "ipGroupIds"

    # The devices and operating systems that users can use to access
    # WorkSpaces.
    member workspace_access_properties : AWS::WorkSpaces::WorkspaceAccessProperties, "WorkspaceAccessProperties"

    # Specifies whether the directory is dedicated or shared. To use Bring
    # Your Own License (BYOL), this value must be set to `DEDICATED`. For
    # more information, see [Bring Your Own Windows Desktop
    # Images](https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html).
    member tenancy : (AWS::WorkSpaces::Tenancy | ::String), "Tenancy", converter: AWS::WorkSpaces::Converters::Tenancy

    # The default self-service permissions for WorkSpaces in the directory.
    member selfservice_permissions : AWS::WorkSpaces::SelfservicePermissions, "SelfservicePermissions"

    # Describes the enablement status, user access URL, and relay state
    # parameter name that are used for configuring federation with an SAML
    # 2.0 identity provider.
    member saml_properties : AWS::WorkSpaces::SamlProperties, "SamlProperties"

    # The certificate-based authentication properties used to authenticate
    # SAML 2.0 Identity Provider (IdP) user identities to Active Directory
    # for WorkSpaces login.
    member certificate_based_auth_properties : AWS::WorkSpaces::CertificateBasedAuthProperties, "CertificateBasedAuthProperties"

    # Endpoint encryption mode that allows you to configure the specified
    # directory between Standard TLS and FIPS 140-2 validated mode.
    member endpoint_encryption_mode : (AWS::WorkSpaces::EndpointEncryptionMode | ::String), "EndpointEncryptionMode", converter: AWS::WorkSpaces::Converters::EndpointEncryptionMode

    # Specifies details about Microsoft Entra configurations.
    member microsoft_entra_config : AWS::WorkSpaces::MicrosoftEntraConfig, "MicrosoftEntraConfig"

    # The name fo the WorkSpace directory.
    member workspace_directory_name : ::String, "WorkspaceDirectoryName"

    # The description of the WorkSpace directory
    member workspace_directory_description : ::String, "WorkspaceDirectoryDescription"

    # Indicates the identity type of the specifired user.
    member user_identity_type : (AWS::WorkSpaces::UserIdentityType | ::String), "UserIdentityType", converter: AWS::WorkSpaces::Converters::UserIdentityType

    # Indicates whether the directory's WorkSpace type is personal or pools.
    member workspace_type : (AWS::WorkSpaces::WorkspaceType | ::String), "WorkspaceType", converter: AWS::WorkSpaces::Converters::WorkspaceType

    # Specifies details about identity center configurations.
    member idc_config : AWS::WorkSpaces::IDCConfig, "IDCConfig"

    # Information about the Active Directory config.
    member active_directory_config : AWS::WorkSpaces::ActiveDirectoryConfig, "ActiveDirectoryConfig"

    # The streaming properties to configure.
    member streaming_properties : AWS::WorkSpaces::StreamingProperties, "StreamingProperties"

    # Indicates how users are set up on the WorkSpace operating system.
    member workspace_os_user_mode : (AWS::WorkSpaces::WorkspaceOSUserMode | ::String), "WorkspaceOsUserMode", converter: AWS::WorkSpaces::Converters::WorkspaceOSUserMode

    # The default IAM role for the WorkSpaces in the directory. A WorkSpace
    # that has a role of its own uses that role instead. This is not the
    # role that Amazon WorkSpaces itself assumes to call other services on
    # your behalf, which is reported by `IamRoleId`.
    member iam_properties : AWS::WorkSpaces::IamProperties, "IamProperties"

    # The error message returned.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceDirectoryState, WorkspaceDirectoryState,
    {Registering, "REGISTERING", ""},
    {Registered, "REGISTERED", ""},
    {Deregistering, "DEREGISTERING", ""},
    {Deregistered, "DEREGISTERED", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceDirectoryType, WorkspaceDirectoryType,
    {SimpleAd, "SIMPLE_AD", ""},
    {AdConnector, "AD_CONNECTOR", ""},
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
    {AwsIamIdentityCenter, "AWS_IAM_IDENTITY_CENTER", ""},
  )

  # Describes a WorkSpace-enforced policy.
  class WorkspaceEnforcedPolicy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace-enforced policy.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the WorkSpace-enforced policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies the policy document, in JSON format, that defines the
    # enforced policy. It can be up to 65,536 characters long.
    member policy_body : ::String, "PolicyBody", required: true

    # **Required.**
    # The time when the WorkSpace-enforced policy was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The owner of the WorkSpace-enforced policy:
    #
    # - `SELF` – Your account owns the policy.
    # - `AMAZON` – Amazon owns the policy. You can use it, but you can't
    #   change or delete it.
    member owner : (AWS::WorkSpaces::ResourceOwnerType | ::String), "Owner", converter: AWS::WorkSpaces::Converters::ResourceOwnerType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", policy_body="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", owner="
      @owner.inspect(io)
      io << ">"
    end
  end

  # Describes the WorkSpace-enforced policy associated with a WorkSpace, and
  # whether the WorkSpace has applied it.
  class WorkspaceEnforcedPolicyAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the policy.
    member policy_id : ::String, "PolicyId", required: true

    # Whether the policy is applied:
    #
    # - `PENDING_UPDATE` – The WorkSpace hasn't confirmed the policy yet.
    # - `IN_SYNC` – The policy is applied.
    # - `FAILED` – The policy isn't applied.
    #
    # This field isn't returned if the service can't determine the status.
    # Don't treat a missing value as `IN_SYNC`.
    member sync_status : (AWS::WorkSpaces::EnforcedPolicySyncStatus | ::String), "SyncStatus", converter: AWS::WorkSpaces::Converters::EnforcedPolicySyncStatus

    # The reason that the policy wasn't applied. This field is returned only
    # when `SyncStatus` is `FAILED` because of this policy. If `SyncStatus`
    # is `FAILED` and this field isn't returned, the failure has another
    # cause.
    member error_code : (AWS::WorkSpaces::EnforcedPolicyErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::EnforcedPolicyErrorCode

    # A description of why the policy wasn't applied to the WorkSpace. This
    # field is usually returned when `ErrorCode` is returned.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Describes a WorkSpace-enforced policy that the service couldn't return.
  class WorkspaceEnforcedPolicyError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the policy.
    member policy_id : ::String, "PolicyId", required: true

    # **Required.**
    # The reason that the service couldn't return the item. `NOT_FOUND`
    # indicates that the item doesn't exist or isn't available to your
    # account.
    member error_code : (AWS::WorkSpaces::WorkspaceEnforcedPolicyErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::WorkspaceEnforcedPolicyErrorCode, required: true

    # **Required.**
    # A description of the error.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceEnforcedPolicyErrorCode, WorkspaceEnforcedPolicyErrorCode,
    {NotFound, "NOT_FOUND", ""},
  )

  # Summary information about a WorkSpace-enforced policy in a list.
  class WorkspaceEnforcedPolicyListSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace-enforced policy.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the WorkSpace-enforced policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # The owner of the WorkSpace-enforced policy:
    #
    # - `SELF` – Your account owns the policy.
    # - `AMAZON` – Amazon owns the policy. You can use it, but you can't
    #   change or delete it.
    member owner : (AWS::WorkSpaces::ResourceOwnerType | ::String), "Owner", converter: AWS::WorkSpaces::Converters::ResourceOwnerType, required: true

    define_shape_methods
  end

  # Summary information about a WorkSpace-enforced policy.
  class WorkspaceEnforcedPolicySummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the WorkSpace-enforced policy.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the WorkSpace-enforced policy.
    member name : ::String, "Name", required: true

    # **Required.**
    # The time when the WorkSpace-enforced policy was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The owner of the WorkSpace-enforced policy:
    #
    # - `SELF` – Your account owns the policy.
    # - `AMAZON` – Amazon owns the policy. You can use it, but you can't
    #   change or delete it.
    member owner : (AWS::WorkSpaces::ResourceOwnerType | ::String), "Owner", converter: AWS::WorkSpaces::Converters::ResourceOwnerType, required: true

    define_shape_methods
  end

  # Describes a WorkSpace image.
  class WorkspaceImage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the image.
    member image_id : ::String, "ImageId"

    # The name of the image.
    member name : ::String, "Name"

    # The description of the image.
    member description : ::String, "Description"

    # The operating system that the image is running.
    member operating_system : AWS::WorkSpaces::OperatingSystem, "OperatingSystem"

    # The status of the image.
    member state : (AWS::WorkSpaces::WorkspaceImageState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspaceImageState

    # Specifies whether the image is running on dedicated hardware. When
    # Bring Your Own License (BYOL) is enabled, this value is set to
    # `DEDICATED`. For more information, see [Bring Your Own Windows Desktop
    # Images](https://docs.aws.amazon.com/workspaces/latest/adminguide/byol-windows-images.html).
    member required_tenancy : (AWS::WorkSpaces::WorkspaceImageRequiredTenancy | ::String), "RequiredTenancy", converter: AWS::WorkSpaces::Converters::WorkspaceImageRequiredTenancy

    # The error code that is returned for the image.
    member error_code : ::String, "ErrorCode"

    # The text of the error message that is returned for the image.
    member error_message : ::String, "ErrorMessage"

    # The date when the image was created. If the image has been shared, the
    # Amazon Web Services account that the image has been shared with sees
    # the original creation date of the image.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the Amazon Web Services account that owns the image.
    member owner_account_id : ::String, "OwnerAccountId"

    # The updates (if any) that are available for the specified image.
    member updates : AWS::WorkSpaces::UpdateResult, "Updates"

    # Additional details of the error returned for the image, including the
    # possible causes of the errors and troubleshooting information.
    member error_details : ::Array(AWS::WorkSpaces::ErrorDetails), "ErrorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceImageErrorDetailCode, WorkspaceImageErrorDetailCode,
    {OutdatedPowershellVersion, "OutdatedPowershellVersion", ""},
    {OfficeInstalled, "OfficeInstalled", ""},
    {PcoipAgentInstalled, "PCoIPAgentInstalled", ""},
    {WindowsUpdatesEnabled, "WindowsUpdatesEnabled", ""},
    {AutoMountDisabled, "AutoMountDisabled", ""},
    {WorkspacesByolAccountNotFound, "WorkspacesBYOLAccountNotFound", ""},
    {WorkspacesByolAccountDisabled, "WorkspacesBYOLAccountDisabled", ""},
    {DhcpDisabled, "DHCPDisabled", ""},
    {DiskFreeSpace, "DiskFreeSpace", ""},
    {AdditionalDrivesAttached, "AdditionalDrivesAttached", ""},
    {OsNotSupported, "OSNotSupported", ""},
    {DomainJoined, "DomainJoined", ""},
    {AzureDomainJoined, "AzureDomainJoined", ""},
    {FirewallEnabled, "FirewallEnabled", ""},
    {VmwareToolsInstalled, "VMWareToolsInstalled", ""},
    {DiskSizeExceeded, "DiskSizeExceeded", ""},
    {IncompatiblePartitioning, "IncompatiblePartitioning", ""},
    {PendingReboot, "PendingReboot", ""},
    {AutoLogonEnabled, "AutoLogonEnabled", ""},
    {RealtimeUniversalDisabled, "RealTimeUniversalDisabled", ""},
    {MultipleBootPartition, "MultipleBootPartition", ""},
    {SixtyFourBitOs, "Requires64BitOS", ""},
    {ZeroRearmCount, "ZeroRearmCount", ""},
    {InPlaceUpgrade, "InPlaceUpgrade", ""},
    {AntiVirusInstalled, "AntiVirusInstalled", ""},
    {UefiNotSupported, "UEFINotSupported", ""},
    {UnknownError, "UnknownError", ""},
    {AppxPackagesInstalled, "AppXPackagesInstalled", ""},
    {ReservedStorageInUse, "ReservedStorageInUse", ""},
    {AdditionalDrivesPresent, "AdditionalDrivesPresent", ""},
    {WindowsUpdatesRequired, "WindowsUpdatesRequired", ""},
    {SysprepFileMissing, "SysPrepFileMissing", ""},
    {UserProfileMissing, "UserProfileMissing", ""},
    {InsufficientDiskSpace, "InsufficientDiskSpace", ""},
    {EnvironmentVariablesPathMissingEntries, "EnvironmentVariablesPathMissingEntries", ""},
    {DomainAccountServicesFound, "DomainAccountServicesFound", ""},
    {InvalidIp, "InvalidIp", ""},
    {RemoteDesktopServicesDisabled, "RemoteDesktopServicesDisabled", ""},
    {WindowsModulesInstallerDisabled, "WindowsModulesInstallerDisabled", ""},
    {AmazonSsmAgentEnabled, "AmazonSsmAgentEnabled", ""},
    {UnsupportedSecurityProtocol, "UnsupportedSecurityProtocol", ""},
    {MultipleUserProfiles, "MultipleUserProfiles", ""},
    {StagedAppxPackage, "StagedAppxPackage", ""},
    {UnsupportedOsUpgrade, "UnsupportedOsUpgrade", ""},
    {InsufficientRearmCount, "InsufficientRearmCount", ""},
    {IncompatibleProtocol, "ProtocolOSIncompatibility", ""},
    {IncompatibleMemoryIntegrity, "MemoryIntegrityIncompatibility", ""},
    {RestrictedDriveLetter, "RestrictedDriveLetterInUse", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceImageIngestionProcess, WorkspaceImageIngestionProcess,
    {ByolRegular, "BYOL_REGULAR", ""},
    {ByolGraphics, "BYOL_GRAPHICS", ""},
    {ByolGraphicspro, "BYOL_GRAPHICSPRO", ""},
    {ByolGraphicsG4Dn, "BYOL_GRAPHICS_G4DN", ""},
    {ByolRegularWsp, "BYOL_REGULAR_WSP", ""},
    {ByolGraphicsG4DnWsp, "BYOL_GRAPHICS_G4DN_WSP", ""},
    {ByolRegularByop, "BYOL_REGULAR_BYOP", ""},
    {ByolGraphicsG4DnByop, "BYOL_GRAPHICS_G4DN_BYOP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceImageRequiredTenancy, WorkspaceImageRequiredTenancy,
    {Default, "DEFAULT", ""},
    {Dedicated, "DEDICATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceImageState, WorkspaceImageState,
    {Available, "AVAILABLE", ""},
    {Pending, "PENDING", ""},
    {Error, "ERROR", ""},
  )

  # Describes a model associated with a WorkSpace.
  class WorkspaceModel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the model.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the model.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceOSUserMode, WorkspaceOSUserMode,
    {LocalUser, "LOCAL_USER", ""},
    {DomainJoin, "DOMAIN_JOIN", ""},
    {EntraJoin, "ENTRA_JOIN", ""},
    {SelfManaged, "SELF_MANAGED", ""},
  )

  # Describes a WorkSpace.
  class WorkspaceProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The running mode. For more information, see [Manage the WorkSpace
    # Running
    # Mode](https://docs.aws.amazon.com/workspaces/latest/adminguide/running-mode.html).
    #
    # **Note:**
    #
    # The `MANUAL` value is only supported by Amazon WorkSpaces Core.
    # Contact your account team to be allow-listed to use this value. For
    # more information, see [Amazon WorkSpaces
    # Core](http://aws.amazon.com/workspaces/core/).
    #
    # Review your running mode to ensure you are using one that is optimal
    # for your needs and budget. For more information on switching running
    # modes, see [Can I switch between hourly and monthly
    # billing?](http://aws.amazon.com/workspaces-family/workspaces/faqs/#:~:text=Can%20I%20switch%20between%20hourly%20and%20monthly%20billing%20on%20WorkSpaces%20Personal%3F)
    member running_mode : (AWS::WorkSpaces::RunningMode | ::String), "RunningMode", converter: AWS::WorkSpaces::Converters::RunningMode

    # The time after a user logs off when WorkSpaces are automatically
    # stopped. Configured in 60-minute intervals.
    member running_mode_auto_stop_timeout_in_minutes : ::Int32, "RunningModeAutoStopTimeoutInMinutes"

    # The size of the root volume. For important information about how to
    # modify the size of the root and user volumes, see [Modify a
    # WorkSpace](https://docs.aws.amazon.com/workspaces/latest/adminguide/modify-workspaces.html).
    member root_volume_size_gib : ::Int32, "RootVolumeSizeGib"

    # The size of the user storage. For important information about how to
    # modify the size of the root and user volumes, see [Modify a
    # WorkSpace](https://docs.aws.amazon.com/workspaces/latest/adminguide/modify-workspaces.html).
    member user_volume_size_gib : ::Int32, "UserVolumeSizeGib"

    # The compute type. For more information, see [Amazon WorkSpaces
    # Bundles](http://aws.amazon.com/workspaces/details/#Amazon_WorkSpaces_Bundles).
    member compute_type_name : (AWS::WorkSpaces::Compute | ::String), "ComputeTypeName", converter: AWS::WorkSpaces::Converters::Compute

    # The protocol. For more information, see [Protocols for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/amazon-workspaces-protocols.html).
    #
    # **Note:**
    #
    # - Only available for WorkSpaces created with PCoIP bundles.
    # - The `Protocols` property is case sensitive. Make sure you specify
    #   `PCOIP` or `WSP`. To use DCV, specify `WSP`.
    # - Unavailable for Windows 7 WorkSpaces and WorkSpaces using GPU-based
    #   bundles (Graphics, GraphicsPro, Graphics.g4dn, GraphicsPro.g4dn,
    #   Graphics.g6, and Graphics.g7).
    member protocols : ::Array((AWS::WorkSpaces::Protocol | ::String)), "Protocols", converter: ::JSON::ArrayConverter(AWS::WorkSpaces::Converters::Protocol)

    # The name of the operating system.
    member operating_system_name : (AWS::WorkSpaces::OperatingSystemName | ::String), "OperatingSystemName", converter: AWS::WorkSpaces::Converters::OperatingSystemName

    # Indicates the Global Accelerator properties.
    member global_accelerator : AWS::WorkSpaces::GlobalAcceleratorForWorkSpace, "GlobalAccelerator"

    # Specifies whether nested virtualization is enabled for the WorkSpace.
    #
    # For more information, see [Nested virtualization for Amazon
    # WorkSpaces](https://docs.aws.amazon.com/workspaces/latest/adminguide/nested-virtualization.html).
    member nested_virtualization_enabled : ::Bool, "NestedVirtualizationEnabled"

    define_shape_methods
  end

  # Describes the information used to create a WorkSpace.
  class WorkspaceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the Directory Service directory for the WorkSpace.
    # You can use DescribeWorkspaceDirectories to list the available
    # directories.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The user name of the user for the WorkSpace. This user name must exist
    # in the Directory Service directory for the WorkSpace.
    #
    # The username is not case-sensitive, but we recommend matching the case
    # in the Directory Service directory to avoid potential
    # incompatibilities.
    #
    # The reserved keyword, `[UNDEFINED]`, is used when creating
    # user-decoupled WorkSpaces.
    member user_name : ::String, "UserName", required: true

    # **Required.**
    # The identifier of the bundle for the WorkSpace. You can use
    # DescribeWorkspaceBundles to list the available bundles.
    member bundle_id : ::String, "BundleId", required: true

    # The ARN of the symmetric KMS key used to encrypt data stored on your
    # WorkSpace. Amazon WorkSpaces does not support asymmetric KMS keys.
    member volume_encryption_key : ::String, "VolumeEncryptionKey"

    # Indicates whether the data stored on the user volume is encrypted.
    member user_volume_encryption_enabled : ::Bool, "UserVolumeEncryptionEnabled"

    # Indicates whether the data stored on the root volume is encrypted.
    member root_volume_encryption_enabled : ::Bool, "RootVolumeEncryptionEnabled"

    # The WorkSpace properties.
    member workspace_properties : AWS::WorkSpaces::WorkspaceProperties, "WorkspaceProperties"

    # The tags for the WorkSpace.
    member tags : ::Array(AWS::WorkSpaces::Tag), "Tags"

    # The name of the user-decoupled WorkSpace.
    #
    # **Note:**
    #
    # `WorkspaceName` is required if `UserName` is `[UNDEFINED]` for
    # user-decoupled WorkSpaces. `WorkspaceName` is not applicable if
    # `UserName` is specified for user-assigned WorkSpaces.
    member workspace_name : ::String, "WorkspaceName"

    # The IPv6 address for the WorkSpace.
    member ipv6_address : ::String, "Ipv6Address"

    # The identifier of the agentic persona configuration to apply when you
    # create the WorkSpace. If you omit this field, the service creates the
    # WorkSpace without a persona configuration.
    #
    # The persona configuration must be in your account, and your account
    # must have its agentic models set up. The models in the persona
    # configuration must be allowed for your account, and its connectors
    # must be activated.
    #
    # The bundle must meet all of these requirements:
    #
    # - It runs Windows Server 2025.
    # - It uses the DCV (formerly WSP) protocol.
    # - It isn't a Bring Your Own License or Bring Your Own Protocol bundle.
    # - It doesn't use the Value, Standard, or Performance compute type.
    #
    # If the persona configuration isn't found or your account can't use it,
    # the request is listed in `FailedRequests` with the error code
    # `AgenticWorkspaceInvalidPersona`, and the WorkSpace isn't created. An
    # unsupported bundle is also listed in `FailedRequests`, and the
    # WorkSpace isn't created.
    #
    # A WorkSpace that you create with a persona configuration has the
    # `AGENTIC` category. If you delete the persona configuration before the
    # WorkSpace is provisioned, the WorkSpace goes to the `ERROR` state with
    # the error code `AgenticConfiguration.PersonaNotFound`.
    member agentic_persona_configuration_id : ::String, "AgenticPersonaConfigurationId"

    # The IAM role to associate with the WorkSpace. Omit this member to have
    # the WorkSpace use the default role of its directory.
    member iam_properties : AWS::WorkSpaces::IamProperties, "IamProperties"

    define_shape_methods
  end

  # Describes the association between an application and a WorkSpace
  # resource.
  class WorkspaceResourceAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the associated resource.
    member associated_resource_id : ::String, "AssociatedResourceId"

    # The resource types of the associated resource.
    member associated_resource_type : (AWS::WorkSpaces::WorkSpaceAssociatedResourceType | ::String), "AssociatedResourceType", converter: AWS::WorkSpaces::Converters::WorkSpaceAssociatedResourceType

    # The time the association is created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter

    # The time the association status was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the WorkSpace resource association.
    member state : (AWS::WorkSpaces::AssociationState | ::String), "State", converter: AWS::WorkSpaces::Converters::AssociationState

    # The reason the association deployment failed.
    member state_reason : AWS::WorkSpaces::AssociationStateReason, "StateReason"

    # The identifier of the WorkSpace.
    member workspace_id : ::String, "WorkspaceId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceState, WorkspaceState,
    {Pending, "PENDING", ""},
    {Available, "AVAILABLE", ""},
    {Impaired, "IMPAIRED", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Rebooting, "REBOOTING", ""},
    {Starting, "STARTING", ""},
    {Rebuilding, "REBUILDING", ""},
    {Restoring, "RESTORING", ""},
    {Maintenance, "MAINTENANCE", ""},
    {AdminMaintenance, "ADMIN_MAINTENANCE", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {Suspended, "SUSPENDED", ""},
    {Updating, "UPDATING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspaceType, WorkspaceType,
    {Personal, "PERSONAL", ""},
    {Pools, "POOLS", ""},
  )

  struct WorkspacesDefaultRoleNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The workspaces_DefaultRole role could not be found. If this is the first
  # time you are registering a directory, you will need to create the
  # workspaces_DefaultRole role before you can register a directory. For
  # more information, see [Creating the workspaces_DefaultRole
  # Role](https://docs.aws.amazon.com/workspaces/latest/adminguide/workspaces-access-control.html#create-default-role).
  class WorkspacesDefaultRoleNotFoundException < ServiceError
    cbor_error WorkspacesDefaultRoleNotFoundExceptionPayload, message: message
  end

  # Describes an IP access control group.
  class WorkspacesIpGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the group.
    member group_id : ::String, "groupId"

    # The name of the group.
    member group_name : ::String, "groupName"

    # The description of the group.
    member group_desc : ::String, "groupDesc"

    # The rules.
    member user_rules : ::Array(AWS::WorkSpaces::IpRuleItem), "userRules"

    define_shape_methods
  end

  # Describes a pool of WorkSpaces.
  class WorkspacesPool
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of a pool.
    member pool_id : ::String, "PoolId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the pool.
    member pool_arn : ::String, "PoolArn", required: true

    # **Required.**
    # The capacity status for the pool
    member capacity_status : AWS::WorkSpaces::CapacityStatus, "CapacityStatus", required: true

    # **Required.**
    # The name of the pool.
    member pool_name : ::String, "PoolName", required: true

    # **Required.**
    # The current state of the pool.
    member state : (AWS::WorkSpaces::WorkspacesPoolState | ::String), "State", converter: AWS::WorkSpaces::Converters::WorkspacesPoolState, required: true

    # **Required.**
    # The time the pool was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The identifier of the bundle used by the pool.
    member bundle_id : ::String, "BundleId", required: true

    # **Required.**
    # The identifier of the directory used by the pool.
    member directory_id : ::String, "DirectoryId", required: true

    # **Required.**
    # The running mode of the pool.
    member running_mode : (AWS::WorkSpaces::PoolsRunningMode | ::String), "RunningMode", default: AWS::WorkSpaces::PoolsRunningMode::AutoStop, converter: AWS::WorkSpaces::Converters::PoolsRunningMode, required: true

    # The description of the pool.
    member description : ::String, "Description"

    # The pool errors.
    member errors : ::Array(AWS::WorkSpaces::WorkspacesPoolError), "Errors"

    # The persistent application settings for users of the pool.
    member application_settings : AWS::WorkSpaces::ApplicationSettingsResponse, "ApplicationSettings"

    # The amount of time that a pool session remains active after users
    # disconnect. If they try to reconnect to the pool session after a
    # disconnection or network interruption within this time interval, they
    # are connected to their previous session. Otherwise, they are connected
    # to a new session with a new pool instance.
    member timeout_settings : AWS::WorkSpaces::TimeoutSettings, "TimeoutSettings"

    define_shape_methods
  end

  # Describes a pool error.
  class WorkspacesPoolError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error code.
    member error_code : (AWS::WorkSpaces::WorkspacesPoolErrorCode | ::String), "ErrorCode", converter: AWS::WorkSpaces::Converters::WorkspacesPoolErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspacesPoolErrorCode, WorkspacesPoolErrorCode,
    {IamServiceRoleIsMissing, "IAM_SERVICE_ROLE_IS_MISSING", ""},
    {IamServiceRoleMissingEniDescribeAction, "IAM_SERVICE_ROLE_MISSING_ENI_DESCRIBE_ACTION", ""},
    {IamServiceRoleMissingEniCreateAction, "IAM_SERVICE_ROLE_MISSING_ENI_CREATE_ACTION", ""},
    {IamServiceRoleMissingEniDeleteAction, "IAM_SERVICE_ROLE_MISSING_ENI_DELETE_ACTION", ""},
    {NetworkInterfaceLimitExceeded, "NETWORK_INTERFACE_LIMIT_EXCEEDED", ""},
    {InternalServiceError, "INTERNAL_SERVICE_ERROR", ""},
    {MachineRoleIsMissing, "MACHINE_ROLE_IS_MISSING", ""},
    {StsDisabledInRegion, "STS_DISABLED_IN_REGION", ""},
    {SubnetHasInsufficientIpAddresses, "SUBNET_HAS_INSUFFICIENT_IP_ADDRESSES", ""},
    {IamServiceRoleMissingDescribeSubnetAction, "IAM_SERVICE_ROLE_MISSING_DESCRIBE_SUBNET_ACTION", ""},
    {SubnetNotFound, "SUBNET_NOT_FOUND", ""},
    {ImageNotFound, "IMAGE_NOT_FOUND", ""},
    {InvalidSubnetConfiguration, "INVALID_SUBNET_CONFIGURATION", ""},
    {SecurityGroupsNotFound, "SECURITY_GROUPS_NOT_FOUND", ""},
    {IgwNotAttached, "IGW_NOT_ATTACHED", ""},
    {IamServiceRoleMissingDescribeSecurityGroupsAction, "IAM_SERVICE_ROLE_MISSING_DESCRIBE_SECURITY_GROUPS_ACTION", ""},
    {WorkspacesPoolStopped, "WORKSPACES_POOL_STOPPED", ""},
    {WorkspacesPoolInstanceProvisioningFailure, "WORKSPACES_POOL_INSTANCE_PROVISIONING_FAILURE", ""},
    {DomainJoinErrorFileNotFound, "DOMAIN_JOIN_ERROR_FILE_NOT_FOUND", ""},
    {DomainJoinErrorAccessDenied, "DOMAIN_JOIN_ERROR_ACCESS_DENIED", ""},
    {DomainJoinErrorLogonFailure, "DOMAIN_JOIN_ERROR_LOGON_FAILURE", ""},
    {DomainJoinErrorInvalidParameter, "DOMAIN_JOIN_ERROR_INVALID_PARAMETER", ""},
    {DomainJoinErrorMoreData, "DOMAIN_JOIN_ERROR_MORE_DATA", ""},
    {DomainJoinErrorNoSuchDomain, "DOMAIN_JOIN_ERROR_NO_SUCH_DOMAIN", ""},
    {DomainJoinErrorNotSupported, "DOMAIN_JOIN_ERROR_NOT_SUPPORTED", ""},
    {DomainJoinNerrInvalidWorkgroupName, "DOMAIN_JOIN_NERR_INVALID_WORKGROUP_NAME", ""},
    {DomainJoinNerrWorkstationNotStarted, "DOMAIN_JOIN_NERR_WORKSTATION_NOT_STARTED", ""},
    {DomainJoinErrorDsMachineAccountQuotaExceeded, "DOMAIN_JOIN_ERROR_DS_MACHINE_ACCOUNT_QUOTA_EXCEEDED", ""},
    {DomainJoinNerrPasswordExpired, "DOMAIN_JOIN_NERR_PASSWORD_EXPIRED", ""},
    {DomainJoinInternalServiceError, "DOMAIN_JOIN_INTERNAL_SERVICE_ERROR", ""},
    {DomainJoinErrorSecretActionPermissionIsMissing, "DOMAIN_JOIN_ERROR_SECRET_ACTION_PERMISSION_IS_MISSING", ""},
    {DomainJoinErrorSecretDecryptionFailure, "DOMAIN_JOIN_ERROR_SECRET_DECRYPTION_FAILURE", ""},
    {DomainJoinErrorSecretStateInvalid, "DOMAIN_JOIN_ERROR_SECRET_STATE_INVALID", ""},
    {DomainJoinErrorSecretNotFound, "DOMAIN_JOIN_ERROR_SECRET_NOT_FOUND", ""},
    {DomainJoinErrorSecretValueKeyNotFound, "DOMAIN_JOIN_ERROR_SECRET_VALUE_KEY_NOT_FOUND", ""},
    {DomainJoinErrorSecretInvalid, "DOMAIN_JOIN_ERROR_SECRET_INVALID", ""},
    {BundleNotFound, "BUNDLE_NOT_FOUND", ""},
    {DirectoryNotFound, "DIRECTORY_NOT_FOUND", ""},
    {InsufficientPermissionsError, "INSUFFICIENT_PERMISSIONS_ERROR", ""},
    {DefaultOuIsMissing, "DEFAULT_OU_IS_MISSING", ""},
  )

  # Describes a pool session.
  class WorkspacesPoolSession
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the session.
    member session_id : ::String, "SessionId", required: true

    # **Required.**
    # The identifier of the pool.
    member pool_id : ::String, "PoolId", required: true

    # **Required.**
    # The identifier of the user.
    member user_id : ::String, "UserId", required: true

    # The authentication method. The user is authenticated using a
    # WorkSpaces Pools URL (API) or SAML 2.0 federation (SAML).
    member authentication_type : (AWS::WorkSpaces::AuthenticationType | ::String), "AuthenticationType", converter: AWS::WorkSpaces::Converters::AuthenticationType

    # Specifies whether a user is connected to the pool session.
    member connection_state : (AWS::WorkSpaces::SessionConnectionState | ::String), "ConnectionState", converter: AWS::WorkSpaces::Converters::SessionConnectionState

    # The identifier for the instance hosting the session.
    member instance_id : ::String, "InstanceId"

    # The time that the pool session ended.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    # Describes the network details of the pool.
    member network_access_configuration : AWS::WorkSpaces::NetworkAccessConfiguration, "NetworkAccessConfiguration"

    # The time that the pool sission started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpaces::WorkspacesPoolState, WorkspacesPoolState,
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Running, "RUNNING", ""},
    {Starting, "STARTING", ""},
    {Stopped, "STOPPED", ""},
    {Stopping, "STOPPING", ""},
    {Updating, "UPDATING", ""},
  )
end
