require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTManagedIntegrations
  # Structure representing one abort config criteria.
  class AbortConfigCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action taken by the abort configuration.
    member action : (AWS::IoTManagedIntegrations::AbortCriteriaAction | ::String), "Action", converter: AWS::IoTManagedIntegrations::Converters::AbortCriteriaAction

    # Over-the-air (OTA) task abort criteria failure type.
    member failure_type : (AWS::IoTManagedIntegrations::AbortCriteriaFailureType | ::String), "FailureType", converter: AWS::IoTManagedIntegrations::Converters::AbortCriteriaFailureType

    # The minimum number of things that must receive task execution
    # notifications before the task can be aborted.
    member min_number_of_executed_things : ::Int32, "MinNumberOfExecutedThings"

    # The minimum percentage of over-the-air (OTA) task execution failures
    # that must occur to initiate the last abort.
    member threshold_percentage : ::Float64, "ThresholdPercentage", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::AbortCriteriaAction, AbortCriteriaAction,
    {Cancel, "CANCEL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::AbortCriteriaFailureType, AbortCriteriaFailureType,
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {All, "ALL", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # User is not authorized.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Structure containing information about an account association, including
  # its identifier, state, and related metadata.
  class AccountAssociationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the account association.
    member account_association_id : ::String, "AccountAssociationId", required: true

    # **Required.**
    # The current state of the account association, indicating its status in
    # the association lifecycle.
    member association_state : (AWS::IoTManagedIntegrations::AssociationState | ::String), "AssociationState", converter: AWS::IoTManagedIntegrations::Converters::AssociationState, required: true

    # The error message explaining any issues with the account association,
    # if applicable.
    member error_message : ::String, "ErrorMessage"

    # The identifier of the connector destination associated with this
    # account association.
    member connector_destination_id : ::String, "ConnectorDestinationId"

    # The name of the account association.
    member name : ::String, "Name"

    # A description of the account association.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the account association.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::AssociationState, AssociationState,
    {AssociationInProgress, "ASSOCIATION_IN_PROGRESS", ""},
    {AssociationFailed, "ASSOCIATION_FAILED", ""},
    {AssociationSucceeded, "ASSOCIATION_SUCCEEDED", ""},
    {AssociationDeleting, "ASSOCIATION_DELETING", ""},
    {RefreshTokenExpired, "REFRESH_TOKEN_EXPIRED", ""},
  )

  # The authentication configuration details for a connector destination,
  # including OAuth settings and other authentication parameters.
  class AuthConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The OAuth configuration settings used for authentication with the
    # third-party service.
    member o_auth : AWS::IoTManagedIntegrations::OAuthConfig, "oAuth"

    # The authorization materials for General Authorization.
    member general_authorization : ::Array(AWS::IoTManagedIntegrations::AuthMaterial), "GeneralAuthorization"

    define_shape_methods
  end

  # The updated authentication configuration details for a connector
  # destination.
  class AuthConfigUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated OAuth configuration settings for the authentication
    # configuration.
    member o_auth_update : AWS::IoTManagedIntegrations::OAuthUpdate, "oAuthUpdate"

    # The General Authorization update information containing authorization
    # materials to add or update.
    member general_authorization_update : AWS::IoTManagedIntegrations::GeneralAuthorizationUpdate, "GeneralAuthorizationUpdate"

    define_shape_methods
  end

  # The authorization material containing the Secrets Manager arn and
  # version.
  class AuthMaterial
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member secrets_manager : AWS::IoTManagedIntegrations::SecretsManager, "SecretsManager", required: true

    # **Required.**
    # The name of the authorization material.
    member auth_material_name : ::String, "AuthMaterialName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::AuthMaterialType, AuthMaterialType,
    {CustomProtocolQrBarCode, "CUSTOM_PROTOCOL_QR_BAR_CODE", ""},
    {WifiSetupQrBarCode, "WIFI_SETUP_QR_BAR_CODE", ""},
    {ZwaveQrBarCode, "ZWAVE_QR_BAR_CODE", ""},
    {ZigbeeQrBarCode, "ZIGBEE_QR_BAR_CODE", ""},
    {DiscoveredDevice, "DISCOVERED_DEVICE", ""},
    {PreOnboardedCloud, "PRE_ONBOARDED_CLOUD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::AuthType, AuthType,
    {Oauth, "OAUTH", ""},
  )

  # Action for an Amazon Web Services capability, containing the action
  # parameters for control.
  class CapabilityAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describe a capability action with a name.
    member name : ::String, "name", required: true

    # Describe a capability action with an reference.
    member ref : ::String, "ref"

    # Describe a capability action with an `actionTraceId` for a response
    # command.
    member action_trace_id : ::String, "actionTraceId"

    # Describe a capability action with a capability property.
    member parameters : ::AWS::Document, "parameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", ref="
      @ref.inspect(io)
      io << ", action_trace_id="
      @action_trace_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Report of all capabilities supported by the device.
  class CapabilityReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The version of the capability report.
    member version : ::String, "version", required: true

    # **Required.**
    # The endpoints used in the capability report.
    member endpoints : ::Array(AWS::IoTManagedIntegrations::CapabilityReportEndpoint), "endpoints", required: true

    # The numeric identifier of the node.
    member node_id : ::String, "nodeId"

    define_shape_methods
  end

  # The capability used in capability report.
  class CapabilityReportCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the schema version.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the capability.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the capability.
    member version : ::String, "version", required: true

    # **Required.**
    # The capability properties used in the capability report.
    member properties : ::Array(::String), "properties", required: true

    # **Required.**
    # The capability actions used in the capability report.
    member actions : ::Array(::String), "actions", required: true

    # **Required.**
    # The capability events used in the capability report.
    member events : ::Array(::String), "events", required: true

    define_shape_methods
  end

  # The endpoint used in the capability report.
  class CapabilityReportEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the endpoint used in the capability report.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of device.
    member device_types : ::Array(::String), "deviceTypes", required: true

    # **Required.**
    # The capabilities used in the capability report.
    member capabilities : ::Array(AWS::IoTManagedIntegrations::CapabilityReportCapability), "capabilities", required: true

    define_shape_methods
  end

  # Structure representing a capability schema item that defines the
  # functionality and features supported by a managed thing.
  class CapabilitySchemaItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The format of the capability schema, which defines how the schema is
    # structured and interpreted.
    member format : (AWS::IoTManagedIntegrations::SchemaVersionFormat | ::String), "Format", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionFormat, required: true

    # **Required.**
    # The unique identifier of the capability defined in the schema.
    member capability_id : ::String, "CapabilityId", required: true

    # **Required.**
    # The external identifier for the capability, used when referencing the
    # capability outside of the AWS ecosystem.
    member extrinsic_id : ::String, "ExtrinsicId", required: true

    # **Required.**
    # The version of the external capability definition, used to track
    # compatibility with external systems.
    member extrinsic_version : ::Int32, "ExtrinsicVersion", required: true

    # **Required.**
    # The actual schema definition that describes the capability's
    # properties, actions, and events.
    member schema : ::AWS::Document, "Schema", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::CloudConnectorType, CloudConnectorType,
    {Listed, "LISTED", ""},
    {Unlisted, "UNLISTED", ""},
  )

  # The command capabilities added for the managed thing
  class CommandCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Describe the capability with an id.
    member id : ::String, "id", required: true

    # **Required.**
    # Describe the capability with an name.
    member name : ::String, "name", required: true

    # **Required.**
    # Describe the capability with a version.
    member version : ::String, "version", required: true

    # **Required.**
    # Describe the command capability with the actions it supports.
    member actions : ::Array(AWS::IoTManagedIntegrations::CapabilityAction), "actions", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", actions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The endpoint for a managed thing when sending a command.
  class CommandEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the endpoint for a managed thing.
    member endpoint_id : ::String, "endpointId", required: true

    # **Required.**
    # Describe the endpoint with an id, a name, and the relevant
    # capabilities for sending commands.
    member capabilities : ::Array(AWS::IoTManagedIntegrations::CommandCapability), "capabilities", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_id="
      @endpoint_id.inspect(io)
      io << ", capabilities="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides the default encryption configuration error update details.
  class ConfigurationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code returned when the default encryption configuration
    # update fails.
    member code : ::String, "code"

    # The error message returned when the default encryption configuration
    # update fails.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::ConfigurationState, ConfigurationState,
    {Enabled, "ENABLED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Provides the status of the default encryption configuration for an
  # Amazon Web Services account.
  class ConfigurationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status state describing the default encryption configuration
    # update.
    member state : (AWS::IoTManagedIntegrations::ConfigurationState | ::String), "state", converter: AWS::IoTManagedIntegrations::Converters::ConfigurationState, required: true

    # The error details describing a failed default encryption configuration
    # update.
    member error : AWS::IoTManagedIntegrations::ConfigurationError, "error"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There is a conflict with the request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Structure containing summary information about a connector destination,
  # which defines how a cloud-to-cloud connector connects to a customer's
  # AWS account.
  class ConnectorDestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display name of the connector destination.
    member name : ::String, "Name"

    # A description of the connector destination.
    member description : ::String, "Description"

    # The identifier of the cloud connector associated with this connector
    # destination.
    member cloud_connector_id : ::String, "CloudConnectorId"

    # The unique identifier of the connector destination.
    member id : ::String, "Id"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::ConnectorEventOperation, ConnectorEventOperation,
    {DeviceCommandResponse, "DEVICE_COMMAND_RESPONSE", ""},
    {DeviceDiscovery, "DEVICE_DISCOVERY", ""},
    {DeviceEvent, "DEVICE_EVENT", ""},
    {DeviceCommandRequest, "DEVICE_COMMAND_REQUEST", ""},
  )

  # Structure describing a connector.
  class ConnectorItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display name of the C2C connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The configuration details for the cloud connector endpoint, including
    # connection parameters and authentication requirements.
    member endpoint_config : AWS::IoTManagedIntegrations::EndpointConfig, "EndpointConfig", required: true

    # A description of the C2C connector.
    member description : ::String, "Description"

    # The type of endpoint used for the C2C connector.
    member endpoint_type : (AWS::IoTManagedIntegrations::EndpointType | ::String), "EndpointType", converter: AWS::IoTManagedIntegrations::Converters::EndpointType

    # The identifier of the C2C connector.
    member id : ::String, "Id"

    # The type of cloud connector created.
    member type_ : (AWS::IoTManagedIntegrations::CloudConnectorType | ::String), "Type", converter: AWS::IoTManagedIntegrations::Converters::CloudConnectorType

    define_shape_methods
  end

  class CreateAccountAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The identifier of the connector destination.
    member connector_destination_id : ::String, "ConnectorDestinationId", required: true

    # The name of the destination for the new account association.
    member name : ::String, "Name"

    # A description of the account association request.
    member description : ::String, "Description"

    # A set of key/value pairs that are used to manage the account
    # association.
    member tags : ::Hash(::String, ::String), "Tags"

    # The General Authorization reference by authorization material name.
    member general_authorization : AWS::IoTManagedIntegrations::GeneralAuthorizationName, "GeneralAuthorization"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", connector_destination_id="
      @connector_destination_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", general_authorization="
      @general_authorization.inspect(io)
      io << ">"
    end
  end

  class CreateAccountAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Third-party IoT platform OAuth authorization server URL backed with
    # all the required parameters to perform end-user authentication. This
    # field will be empty when using General Authorization flows that do not
    # require OAuth.
    member o_auth_authorization_url : ::String, "OAuthAuthorizationUrl", default: "", required: true

    # **Required.**
    # The identifier for the account association request.
    member account_association_id : ::String, "AccountAssociationId", required: true

    # **Required.**
    # The current state of the account association request.
    member association_state : (AWS::IoTManagedIntegrations::AssociationState | ::String), "AssociationState", converter: AWS::IoTManagedIntegrations::Converters::AssociationState, required: true

    # The Amazon Resource Name (ARN) of the account association.
    member arn : ::String, "Arn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " o_auth_authorization_url="
      io << "[REDACTED]"
      io << ", account_association_id="
      @account_association_id.inspect(io)
      io << ", association_state="
      @association_state.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ">"
    end
  end

  class CreateCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The display name of the C2C connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The configuration details for the cloud connector endpoint, including
    # connection parameters and authentication requirements.
    member endpoint_config : AWS::IoTManagedIntegrations::EndpointConfig, "EndpointConfig", required: true

    # A description of the C2C connector.
    member description : ::String, "Description"

    # The type of endpoint used for the cloud connector, which defines how
    # the connector communicates with external services.
    member endpoint_type : (AWS::IoTManagedIntegrations::EndpointType | ::String), "EndpointType", converter: AWS::IoTManagedIntegrations::Converters::EndpointType

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCloudConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the newly created cloud connector.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateConnectorDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The display name of the connector destination.
    member name : ::String, "Name"

    # A description of the connector destination.
    member description : ::String, "Description"

    # **Required.**
    # The identifier of the C2C connector.
    member cloud_connector_id : ::String, "CloudConnectorId", required: true

    # The authentication type used for the connector destination, which
    # determines how credentials and access are managed.
    member auth_type : (AWS::IoTManagedIntegrations::AuthType | ::String), "AuthType", converter: AWS::IoTManagedIntegrations::Converters::AuthType

    # **Required.**
    # The authentication configuration details for the connector
    # destination, including OAuth settings and other authentication
    # parameters.
    member auth_config : AWS::IoTManagedIntegrations::AuthConfig, "AuthConfig", required: true

    # The AWS Secrets Manager configuration used to securely store and
    # manage sensitive information for the connector destination.
    member secrets_manager : AWS::IoTManagedIntegrations::SecretsManager, "SecretsManager"

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConnectorDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the C2C connector destination creation request.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateCredentialLockerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the credential locker.
    member name : ::String, "Name"

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    # A set of key/value pairs that are used to manage the credential
    # locker.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCredentialLockerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the credential locker creation request.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the credential locker.
    member arn : ::String, "Arn"

    # The timestamp value of when the credential locker request occurred.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer-managed destination.
    member delivery_destination_arn : ::String, "DeliveryDestinationArn", required: true

    # **Required.**
    # The destination type for the customer-managed destination.
    member delivery_destination_type : (AWS::IoTManagedIntegrations::DeliveryDestinationType | ::String), "DeliveryDestinationType", converter: AWS::IoTManagedIntegrations::Converters::DeliveryDestinationType, required: true

    # **Required.**
    # The name of the customer-managed destination.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the delivery destination role.
    member role_arn : ::String, "RoleArn", required: true

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    # The description of the customer-managed destination.
    member description : ::String, "Description"

    # **Deprecated since 06-25-2025.** Tags have been deprecated from this
    # api
    #
    # A set of key/value pairs that are used to manage the destination.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_destination_arn="
      @delivery_destination_arn.inspect(io)
      io << ", delivery_destination_type="
      @delivery_destination_type.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the customer-managed destination.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateEventLogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource for the event log configuration.
    member resource_type : ::String, "ResourceType", required: true

    # The identifier of the resource for the event log configuration.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The logging level for the event log configuration.
    member event_log_level : (AWS::IoTManagedIntegrations::LogLevel | ::String), "EventLogLevel", converter: AWS::IoTManagedIntegrations::Converters::LogLevel, required: true

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEventLogConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the event log configuration request.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateManagedThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of device used. This will be the hub controller, cloud
    # device, or AWS IoT device.
    member role : (AWS::IoTManagedIntegrations::Role | ::String), "Role", converter: AWS::IoTManagedIntegrations::Converters::Role, required: true

    # Owner of the device, usually an indication of whom the device belongs
    # to. This value should not contain personal identifiable information.
    member owner : ::String, "Owner"

    # The identifier of the credential for the managed thing.
    member credential_locker_id : ::String, "CredentialLockerId"

    # **Required.**
    # The authentication material defining the device connectivity setup
    # requests. The authorization materials used are the device bar code.
    member authentication_material : ::String, "AuthenticationMaterial", required: true

    # **Required.**
    # The type of authentication material used for device connectivity setup
    # requests.
    member authentication_material_type : (AWS::IoTManagedIntegrations::AuthMaterialType | ::String), "AuthenticationMaterialType", converter: AWS::IoTManagedIntegrations::Converters::AuthMaterialType, required: true

    # The Wi-Fi Simple Setup configuration for the managed thing, which
    # defines provisioning capabilities and timeout settings.
    member wi_fi_simple_setup_configuration : AWS::IoTManagedIntegrations::WiFiSimpleSetupConfiguration, "WiFiSimpleSetupConfiguration"

    # The serial number of the device.
    member serial_number : ::String, "SerialNumber"

    # The brand of the device.
    member brand : ::String, "Brand"

    # The model of the device.
    member model : ::String, "Model"

    # The name of the managed thing representing the physical device.
    member name : ::String, "Name"

    # A report of the capabilities for the managed thing.
    member capability_report : AWS::IoTManagedIntegrations::CapabilityReport, "CapabilityReport"

    # The capability schemas that define the functionality and features
    # supported by the managed thing, including device capabilities and
    # their associated properties.
    member capability_schemas : ::Array(AWS::IoTManagedIntegrations::CapabilitySchemaItem), "CapabilitySchemas"

    # **Deprecated since 06-25-2025.** Capabilities has been deprecated, use
    # CapabilityReport instead
    #
    # The capabilities of the device such as light bulb.
    member capabilities : ::String, "Capabilities"

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    # The classification of the managed thing such as light bulb or
    # thermostat.
    member classification : ::String, "Classification"

    # A set of key/value pairs that are used to manage the managed thing.
    member tags : ::Hash(::String, ::String), "Tags"

    # The metadata for the managed thing.
    #
    # **Note:**
    #
    # The `managedThing` `metadata` parameter is used for associating
    # attributes with a `managedThing` that can be used for grouping
    # over-the-air (OTA) tasks. Name value pairs in `metadata` can be used
    # in the `OtaTargetQueryString` parameter for the `CreateOtaTask` API
    # operation.
    member meta_data : ::Hash(::String, ::String), "MetaData"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role="
      @role.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", credential_locker_id="
      @credential_locker_id.inspect(io)
      io << ", authentication_material="
      io << "[REDACTED]"
      io << ", authentication_material_type="
      @authentication_material_type.inspect(io)
      io << ", wi_fi_simple_setup_configuration="
      @wi_fi_simple_setup_configuration.inspect(io)
      io << ", serial_number="
      io << "[REDACTED]"
      io << ", brand="
      io << "[REDACTED]"
      io << ", model="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", capability_report="
      @capability_report.inspect(io)
      io << ", capability_schemas="
      @capability_schemas.inspect(io)
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", classification="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ", meta_data="
      @meta_data.inspect(io)
      io << ">"
    end
  end

  class CreateManagedThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the managed thing.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the managed thing.
    member arn : ::String, "Arn"

    # The timestamp value of when the device creation request occurred.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of event triggering a device notification to the
    # customer-managed destination.
    member event_type : (AWS::IoTManagedIntegrations::EventType | ::String), "EventType", converter: AWS::IoTManagedIntegrations::Converters::EventType, required: true

    # **Required.**
    # The name of the destination for the notification configuration.
    member destination_name : ::String, "DestinationName", required: true

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    # **Deprecated since 06-25-2025.** Tags has been deprecated from this
    # api
    #
    # A set of key/value pairs that are used to manage the notification
    # configuration.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_type="
      @event_type.inspect(io)
      io << ", destination_name="
      @destination_name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of event triggering a device notification to the
    # customer-managed destination.
    member event_type : (AWS::IoTManagedIntegrations::EventType | ::String), "EventType", converter: AWS::IoTManagedIntegrations::Converters::EventType

    define_shape_methods
  end

  class CreateOtaTaskConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the over-the-air (OTA) task configuration.
    member description : ::String, "Description"

    # The name of the over-the-air (OTA) task.
    member name : ::String, "Name"

    # Describes the type of configuration used for the over-the-air (OTA)
    # task.
    member push_config : AWS::IoTManagedIntegrations::PushConfig, "PushConfig"

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      @description.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", push_config="
      @push_config.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateOtaTaskConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the over-the-air (OTA) task configuration.
    member task_configuration_id : ::String, "TaskConfigurationId"

    define_shape_methods
  end

  class CreateOtaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the over-the-air (OTA) task.
    member description : ::String, "Description"

    # **Required.**
    # The URL to the Amazon S3 bucket where the over-the-air (OTA) task is
    # stored.
    member s3_url : ::String, "S3Url", required: true

    # The connection protocol the over-the-air (OTA) task uses to update the
    # device.
    member protocol : (AWS::IoTManagedIntegrations::OtaProtocol | ::String), "Protocol", converter: AWS::IoTManagedIntegrations::Converters::OtaProtocol

    # The device targeted for the over-the-air (OTA) task.
    member target : ::Array(::String), "Target"

    # The identifier for the over-the-air (OTA) task configuration.
    member task_configuration_id : ::String, "TaskConfigurationId"

    # The deployment mechanism for the over-the-air (OTA) task.
    member ota_mechanism : (AWS::IoTManagedIntegrations::OtaMechanism | ::String), "OtaMechanism", converter: AWS::IoTManagedIntegrations::Converters::OtaMechanism

    # **Required.**
    # The frequency type for the over-the-air (OTA) task.
    member ota_type : (AWS::IoTManagedIntegrations::OtaType | ::String), "OtaType", converter: AWS::IoTManagedIntegrations::Converters::OtaType, required: true

    # The query string to add things to the thing group.
    member ota_target_query_string : ::String, "OtaTargetQueryString"

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    member ota_scheduling_config : AWS::IoTManagedIntegrations::OtaTaskSchedulingConfig, "OtaSchedulingConfig"

    member ota_task_execution_retry_config : AWS::IoTManagedIntegrations::OtaTaskExecutionRetryConfig, "OtaTaskExecutionRetryConfig"

    # A set of key/value pairs that are used to manage the over-the-air
    # (OTA) task.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      @description.inspect(io)
      io << ", s3_url="
      @s3_url.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", task_configuration_id="
      @task_configuration_id.inspect(io)
      io << ", ota_mechanism="
      @ota_mechanism.inspect(io)
      io << ", ota_type="
      @ota_type.inspect(io)
      io << ", ota_target_query_string="
      @ota_target_query_string.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", ota_scheduling_config="
      @ota_scheduling_config.inspect(io)
      io << ", ota_task_execution_retry_config="
      @ota_task_execution_retry_config.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateOtaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the over-the-air (OTA) task.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) of the over-the-air (OTA) task.
    member task_arn : ::String, "TaskArn"

    # A description of the over-the-air (OTA) task.
    member description : ::String, "Description"

    define_shape_methods
  end

  class CreateProvisioningProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of provisioning workflow the device uses for onboarding to
    # IoT managed integrations.
    member provisioning_type : (AWS::IoTManagedIntegrations::ProvisioningType | ::String), "ProvisioningType", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningType, required: true

    # The body of the PEM-encoded certificate authority (CA) certificate.
    member ca_certificate : ::String, "CaCertificate"

    # The body of the PEM-encoded claim certificate. If a claim certificate
    # is provided, it will be used for the provisioning profile. Otherwise,
    # a claim certificate will be generated.
    member claim_certificate : ::String, "ClaimCertificate"

    # The name of the provisioning profile.
    member name : ::String, "Name"

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    # A set of key/value pairs that are used to manage the provisioning
    # profile.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provisioning_type="
      @provisioning_type.inspect(io)
      io << ", ca_certificate="
      io << "[REDACTED]"
      io << ", claim_certificate="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateProvisioningProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the provisioning profile.
    member arn : ::String, "Arn"

    # The name of the provisioning profile.
    member name : ::String, "Name"

    # The type of provisioning workflow the device uses for onboarding to
    # IoT managed integrations.
    member provisioning_type : (AWS::IoTManagedIntegrations::ProvisioningType | ::String), "ProvisioningType", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningType

    # The identifier of the provisioning profile.
    member id : ::String, "Id"

    # The status of a provisioning profile.
    member status : (AWS::IoTManagedIntegrations::ProvisioningProfileStatus | ::String), "Status", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningProfileStatus

    # The body of the PEM-encoded claim certificate.
    member claim_certificate : ::String, "ClaimCertificate"

    # The private key of the claim certificate. This may be stored securely
    # on the device for validating the connection endpoint with IoT managed
    # integrations using the public key.
    member claim_certificate_private_key : ::String, "ClaimCertificatePrivateKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", provisioning_type="
      @provisioning_type.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", claim_certificate="
      io << "[REDACTED]"
      io << ", claim_certificate_private_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Structure describing one Credential Locker.
  class CredentialLockerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the credential locker.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the credential locker.
    member arn : ::String, "Arn"

    # The name of the credential locker.
    member name : ::String, "Name"

    # The timestampe value of when the credential locker was created at.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  class DeleteAccountAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the account association to be deleted.
    member account_association_id : ::String, "AccountAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountAssociationId"}

    define_shape_methods
  end

  class DeleteCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the cloud connector.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteConnectorDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the connector destination.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteCredentialLockerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the credential locker.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the customer-managed destination.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteEventLogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the event log configuration.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteManagedThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the managed thing.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # When set to `TRUE`, a forceful deteletion of the managed thing will
    # occur. When set to `FALSE`, a non-forceful deletion of the managed
    # thing will occur.
    member force : ::Bool, "Force", ignore_serialize: true, http: {location: :query, wire: "Force"}

    define_shape_methods
  end

  class DeleteNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of event triggering a device notification to the
    # customer-managed destination.
    member event_type : (AWS::IoTManagedIntegrations::EventType | ::String), "EventType", converter: AWS::IoTManagedIntegrations::Converters::EventType, ignore_serialize: true, required: true, http: {location: :label, wire: "EventType"}

    define_shape_methods
  end

  class DeleteOtaTaskConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the over-the-air (OTA) task configuration.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteOtaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the over-the-air (OTA) task.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class DeleteProvisioningProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the provisioning profile.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::DeliveryDestinationType, DeliveryDestinationType,
    {Kinesis, "KINESIS", ""},
  )

  # Request for deregister a managed thing from account association
  class DeregisterAccountAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the managed thing to be deregistered from the
    # account association.
    member managed_thing_id : ::String, "ManagedThingId", required: true

    # **Required.**
    # The unique identifier of the account association to be deregistered.
    member account_association_id : ::String, "AccountAssociationId", required: true

    define_shape_methods
  end

  # Structure describing a destination for IoT managed integrations to
  # deliver notifications for a device.
  class DestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the customer-managed destination.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the customer-managed destination.
    member delivery_destination_arn : ::String, "DeliveryDestinationArn"

    # The destination type for the customer-managed destination.
    member delivery_destination_type : (AWS::IoTManagedIntegrations::DeliveryDestinationType | ::String), "DeliveryDestinationType", converter: AWS::IoTManagedIntegrations::Converters::DeliveryDestinationType

    # The name of the customer-managed destination.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the delivery destination.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Describe the device using the relevant metadata and supported clusters
  # for device discovery.
  class Device
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The device id as defined by the connector.
    #
    # **Note:**
    #
    # This parameter is used for cloud-to-cloud devices only.
    member connector_device_id : ::String, "ConnectorDeviceId", required: true

    # **Required.**
    # The capability report for the device.
    member capability_report : AWS::IoTManagedIntegrations::MatterCapabilityReport, "CapabilityReport", required: true

    # The name of the device as defined by the connector.
    member connector_device_name : ::String, "ConnectorDeviceName"

    # Report of all capabilities supported by the device.
    member capability_schemas : ::Array(AWS::IoTManagedIntegrations::CapabilitySchemaItem), "CapabilitySchemas"

    # The metadata attributes for a device.
    member device_metadata : ::AWS::Document, "DeviceMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_device_id="
      io << "[REDACTED]"
      io << ", capability_report="
      @capability_report.inspect(io)
      io << ", connector_device_name="
      @connector_device_name.inspect(io)
      io << ", capability_schemas="
      @capability_schemas.inspect(io)
      io << ", device_metadata="
      @device_metadata.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::DeviceDiscoveryStatus, DeviceDiscoveryStatus,
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Structure containing summary information about a device discovery job,
  # including its identifier, type, and status.
  class DeviceDiscoverySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the device discovery job.
    member id : ::String, "Id"

    # The type of discovery process used to find devices.
    member discovery_type : (AWS::IoTManagedIntegrations::DiscoveryType | ::String), "DiscoveryType", converter: AWS::IoTManagedIntegrations::Converters::DiscoveryType

    # The current status of the device discovery job.
    member status : (AWS::IoTManagedIntegrations::DeviceDiscoveryStatus | ::String), "Status", converter: AWS::IoTManagedIntegrations::Converters::DeviceDiscoveryStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::DisconnectReasonValue, DisconnectReasonValue,
    {AuthError, "AUTH_ERROR", ""},
    {ClientInitiatedDisconnect, "CLIENT_INITIATED_DISCONNECT", ""},
    {ClientError, "CLIENT_ERROR", ""},
    {ConnectionLost, "CONNECTION_LOST", ""},
    {DuplicateClientid, "DUPLICATE_CLIENTID", ""},
    {ForbiddenAccess, "FORBIDDEN_ACCESS", ""},
    {MqttKeepAliveTimeout, "MQTT_KEEP_ALIVE_TIMEOUT", ""},
    {ServerError, "SERVER_ERROR", ""},
    {ServerInitiatedDisconnect, "SERVER_INITIATED_DISCONNECT", ""},
    {Throttled, "THROTTLED", ""},
    {WebsocketTtlExpiration, "WEBSOCKET_TTL_EXPIRATION", ""},
    {CustomauthTtlExpiration, "CUSTOMAUTH_TTL_EXPIRATION", ""},
    {Unknown, "UNKNOWN", ""},
    {None, "NONE", ""},
  )

  # Structure containing summary information about a device discovered
  # during a device discovery job.
  class DiscoveredDeviceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The third-party device identifier as defined by the connector. This
    # identifier must not contain personal identifiable information (PII).
    member connector_device_id : ::String, "ConnectorDeviceId"

    # The name of the device as defined by the connector or third-party
    # system.
    member connector_device_name : ::String, "ConnectorDeviceName"

    # The list of device types or categories that the discovered device
    # belongs to.
    member device_types : ::Array(::String), "DeviceTypes"

    # The identifier of the managed thing created for this discovered
    # device, if one exists.
    member managed_thing_id : ::String, "ManagedThingId"

    # The status of the discovered device, indicating whether it has been
    # added, removed, or modified since the last discovery.
    member modification : (AWS::IoTManagedIntegrations::DiscoveryModification | ::String), "Modification", converter: AWS::IoTManagedIntegrations::Converters::DiscoveryModification

    # The timestamp indicating when the device was discovered.
    member discovered_at : ::Time, "DiscoveredAt", converter: AWS::JSON::EpochSecondsConverter

    # The brand of the discovered device.
    member brand : ::String, "Brand"

    # The model of the discovered device.
    member model : ::String, "Model"

    # The authentication material required for connecting to the discovered
    # device, such as credentials or tokens.
    member authentication_material : ::String, "AuthenticationMaterial"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_device_id="
      io << "[REDACTED]"
      io << ", connector_device_name="
      @connector_device_name.inspect(io)
      io << ", device_types="
      @device_types.inspect(io)
      io << ", managed_thing_id="
      @managed_thing_id.inspect(io)
      io << ", modification="
      @modification.inspect(io)
      io << ", discovered_at="
      @discovered_at.inspect(io)
      io << ", brand="
      io << "[REDACTED]"
      io << ", model="
      io << "[REDACTED]"
      io << ", authentication_material="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::DiscoveryAuthMaterialType, DiscoveryAuthMaterialType,
    {ZwaveInstallCode, "ZWAVE_INSTALL_CODE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::DiscoveryModification, DiscoveryModification,
    {Discovered, "DISCOVERED", ""},
    {Updated, "UPDATED", ""},
    {NoChange, "NO_CHANGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::DiscoveryType, DiscoveryType,
    {Zwave, "ZWAVE", ""},
    {Zigbee, "ZIGBEE", ""},
    {Cloud, "CLOUD", ""},
    {Custom, "CUSTOM", ""},
    {ControllerCapabilityRediscovery, "CONTROLLER_CAPABILITY_REDISCOVERY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::EncryptionType, EncryptionType,
    {ManagedIntegrationsDefaultEncryption, "MANAGED_INTEGRATIONS_DEFAULT_ENCRYPTION", ""},
    {CustomerKeyEncryption, "CUSTOMER_KEY_ENCRYPTION", ""},
  )

  # The configuration details for an endpoint, which defines how to connect
  # to and communicate with external services.
  class EndpointConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Lambda function configuration for the endpoint, used when the
    # endpoint communicates through an AWS Lambda function.
    member lambda : AWS::IoTManagedIntegrations::LambdaConfig, "lambda"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::EndpointType, EndpointType,
    {Lambda, "LAMBDA", ""},
  )

  # List of event log configurations.
  class EventLogConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the event log configuration.
    member id : ::String, "Id"

    # The type of resource for the event log configuration.
    member resource_type : ::String, "ResourceType"

    # The identifier of the resource for the event log configuration.
    member resource_id : ::String, "ResourceId"

    # The logging level for the event log configuration.
    member event_log_level : (AWS::IoTManagedIntegrations::LogLevel | ::String), "EventLogLevel", converter: AWS::IoTManagedIntegrations::Converters::LogLevel

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::EventType, EventType,
    {DeviceCommand, "DEVICE_COMMAND", ""},
    {DeviceCommandRequest, "DEVICE_COMMAND_REQUEST", ""},
    {DeviceDiscoveryStatus, "DEVICE_DISCOVERY_STATUS", ""},
    {DeviceEvent, "DEVICE_EVENT", ""},
    {DeviceLifeCycle, "DEVICE_LIFE_CYCLE", ""},
    {DeviceState, "DEVICE_STATE", ""},
    {DeviceOta, "DEVICE_OTA", ""},
    {DeviceWss, "DEVICE_WSS", ""},
    {ConnectorAssociation, "CONNECTOR_ASSOCIATION", "**Deprecated since 2025-06-25.** CONNECTOR_ASSOCIATION is deprecated"},
    {AccountAssociation, "ACCOUNT_ASSOCIATION", ""},
    {ConnectorErrorReport, "CONNECTOR_ERROR_REPORT", ""},
  )

  # Structure representing exponential rate of rollout for an over-the-air
  # (OTA) task.
  class ExponentialRolloutRate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The base rate per minute for the rollout of an over-the-air (OTA)
    # task.
    member base_rate_per_minute : ::Int32, "BaseRatePerMinute"

    # The incremental factor for increasing the rollout rate of an
    # over-the-air (OTA) task.
    member increment_factor : ::Float64, "IncrementFactor", converter: AWS::JSON::Float64Converter

    # The criteria for increasing the rollout rate of an over-the-air (OTA)
    # task.
    member rate_increase_criteria : AWS::IoTManagedIntegrations::RolloutRateIncreaseCriteria, "RateIncreaseCriteria"

    define_shape_methods
  end

  # The General Authorization reference by authorization material name.
  class GeneralAuthorizationName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the authorization material.
    member auth_material_name : ::String, "AuthMaterialName"

    define_shape_methods
  end

  # The General Authorization update information containing authorization
  # materials to add or update.
  class GeneralAuthorizationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The authorization materials to add.
    member auth_materials_to_add : ::Array(AWS::IoTManagedIntegrations::AuthMaterial), "AuthMaterialsToAdd"

    # The authorization materials to update.
    member auth_materials_to_update : ::Array(AWS::IoTManagedIntegrations::AuthMaterial), "AuthMaterialsToUpdate"

    define_shape_methods
  end

  class GetAccountAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the account association to retrieve.
    member account_association_id : ::String, "AccountAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountAssociationId"}

    define_shape_methods
  end

  class GetAccountAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the retrieved account association.
    member account_association_id : ::String, "AccountAssociationId", required: true

    # **Required.**
    # The current status state for the account association.
    member association_state : (AWS::IoTManagedIntegrations::AssociationState | ::String), "AssociationState", converter: AWS::IoTManagedIntegrations::Converters::AssociationState, required: true

    # **Required.**
    # Third party IoT platform OAuth authorization server URL backed with
    # all the required parameters to perform end-user authentication. This
    # field will be empty when using General Authorization flows that do not
    # require OAuth.
    member o_auth_authorization_url : ::String, "OAuthAuthorizationUrl", default: "", required: true

    # The error message explaining the current account association error.
    member error_message : ::String, "ErrorMessage"

    # The identifier of the connector destination associated with this
    # account association.
    member connector_destination_id : ::String, "ConnectorDestinationId"

    # The name of the account association.
    member name : ::String, "Name"

    # The description of the account association.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the account association.
    member arn : ::String, "Arn"

    # A set of key/value pairs that are used to manage the account
    # association.
    member tags : ::Hash(::String, ::String), "Tags"

    # The General Authorization reference by authorization material name.
    member general_authorization : AWS::IoTManagedIntegrations::GeneralAuthorizationName, "GeneralAuthorization"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_association_id="
      @account_association_id.inspect(io)
      io << ", association_state="
      @association_state.inspect(io)
      io << ", o_auth_authorization_url="
      io << "[REDACTED]"
      io << ", error_message="
      @error_message.inspect(io)
      io << ", connector_destination_id="
      @connector_destination_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", general_authorization="
      @general_authorization.inspect(io)
      io << ">"
    end
  end

  class GetCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the C2C connector.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetCloudConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display name of the C2C connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # The configuration details for the cloud connector endpoint, including
    # connection parameters and authentication requirements.
    member endpoint_config : AWS::IoTManagedIntegrations::EndpointConfig, "EndpointConfig", required: true

    # A description of the C2C connector.
    member description : ::String, "Description"

    # The type of endpoint used for the cloud connector, which defines how
    # the connector communicates with external services.
    member endpoint_type : (AWS::IoTManagedIntegrations::EndpointType | ::String), "EndpointType", converter: AWS::IoTManagedIntegrations::Converters::EndpointType

    # The unique identifier of the cloud connector.
    member id : ::String, "Id"

    # The type of cloud connector created.
    member type_ : (AWS::IoTManagedIntegrations::CloudConnectorType | ::String), "Type", converter: AWS::IoTManagedIntegrations::Converters::CloudConnectorType

    define_shape_methods
  end

  class GetConnectorDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the C2C connector destination.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetConnectorDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The display name of the connector destination.
    member name : ::String, "Name"

    # A description of the connector destination.
    member description : ::String, "Description"

    # The identifier of the C2C connector.
    member cloud_connector_id : ::String, "CloudConnectorId"

    # The unique identifier of the connector destination.
    member id : ::String, "Id"

    # The authentication type used for the connector destination, which
    # determines how credentials and access are managed.
    member auth_type : (AWS::IoTManagedIntegrations::AuthType | ::String), "AuthType", converter: AWS::IoTManagedIntegrations::Converters::AuthType

    # The authentication configuration details for the connector
    # destination, including OAuth settings and other authentication
    # parameters.
    member auth_config : AWS::IoTManagedIntegrations::AuthConfig, "AuthConfig"

    # The AWS Secrets Manager configuration used to securely store and
    # manage sensitive information for the connector destination.
    member secrets_manager : AWS::IoTManagedIntegrations::SecretsManager, "SecretsManager"

    # The URL where users are redirected after completing the OAuth
    # authorization process for the connector destination.
    member o_auth_complete_redirect_url : ::String, "OAuthCompleteRedirectUrl"

    define_shape_methods
  end

  class GetCredentialLockerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the credential locker.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetCredentialLockerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the credential locker.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the credential locker.
    member arn : ::String, "Arn"

    # The name of the credential locker.
    member name : ::String, "Name"

    # The timestamp value of when the credential locker requset occurred.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A set of key/value pairs that are used to manage the credential
    # locker.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCustomEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetCustomEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IoT managed integrations dedicated, custom endpoint for the device
    # to route traffic through.
    member endpoint_address : ::String, "EndpointAddress", required: true

    define_shape_methods
  end

  class GetDefaultEncryptionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetDefaultEncryptionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the status of the default encryption configuration for an
    # Amazon Web Services account.
    member configuration_status : AWS::IoTManagedIntegrations::ConfigurationStatus, "configurationStatus", required: true

    # **Required.**
    # The type of encryption used for the encryption configuration.
    member encryption_type : (AWS::IoTManagedIntegrations::EncryptionType | ::String), "encryptionType", converter: AWS::IoTManagedIntegrations::Converters::EncryptionType, required: true

    # The Key Amazon Resource Name (ARN) of the AWS KMS key used for KMS
    # encryption if you use `KMS_BASED_ENCRYPTION`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class GetDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the customer-managed destination.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the customer-managed destination.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the customer-managed destination.
    member delivery_destination_arn : ::String, "DeliveryDestinationArn"

    # The destination type for the customer-managed destination.
    member delivery_destination_type : (AWS::IoTManagedIntegrations::DeliveryDestinationType | ::String), "DeliveryDestinationType", converter: AWS::IoTManagedIntegrations::Converters::DeliveryDestinationType

    # The name of the customer-managed destination.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the delivery destination role.
    member role_arn : ::String, "RoleArn"

    # The timestamp value of when the destination creation requset occurred.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp value of when the destination update requset occurred.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 06-25-2025.** Tags has been deprecated from this
    # api
    #
    # A set of key/value pairs that are used to manage the customer-managed
    # destination.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      @description.inspect(io)
      io << ", delivery_destination_arn="
      @delivery_destination_arn.inspect(io)
      io << ", delivery_destination_type="
      @delivery_destination_type.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDeviceDiscoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the device discovery job request.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetDeviceDiscoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the device discovery job request.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the device discovery job request.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The discovery type supporting the type of device to be discovered in
    # the device discovery job request.
    member discovery_type : (AWS::IoTManagedIntegrations::DiscoveryType | ::String), "DiscoveryType", converter: AWS::IoTManagedIntegrations::Converters::DiscoveryType, required: true

    # **Required.**
    # The status of the device discovery job request.
    member status : (AWS::IoTManagedIntegrations::DeviceDiscoveryStatus | ::String), "Status", converter: AWS::IoTManagedIntegrations::Converters::DeviceDiscoveryStatus, required: true

    # **Required.**
    # The timestamp value for the start time of the device discovery.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The id of the end-user's IoT hub.
    member controller_id : ::String, "ControllerId"

    # **Deprecated since 2025-06-25.** ConnectorAssociationId has been
    # deprecated
    #
    # The ID tracking the current discovery process for one connector
    # association.
    member connector_association_id : ::String, "ConnectorAssociationId"

    # The identifier of the account association used for the device
    # discovery.
    member account_association_id : ::String, "AccountAssociationId"

    # The timestamp value for the completion time of the device discovery.
    member finished_at : ::Time, "FinishedAt", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 06-25-2025.** Tags have been deprecated from this
    # api
    #
    # A set of key/value pairs that are used to manage the device discovery
    # request.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", discovery_type="
      @discovery_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", controller_id="
      @controller_id.inspect(io)
      io << ", connector_association_id="
      @connector_association_id.inspect(io)
      io << ", account_association_id="
      @account_association_id.inspect(io)
      io << ", finished_at="
      @finished_at.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEventLogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the event log configuration.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetEventLogConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the event log configuration.
    member id : ::String, "Id"

    # The type of resource for the event log configuration.
    member resource_type : ::String, "ResourceType"

    # The identifier of the resource for the event log configuration.
    member resource_id : ::String, "ResourceId"

    # The logging level for the event log configuration.
    member event_log_level : (AWS::IoTManagedIntegrations::LogLevel | ::String), "EventLogLevel", converter: AWS::IoTManagedIntegrations::Converters::LogLevel

    define_shape_methods
  end

  class GetHubConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetHubConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-defined integer value that represents the hub token timer
    # expiry setting in seconds.
    member hub_token_timer_expiry_setting_in_seconds : ::Int64, "HubTokenTimerExpirySettingInSeconds"

    # The timestamp value of when the hub configuration was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetManagedThingCapabilitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the device.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetManagedThingCapabilitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the device.
    member managed_thing_id : ::String, "ManagedThingId"

    # **Deprecated since 06-25-2025.** Capabilities has been deprecated, use
    # CapabilityReport instead
    #
    # The capabilities of the device such as light bulb.
    member capabilities : ::String, "Capabilities"

    # A report of the capabilities for the managed thing.
    member capability_report : AWS::IoTManagedIntegrations::CapabilityReport, "CapabilityReport"

    define_shape_methods
  end

  class GetManagedThingCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the managed thing.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetManagedThingCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the managed thing.
    member managed_thing_id : ::String, "ManagedThingId"

    # The PEM-encoded certificate for the managed thing.
    member certificate_pem : ::String, "CertificatePem"

    define_shape_methods
  end

  class GetManagedThingConnectivityDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of a managed thing.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetManagedThingConnectivityDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of a managed thing.
    member managed_thing_id : ::String, "ManagedThingId"

    # The connectivity status for a managed thing.
    member connected : ::Bool, "Connected"

    # The timestamp value of when the connectivity status for a managed
    # thing was last taken.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the connectivity disconnect with the managed thing.
    member disconnect_reason : (AWS::IoTManagedIntegrations::DisconnectReasonValue | ::String), "DisconnectReason", converter: AWS::IoTManagedIntegrations::Converters::DisconnectReasonValue

    define_shape_methods
  end

  class GetManagedThingMetaDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The managed thing id.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetManagedThingMetaDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The managed thing id.
    member managed_thing_id : ::String, "ManagedThingId"

    # The metadata for the managed thing.
    member meta_data : ::Hash(::String, ::String), "MetaData"

    define_shape_methods
  end

  class GetManagedThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the managed thing.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetManagedThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the managed thing.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the managed thing.
    member arn : ::String, "Arn"

    # Owner of the device, usually an indication of whom the device belongs
    # to. This value should not contain personal identifiable information.
    member owner : ::String, "Owner"

    # The identifier of the credential locker for the managed thing.
    member credential_locker_id : ::String, "CredentialLockerId"

    # The id of the advertised product.
    member advertised_product_id : ::String, "AdvertisedProductId"

    # The type of device used. This will be the Amazon Web Services hub
    # controller, cloud device, or IoT device.
    member role : (AWS::IoTManagedIntegrations::Role | ::String), "Role", converter: AWS::IoTManagedIntegrations::Converters::Role

    # The provisioning status of the device in the provisioning workflow for
    # onboarding to IoT managed integrations. For more information, see
    # [Device
    # Provisioning](https://docs.aws.amazon.com/iot-mi/latest/devguide/device-provisioning.html).
    member provisioning_status : (AWS::IoTManagedIntegrations::ProvisioningStatus | ::String), "ProvisioningStatus", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningStatus

    # The name of the managed thing representing the physical device.
    member name : ::String, "Name"

    # The model of the device.
    member model : ::String, "Model"

    # The brand of the device.
    member brand : ::String, "Brand"

    # The serial number of the device.
    member serial_number : ::String, "SerialNumber"

    # The universal product code (UPC) of the device model. The UPC is
    # typically used in the United States of America and Canada.
    member universal_product_code : ::String, "UniversalProductCode"

    # The unique 13 digit number that identifies the managed thing.
    member international_article_number : ::String, "InternationalArticleNumber"

    # **Deprecated since 2025-06-25.** ConnectorPolicyId is deprecated
    #
    # The id of the connector policy.
    #
    # **Note:**
    #
    # This parameter is used for cloud-to-cloud devices only.
    member connector_policy_id : ::String, "ConnectorPolicyId"

    # The identifier of the connector destination associated with this
    # managed thing.
    member connector_destination_id : ::String, "ConnectorDestinationId"

    # The third-party device id as defined by the connector. This device id
    # must not contain personal identifiable information (PII).
    #
    # **Note:**
    #
    # This parameter is used for cloud-to-cloud devices only.
    member connector_device_id : ::String, "ConnectorDeviceId"

    # A Zwave device-specific key used during device activation.
    #
    # **Note:**
    #
    # This parameter is used for Zwave devices only.
    member device_specific_key : ::String, "DeviceSpecificKey"

    # The media access control (MAC) address for the device represented by
    # the managed thing.
    #
    # **Note:**
    #
    # This parameter is used for Zigbee devices only.
    member mac_address : ::String, "MacAddress"

    # Id of the controller device used for the discovery job.
    member parent_controller_id : ::String, "ParentControllerId"

    # The classification of the managed thing such as light bulb or
    # thermostat.
    member classification : ::String, "Classification"

    # The timestamp value of when the device creation request occurred.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp value of when the managed thing was last updated at.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestampe value of when the device was activated.
    member activated_at : ::Time, "ActivatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The network mode for the hub-connected device.
    member hub_network_mode : (AWS::IoTManagedIntegrations::HubNetworkMode | ::String), "HubNetworkMode", converter: AWS::IoTManagedIntegrations::Converters::HubNetworkMode

    # The metadata for the managed thing.
    member meta_data : ::Hash(::String, ::String), "MetaData"

    # A set of key/value pairs that are used to manage the managed thing.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Wi-Fi Simple Setup configuration for the managed thing, which
    # defines provisioning capabilities and timeout settings.
    member wi_fi_simple_setup_configuration : AWS::IoTManagedIntegrations::WiFiSimpleSetupConfiguration, "WiFiSimpleSetupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", credential_locker_id="
      @credential_locker_id.inspect(io)
      io << ", advertised_product_id="
      @advertised_product_id.inspect(io)
      io << ", role="
      @role.inspect(io)
      io << ", provisioning_status="
      @provisioning_status.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", model="
      io << "[REDACTED]"
      io << ", brand="
      io << "[REDACTED]"
      io << ", serial_number="
      io << "[REDACTED]"
      io << ", universal_product_code="
      io << "[REDACTED]"
      io << ", international_article_number="
      io << "[REDACTED]"
      io << ", connector_policy_id="
      @connector_policy_id.inspect(io)
      io << ", connector_destination_id="
      @connector_destination_id.inspect(io)
      io << ", connector_device_id="
      io << "[REDACTED]"
      io << ", device_specific_key="
      io << "[REDACTED]"
      io << ", mac_address="
      io << "[REDACTED]"
      io << ", parent_controller_id="
      @parent_controller_id.inspect(io)
      io << ", classification="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", activated_at="
      @activated_at.inspect(io)
      io << ", hub_network_mode="
      @hub_network_mode.inspect(io)
      io << ", meta_data="
      @meta_data.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", wi_fi_simple_setup_configuration="
      @wi_fi_simple_setup_configuration.inspect(io)
      io << ">"
    end
  end

  class GetManagedThingStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the device.
    member managed_thing_id : ::String, "ManagedThingId", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagedThingId"}

    define_shape_methods
  end

  class GetManagedThingStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The device endpoint.
    member endpoints : ::Array(AWS::IoTManagedIntegrations::StateEndpoint), "Endpoints", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoints="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of event triggering a device notification to the
    # customer-managed destination.
    member event_type : (AWS::IoTManagedIntegrations::EventType | ::String), "EventType", converter: AWS::IoTManagedIntegrations::Converters::EventType, ignore_serialize: true, required: true, http: {location: :label, wire: "EventType"}

    define_shape_methods
  end

  class GetNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of event triggering a device notification to the
    # customer-managed destination.
    member event_type : (AWS::IoTManagedIntegrations::EventType | ::String), "EventType", converter: AWS::IoTManagedIntegrations::Converters::EventType

    # The name of the destination for the notification configuration.
    member destination_name : ::String, "DestinationName"

    # The timestamp value of when the notification configuration was
    # created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp value of when the notification configuration was last
    # updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated since 06-25-2025.** Tags has been deprecated for this api
    #
    # A set of key/value pairs that are used to manage the notification
    # configuration.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_type="
      @event_type.inspect(io)
      io << ", destination_name="
      @destination_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetOtaTaskConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The over-the-air (OTA) task configuration id.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetOtaTaskConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The over-the-air (OTA) task configuration id.
    member task_configuration_id : ::String, "TaskConfigurationId"

    # The name of the over-the-air (OTA) task configuration.
    member name : ::String, "Name"

    # Describes the type of configuration used for the over-the-air (OTA)
    # task.
    member push_config : AWS::IoTManagedIntegrations::PushConfig, "PushConfig"

    # A description of the over-the-air (OTA) task configuration.
    member description : ::String, "Description"

    # The timestamp value of when the over-the-air (OTA) task configuration
    # was created at.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_configuration_id="
      @task_configuration_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", push_config="
      @push_config.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  class GetOtaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The over-the-air (OTA) task id.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetOtaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the over-the-air (OTA) task.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) of the over-the-air (OTA) task
    member task_arn : ::String, "TaskArn"

    # The description of the over-the-air (OTA) task.
    member description : ::String, "Description"

    # The URL to the Amazon S3 bucket where the over-the-air (OTA) task is
    # stored.
    member s3_url : ::String, "S3Url"

    # The connection protocol the over-the-air (OTA) task uses to update the
    # device.
    member protocol : (AWS::IoTManagedIntegrations::OtaProtocol | ::String), "Protocol", converter: AWS::IoTManagedIntegrations::Converters::OtaProtocol

    # The frequency type for the over-the-air (OTA) task.
    member ota_type : (AWS::IoTManagedIntegrations::OtaType | ::String), "OtaType", converter: AWS::IoTManagedIntegrations::Converters::OtaType

    # The query string to add things to the thing group.
    member ota_target_query_string : ::String, "OtaTargetQueryString"

    # The deployment mechanism for the over-the-air (OTA) task.
    member ota_mechanism : (AWS::IoTManagedIntegrations::OtaMechanism | ::String), "OtaMechanism", converter: AWS::IoTManagedIntegrations::Converters::OtaMechanism

    # The device targeted for the over-the-air (OTA) task.
    member target : ::Array(::String), "Target"

    # The timestamp value of when the over-the-air (OTA) task was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp value of when the over-the-air (OTA) task was last
    # updated at.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The identifier for the over-the-air (OTA) task configuration.
    member task_configuration_id : ::String, "TaskConfigurationId"

    # The processing details of all over-the-air (OTA) tasks.
    member task_processing_details : AWS::IoTManagedIntegrations::TaskProcessingDetails, "TaskProcessingDetails"

    member ota_scheduling_config : AWS::IoTManagedIntegrations::OtaTaskSchedulingConfig, "OtaSchedulingConfig"

    member ota_task_execution_retry_config : AWS::IoTManagedIntegrations::OtaTaskExecutionRetryConfig, "OtaTaskExecutionRetryConfig"

    # The status of the over-the-air (OTA) task.
    member status : (AWS::IoTManagedIntegrations::OtaStatus | ::String), "Status", converter: AWS::IoTManagedIntegrations::Converters::OtaStatus

    # A set of key/value pairs that are used to manage the over-the-air
    # (OTA) task.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_id="
      @task_id.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", s3_url="
      @s3_url.inspect(io)
      io << ", protocol="
      @protocol.inspect(io)
      io << ", ota_type="
      @ota_type.inspect(io)
      io << ", ota_target_query_string="
      @ota_target_query_string.inspect(io)
      io << ", ota_mechanism="
      @ota_mechanism.inspect(io)
      io << ", target="
      @target.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_updated_at="
      @last_updated_at.inspect(io)
      io << ", task_configuration_id="
      @task_configuration_id.inspect(io)
      io << ", task_processing_details="
      @task_processing_details.inspect(io)
      io << ", ota_scheduling_config="
      @ota_scheduling_config.inspect(io)
      io << ", ota_task_execution_retry_config="
      @ota_task_execution_retry_config.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetProvisioningProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of a provisioning profile.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetProvisioningProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the provisioning profile.
    member arn : ::String, "Arn"

    # The name of the provisioning profile.
    member name : ::String, "Name"

    # The type of provisioning workflow the device uses for onboarding to
    # IoT managed integrations.
    member provisioning_type : (AWS::IoTManagedIntegrations::ProvisioningType | ::String), "ProvisioningType", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningType

    # The provisioning profile id.
    member id : ::String, "Id"

    # The status of a provisioning profile.
    member status : (AWS::IoTManagedIntegrations::ProvisioningProfileStatus | ::String), "Status", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningProfileStatus

    # The body of the PEM-encoded claim certificate.
    member claim_certificate : ::String, "ClaimCertificate"

    # A set of key/value pairs that are used to manage the provisioning
    # profile.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", provisioning_type="
      @provisioning_type.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", claim_certificate="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRuntimeLogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id for a managed thing.
    member managed_thing_id : ::String, "ManagedThingId", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagedThingId"}

    define_shape_methods
  end

  class GetRuntimeLogConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id for a managed thing.
    member managed_thing_id : ::String, "ManagedThingId"

    # The runtime log configuration for a managed thing.
    member runtime_log_configurations : AWS::IoTManagedIntegrations::RuntimeLogConfigurations, "RuntimeLogConfigurations"

    define_shape_methods
  end

  class GetSchemaVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of schema version.
    member type_ : (AWS::IoTManagedIntegrations::SchemaVersionType | ::String), "Type", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionType, ignore_serialize: true, required: true, http: {location: :label, wire: "Type"}

    # **Required.**
    # Schema id with a version specified. If the version is missing, it
    # defaults to latest version.
    member schema_versioned_id : ::String, "SchemaVersionedId", ignore_serialize: true, required: true, http: {location: :label, wire: "SchemaVersionedId"}

    # The format of the schema version.
    member format : (AWS::IoTManagedIntegrations::SchemaVersionFormat | ::String), "Format", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionFormat, ignore_serialize: true, http: {location: :query, wire: "Format"}

    define_shape_methods
  end

  class GetSchemaVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the schema version.
    member schema_id : ::String, "SchemaId"

    # The type of schema version.
    member type_ : (AWS::IoTManagedIntegrations::SchemaVersionType | ::String), "Type", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionType

    # The description of the schema version.
    member description : ::String, "Description"

    # The name of the schema version.
    member namespace : ::String, "Namespace"

    # The schema version. If this is left blank, it defaults to the latest
    # version.
    member semantic_version : ::String, "SemanticVersion"

    # The visibility of the schema version.
    member visibility : (AWS::IoTManagedIntegrations::SchemaVersionVisibility | ::String), "Visibility", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionVisibility

    # The schema of the schema version.
    member schema : ::AWS::Document, "Schema"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::HubNetworkMode, HubNetworkMode,
    {Standard, "STANDARD", ""},
    {NetworkWideExclusion, "NETWORK_WIDE_EXCLUSION", ""},
  )

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An unexpected error has occurred.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Internal error from the service that indicates an unexpected error or
  # that the service is unavailable.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is not valid.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  # Configuration details for an AWS Lambda function used as an endpoint for
  # a cloud connector.
  class LambdaConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function used as an
    # endpoint.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds a service limit or quota. Adjust your request
  # parameters and try again.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class ListAccountAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the connector destination to filter account
    # associations by.
    member connector_destination_id : ::String, "ConnectorDestinationId", ignore_serialize: true, http: {location: :query, wire: "ConnectorDestinationId"}

    # The maximum number of account associations to return in a single
    # response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token used for pagination of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListAccountAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of account associations that match the specified criteria.
    member items : ::Array(AWS::IoTManagedIntegrations::AccountAssociationItem), "Items"

    # A token used for pagination of results when there are more account
    # associations than can be returned in a single response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCloudConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of cloud connectors to filter by when listing available
    # connectors.
    member type_ : (AWS::IoTManagedIntegrations::CloudConnectorType | ::String), "Type", converter: AWS::IoTManagedIntegrations::Converters::CloudConnectorType, ignore_serialize: true, http: {location: :query, wire: "Type"}

    # The Amazon Resource Name (ARN) of the Lambda function to filter cloud
    # connectors by.
    member lambda_arn : ::String, "LambdaArn", ignore_serialize: true, http: {location: :query, wire: "LambdaArn"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListCloudConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of connectors.
    member items : ::Array(AWS::IoTManagedIntegrations::ConnectorItem), "Items"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectorDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the cloud connector to filter connector destinations
    # by.
    member cloud_connector_id : ::String, "CloudConnectorId", ignore_serialize: true, http: {location: :query, wire: "CloudConnectorId"}

    # A token used for pagination of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of connector destinations to return in a single
    # response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListConnectorDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of connector destinations that match the specified criteria.
    member connector_destination_list : ::Array(AWS::IoTManagedIntegrations::ConnectorDestinationSummary), "ConnectorDestinationList"

    # A token used for pagination of results when there are more connector
    # destinations than can be returned in a single response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCredentialLockersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListCredentialLockersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of credential lockers.
    member items : ::Array(AWS::IoTManagedIntegrations::CredentialLockerSummary), "Items"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of destinations.
    member destination_list : ::Array(AWS::IoTManagedIntegrations::DestinationSummary), "DestinationList"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDeviceDiscoveriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token used for pagination of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of device discovery jobs to return in a single
    # response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The discovery type to filter device discovery jobs by.
    member type_filter : (AWS::IoTManagedIntegrations::DiscoveryType | ::String), "TypeFilter", converter: AWS::IoTManagedIntegrations::Converters::DiscoveryType, ignore_serialize: true, http: {location: :query, wire: "TypeFilter"}

    # The status to filter device discovery jobs by.
    member status_filter : (AWS::IoTManagedIntegrations::DeviceDiscoveryStatus | ::String), "StatusFilter", converter: AWS::IoTManagedIntegrations::Converters::DeviceDiscoveryStatus, ignore_serialize: true, http: {location: :query, wire: "StatusFilter"}

    define_shape_methods
  end

  class ListDeviceDiscoveriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of device discovery jobs that match the specified criteria.
    member items : ::Array(AWS::IoTManagedIntegrations::DeviceDiscoverySummary), "Items"

    # A token used for pagination of results when there are more device
    # discovery jobs than can be returned in a single response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDiscoveredDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the device discovery job to list discovered devices
    # for.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # A token used for pagination of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of discovered devices to return in a single
    # response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListDiscoveredDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of discovered devices that match the specified criteria.
    member items : ::Array(AWS::IoTManagedIntegrations::DiscoveredDeviceSummary), "Items"

    # A token used for pagination of results when there are more discovered
    # devices than can be returned in a single response.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListEventLogConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListEventLogConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of each event log configuration and pertinent information.
    member event_log_configuration_list : ::Array(AWS::IoTManagedIntegrations::EventLogConfigurationSummary), "EventLogConfigurationList"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedThingAccountAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of the managed thing to list account associations for.
    member managed_thing_id : ::String, "ManagedThingId", ignore_serialize: true, http: {location: :query, wire: "ManagedThingId"}

    # The identifier of the account association to filter results by. When
    # specified, only associations with this account association ID will be
    # returned.
    member account_association_id : ::String, "AccountAssociationId", ignore_serialize: true, http: {location: :query, wire: "AccountAssociationId"}

    # The maximum number of account associations to return in a single
    # response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token used for pagination of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListManagedThingAccountAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of managed thing associations that match the specified
    # criteria, including the managed thing ID and account association ID
    # for each association.
    member items : ::Array(AWS::IoTManagedIntegrations::ManagedThingAssociation), "Items"

    # A token used for pagination of results when there are more account
    # associations than can be returned in a single response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedThingSchemasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The managed thing id.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # Filter on an endpoint id.
    member endpoint_id_filter : ::String, "EndpointIdFilter", ignore_serialize: true, http: {location: :query, wire: "EndpointIdFilter"}

    # Filter on a capability id.
    member capability_id_filter : ::String, "CapabilityIdFilter", ignore_serialize: true, http: {location: :query, wire: "CapabilityIdFilter"}

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListManagedThingSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of managed thing schemas.
    member items : ::Array(AWS::IoTManagedIntegrations::ManagedThingSchemaListItem), "Items"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListManagedThingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter on device owners when listing managed things.
    member owner_filter : ::String, "OwnerFilter", ignore_serialize: true, http: {location: :query, wire: "OwnerFilter"}

    # Filter on a credential locker for a managed thing.
    member credential_locker_filter : ::String, "CredentialLockerFilter", ignore_serialize: true, http: {location: :query, wire: "CredentialLockerFilter"}

    # Filter on the type of device used. This will be the Amazon Web
    # Services hub controller, cloud device, or IoT device.
    member role_filter : (AWS::IoTManagedIntegrations::Role | ::String), "RoleFilter", converter: AWS::IoTManagedIntegrations::Converters::Role, ignore_serialize: true, http: {location: :query, wire: "RoleFilter"}

    # Filter on a parent controller id for a managed thing.
    member parent_controller_identifier_filter : ::String, "ParentControllerIdentifierFilter", ignore_serialize: true, http: {location: :query, wire: "ParentControllerIdentifierFilter"}

    # **Deprecated since 06-25-2025.** ConnectorPolicyIdFilter is deprecated
    #
    # Filter on a connector policy id for a managed thing.
    member connector_policy_id_filter : ::String, "ConnectorPolicyIdFilter", ignore_serialize: true, http: {location: :query, wire: "ConnectorPolicyIdFilter"}

    # Filter managed things by the connector destination ID they are
    # associated with.
    member connector_destination_id_filter : ::String, "ConnectorDestinationIdFilter", ignore_serialize: true, http: {location: :query, wire: "ConnectorDestinationIdFilter"}

    # Filter managed things by the connector device ID they are associated
    # with. When specified, only managed things with this connector device
    # ID will be returned.
    member connector_device_id_filter : ::String, "ConnectorDeviceIdFilter", ignore_serialize: true, http: {location: :query, wire: "ConnectorDeviceIdFilter"}

    # Filter on the serial number of the device.
    member serial_number_filter : ::String, "SerialNumberFilter", ignore_serialize: true, http: {location: :query, wire: "SerialNumberFilter"}

    # Filter on the status of the device. For more information, see [Device
    # Provisioning](https://docs.aws.amazon.com/iot-mi/latest/devguide/device-provisioning.html).
    member provisioning_status_filter : (AWS::IoTManagedIntegrations::ProvisioningStatus | ::String), "ProvisioningStatusFilter", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningStatus, ignore_serialize: true, http: {location: :query, wire: "ProvisioningStatusFilter"}

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " owner_filter="
      io << "[REDACTED]"
      io << ", credential_locker_filter="
      @credential_locker_filter.inspect(io)
      io << ", role_filter="
      @role_filter.inspect(io)
      io << ", parent_controller_identifier_filter="
      @parent_controller_identifier_filter.inspect(io)
      io << ", connector_policy_id_filter="
      @connector_policy_id_filter.inspect(io)
      io << ", connector_destination_id_filter="
      @connector_destination_id_filter.inspect(io)
      io << ", connector_device_id_filter="
      io << "[REDACTED]"
      io << ", serial_number_filter="
      io << "[REDACTED]"
      io << ", provisioning_status_filter="
      @provisioning_status_filter.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListManagedThingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of managed things.
    member items : ::Array(AWS::IoTManagedIntegrations::ManagedThingSummary), "Items"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListNotificationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListNotificationConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of notification configurations.
    member notification_configuration_list : ::Array(AWS::IoTManagedIntegrations::NotificationConfigurationSummary), "NotificationConfigurationList"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOtaTaskConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListOtaTaskConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of the over-the-air (OTA) task configurations.
    member items : ::Array(AWS::IoTManagedIntegrations::OtaTaskConfigurationSummary), "Items"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListOtaTaskExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The over-the-air (OTA) task id.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListOtaTaskExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all of the over-the-air (OTA) task executions.
    member execution_summaries : ::Array(AWS::IoTManagedIntegrations::OtaTaskExecutionSummaries), "ExecutionSummaries"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOtaTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListOtaTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all of the over-the-air (OTA) tasks.
    member tasks : ::Array(AWS::IoTManagedIntegrations::OtaTaskSummary), "Tasks"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProvisioningProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListProvisioningProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of provisioning profiles.
    member items : ::Array(AWS::IoTManagedIntegrations::ProvisioningProfileSummary), "Items"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSchemaVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Filter on the type of schema version.
    member type_ : (AWS::IoTManagedIntegrations::SchemaVersionType | ::String), "Type", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionType, ignore_serialize: true, required: true, http: {location: :label, wire: "Type"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Filter on the id of the schema version.
    member schema_id : ::String, "SchemaId", ignore_serialize: true, http: {location: :query, wire: "SchemaIdFilter"}

    # Filter on the name of the schema version.
    member namespace : ::String, "Namespace", ignore_serialize: true, http: {location: :query, wire: "NamespaceFilter"}

    # The visibility of the schema version.
    member visibility : (AWS::IoTManagedIntegrations::SchemaVersionVisibility | ::String), "Visibility", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionVisibility, ignore_serialize: true, http: {location: :query, wire: "VisibilityFilter"}

    # The schema version. If this is left blank, it defaults to the latest
    # version.
    member semantic_version : ::String, "SemanticVersion", ignore_serialize: true, http: {location: :query, wire: "SemanticVersionFilter"}

    define_shape_methods
  end

  class ListSchemaVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of schema versions.
    member items : ::Array(AWS::IoTManagedIntegrations::SchemaVersionListItem), "Items"

    # A token that can be used to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which to list tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A set of key/value pairs that are used to manage the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::LogLevel, LogLevel,
    {Debug, "DEBUG", ""},
    {Error, "ERROR", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
  )

  # Structure representing an association between a managed thing and an
  # account association, which connects a device to a third-party account.
  class ManagedThingAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the managed thing in the association.
    member managed_thing_id : ::String, "ManagedThingId"

    # The identifier of the account association in the association.
    member account_association_id : ::String, "AccountAssociationId"

    # The status of the registration between the managed thing and the
    # account association. Indicates whether the device is pre-associated or
    # fully associated with the account association.
    member managed_thing_association_status : (AWS::IoTManagedIntegrations::ManagedThingAssociationStatus | ::String), "ManagedThingAssociationStatus", converter: AWS::IoTManagedIntegrations::Converters::ManagedThingAssociationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::ManagedThingAssociationStatus, ManagedThingAssociationStatus,
    {PreAssociated, "PRE_ASSOCIATED", ""},
    {Associated, "ASSOCIATED", ""},
  )

  # Structure representing one schema item associated with a managed thing.
  class ManagedThingSchemaListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the endpoint for a managed thing.
    member endpoint_id : ::String, "EndpointId"

    # The id of the capability for a managed thing.
    member capability_id : ::String, "CapabilityId"

    # The validation schema for one schema item associated with a managed
    # thing.
    member schema : ::AWS::Document, "Schema"

    define_shape_methods
  end

  # Structure representing one managed thing.
  class ManagedThingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the device.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the managed thing.
    member arn : ::String, "Arn"

    # The id of the advertised product.
    member advertised_product_id : ::String, "AdvertisedProductId"

    # The brand of the device.
    member brand : ::String, "Brand"

    # The classification of the managed thing such as light bulb or
    # thermostat.
    member classification : ::String, "Classification"

    # The third-party device id as defined by the connector. This device id
    # must not contain personal identifiable information (PII).
    #
    # **Note:**
    #
    # This parameter is used for cloud-to-cloud devices only.
    member connector_device_id : ::String, "ConnectorDeviceId"

    # **Deprecated since 06-25-2025.** ConnectorPolicyId has been deprecated
    #
    # The id of the connector policy.
    #
    # **Note:**
    #
    # This parameter is used for cloud-to-cloud devices only.
    member connector_policy_id : ::String, "ConnectorPolicyId"

    # The identifier of the connector destination associated with this
    # managed thing, if applicable.
    member connector_destination_id : ::String, "ConnectorDestinationId"

    # The model of the device.
    member model : ::String, "Model"

    # The name of the managed thing representing the physical device.
    member name : ::String, "Name"

    # Owner of the device, usually an indication of whom the device belongs
    # to. This value should not contain personal identifiable information.
    member owner : ::String, "Owner"

    # The identifier of the credential locker for the managed thing.
    member credential_locker_id : ::String, "CredentialLockerId"

    # Id of the controller device used for the discovery job.
    member parent_controller_id : ::String, "ParentControllerId"

    # The provisioning status of the device in the provisioning workflow for
    # onboarding to IoT managed integrations. For more information, see
    # [Device
    # Provisioning](https://docs.aws.amazon.com/iot-mi/latest/devguide/device-provisioning.html).
    member provisioning_status : (AWS::IoTManagedIntegrations::ProvisioningStatus | ::String), "ProvisioningStatus", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningStatus

    # The type of device used. This will be the Amazon Web Services hub
    # controller, cloud device, or IoT device.
    member role : (AWS::IoTManagedIntegrations::Role | ::String), "Role", converter: AWS::IoTManagedIntegrations::Converters::Role

    # The serial number of the device.
    member serial_number : ::String, "SerialNumber"

    # The timestamp value of when the device creation request occurred.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp value of when the managed thing was last updated at.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestampe value of when the managed thing was activated at.
    member activated_at : ::Time, "ActivatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", advertised_product_id="
      @advertised_product_id.inspect(io)
      io << ", brand="
      io << "[REDACTED]"
      io << ", classification="
      io << "[REDACTED]"
      io << ", connector_device_id="
      io << "[REDACTED]"
      io << ", connector_policy_id="
      @connector_policy_id.inspect(io)
      io << ", connector_destination_id="
      @connector_destination_id.inspect(io)
      io << ", model="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", credential_locker_id="
      @credential_locker_id.inspect(io)
      io << ", parent_controller_id="
      @parent_controller_id.inspect(io)
      io << ", provisioning_status="
      @provisioning_status.inspect(io)
      io << ", role="
      @role.inspect(io)
      io << ", serial_number="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", activated_at="
      @activated_at.inspect(io)
      io << ">"
    end
  end

  # Matter based capability report.
  class MatterCapabilityReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The version of the capability report.
    member version : ::String, "version", required: true

    # **Required.**
    # The endpoints used in the capability report.
    member endpoints : ::Array(AWS::IoTManagedIntegrations::MatterCapabilityReportEndpoint), "endpoints", required: true

    # The numeric identifier of the node.
    member node_id : ::String, "nodeId"

    define_shape_methods
  end

  # Matter attribute used in capability report.
  class MatterCapabilityReportAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The id of the Matter attribute.
    member id : ::String, "id"

    # Name for the Amazon Web Services Matter capability report attribute.
    member name : ::String, "name"

    # Value for the Amazon Web Services Matter capability report attribute.
    member value : ::AWS::Document, "value"

    define_shape_methods
  end

  # Capability used in Matter capability report.
  class MatterCapabilityReportCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the Amazon Web Services Matter capability report cluster.
    member id : ::String, "id", required: true

    # **Required.**
    # The id of the revision for the Amazon Web Services Matter capability
    # report.
    member revision : ::Int32, "revision", required: true

    # The id of the schema version.
    member public_id : ::String, "publicId"

    # The capability name used in the Amazon Web Services Matter capability
    # report.
    member name : ::String, "name"

    # The spec version used in the Amazon Web Services Matter capability
    # report.
    member spec_version : ::String, "specVersion"

    # The attributes of the Amazon Web Services Matter capability report.
    member attributes : ::Array(AWS::IoTManagedIntegrations::MatterCapabilityReportAttribute), "attributes"

    # The commands used with the Amazon Web Services Matter capability
    # report.
    member commands : ::Array(::String), "commands"

    # The events used with the Amazon Web Services Matter capability report.
    member events : ::Array(::String), "events"

    # 32 bit-map used to indicate which features a cluster supports.
    member feature_map : ::Int64, "featureMap"

    # Matter clusters used in capability report.
    member generated_commands : ::Array(::String), "generatedCommands"

    # The fabric index for the Amazon Web Services Matter capability report.
    member fabric_index : ::Int32, "fabricIndex"

    define_shape_methods
  end

  # Matter endpoint used in capability report.
  class MatterCapabilityReportEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the Amazon Web Services Matter capability report endpoint.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of device.
    member device_types : ::Array(::String), "deviceTypes", required: true

    # **Required.**
    # Matter clusters used in capability report.
    member clusters : ::Array(AWS::IoTManagedIntegrations::MatterCapabilityReportCluster), "clusters", required: true

    # Heirachy of child endpoints contained in the given endpoint.
    member parts : ::Array(::String), "parts"

    # Semantic information related to endpoint.
    member semantic_tags : ::Array(::String), "semanticTags"

    # Semantic information related to endpoint.
    member client_clusters : ::Array(::String), "clientClusters"

    define_shape_methods
  end

  # Describe a Matter cluster with an id, and the relevant attributes,
  # commands, and events.
  class MatterCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The cluster id.
    member id : ::String, "id"

    # The Matter attributes.
    member attributes : ::AWS::Document, "attributes"

    # Describe the Matter commands with the Matter command identifier mapped
    # to the command fields.
    member commands : ::Hash(::String, ::AWS::Document), "commands"

    # Describe the Matter events with the Matter event identifier mapped to
    # the event fields.
    member events : ::Hash(::String, ::AWS::Document), "events"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ", commands="
      io << "[REDACTED]"
      io << ", events="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Structure describing a managed thing.
  class MatterEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Matter endpoint id.
    member id : ::String, "id"

    # A list of Matter clusters for a managed thing.
    member clusters : ::Array(AWS::IoTManagedIntegrations::MatterCluster), "clusters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", clusters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Structure describing a notification configuration.
  class NotificationConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of event triggering a device notification to the
    # customer-managed destination.
    member event_type : (AWS::IoTManagedIntegrations::EventType | ::String), "EventType", converter: AWS::IoTManagedIntegrations::Converters::EventType

    # The name of the destination for the notification configuration.
    member destination_name : ::String, "DestinationName"

    define_shape_methods
  end

  # Configuration details for OAuth authentication with a third-party
  # service.
  class OAuthConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorization URL for the OAuth service, where users are directed
    # to authenticate and authorize access.
    member auth_url : ::String, "authUrl", required: true

    # **Required.**
    # The token URL for the OAuth service, where authorization codes are
    # exchanged for access tokens.
    member token_url : ::String, "tokenUrl", required: true

    # **Required.**
    # The authentication scheme used when requesting tokens from the token
    # endpoint.
    member token_endpoint_authentication_scheme : (AWS::IoTManagedIntegrations::TokenEndpointAuthenticationScheme | ::String), "tokenEndpointAuthenticationScheme", converter: AWS::IoTManagedIntegrations::Converters::TokenEndpointAuthenticationScheme, required: true

    # The OAuth scopes requested during authorization, which define the
    # permissions granted to the application.
    member scope : ::String, "scope"

    # The URL where users are redirected after completing the OAuth
    # authorization process.
    member o_auth_complete_redirect_url : ::String, "oAuthCompleteRedirectUrl"

    # Configuration for proactively refreshing OAuth tokens before they
    # expire.
    member proactive_refresh_token_renewal : AWS::IoTManagedIntegrations::ProactiveRefreshTokenRenewal, "proactiveRefreshTokenRenewal"

    define_shape_methods
  end

  # Structure containing updated OAuth configuration settings.
  class OAuthUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated URL where users are redirected after completing the OAuth
    # authorization process.
    member o_auth_complete_redirect_url : ::String, "oAuthCompleteRedirectUrl"

    # Updated configuration for proactively refreshing OAuth tokens before
    # they expire.
    member proactive_refresh_token_renewal : AWS::IoTManagedIntegrations::ProactiveRefreshTokenRenewal, "proactiveRefreshTokenRenewal"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::OtaMechanism, OtaMechanism,
    {Push, "PUSH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::OtaProtocol, OtaProtocol,
    {Http, "HTTP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::OtaStatus, OtaStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Canceled, "CANCELED", ""},
    {Completed, "COMPLETED", ""},
    {DeletionInProgress, "DELETION_IN_PROGRESS", ""},
    {Scheduled, "SCHEDULED", ""},
  )

  # Over-the-air (OTA) task abort config.
  class OtaTaskAbortConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of criteria for the abort config.
    member abort_config_criteria_list : ::Array(AWS::IoTManagedIntegrations::AbortConfigCriteria), "AbortConfigCriteriaList"

    define_shape_methods
  end

  # Structure representing one over-the-air (OTA) task configuration.
  class OtaTaskConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the over-the-air (OTA) task configuration
    member task_configuration_id : ::String, "TaskConfigurationId"

    # The name of the over-the-air (OTA) task configuration.
    member name : ::String, "Name"

    # The timestamp value of when the over-the-air (OTA) task configuration
    # was created at.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task_configuration_id="
      @task_configuration_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  # Over-the-air (OTA) task retry config.
  class OtaTaskExecutionRetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of retry config criteria.
    member retry_config_criteria : ::Array(AWS::IoTManagedIntegrations::RetryConfigCriteria), "RetryConfigCriteria"

    define_shape_methods
  end

  # Over-the-air (OTA) task rollout config.
  class OtaTaskExecutionRolloutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Structure representing exponential rate of rollout for an over-the-air
    # (OTA) task.
    member exponential_rollout_rate : AWS::IoTManagedIntegrations::ExponentialRolloutRate, "ExponentialRolloutRate"

    # The maximum number of things that will be notified of a pending task,
    # per minute.
    member maximum_per_minute : ::Int32, "MaximumPerMinute"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::OtaTaskExecutionStatus, OtaTaskExecutionStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Rejected, "REJECTED", ""},
    {Removed, "REMOVED", ""},
    {Canceled, "CANCELED", ""},
  )

  # Structure representing one execution summary.
  class OtaTaskExecutionSummaries
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Structure representing one over-the-air (OTA) task execution summary
    member task_execution_summary : AWS::IoTManagedIntegrations::OtaTaskExecutionSummary, "TaskExecutionSummary"

    # The id of a managed thing.
    member managed_thing_id : ::String, "ManagedThingId"

    define_shape_methods
  end

  # Structure representing one over-the-air (OTA) task execution summary.
  class OtaTaskExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The execution number of the over-the-air (OTA) task execution summary.
    member execution_number : ::Int64, "ExecutionNumber"

    # The timestamp value of when the over-the-air (OTA) task execution
    # summary was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp value of when the over-the-air (OTA) task execution
    # summary is targeted to start.
    member queued_at : ::Time, "QueuedAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of retry attempts for starting the over-the-air (OTA) task
    # execution summary after a failed attempt.
    member retry_attempt : ::Int32, "RetryAttempt"

    # The timestamp value of when the over-the-air (OTA) task execution
    # summary started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The status of the over-the-air (OTA) task execution summary.
    member status : (AWS::IoTManagedIntegrations::OtaTaskExecutionStatus | ::String), "Status", converter: AWS::IoTManagedIntegrations::Converters::OtaTaskExecutionStatus

    define_shape_methods
  end

  # Over-the-air (OTA) task scheduling config.
  class OtaTaskSchedulingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the end behavior for all task executions after a task
    # reaches the selected `endTime`. If `endTime` is not selected when
    # creating the task, then `endBehavior` does not apply.
    member end_behavior : (AWS::IoTManagedIntegrations::SchedulingConfigEndBehavior | ::String), "EndBehavior", converter: AWS::IoTManagedIntegrations::Converters::SchedulingConfigEndBehavior

    # The time an over-the-air (OTA) task will stop.
    member end_time : ::String, "EndTime"

    # Maintenance window list for over-the-air (OTA) task scheduling config.
    member maintenance_windows : ::Array(AWS::IoTManagedIntegrations::ScheduleMaintenanceWindow), "MaintenanceWindows"

    # The time an over-the-air (OTA) task will start.
    member start_time : ::String, "StartTime"

    define_shape_methods
  end

  # Structure representing one over-the-air (OTA) task.
  class OtaTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the over-the-air (OTA) task.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) of the over-the-air (OTA) task.
    member task_arn : ::String, "TaskArn"

    # The timestamp value of when the over-the-air (OTA) task was created
    # at.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp value of when the over-the-air (OTA) task was last
    # updated at.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The identifier for the over-the-air (OTA) task configuration.
    member task_configuration_id : ::String, "TaskConfigurationId"

    # The status of the over-the-air (OTA) task summary.
    member status : (AWS::IoTManagedIntegrations::OtaStatus | ::String), "Status", converter: AWS::IoTManagedIntegrations::Converters::OtaStatus

    define_shape_methods
  end

  # Over-the-air (OTA) task timeout config.
  class OtaTaskTimeoutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the amount of time the device has to finish execution of
    # this task. The timeout interval can be anywhere between 1 minute and 7
    # days.
    member in_progress_timeout_in_minutes : ::Int64, "InProgressTimeoutInMinutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::OtaType, OtaType,
    {OneTime, "ONE_TIME", ""},
    {Continuous, "CONTINUOUS", ""},
  )

  # Configuration settings for proactively refreshing OAuth tokens before
  # they expire.
  class ProactiveRefreshTokenRenewal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether proactive refresh token renewal is enabled.
    member enabled : ::Bool, "enabled"

    # The days before token expiration when the system should attempt to
    # renew the token, specified in days.
    member days_before_renewal : ::Int32, "DaysBeforeRenewal"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::ProtocolType, ProtocolType,
    {Zwave, "ZWAVE", ""},
    {Zigbee, "ZIGBEE", ""},
    {Custom, "CUSTOM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::ProvisioningProfileStatus, ProvisioningProfileStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Created, "CREATED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Structure describing a provisioning profile.
  class ProvisioningProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the provisioning profile.
    member name : ::String, "Name"

    # The identifier of the provisioning profile.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the provisioning profile.
    member arn : ::String, "Arn"

    # The type of provisioning workflow the device uses for onboarding to
    # IoT managed integrations.
    member provisioning_type : (AWS::IoTManagedIntegrations::ProvisioningType | ::String), "ProvisioningType", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningType

    # The status of a provisioning profile.
    member status : (AWS::IoTManagedIntegrations::ProvisioningProfileStatus | ::String), "Status", converter: AWS::IoTManagedIntegrations::Converters::ProvisioningProfileStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::ProvisioningStatus, ProvisioningStatus,
    {Unassociated, "UNASSOCIATED", ""},
    {PreAssociated, "PRE_ASSOCIATED", ""},
    {Discovered, "DISCOVERED", ""},
    {Activated, "ACTIVATED", ""},
    {DeletionFailed, "DELETION_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {Isolated, "ISOLATED", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::ProvisioningType, ProvisioningType,
    {FleetProvisioning, "FLEET_PROVISIONING", ""},
    {Jitr, "JITR", ""},
  )

  # Structure representing a push config.
  class PushConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Structure representing one abort config.
    member abort_config : AWS::IoTManagedIntegrations::OtaTaskAbortConfig, "AbortConfig"

    # Structure representing one rollout config.
    member rollout_config : AWS::IoTManagedIntegrations::OtaTaskExecutionRolloutConfig, "RolloutConfig"

    # Structure representing one timeout config.
    member timeout_config : AWS::IoTManagedIntegrations::OtaTaskTimeoutConfig, "TimeoutConfig"

    define_shape_methods
  end

  class PutDefaultEncryptionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of encryption used for the encryption configuration.
    member encryption_type : (AWS::IoTManagedIntegrations::EncryptionType | ::String), "encryptionType", converter: AWS::IoTManagedIntegrations::Converters::EncryptionType, required: true

    # The Key Amazon Resource Name (ARN) of the AWS KMS key used for KMS
    # encryption if you use `KMS_BASED_ENCRYPTION`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class PutDefaultEncryptionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the status of the default encryption configuration for an
    # Amazon Web Services account.
    member configuration_status : AWS::IoTManagedIntegrations::ConfigurationStatus, "configurationStatus", required: true

    # **Required.**
    # The type of encryption used for the encryption configuration.
    member encryption_type : (AWS::IoTManagedIntegrations::EncryptionType | ::String), "encryptionType", converter: AWS::IoTManagedIntegrations::Converters::EncryptionType, required: true

    # The Key Amazon Resource Name (ARN) of the AWS KMS key used for KMS
    # encryption if you use `KMS_BASED_ENCRYPTION`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class PutHubConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A user-defined integer value that represents the hub token timer
    # expiry setting in seconds.
    member hub_token_timer_expiry_setting_in_seconds : ::Int64, "HubTokenTimerExpirySettingInSeconds", required: true

    define_shape_methods
  end

  class PutHubConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-defined integer value that represents the hub token timer
    # expiry setting in seconds.
    member hub_token_timer_expiry_setting_in_seconds : ::Int64, "HubTokenTimerExpirySettingInSeconds"

    define_shape_methods
  end

  class PutRuntimeLogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id for a managed thing.
    member managed_thing_id : ::String, "ManagedThingId", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagedThingId"}

    # **Required.**
    # The runtime log configuration for a managed thing.
    member runtime_log_configurations : AWS::IoTManagedIntegrations::RuntimeLogConfigurations, "RuntimeLogConfigurations", required: true

    define_shape_methods
  end

  class RegisterAccountAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the managed thing to register with the account
    # association.
    member managed_thing_id : ::String, "ManagedThingId", required: true

    # **Required.**
    # The identifier of the account association to register with the managed
    # thing.
    member account_association_id : ::String, "AccountAssociationId", required: true

    # **Required.**
    # The identifier of the device discovery job associated with this
    # registration.
    member device_discovery_id : ::String, "DeviceDiscoveryId", required: true

    define_shape_methods
  end

  class RegisterAccountAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the account association that was registered.
    member account_association_id : ::String, "AccountAssociationId"

    # The identifier of the device discovery job associated with this
    # registration.
    member device_discovery_id : ::String, "DeviceDiscoveryId"

    # The identifier of the managed thing that was registered with the
    # account association.
    member managed_thing_id : ::String, "ManagedThingId"

    define_shape_methods
  end

  class RegisterCustomEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class RegisterCustomEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IoT managed integrations dedicated, custom endpoint for the device
    # to route traffic through.
    member endpoint_address : ::String, "EndpointAddress", required: true

    define_shape_methods
  end

  class ResetRuntimeLogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of a managed thing.
    member managed_thing_id : ::String, "ManagedThingId", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagedThingId"}

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Id of the affected resource
    member resource_id : ::String, "ResourceId"

    # Type of the affected resource
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Structure representing one retry config criteria.
  class RetryConfigCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Over-the-air (OTA) retry criteria failure type.
    member failure_type : (AWS::IoTManagedIntegrations::RetryCriteriaFailureType | ::String), "FailureType", converter: AWS::IoTManagedIntegrations::Converters::RetryCriteriaFailureType

    # The number of retries allowed for a failure type for the over-the-air
    # (OTA) task.
    member min_number_of_retries : ::Int32, "MinNumberOfRetries"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::RetryCriteriaFailureType, RetryCriteriaFailureType,
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::Role, Role,
    {Controller, "CONTROLLER", ""},
    {Device, "DEVICE", ""},
  )

  # Structure representing rollout config criteria.
  class RolloutRateIncreaseCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The threshold for number of notified things that will initiate the
    # increase in rate of rollout.
    member number_of_notified_things : ::Int32, "numberOfNotifiedThings"

    # The threshold for number of succeeded things that will initiate the
    # increase in rate of rollout.
    member number_of_succeeded_things : ::Int32, "numberOfSucceededThings"

    define_shape_methods
  end

  # The different configurations for runtime logs.
  class RuntimeLogConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The different log levels available for configuration.
    member log_level : (AWS::IoTManagedIntegrations::LogLevel | ::String), "LogLevel", converter: AWS::IoTManagedIntegrations::Converters::LogLevel

    # The different log levels available for configuration.
    member log_flush_level : (AWS::IoTManagedIntegrations::LogLevel | ::String), "LogFlushLevel", converter: AWS::IoTManagedIntegrations::Converters::LogLevel

    # Configuration of where to store runtime logs in the device.
    member local_store_location : ::String, "LocalStoreLocation"

    # Configuration to set the maximum number of runtime log files that can
    # be stored on the device before the oldest files are deleted or
    # overwritten.
    member local_store_file_rotation_max_files : ::Int32, "LocalStoreFileRotationMaxFiles"

    # Configuration to set the maximum bytes of runtime logs that can be
    # stored on the device before the oldest logs are deleted or
    # overwritten.
    member local_store_file_rotation_max_bytes : ::Int32, "LocalStoreFileRotationMaxBytes"

    # Configuration to enable or disable uploading of runtime logs to the
    # cloud.
    member upload_log : ::Bool, "UploadLog"

    # Configuration to set the time interval in minutes between each batch
    # of runtime logs that the device uploads to the cloud.
    member upload_period_minutes : ::Int32, "UploadPeriodMinutes"

    # Configuration to enable or disable deleting of runtime logs in the
    # device once uploaded to the cloud.
    member delete_local_store_after_upload : ::Bool, "DeleteLocalStoreAfterUpload"

    define_shape_methods
  end

  # Structure representing scheduling maintenance window.
  class ScheduleMaintenanceWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Displays the duration of the next maintenance window.
    member duration_in_minutes : ::Int32, "DurationInMinutes"

    # Displays the start time of the next maintenance window.
    member start_time : ::String, "StartTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::SchedulingConfigEndBehavior, SchedulingConfigEndBehavior,
    {StopRollout, "STOP_ROLLOUT", ""},
    {Cancel, "CANCEL", ""},
    {ForceCancel, "FORCE_CANCEL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::SchemaVersionFormat, SchemaVersionFormat,
    {Aws, "AWS", ""},
    {Zcl, "ZCL", ""},
    {Connector, "CONNECTOR", ""},
  )

  # List item describing a schema version.
  class SchemaVersionListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the schema version.
    member schema_id : ::String, "SchemaId"

    # The type of schema version.
    member type_ : (AWS::IoTManagedIntegrations::SchemaVersionType | ::String), "Type", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionType

    # A description of the schema version.
    member description : ::String, "Description"

    # The name of the schema version.
    member namespace : ::String, "Namespace"

    # The schema version. If this is left blank, it defaults to the latest
    # version.
    member semantic_version : ::String, "SemanticVersion"

    # The visibility of the schema version.
    member visibility : (AWS::IoTManagedIntegrations::SchemaVersionVisibility | ::String), "Visibility", converter: AWS::IoTManagedIntegrations::Converters::SchemaVersionVisibility

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::SchemaVersionType, SchemaVersionType,
    {Capability, "capability", ""},
    {Definition, "definition", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::SchemaVersionVisibility, SchemaVersionVisibility,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
  )

  # Configuration for AWS Secrets Manager, used to securely store and manage
  # sensitive information for connector destinations.
  class SecretsManager
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Secrets Manager secret.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The version ID of the AWS Secrets Manager secret.
    member version_id : ::String, "versionId", required: true

    define_shape_methods
  end

  class SendConnectorEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the connector between the third-party cloud provider and IoT
    # managed integrations.
    member connector_id : ::String, "ConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorId"}

    # The id of the third-party cloud provider.
    member user_id : ::String, "UserId"

    # **Required.**
    # The Open Connectivity Foundation (OCF) operation requested to be
    # performed on the managed thing.
    #
    # **Note:**
    #
    # The field op can have a value of "I" or "U". The field "cn" will
    # contain the capability types.
    member operation : (AWS::IoTManagedIntegrations::ConnectorEventOperation | ::String), "Operation", converter: AWS::IoTManagedIntegrations::Converters::ConnectorEventOperation, required: true

    # The Open Connectivity Foundation (OCF) security specification version
    # for the operation being requested on the managed thing. For more
    # information, see [OCF Security
    # Specification](https://openconnectivity.org/specs/OCF_Security_Specification_v1.0.0.pdf).
    member operation_version : ::String, "OperationVersion"

    # The status code of the Open Connectivity Foundation (OCF) operation
    # being performed on the managed thing.
    member status_code : ::Int32, "StatusCode"

    # The device state change event payload.
    #
    # This parameter will include the following three fields:
    #
    # - `uri`: `schema auc:///ResourcePath` (The `Resourcepath` corresponds
    #   to an OCF resource.)
    # - `op`: For device state changes, this field must populate as `n+d`.
    # - `cn`: The content depends on the OCF resource referenced in
    #   `ResourcePath`.
    member message : ::String, "Message"

    # The id for the device discovery job.
    member device_discovery_id : ::String, "DeviceDiscoveryId"

    # The third-party device id as defined by the connector. This device id
    # must not contain personal identifiable information (PII).
    #
    # **Note:**
    #
    # This parameter is used for cloud-to-cloud devices only.
    member connector_device_id : ::String, "ConnectorDeviceId"

    # The trace request identifier. This is generated by IoT managed
    # integrations and can be used to trace this command and its related
    # operations in CloudWatch.
    member trace_id : ::String, "TraceId"

    # The list of devices.
    member devices : ::Array(AWS::IoTManagedIntegrations::Device), "Devices"

    # The device endpoint.
    member matter_endpoint : AWS::IoTManagedIntegrations::MatterEndpoint, "MatterEndpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_id="
      @connector_id.inspect(io)
      io << ", user_id="
      io << "[REDACTED]"
      io << ", operation="
      @operation.inspect(io)
      io << ", operation_version="
      @operation_version.inspect(io)
      io << ", status_code="
      @status_code.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", device_discovery_id="
      @device_discovery_id.inspect(io)
      io << ", connector_device_id="
      io << "[REDACTED]"
      io << ", trace_id="
      @trace_id.inspect(io)
      io << ", devices="
      io << "[REDACTED]"
      io << ", matter_endpoint="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendConnectorEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the connector between the third-party cloud provider and IoT
    # managed integrations.
    member connector_id : ::String, "ConnectorId", required: true

    define_shape_methods
  end

  class SendManagedThingCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the device.
    member managed_thing_id : ::String, "ManagedThingId", ignore_serialize: true, required: true, http: {location: :label, wire: "ManagedThingId"}

    # **Required.**
    # The device endpoint.
    member endpoints : ::Array(AWS::IoTManagedIntegrations::CommandEndpoint), "Endpoints", required: true

    # **Deprecated since 06-25-2025.** ConnectorAssociationId has been
    # deprecated
    #
    # The ID tracking the current discovery process for one connector
    # association.
    member connector_association_id : ::String, "ConnectorAssociationId"

    # The identifier of the account association to use when sending a
    # command to a managed thing.
    member account_association_id : ::String, "AccountAssociationId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " managed_thing_id="
      @managed_thing_id.inspect(io)
      io << ", endpoints="
      io << "[REDACTED]"
      io << ", connector_association_id="
      @connector_association_id.inspect(io)
      io << ", account_association_id="
      @account_association_id.inspect(io)
      io << ">"
    end
  end

  class SendManagedThingCommandResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The trace request identifier. This is generated by IoT managed
    # integrations and can be used to trace this command and its related
    # operations in CloudWatch.
    member trace_id : ::String, "TraceId"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service quota has been exceeded for this request.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is temporarily unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  class StartAccountAssociationRefreshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the account association to refresh.
    member account_association_id : ::String, "AccountAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountAssociationId"}

    define_shape_methods
  end

  class StartAccountAssociationRefreshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Third-party IoT platform OAuth authorization server URL with all
    # required parameters to perform end-user authentication during the
    # refresh process. This field will be empty when using General
    # Authorization flows that do not require OAuth.
    member o_auth_authorization_url : ::String, "OAuthAuthorizationUrl", default: "", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " o_auth_authorization_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartDeviceDiscoveryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The discovery type supporting the type of device to be discovered in
    # the device discovery task request.
    member discovery_type : (AWS::IoTManagedIntegrations::DiscoveryType | ::String), "DiscoveryType", converter: AWS::IoTManagedIntegrations::Converters::DiscoveryType, required: true

    # Additional protocol-specific details required for device discovery,
    # which vary based on the discovery type.
    #
    # **Note:**
    #
    # For a `DiscoveryType` of `CUSTOM`, the string-to-string map must have
    # a key value of `Name` set to a non-empty-string.
    member custom_protocol_detail : ::Hash(::String, ::String), "CustomProtocolDetail"

    # The id of the end-user's IoT hub.
    member controller_identifier : ::String, "ControllerIdentifier"

    # **Deprecated since 06-25-2025.** ConnectorAssociationIdentifier is
    # deprecated
    #
    # The id of the connector association.
    member connector_association_identifier : ::String, "ConnectorAssociationIdentifier"

    # The identifier of the cloud-to-cloud account association to use for
    # discovery of third-party devices.
    member account_association_id : ::String, "AccountAssociationId"

    # The authentication material required to start the local device
    # discovery job request.
    member authentication_material : ::String, "AuthenticationMaterial"

    # The type of authentication material used for device discovery jobs.
    member authentication_material_type : (AWS::IoTManagedIntegrations::DiscoveryAuthMaterialType | ::String), "AuthenticationMaterialType", converter: AWS::IoTManagedIntegrations::Converters::DiscoveryAuthMaterialType

    # An idempotency token. If you retry a request that completed
    # successfully initially using the same client token and parameters,
    # then the retry attempt will succeed without performing any further
    # actions.
    member client_token : ::String, "ClientToken"

    # **Deprecated since 06-25-2025.** Tags have been deprecated from this
    # api
    #
    # A set of key/value pairs that are used to manage the device discovery
    # request.
    member tags : ::Hash(::String, ::String), "Tags"

    # Used as a filter for PLA discoveries.
    member connector_device_id_list : ::Array(::String), "ConnectorDeviceIdList"

    # The protocol type for capability rediscovery (ZWAVE, ZIGBEE, or
    # CUSTOM).
    #
    # **Note:**
    #
    # This parameter is only available when the discovery type is
    # CONTROLLER_CAPABILITY_REDISCOVERY.
    member protocol : (AWS::IoTManagedIntegrations::ProtocolType | ::String), "Protocol", converter: AWS::IoTManagedIntegrations::Converters::ProtocolType

    # The unique id of the end device for capability rediscovery.
    #
    # **Note:**
    #
    # This parameter is only available when the discovery type is
    # CONTROLLER_CAPABILITY_REDISCOVERY.
    member end_device_identifier : ::String, "EndDeviceIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " discovery_type="
      @discovery_type.inspect(io)
      io << ", custom_protocol_detail="
      @custom_protocol_detail.inspect(io)
      io << ", controller_identifier="
      @controller_identifier.inspect(io)
      io << ", connector_association_identifier="
      @connector_association_identifier.inspect(io)
      io << ", account_association_id="
      @account_association_id.inspect(io)
      io << ", authentication_material="
      io << "[REDACTED]"
      io << ", authentication_material_type="
      @authentication_material_type.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", connector_device_id_list="
      io << "[REDACTED]"
      io << ", protocol="
      @protocol.inspect(io)
      io << ", end_device_identifier="
      @end_device_identifier.inspect(io)
      io << ">"
    end
  end

  class StartDeviceDiscoveryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The id of the device discovery job request.
    member id : ::String, "Id"

    # The timestamp value for the start time of the device discovery.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # State capabilities added for the managed thing.
  class StateCapability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The id of the managed thing in the capability report.
    member id : ::String, "id", required: true

    # **Required.**
    # Name for the Amazon Web Services capability.
    member name : ::String, "name", required: true

    # **Required.**
    # Version for the Amazon Web Services capability.
    member version : ::String, "version", required: true

    # Describe the command capability with the properties it supports.
    member properties : ::AWS::Document, "properties"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", properties="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describe the endpoint with an Id, a name, and the relevant capabilities
  # for reporting state
  class StateEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Numeric identifier of the endpoint
    member endpoint_id : ::String, "endpointId", required: true

    # **Required.**
    # Describe the endpoint with an id, a name, and the relevant
    # capabilities for the reporting state.
    member capabilities : ::Array(AWS::IoTManagedIntegrations::StateCapability), "capabilities", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_id="
      @endpoint_id.inspect(io)
      io << ", capabilities="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to which to add tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A set of key/value pairs that are used to manage the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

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

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about the over-the-air (OTA) task process.
  class TaskProcessingDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of canceled things in an over-the-air (OTA) task.
    member number_of_canceled_things : ::Int32, "NumberOfCanceledThings"

    # The number of failed things in an over-the-air (OTA) task.
    member number_of_failed_things : ::Int32, "NumberOfFailedThings"

    # The number of in progress things in an over-the-air (OTA) task.
    member number_of_in_progress_things : ::Int32, "NumberOfInProgressThings"

    # The number of queued things in an over-the-air (OTA) task.
    member number_of_queued_things : ::Int32, "numberOfQueuedThings"

    # The number of rejected things in an over-the-air (OTA) task.
    member number_of_rejected_things : ::Int32, "numberOfRejectedThings"

    # The number of removed things in an over-the-air (OTA) task.
    member number_of_removed_things : ::Int32, "numberOfRemovedThings"

    # The number of succeeded things in an over-the-air (OTA) task.
    member number_of_succeeded_things : ::Int32, "numberOfSucceededThings"

    # The number of timed out things in an over-the-air (OTA) task.
    member number_of_timed_out_things : ::Int32, "numberOfTimedOutThings"

    # The targets of the over-the-air (OTA) task.
    member processing_targets : ::Array(::String), "processingTargets"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The rate exceeds the limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTManagedIntegrations::TokenEndpointAuthenticationScheme, TokenEndpointAuthenticationScheme,
    {HttpBasic, "HTTP_BASIC", ""},
    {RequestBodyCredentials, "REQUEST_BODY_CREDENTIALS", ""},
  )

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You are not authorized to perform this operation.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource from which to remove
    # tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccountAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the account association to update.
    member account_association_id : ::String, "AccountAssociationId", ignore_serialize: true, required: true, http: {location: :label, wire: "AccountAssociationId"}

    # The new name to assign to the account association.
    member name : ::String, "Name"

    # The new description to assign to the account association.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the cloud connector to update.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # The new display name to assign to the cloud connector.
    member name : ::String, "Name"

    # The new description to assign to the cloud connector.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateConnectorDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the connector destination to update.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # The new description to assign to the connector destination.
    member description : ::String, "Description"

    # The new display name to assign to the connector destination.
    member name : ::String, "Name"

    # The new authentication type to use for the connector destination.
    member auth_type : (AWS::IoTManagedIntegrations::AuthType | ::String), "AuthType", converter: AWS::IoTManagedIntegrations::Converters::AuthType

    # The updated authentication configuration details for the connector
    # destination.
    member auth_config : AWS::IoTManagedIntegrations::AuthConfigUpdate, "AuthConfig"

    # The updated AWS Secrets Manager configuration for the connector
    # destination.
    member secrets_manager : AWS::IoTManagedIntegrations::SecretsManager, "SecretsManager"

    define_shape_methods
  end

  class UpdateDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the customer-managed destination.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The Amazon Resource Name (ARN) of the customer-managed destination.
    member delivery_destination_arn : ::String, "DeliveryDestinationArn"

    # The destination type for the customer-managed destination.
    member delivery_destination_type : (AWS::IoTManagedIntegrations::DeliveryDestinationType | ::String), "DeliveryDestinationType", converter: AWS::IoTManagedIntegrations::Converters::DeliveryDestinationType

    # The Amazon Resource Name (ARN) of the delivery destination role.
    member role_arn : ::String, "RoleArn"

    # The description of the customer-managed destination.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateEventLogConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The log configuration id.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # The log level for the event in terms of severity.
    member event_log_level : (AWS::IoTManagedIntegrations::LogLevel | ::String), "EventLogLevel", converter: AWS::IoTManagedIntegrations::Converters::LogLevel, required: true

    define_shape_methods
  end

  class UpdateManagedThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the managed thing.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # Owner of the device, usually an indication of whom the device belongs
    # to. This value should not contain personal identifiable information.
    member owner : ::String, "Owner"

    # The identifier of the credential for the managed thing.
    member credential_locker_id : ::String, "CredentialLockerId"

    # The serial number of the device.
    member serial_number : ::String, "SerialNumber"

    # The Wi-Fi Simple Setup configuration for the managed thing, which
    # defines provisioning capabilities and timeout settings.
    member wi_fi_simple_setup_configuration : AWS::IoTManagedIntegrations::WiFiSimpleSetupConfiguration, "WiFiSimpleSetupConfiguration"

    # The brand of the device.
    member brand : ::String, "Brand"

    # The model of the device.
    member model : ::String, "Model"

    # The name of the managed thing representing the physical device.
    member name : ::String, "Name"

    # A report of the capabilities for the managed thing.
    member capability_report : AWS::IoTManagedIntegrations::CapabilityReport, "CapabilityReport"

    # The updated capability schemas that define the functionality and
    # features supported by the managed thing.
    member capability_schemas : ::Array(AWS::IoTManagedIntegrations::CapabilitySchemaItem), "CapabilitySchemas"

    # **Deprecated since 06-25-2025.** Capabilities has been deprecated, use
    # CapabilityReport instead
    #
    # The capabilities of the device such as light bulb.
    member capabilities : ::String, "Capabilities"

    # The classification of the managed thing such as light bulb or
    # thermostat.
    member classification : ::String, "Classification"

    # The network mode for the hub-connected device.
    member hub_network_mode : (AWS::IoTManagedIntegrations::HubNetworkMode | ::String), "HubNetworkMode", converter: AWS::IoTManagedIntegrations::Converters::HubNetworkMode

    # The metadata for the managed thing.
    member meta_data : ::Hash(::String, ::String), "MetaData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      @identifier.inspect(io)
      io << ", owner="
      io << "[REDACTED]"
      io << ", credential_locker_id="
      @credential_locker_id.inspect(io)
      io << ", serial_number="
      io << "[REDACTED]"
      io << ", wi_fi_simple_setup_configuration="
      @wi_fi_simple_setup_configuration.inspect(io)
      io << ", brand="
      io << "[REDACTED]"
      io << ", model="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", capability_report="
      @capability_report.inspect(io)
      io << ", capability_schemas="
      @capability_schemas.inspect(io)
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", classification="
      io << "[REDACTED]"
      io << ", hub_network_mode="
      @hub_network_mode.inspect(io)
      io << ", meta_data="
      @meta_data.inspect(io)
      io << ">"
    end
  end

  class UpdateNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of event triggering a device notification to the
    # customer-managed destination.
    member event_type : (AWS::IoTManagedIntegrations::EventType | ::String), "EventType", converter: AWS::IoTManagedIntegrations::Converters::EventType, ignore_serialize: true, required: true, http: {location: :label, wire: "EventType"}

    # **Required.**
    # The name of the destination for the notification configuration.
    member destination_name : ::String, "DestinationName", required: true

    define_shape_methods
  end

  class UpdateOtaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The over-the-air (OTA) task id.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # The description of the over-the-air (OTA) task.
    member description : ::String, "Description"

    # The identifier for the over-the-air (OTA) task configuration.
    member task_configuration_id : ::String, "TaskConfigurationId"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A validation error occurred when performing the API request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # The Wi-Fi Simple Setup configuration for the managed thing, which
  # defines provisioning capabilities and timeout settings.
  class WiFiSimpleSetupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the device can act as a provisioner in Wi-Fi Simple
    # Setup, allowing it to configure other devices.
    member enable_as_provisioner : ::Bool, "EnableAsProvisioner"

    # Indicates whether the device can act as a provisionee in Wi-Fi Simple
    # Setup, allowing it to be configured by other devices.
    member enable_as_provisionee : ::Bool, "EnableAsProvisionee"

    # The timeout duration in minutes for Wi-Fi Simple Setup. Valid range is
    # 5 to 15 minutes.
    member timeout_in_minutes : ::Int32, "TimeoutInMinutes"

    define_shape_methods
  end
end
