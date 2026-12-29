require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppIntegrations
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Summary information about the Application Association.
  class ApplicationAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Application Association.
    member application_association_arn : ::String, "ApplicationAssociationArn"

    # The Amazon Resource Name (ARN) of the Application.
    member application_arn : ::String, "ApplicationArn"

    # The identifier for the client that is associated with the Application
    # Association.
    member client_id : ::String, "ClientId"

    define_shape_methods
  end

  # The configuration settings for the application.
  class ApplicationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The contact handling configuration for the application.
    member contact_handling : AWS::AppIntegrations::ContactHandling, "ContactHandling"

    define_shape_methods
  end

  # The configuration for where the application should be loaded from.
  class ApplicationSourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The external URL source for the application.
    member external_url_config : AWS::AppIntegrations::ExternalUrlConfig, "ExternalUrlConfig"

    define_shape_methods
  end

  # Summary information about the Application.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Application.
    member arn : ::String, "Arn"

    # A unique identifier for the Application.
    member id : ::String, "Id"

    # The name of the application.
    member name : ::String, "Name"

    # The namespace of the application.
    member namespace : ::String, "Namespace"

    # The time when the application was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the application was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the application was last
    # modified.
    member last_modified_region : ::String, "LastModifiedRegion"

    # **Deprecated since 2025-12-01.** IsService has been deprecated in
    # favor of ApplicationType
    #
    # Indicates whether the application is a service.
    member is_service : ::Bool, "IsService", default: false

    # The type of application.
    member application_type : (AWS::AppIntegrations::ApplicationType | ::String), "ApplicationType", converter: AWS::AppIntegrations::Converters::ApplicationType

    define_shape_methods
  end

  # The type of application
  ::AWS::Core.define_aws_enum(::AWS::AppIntegrations::ApplicationType, ApplicationType,
    {Standard, "STANDARD", ""},
    {Service, "SERVICE", ""},
    {McpServer, "MCP_SERVER", ""},
    {A2AServer, "A2A_SERVER", ""},
  )

  # Contains the authentication settings that Connect Customer uses to call
  # an external application endpoint.
  class AuthConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of authentication that Connect Customer uses to call the
    # external application endpoint. You must specify an authentication type
    # for `A2A_SERVER` applications. Valid values:
    #
    # - `API_KEY`: Connect Customer sends an API key that is stored in the
    #   Secrets Manager secret that you specify in
    #   `CredentialProviderIdentifier`.
    # - `CONNECT_JWT`: Connect Customer issues a short-lived, signed JSON
    #   Web Token (JWT). This authentication type doesn't require a stored
    #   credential.
    member auth_type : (AWS::AppIntegrations::AuthType | ::String), "AuthType", converter: AWS::AppIntegrations::Converters::AuthType

    # The ARN of the Secrets Manager secret that stores the credentials. The
    # secret must be accessible to Connect Customer.
    #
    # You must specify this ARN when `AuthType` is `API_KEY`. Don't specify
    # it when `AuthType` is `CONNECT_JWT`.
    member credential_provider_identifier : ::String, "CredentialProviderIdentifier"

    # The value that Connect Customer uses as the audience (`aud`) claim of
    # the JSON Web Token (JWT) that it issues. You can specify this
    # parameter only when `AuthType` is `CONNECT_JWT`. If you don't specify
    # it, the audience is the `AccessUrl` of the application. The value
    # can't contain `connect.amazonaws.com`.
    member audience_override : ::String, "AudienceOverride"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppIntegrations::AuthType, AuthType,
    {ApiKey, "API_KEY", ""},
    {ConnectJwt, "CONNECT_JWT", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. Verify the
  # resource's current state and retry the request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # The contact handling configuration for the application.
  class ContactHandling
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the application refreshes for each contact or
    # refreshes only with each new browser session.
    member scope : (AWS::AppIntegrations::ContactHandlingScope | ::String), "Scope", converter: AWS::AppIntegrations::Converters::ContactHandlingScope

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppIntegrations::ContactHandlingScope, ContactHandlingScope,
    {CrossContacts, "CROSS_CONTACTS", ""},
    {PerContact, "PER_CONTACT", ""},
  )

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the application.
    member name : ::String, "Name", required: true

    # **Required.**
    # The namespace of the application.
    member namespace : ::String, "Namespace", required: true

    # The description of the application.
    member description : ::String, "Description"

    # **Required.**
    # The configuration for where the application should be loaded from.
    member application_source_config : AWS::AppIntegrations::ApplicationSourceConfig, "ApplicationSourceConfig", required: true

    # **Deprecated.** Subscriptions has been replaced with Permissions
    #
    # The events that the application subscribes.
    member subscriptions : ::Array(AWS::AppIntegrations::Subscription), "Subscriptions"

    # **Deprecated.** Publications has been replaced with Permissions
    #
    # The events that the application publishes.
    member publications : ::Array(AWS::AppIntegrations::Publication), "Publications"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "Tags"

    # The configuration of events or requests that the application has
    # access to.
    member permissions : ::Array(::String), "Permissions"

    # **Deprecated since 2025-12-01.** IsService has been deprecated in
    # favor of ApplicationType
    #
    # Indicates whether the application is a service.
    member is_service : ::Bool, "IsService"

    # The maximum time in milliseconds allowed to establish a connection
    # with the workspace.
    member initialization_timeout : ::Int32, "InitializationTimeout"

    # The configuration settings for the application.
    member application_config : AWS::AppIntegrations::ApplicationConfig, "ApplicationConfig"

    # The iframe configuration for the application.
    member iframe_config : AWS::AppIntegrations::IframeConfig, "IframeConfig"

    # The type of application.
    member application_type : (AWS::AppIntegrations::ApplicationType | ::String), "ApplicationType", converter: AWS::AppIntegrations::Converters::ApplicationType

    # The authentication settings that Connect Customer uses when calling
    # the external application.
    member auth_config : AWS::AppIntegrations::AuthConfig, "AuthConfig"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Application.
    member arn : ::String, "Arn"

    # A unique identifier for the Application.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateDataIntegrationAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the DataIntegration.
    member data_integration_identifier : ::String, "DataIntegrationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "DataIntegrationIdentifier"}

    # The identifier for the client that is associated with the
    # DataIntegration association.
    member client_id : ::String, "ClientId"

    member object_configuration : ::Hash(::String, ::Hash(::String, ::Array(::String))), "ObjectConfiguration"

    # The URI of the data destination.
    member destination_uri : ::String, "DestinationURI"

    # The mapping of metadata to be extracted from the data.
    member client_association_metadata : ::Hash(::String, ::String), "ClientAssociationMetadata"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # The configuration for how the files should be pulled from the source.
    member execution_configuration : AWS::AppIntegrations::ExecutionConfiguration, "ExecutionConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDataIntegrationAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier. for the DataIntegrationAssociation.
    member data_integration_association_id : ::String, "DataIntegrationAssociationId"

    # The Amazon Resource Name (ARN) for the DataIntegration.
    member data_integration_arn : ::String, "DataIntegrationArn"

    define_shape_methods
  end

  class CreateDataIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the DataIntegration.
    member name : ::String, "Name", required: true

    # A description of the DataIntegration.
    member description : ::String, "Description"

    # **Required.**
    # The KMS key ARN for the DataIntegration.
    member kms_key : ::String, "KmsKey", required: true

    # The URI of the data source.
    member source_uri : ::String, "SourceURI"

    # The name of the data and how often it should be pulled from the
    # source.
    member schedule_config : AWS::AppIntegrations::ScheduleConfiguration, "ScheduleConfig"

    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # The configuration for what files should be pulled from the source.
    member file_configuration : AWS::AppIntegrations::FileConfiguration, "FileConfiguration"

    # The configuration for what data should be pulled from the source.
    member object_configuration : ::Hash(::String, ::Hash(::String, ::Array(::String))), "ObjectConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDataIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN)
    member arn : ::String, "Arn"

    # A unique identifier.
    member id : ::String, "Id"

    # The name of the DataIntegration.
    member name : ::String, "Name"

    # A description of the DataIntegration.
    member description : ::String, "Description"

    # The KMS key ARN for the DataIntegration.
    member kms_key : ::String, "KmsKey"

    # The URI of the data source.
    member source_uri : ::String, "SourceURI"

    # The name of the data and how often it should be pulled from the
    # source.
    member schedule_configuration : AWS::AppIntegrations::ScheduleConfiguration, "ScheduleConfiguration"

    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "Tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # The configuration for what files should be pulled from the source.
    member file_configuration : AWS::AppIntegrations::FileConfiguration, "FileConfiguration"

    # The configuration for what data should be pulled from the source.
    member object_configuration : ::Hash(::String, ::Hash(::String, ::Array(::String))), "ObjectConfiguration"

    define_shape_methods
  end

  class CreateEventIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the event integration.
    member name : ::String, "Name", required: true

    # The description of the event integration.
    member description : ::String, "Description"

    # **Required.**
    # The event filter.
    member event_filter : AWS::AppIntegrations::EventFilter, "EventFilter", required: true

    # **Required.**
    # The EventBridge bus.
    member event_bridge_bus : ::String, "EventBridgeBus", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If not provided, the Amazon Web Services
    # SDK populates this field. For more information about idempotency, see
    # [Making retries safe with idempotent
    # APIs](https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/).
    member client_token : ::String, "ClientToken"

    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEventIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the event integration.
    member event_integration_arn : ::String, "EventIntegrationArn"

    define_shape_methods
  end

  # Summary information about the DataIntegration association.
  class DataIntegrationAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the DataIntegration association.
    member data_integration_association_arn : ::String, "DataIntegrationAssociationArn"

    # The Amazon Resource Name (ARN) of the DataIntegration.
    member data_integration_arn : ::String, "DataIntegrationArn"

    # The identifier for the client that is associated with the
    # DataIntegration association.
    member client_id : ::String, "ClientId"

    # The URI of the data destination.
    member destination_uri : ::String, "DestinationURI"

    # The execution status of the last job.
    member last_execution_status : AWS::AppIntegrations::LastExecutionStatus, "LastExecutionStatus"

    member execution_configuration : AWS::AppIntegrations::ExecutionConfiguration, "ExecutionConfiguration"

    define_shape_methods
  end

  # Summary information about the DataIntegration.
  class DataIntegrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the DataIntegration.
    member arn : ::String, "Arn"

    # The name of the DataIntegration.
    member name : ::String, "Name"

    # The URI of the data source.
    member source_uri : ::String, "SourceURI"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Application.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # Specifies whether to delete the application even if it still has
    # application associations. If `true`, the operation removes the
    # application and its associations. If `false` or absent, the delete
    # fails when associations exist.
    #
    # **Important:**
    #
    # Setting this parameter to `true` permanently removes all of the
    # application's associations. Doing so might impact other resources that
    # rely on and reference the application. This action can't be undone.
    member force : ::Bool, "Force", ignore_serialize: true, http: {location: :query, wire: "force"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the DataIntegration.
    member data_integration_identifier : ::String, "DataIntegrationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "DataIntegrationIdentifier"}

    define_shape_methods
  end

  class DeleteDataIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEventIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the event integration.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteEventIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DuplicateResourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource with the specified name already exists.
  class DuplicateResourceException < ServiceError
    json_error DuplicateResourceExceptionPayload, message: message, message_key: "Message"
  end

  # The event filter.
  class EventFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source of the events.
    member source : ::String, "Source", required: true

    define_shape_methods
  end

  # The event integration.
  class EventIntegration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the event integration.
    member event_integration_arn : ::String, "EventIntegrationArn"

    # The name of the event integration.
    member name : ::String, "Name"

    # The event integration description.
    member description : ::String, "Description"

    # The event integration filter.
    member event_filter : AWS::AppIntegrations::EventFilter, "EventFilter"

    # The Amazon EventBridge bus for the event integration.
    member event_bridge_bus : ::String, "EventBridgeBus"

    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The event integration association.
  class EventIntegrationAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the event integration association.
    member event_integration_association_arn : ::String, "EventIntegrationAssociationArn"

    # The identifier for the event integration association.
    member event_integration_association_id : ::String, "EventIntegrationAssociationId"

    # The name of the event integration.
    member event_integration_name : ::String, "EventIntegrationName"

    # The identifier for the client that is associated with the event
    # integration.
    member client_id : ::String, "ClientId"

    # The name of the EventBridge rule.
    member event_bridge_rule_name : ::String, "EventBridgeRuleName"

    # The metadata associated with the client.
    member client_association_metadata : ::Hash(::String, ::String), "ClientAssociationMetadata"

    define_shape_methods
  end

  # The configuration for how the files should be pulled from the source.
  class ExecutionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The mode for data import/export execution.
    member execution_mode : (AWS::AppIntegrations::ExecutionMode | ::String), "ExecutionMode", converter: AWS::AppIntegrations::Converters::ExecutionMode, required: true

    member on_demand_configuration : AWS::AppIntegrations::OnDemandConfiguration, "OnDemandConfiguration"

    member schedule_configuration : AWS::AppIntegrations::ScheduleConfiguration, "ScheduleConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppIntegrations::ExecutionMode, ExecutionMode,
    {OnDemand, "ON_DEMAND", ""},
    {Scheduled, "SCHEDULED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AppIntegrations::ExecutionStatus, ExecutionStatus,
    {Completed, "COMPLETED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  # The external URL source for the application.
  class ExternalUrlConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL to access the application.
    member access_url : ::String, "AccessUrl", required: true

    # Additional URLs to allow list if different than the access URL.
    member approved_origins : ::Array(::String), "ApprovedOrigins"

    define_shape_methods
  end

  # The configuration for what files should be pulled from the source.
  class FileConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifiers for the source folders to pull all files from recursively.
    member folders : ::Array(::String), "Folders", required: true

    # Restrictions for what files should be pulled from the source.
    member filters : ::Hash(::String, ::Array(::String)), "Filters"

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Application.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Application.
    member arn : ::String, "Arn"

    # A unique identifier for the Application.
    member id : ::String, "Id"

    # The name of the application.
    member name : ::String, "Name"

    # The namespace of the application.
    member namespace : ::String, "Namespace"

    # The description of the application.
    member description : ::String, "Description"

    # The configuration for where the application should be loaded from.
    member application_source_config : AWS::AppIntegrations::ApplicationSourceConfig, "ApplicationSourceConfig"

    # **Deprecated.** Subscriptions has been replaced with Permissions
    #
    # The events that the application subscribes.
    member subscriptions : ::Array(AWS::AppIntegrations::Subscription), "Subscriptions"

    # **Deprecated.** Publications has been replaced with Permissions
    #
    # The events that the application publishes.
    member publications : ::Array(AWS::AppIntegrations::Publication), "Publications"

    # The created time of the Application.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The last modified time of the Application.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Region where the application was last
    # modified.
    member last_modified_region : ::String, "LastModifiedRegion"

    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "Tags"

    # The configuration of events or requests that the application has
    # access to.
    member permissions : ::Array(::String), "Permissions"

    # **Deprecated since 2025-12-01.** IsService has been deprecated in
    # favor of ApplicationType
    #
    # Indicates whether the application is a service.
    member is_service : ::Bool, "IsService", default: false

    # The maximum time in milliseconds allowed to establish a connection
    # with the workspace.
    member initialization_timeout : ::Int32, "InitializationTimeout"

    # The configuration settings for the application.
    member application_config : AWS::AppIntegrations::ApplicationConfig, "ApplicationConfig"

    # The iframe configuration for the application.
    member iframe_config : AWS::AppIntegrations::IframeConfig, "IframeConfig"

    # The type of application.
    member application_type : (AWS::AppIntegrations::ApplicationType | ::String), "ApplicationType", converter: AWS::AppIntegrations::Converters::ApplicationType

    # The authentication settings that Connect Customer uses when calling
    # the external application.
    member auth_config : AWS::AppIntegrations::AuthConfig, "AuthConfig"

    define_shape_methods
  end

  class GetDataIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    define_shape_methods
  end

  class GetDataIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the DataIntegration.
    member arn : ::String, "Arn"

    # A unique identifier.
    member id : ::String, "Id"

    # The name of the DataIntegration.
    member name : ::String, "Name"

    # The KMS key ARN for the DataIntegration.
    member description : ::String, "Description"

    # The KMS key ARN for the DataIntegration.
    member kms_key : ::String, "KmsKey"

    # The URI of the data source.
    member source_uri : ::String, "SourceURI"

    # The name of the data and how often it should be pulled from the
    # source.
    member schedule_configuration : AWS::AppIntegrations::ScheduleConfiguration, "ScheduleConfiguration"

    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "Tags"

    # The configuration for what files should be pulled from the source.
    member file_configuration : AWS::AppIntegrations::FileConfiguration, "FileConfiguration"

    # The configuration for what data should be pulled from the source.
    member object_configuration : ::Hash(::String, ::Hash(::String, ::Array(::String))), "ObjectConfiguration"

    define_shape_methods
  end

  class GetEventIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the event integration.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetEventIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the event integration.
    member name : ::String, "Name"

    # The description of the event integration.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) for the event integration.
    member event_integration_arn : ::String, "EventIntegrationArn"

    # The EventBridge bus.
    member event_bridge_bus : ::String, "EventBridgeBus"

    # The event filter.
    member event_filter : AWS::AppIntegrations::EventFilter, "EventFilter"

    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The iframe configuration for the application.
  class IframeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of features that are allowed in the iframe.
    member allow : ::Array(::String), "Allow"

    # The list of sandbox attributes for the iframe.
    member sandbox : ::Array(::String), "Sandbox"

    define_shape_methods
  end

  struct InternalServiceErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Request processing failed due to an error or failure with the service.
  class InternalServiceError < ServiceError
    json_error InternalServiceErrorPayload, message: message, message_key: "Message"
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

  # The execution status of the last job.
  class LastExecutionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job status enum string.
    member execution_status : (AWS::AppIntegrations::ExecutionStatus | ::String), "ExecutionStatus", converter: AWS::AppIntegrations::Converters::ExecutionStatus

    # The status message of a job.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  class ListApplicationAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the Application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListApplicationAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of Application Associations for the Application.
    member application_associations : ::Array(AWS::AppIntegrations::ApplicationAssociationSummary), "ApplicationAssociations"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The type of application.
    member application_type : (AWS::AppIntegrations::ApplicationType | ::String), "ApplicationType", converter: AWS::AppIntegrations::Converters::ApplicationType, ignore_serialize: true, http: {location: :query, wire: "applicationType"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Applications associated with this account.
    member applications : ::Array(AWS::AppIntegrations::ApplicationSummary), "Applications"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDataIntegrationAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the DataIntegration.
    member data_integration_identifier : ::String, "DataIntegrationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "DataIntegrationIdentifier"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDataIntegrationAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) and unique ID of the DataIntegration
    # association.
    member data_integration_associations : ::Array(AWS::AppIntegrations::DataIntegrationAssociationSummary), "DataIntegrationAssociations"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDataIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDataIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DataIntegrations associated with this account.
    member data_integrations : ::Array(AWS::AppIntegrations::DataIntegrationSummary), "DataIntegrations"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventIntegrationAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the event integration.
    member event_integration_name : ::String, "EventIntegrationName", ignore_serialize: true, required: true, http: {location: :label, wire: "EventIntegrationName"}

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListEventIntegrationAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event integration associations.
    member event_integration_associations : ::Array(AWS::AppIntegrations::EventIntegrationAssociation), "EventIntegrationAssociations"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventIntegrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results. Use the value returned in the
    # previous response in the next request to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListEventIntegrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event integrations.
    member event_integrations : ::Array(AWS::AppIntegrations::EventIntegration), "EventIntegrations"

    # If there are additional results, this is the token for the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the tags.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The start and end time for data pull from the source.
  class OnDemandConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start time for data pull from the source as an Unix/epoch string
    # in milliseconds
    member start_time : ::String, "StartTime", required: true

    # The end time for data pull from the source as an Unix/epoch string in
    # milliseconds
    member end_time : ::String, "EndTime"

    define_shape_methods
  end

  # The configuration of an event that the application publishes.
  class Publication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the publication.
    member event : ::String, "Event", required: true

    # **Required.**
    # The JSON schema of the publication event.
    member schema : ::String, "Schema", required: true

    # The description of the publication.
    member description : ::String, "Description"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The allowed quota for the resource has been exceeded.
  class ResourceQuotaExceededException < ServiceError
    json_error ResourceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The name of the data and how often it should be pulled from the source.
  class ScheduleConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # How often the data should be pulled from data source.
    member schedule_expression : ::String, "ScheduleExpression", required: true

    # The start date for objects to import in the first flow run as an
    # Unix/epoch timestamp in milliseconds or in ISO-8601 format.
    member first_execution_from : ::String, "FirstExecutionFrom"

    # The name of the object to pull from the data source.
    member object : ::String, "Object"

    define_shape_methods
  end

  # The configuration of an event that the application subscribes.
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the subscription.
    member event : ::String, "Event", required: true

    # The description of the subscription.
    member description : ::String, "Description"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags used to organize, track, or control access for this resource.
    # For example, { "tags": {"key1":"value1", "key2":"value2"} }.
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

    member message : ::String, "Message"

    define_shape_methods
  end

  # The throttling limit has been exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation is not supported.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Application.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # The name of the application.
    member name : ::String, "Name"

    # The description of the application.
    member description : ::String, "Description"

    # The configuration for where the application should be loaded from.
    member application_source_config : AWS::AppIntegrations::ApplicationSourceConfig, "ApplicationSourceConfig"

    # **Deprecated.** Subscriptions has been replaced with Permissions
    #
    # The events that the application subscribes.
    member subscriptions : ::Array(AWS::AppIntegrations::Subscription), "Subscriptions"

    # **Deprecated.** Publications has been replaced with Permissions
    #
    # The events that the application publishes.
    member publications : ::Array(AWS::AppIntegrations::Publication), "Publications"

    # The configuration of events or requests that the application has
    # access to.
    member permissions : ::Array(::String), "Permissions"

    # **Deprecated since 2025-12-01.** IsService has been deprecated in
    # favor of ApplicationType
    #
    # Indicates whether the application is a service.
    member is_service : ::Bool, "IsService"

    # The maximum time in milliseconds allowed to establish a connection
    # with the workspace.
    member initialization_timeout : ::Int32, "InitializationTimeout"

    # The configuration settings for the application.
    member application_config : AWS::AppIntegrations::ApplicationConfig, "ApplicationConfig"

    # The iframe configuration for the application.
    member iframe_config : AWS::AppIntegrations::IframeConfig, "IframeConfig"

    # The type of application.
    member application_type : (AWS::AppIntegrations::ApplicationType | ::String), "ApplicationType", converter: AWS::AppIntegrations::Converters::ApplicationType

    # The authentication settings that Connect Customer uses when calling
    # the external application.
    member auth_config : AWS::AppIntegrations::AuthConfig, "AuthConfig"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataIntegrationAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the DataIntegration.
    member data_integration_identifier : ::String, "DataIntegrationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "DataIntegrationIdentifier"}

    # **Required.**
    # A unique identifier. of the DataIntegrationAssociation resource
    member data_integration_association_identifier : ::String, "DataIntegrationAssociationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "DataIntegrationAssociationIdentifier"}

    # **Required.**
    # The configuration for how the files should be pulled from the source.
    member execution_configuration : AWS::AppIntegrations::ExecutionConfiguration, "ExecutionConfiguration", required: true

    define_shape_methods
  end

  class UpdateDataIntegrationAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the DataIntegration.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # The name of the DataIntegration.
    member name : ::String, "Name"

    # A description of the DataIntegration.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateDataIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEventIntegrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the event integration.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The description of the event integration.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateEventIntegrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
