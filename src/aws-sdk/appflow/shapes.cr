require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Appflow
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # AppFlow/Requester has invalid or missing permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The aggregation settings that you can use to customize the output format
  # of your flow data.
  class AggregationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether Amazon AppFlow aggregates the flow records into a
    # single file, or leave them unaggregated.
    member aggregation_type : (AWS::Appflow::AggregationType | ::String), "aggregationType", converter: AWS::Appflow::Converters::AggregationType

    # The desired file size, in MB, for each output file that Amazon AppFlow
    # writes to the flow destination. For each file, Amazon AppFlow attempts
    # to achieve the size that you specify. The actual file sizes might
    # differ from this target based on the number and size of the records
    # that each file contains.
    member target_file_size : ::Int64, "targetFileSize"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::AggregationType, AggregationType,
    {None, "None", ""},
    {SingleFile, "SingleFile", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Appflow::AmplitudeConnectorOperator, AmplitudeConnectorOperator,
    {Between, "BETWEEN", ""},
  )

  # The connector-specific credentials required when using Amplitude.
  class AmplitudeConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique alphanumeric identifier used to authenticate a user,
    # developer, or calling program to your API.
    member api_key : ::String, "apiKey", required: true

    # **Required.**
    # The Secret Access Key portion of the credentials.
    member secret_key : ::String, "secretKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ", secret_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Amplitude.
  class AmplitudeConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The connector metadata specific to Amplitude.
  class AmplitudeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when Amplitude is being used as a
  # source.
  class AmplitudeSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Amplitude flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  # The API key credentials required for API key authentication.
  class ApiKeyCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API key required for API key authentication.
    member api_key : ::String, "apiKey", required: true

    # The API secret key required for API key authentication.
    member api_secret_key : ::String, "apiSecretKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ", api_secret_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about required authentication parameters.
  class AuthParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authentication key required to authenticate with the connector.
    member key : ::String, "key"

    # Indicates whether this authentication parameter is required.
    member is_required : ::Bool, "isRequired", default: false

    # Label used for authentication parameter.
    member label : ::String, "label"

    # A description about the authentication parameter.
    member description : ::String, "description"

    # Indicates whether this authentication parameter is a sensitive field.
    member is_sensitive_field : ::Bool, "isSensitiveField", default: false

    # Contains default values for this authentication parameter that are
    # supplied by the connector.
    member connector_supplied_values : ::Array(::String), "connectorSuppliedValues"

    define_shape_methods
  end

  # Contains information about the authentication config that the connector
  # supports.
  class AuthenticationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether basic authentication is supported by the connector.
    member is_basic_auth_supported : ::Bool, "isBasicAuthSupported", default: false

    # Indicates whether API key authentication is supported by the connector
    member is_api_key_auth_supported : ::Bool, "isApiKeyAuthSupported", default: false

    # Indicates whether OAuth 2.0 authentication is supported by the
    # connector.
    member is_o_auth2_supported : ::Bool, "isOAuth2Supported", default: false

    # Indicates whether custom authentication is supported by the connector
    member is_custom_auth_supported : ::Bool, "isCustomAuthSupported", default: false

    # Contains the default values required for OAuth 2.0 authentication.
    member o_auth2_defaults : AWS::Appflow::OAuth2Defaults, "oAuth2Defaults"

    # Contains information required for custom authentication.
    member custom_auth_configs : ::Array(AWS::Appflow::CustomAuthConfig), "customAuthConfigs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::AuthenticationType, AuthenticationType,
    {Oauth2, "OAUTH2", ""},
    {Apikey, "APIKEY", ""},
    {Basic, "BASIC", ""},
    {Custom, "CUSTOM", ""},
  )

  # The basic auth credentials required for basic authentication.
  class BasicAuthCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The username to use to connect to a resource.
    member username : ::String, "username", required: true

    # **Required.**
    # The password to use to connect to a resource.
    member password : ::String, "password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CancelFlowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a flow with active runs that you want to cancel.
    member flow_name : ::String, "flowName", required: true

    # The ID of each active run to cancel. These runs must belong to the
    # flow you specify in your request.
    #
    # If you omit this parameter, your request ends all active runs that
    # belong to the flow.
    member execution_ids : ::Array(::String), "executionIds"

    define_shape_methods
  end

  class CancelFlowExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of runs that Amazon AppFlow couldn't cancel. These runs might
    # be ineligible for canceling because they haven't started yet or have
    # already completed.
    member invalid_executions : ::Array(::String), "invalidExecutions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::CatalogType, CatalogType,
    {Glue, "GLUE", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was a conflict when processing the request (for example, a flow
  # with the given name already exists within the account. Check for
  # conflicting resource names and try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::ConnectionMode, ConnectionMode,
    {Public, "Public", ""},
    {Private, "Private", ""},
  )

  struct ConnectorAuthenticationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred when authenticating with the connector endpoint.
  class ConnectorAuthenticationException < ServiceError
    json_error ConnectorAuthenticationExceptionPayload, message: message, message_key: "message"
  end

  # The configuration settings related to a given connector.
  class ConnectorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the connector can be used as a source.
    member can_use_as_source : ::Bool, "canUseAsSource", default: false

    # Specifies whether the connector can be used as a destination.
    member can_use_as_destination : ::Bool, "canUseAsDestination", default: false

    # Lists the connectors that are available for use as destinations.
    member supported_destination_connectors : ::Array((AWS::Appflow::ConnectorType | ::String)), "supportedDestinationConnectors", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::ConnectorType)

    # Specifies the supported flow frequency for that connector.
    member supported_scheduling_frequencies : ::Array((AWS::Appflow::ScheduleFrequencyType | ::String)), "supportedSchedulingFrequencies", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::ScheduleFrequencyType)

    # Specifies if PrivateLink is enabled for that connector.
    member is_private_link_enabled : ::Bool, "isPrivateLinkEnabled", default: false

    # Specifies if a PrivateLink endpoint URL is required.
    member is_private_link_endpoint_url_required : ::Bool, "isPrivateLinkEndpointUrlRequired", default: false

    # Specifies the supported trigger types for the flow.
    member supported_trigger_types : ::Array((AWS::Appflow::TriggerType | ::String)), "supportedTriggerTypes", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::TriggerType)

    # Specifies connector-specific metadata such as `oAuthScopes`,
    # `supportedRegions`, `privateLinkServiceUrl`, and so on.
    member connector_metadata : AWS::Appflow::ConnectorMetadata, "connectorMetadata"

    # The connector type.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType

    # The label used for registering the connector.
    member connector_label : ::String, "connectorLabel"

    # A description about the connector.
    member connector_description : ::String, "connectorDescription"

    # The owner who developed the connector.
    member connector_owner : ::String, "connectorOwner"

    # The connector name.
    member connector_name : ::String, "connectorName"

    # The connector version.
    member connector_version : ::String, "connectorVersion"

    # The Amazon Resource Name (ARN) for the registered connector.
    member connector_arn : ::String, "connectorArn"

    # The connection modes that the connector supports.
    member connector_modes : ::Array(::String), "connectorModes"

    # The authentication config required for the connector.
    member authentication_config : AWS::Appflow::AuthenticationConfig, "authenticationConfig"

    # The required connector runtime settings.
    member connector_runtime_settings : ::Array(AWS::Appflow::ConnectorRuntimeSetting), "connectorRuntimeSettings"

    # A list of API versions that are supported by the connector.
    member supported_api_versions : ::Array(::String), "supportedApiVersions"

    # A list of operators supported by the connector.
    member supported_operators : ::Array((AWS::Appflow::Operators | ::String)), "supportedOperators", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::Operators)

    # A list of write operations supported by the connector.
    member supported_write_operations : ::Array((AWS::Appflow::WriteOperationType | ::String)), "supportedWriteOperations", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::WriteOperationType)

    # The provisioning type used to register the connector.
    member connector_provisioning_type : (AWS::Appflow::ConnectorProvisioningType | ::String), "connectorProvisioningType", converter: AWS::Appflow::Converters::ConnectorProvisioningType

    # The configuration required for registering the connector.
    member connector_provisioning_config : AWS::Appflow::ConnectorProvisioningConfig, "connectorProvisioningConfig"

    # Logo URL of the connector.
    member logo_url : ::String, "logoURL"

    # The date on which the connector was registered.
    member registered_at : ::Time, "registeredAt", converter: AWS::JSON::EpochSecondsConverter

    # Information about who registered the connector.
    member registered_by : ::String, "registeredBy"

    # The data transfer types that the connector supports.
    #
    # RECORD
    #
    # Structured records.
    #
    # FILE
    #
    # Files or binary data.
    member supported_data_transfer_types : ::Array((AWS::Appflow::SupportedDataTransferType | ::String)), "supportedDataTransferTypes", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::SupportedDataTransferType)

    # The APIs of the connector application that Amazon AppFlow can use to
    # transfer your data.
    member supported_data_transfer_apis : ::Array(AWS::Appflow::DataTransferApi), "supportedDataTransferApis"

    define_shape_methods
  end

  # Information about the registered connector.
  class ConnectorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description about the registered connector.
    member connector_description : ::String, "connectorDescription"

    # The name of the connector.
    member connector_name : ::String, "connectorName"

    # The owner of the connector.
    member connector_owner : ::String, "connectorOwner"

    # The connector version.
    member connector_version : ::String, "connectorVersion"

    # The application type of the connector.
    member application_type : ::String, "applicationType"

    # The connector type.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType

    # A label used for the connector.
    member connector_label : ::String, "connectorLabel"

    # The time at which the connector was registered.
    member registered_at : ::Time, "registeredAt", converter: AWS::JSON::EpochSecondsConverter

    # The user who registered the connector.
    member registered_by : ::String, "registeredBy"

    # The provisioning type that the connector uses.
    member connector_provisioning_type : (AWS::Appflow::ConnectorProvisioningType | ::String), "connectorProvisioningType", converter: AWS::Appflow::Converters::ConnectorProvisioningType

    # The connection mode that the connector supports.
    member connector_modes : ::Array(::String), "connectorModes"

    # The data transfer types that the connector supports.
    #
    # RECORD
    #
    # Structured records.
    #
    # FILE
    #
    # Files or binary data.
    member supported_data_transfer_types : ::Array((AWS::Appflow::SupportedDataTransferType | ::String)), "supportedDataTransferTypes", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::SupportedDataTransferType)

    define_shape_methods
  end

  # The high-level entity that can be queried in Amazon AppFlow. For
  # example, a Salesforce entity might be an *Account* or *Opportunity*,
  # whereas a ServiceNow entity might be an *Incident*.
  class ConnectorEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connector entity.
    member name : ::String, "name", required: true

    # The label applied to the connector entity.
    member label : ::String, "label"

    # Specifies whether the connector entity is a parent or a category and
    # has more entities nested underneath it. If another call is made with
    # `entitiesPath =
    # "the_current_entity_name_with_hasNestedEntities_true"`, then it
    # returns the nested entities underneath it. This provides a way to
    # retrieve all supported entities in a recursive fashion.
    member has_nested_entities : ::Bool, "hasNestedEntities", default: false

    define_shape_methods
  end

  # Describes the data model of a connector field. For example, for an
  # *account* entity, the fields would be *account name*, *account ID*, and
  # so on.
  class ConnectorEntityField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the connector field.
    member identifier : ::String, "identifier", required: true

    # The parent identifier of the connector field.
    member parent_identifier : ::String, "parentIdentifier"

    # The label applied to a connector entity field.
    member label : ::String, "label"

    # Booelan value that indicates whether this field can be used as a
    # primary key.
    member is_primary_key : ::Bool, "isPrimaryKey", default: false

    # Default value that can be assigned to this field.
    member default_value : ::String, "defaultValue"

    # Booelan value that indicates whether this field is deprecated or not.
    member is_deprecated : ::Bool, "isDeprecated", default: false

    # Contains details regarding the supported `FieldType`, including the
    # corresponding `filterOperators` and `supportedValues`.
    member supported_field_type_details : AWS::Appflow::SupportedFieldTypeDetails, "supportedFieldTypeDetails"

    # A description of the connector entity field.
    member description : ::String, "description"

    # The properties that can be applied to a field when the connector is
    # being used as a source.
    member source_properties : AWS::Appflow::SourceFieldProperties, "sourceProperties"

    # The properties applied to a field when the connector is being used as
    # a destination.
    member destination_properties : AWS::Appflow::DestinationFieldProperties, "destinationProperties"

    # A map that has specific properties related to the
    # ConnectorEntityField.
    member custom_properties : ::Hash(::String, ::String), "customProperties"

    define_shape_methods
  end

  # A structure to specify connector-specific metadata such as
  # `oAuthScopes`, `supportedRegions`, `privateLinkServiceUrl`, and so on.
  class ConnectorMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The connector metadata specific to Amplitude.
    member amplitude : AWS::Appflow::AmplitudeMetadata, "Amplitude"

    # The connector metadata specific to Datadog.
    member datadog : AWS::Appflow::DatadogMetadata, "Datadog"

    # The connector metadata specific to Dynatrace.
    member dynatrace : AWS::Appflow::DynatraceMetadata, "Dynatrace"

    # The connector metadata specific to Google Analytics.
    member google_analytics : AWS::Appflow::GoogleAnalyticsMetadata, "GoogleAnalytics"

    # The connector metadata specific to Infor Nexus.
    member infor_nexus : AWS::Appflow::InforNexusMetadata, "InforNexus"

    # The connector metadata specific to Marketo.
    member marketo : AWS::Appflow::MarketoMetadata, "Marketo"

    # The connector metadata specific to Amazon Redshift.
    member redshift : AWS::Appflow::RedshiftMetadata, "Redshift"

    # The connector metadata specific to Amazon S3.
    member s3 : AWS::Appflow::S3Metadata, "S3"

    # The connector metadata specific to Salesforce.
    member salesforce : AWS::Appflow::SalesforceMetadata, "Salesforce"

    # The connector metadata specific to ServiceNow.
    member service_now : AWS::Appflow::ServiceNowMetadata, "ServiceNow"

    # The connector metadata specific to Singular.
    member singular : AWS::Appflow::SingularMetadata, "Singular"

    # The connector metadata specific to Slack.
    member slack : AWS::Appflow::SlackMetadata, "Slack"

    # The connector metadata specific to Snowflake.
    member snowflake : AWS::Appflow::SnowflakeMetadata, "Snowflake"

    # The connector metadata specific to Trend Micro.
    member trendmicro : AWS::Appflow::TrendmicroMetadata, "Trendmicro"

    # The connector metadata specific to Veeva.
    member veeva : AWS::Appflow::VeevaMetadata, "Veeva"

    # The connector metadata specific to Zendesk.
    member zendesk : AWS::Appflow::ZendeskMetadata, "Zendesk"

    # The connector metadata specific to Amazon EventBridge.
    member event_bridge : AWS::Appflow::EventBridgeMetadata, "EventBridge"

    # The connector metadata specific to Upsolver.
    member upsolver : AWS::Appflow::UpsolverMetadata, "Upsolver"

    # The connector metadata specific to Connect Customer Customer Profiles.
    member customer_profiles : AWS::Appflow::CustomerProfilesMetadata, "CustomerProfiles"

    # The connector metadata specific to Amazon Honeycode.
    member honeycode : AWS::Appflow::HoneycodeMetadata, "Honeycode"

    member sapo_data : AWS::Appflow::SAPODataMetadata, "SAPOData"

    # The connector metadata specific to Salesforce Pardot.
    member pardot : AWS::Appflow::PardotMetadata, "Pardot"

    define_shape_methods
  end

  # Used by select connectors for which the OAuth workflow is supported,
  # such as Salesforce, Google Analytics, Marketo, Zendesk, and Slack.
  class ConnectorOAuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The code provided by the connector when it has been authenticated via
    # the connected app.
    member auth_code : ::String, "authCode"

    # The URL to which the authentication server redirects the browser after
    # authorization has been granted.
    member redirect_uri : ::String, "redirectUri"

    # The code verifier used in the PKCE (Proof Key for Code Exchange) OAuth
    # flow.
    member code_verifier : ::String, "codeVerifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " auth_code="
      @auth_code.inspect(io)
      io << ", redirect_uri="
      @redirect_uri.inspect(io)
      io << ", code_verifier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The operation to be performed on the provided source fields.
  class ConnectorOperator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operation to be performed on the provided Amplitude source fields.
    member amplitude : (AWS::Appflow::AmplitudeConnectorOperator | ::String), "Amplitude", converter: AWS::Appflow::Converters::AmplitudeConnectorOperator

    # The operation to be performed on the provided Datadog source fields.
    member datadog : (AWS::Appflow::DatadogConnectorOperator | ::String), "Datadog", converter: AWS::Appflow::Converters::DatadogConnectorOperator

    # The operation to be performed on the provided Dynatrace source fields.
    member dynatrace : (AWS::Appflow::DynatraceConnectorOperator | ::String), "Dynatrace", converter: AWS::Appflow::Converters::DynatraceConnectorOperator

    # The operation to be performed on the provided Google Analytics source
    # fields.
    member google_analytics : (AWS::Appflow::GoogleAnalyticsConnectorOperator | ::String), "GoogleAnalytics", converter: AWS::Appflow::Converters::GoogleAnalyticsConnectorOperator

    # The operation to be performed on the provided Infor Nexus source
    # fields.
    member infor_nexus : (AWS::Appflow::InforNexusConnectorOperator | ::String), "InforNexus", converter: AWS::Appflow::Converters::InforNexusConnectorOperator

    # The operation to be performed on the provided Marketo source fields.
    member marketo : (AWS::Appflow::MarketoConnectorOperator | ::String), "Marketo", converter: AWS::Appflow::Converters::MarketoConnectorOperator

    # The operation to be performed on the provided Amazon S3 source fields.
    member s3 : (AWS::Appflow::S3ConnectorOperator | ::String), "S3", converter: AWS::Appflow::Converters::S3ConnectorOperator

    # The operation to be performed on the provided Salesforce source
    # fields.
    member salesforce : (AWS::Appflow::SalesforceConnectorOperator | ::String), "Salesforce", converter: AWS::Appflow::Converters::SalesforceConnectorOperator

    # The operation to be performed on the provided ServiceNow source
    # fields.
    member service_now : (AWS::Appflow::ServiceNowConnectorOperator | ::String), "ServiceNow", converter: AWS::Appflow::Converters::ServiceNowConnectorOperator

    # The operation to be performed on the provided Singular source fields.
    member singular : (AWS::Appflow::SingularConnectorOperator | ::String), "Singular", converter: AWS::Appflow::Converters::SingularConnectorOperator

    # The operation to be performed on the provided Slack source fields.
    member slack : (AWS::Appflow::SlackConnectorOperator | ::String), "Slack", converter: AWS::Appflow::Converters::SlackConnectorOperator

    # The operation to be performed on the provided Trend Micro source
    # fields.
    member trendmicro : (AWS::Appflow::TrendmicroConnectorOperator | ::String), "Trendmicro", converter: AWS::Appflow::Converters::TrendmicroConnectorOperator

    # The operation to be performed on the provided Veeva source fields.
    member veeva : (AWS::Appflow::VeevaConnectorOperator | ::String), "Veeva", converter: AWS::Appflow::Converters::VeevaConnectorOperator

    # The operation to be performed on the provided Zendesk source fields.
    member zendesk : (AWS::Appflow::ZendeskConnectorOperator | ::String), "Zendesk", converter: AWS::Appflow::Converters::ZendeskConnectorOperator

    # The operation to be performed on the provided SAPOData source fields.
    member sapo_data : (AWS::Appflow::SAPODataConnectorOperator | ::String), "SAPOData", converter: AWS::Appflow::Converters::SAPODataConnectorOperator

    # Operators supported by the custom connector.
    member custom_connector : (AWS::Appflow::Operator | ::String), "CustomConnector", converter: AWS::Appflow::Converters::Operator

    # The operation to be performed on the provided Salesforce Pardot source
    # fields.
    member pardot : (AWS::Appflow::PardotConnectorOperator | ::String), "Pardot", converter: AWS::Appflow::Converters::PardotConnectorOperator

    define_shape_methods
  end

  # Describes an instance of a connector. This includes the provided name,
  # credentials ARN, connection-mode, and so on. To keep the API intuitive
  # and extensible, the fields that are common to all types of connector
  # profiles are explicitly specified at the top level. The rest of the
  # connector-specific properties are available via the
  # `connectorProfileProperties` field.
  class ConnectorProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector profile.
    member connector_profile_arn : ::String, "connectorProfileArn"

    # The name of the connector profile. The name is unique for each
    # `ConnectorProfile` in the Amazon Web Services account.
    member connector_profile_name : ::String, "connectorProfileName"

    # The type of connector, such as Salesforce, Amplitude, and so on.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType

    # The label for the connector profile being created.
    member connector_label : ::String, "connectorLabel"

    # Indicates the connection mode and if it is public or private.
    member connection_mode : (AWS::Appflow::ConnectionMode | ::String), "connectionMode", converter: AWS::Appflow::Converters::ConnectionMode

    # The Amazon Resource Name (ARN) of the connector profile credentials.
    member credentials_arn : ::String, "credentialsArn"

    # The connector-specific properties of the profile configuration.
    member connector_profile_properties : AWS::Appflow::ConnectorProfileProperties, "connectorProfileProperties"

    # Specifies when the connector profile was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies when the connector profile was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the private connection provisioning state.
    member private_connection_provisioning_state : AWS::Appflow::PrivateConnectionProvisioningState, "privateConnectionProvisioningState"

    define_shape_methods
  end

  # Defines the connector-specific configuration and credentials for the
  # connector profile.
  class ConnectorProfileConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connector-specific properties of the profile configuration.
    member connector_profile_properties : AWS::Appflow::ConnectorProfileProperties, "connectorProfileProperties", required: true

    # The connector-specific credentials required by each connector.
    member connector_profile_credentials : AWS::Appflow::ConnectorProfileCredentials, "connectorProfileCredentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_profile_properties="
      @connector_profile_properties.inspect(io)
      io << ", connector_profile_credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific credentials required by a connector.
  class ConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The connector-specific credentials required when using Amplitude.
    member amplitude : AWS::Appflow::AmplitudeConnectorProfileCredentials, "Amplitude"

    # The connector-specific credentials required when using Datadog.
    member datadog : AWS::Appflow::DatadogConnectorProfileCredentials, "Datadog"

    # The connector-specific credentials required when using Dynatrace.
    member dynatrace : AWS::Appflow::DynatraceConnectorProfileCredentials, "Dynatrace"

    # The connector-specific credentials required when using Google
    # Analytics.
    member google_analytics : AWS::Appflow::GoogleAnalyticsConnectorProfileCredentials, "GoogleAnalytics"

    # The connector-specific credentials required when using Amazon
    # Honeycode.
    member honeycode : AWS::Appflow::HoneycodeConnectorProfileCredentials, "Honeycode"

    # The connector-specific credentials required when using Infor Nexus.
    member infor_nexus : AWS::Appflow::InforNexusConnectorProfileCredentials, "InforNexus"

    # The connector-specific credentials required when using Marketo.
    member marketo : AWS::Appflow::MarketoConnectorProfileCredentials, "Marketo"

    # The connector-specific credentials required when using Amazon
    # Redshift.
    member redshift : AWS::Appflow::RedshiftConnectorProfileCredentials, "Redshift"

    # The connector-specific credentials required when using Salesforce.
    member salesforce : AWS::Appflow::SalesforceConnectorProfileCredentials, "Salesforce"

    # The connector-specific credentials required when using ServiceNow.
    member service_now : AWS::Appflow::ServiceNowConnectorProfileCredentials, "ServiceNow"

    # The connector-specific credentials required when using Singular.
    member singular : AWS::Appflow::SingularConnectorProfileCredentials, "Singular"

    # The connector-specific credentials required when using Slack.
    member slack : AWS::Appflow::SlackConnectorProfileCredentials, "Slack"

    # The connector-specific credentials required when using Snowflake.
    member snowflake : AWS::Appflow::SnowflakeConnectorProfileCredentials, "Snowflake"

    # The connector-specific credentials required when using Trend Micro.
    member trendmicro : AWS::Appflow::TrendmicroConnectorProfileCredentials, "Trendmicro"

    # The connector-specific credentials required when using Veeva.
    member veeva : AWS::Appflow::VeevaConnectorProfileCredentials, "Veeva"

    # The connector-specific credentials required when using Zendesk.
    member zendesk : AWS::Appflow::ZendeskConnectorProfileCredentials, "Zendesk"

    member sapo_data : AWS::Appflow::SAPODataConnectorProfileCredentials, "SAPOData"

    member custom_connector : AWS::Appflow::CustomConnectorProfileCredentials, "CustomConnector"

    # The connector-specific credentials required when using Salesforce
    # Pardot.
    member pardot : AWS::Appflow::PardotConnectorProfileCredentials, "Pardot"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " amplitude="
      io << "[REDACTED]"
      io << ", datadog="
      io << "[REDACTED]"
      io << ", dynatrace="
      @dynatrace.inspect(io)
      io << ", google_analytics="
      io << "[REDACTED]"
      io << ", honeycode="
      io << "[REDACTED]"
      io << ", infor_nexus="
      io << "[REDACTED]"
      io << ", marketo="
      io << "[REDACTED]"
      io << ", redshift="
      io << "[REDACTED]"
      io << ", salesforce="
      io << "[REDACTED]"
      io << ", service_now="
      io << "[REDACTED]"
      io << ", singular="
      io << "[REDACTED]"
      io << ", slack="
      io << "[REDACTED]"
      io << ", snowflake="
      io << "[REDACTED]"
      io << ", trendmicro="
      io << "[REDACTED]"
      io << ", veeva="
      io << "[REDACTED]"
      io << ", zendesk="
      io << "[REDACTED]"
      io << ", sapo_data="
      io << "[REDACTED]"
      io << ", custom_connector="
      io << "[REDACTED]"
      io << ", pardot="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required by each connector.
  class ConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The connector-specific properties required by Amplitude.
    member amplitude : AWS::Appflow::AmplitudeConnectorProfileProperties, "Amplitude"

    # The connector-specific properties required by Datadog.
    member datadog : AWS::Appflow::DatadogConnectorProfileProperties, "Datadog"

    # The connector-specific properties required by Dynatrace.
    member dynatrace : AWS::Appflow::DynatraceConnectorProfileProperties, "Dynatrace"

    # The connector-specific properties required Google Analytics.
    member google_analytics : AWS::Appflow::GoogleAnalyticsConnectorProfileProperties, "GoogleAnalytics"

    # The connector-specific properties required by Amazon Honeycode.
    member honeycode : AWS::Appflow::HoneycodeConnectorProfileProperties, "Honeycode"

    # The connector-specific properties required by Infor Nexus.
    member infor_nexus : AWS::Appflow::InforNexusConnectorProfileProperties, "InforNexus"

    # The connector-specific properties required by Marketo.
    member marketo : AWS::Appflow::MarketoConnectorProfileProperties, "Marketo"

    # The connector-specific properties required by Amazon Redshift.
    member redshift : AWS::Appflow::RedshiftConnectorProfileProperties, "Redshift"

    # The connector-specific properties required by Salesforce.
    member salesforce : AWS::Appflow::SalesforceConnectorProfileProperties, "Salesforce"

    # The connector-specific properties required by serviceNow.
    member service_now : AWS::Appflow::ServiceNowConnectorProfileProperties, "ServiceNow"

    # The connector-specific properties required by Singular.
    member singular : AWS::Appflow::SingularConnectorProfileProperties, "Singular"

    # The connector-specific properties required by Slack.
    member slack : AWS::Appflow::SlackConnectorProfileProperties, "Slack"

    # The connector-specific properties required by Snowflake.
    member snowflake : AWS::Appflow::SnowflakeConnectorProfileProperties, "Snowflake"

    # The connector-specific properties required by Trend Micro.
    member trendmicro : AWS::Appflow::TrendmicroConnectorProfileProperties, "Trendmicro"

    # The connector-specific properties required by Veeva.
    member veeva : AWS::Appflow::VeevaConnectorProfileProperties, "Veeva"

    # The connector-specific properties required by Zendesk.
    member zendesk : AWS::Appflow::ZendeskConnectorProfileProperties, "Zendesk"

    member sapo_data : AWS::Appflow::SAPODataConnectorProfileProperties, "SAPOData"

    # The properties required by the custom connector.
    member custom_connector : AWS::Appflow::CustomConnectorProfileProperties, "CustomConnector"

    # The connector-specific properties required by Salesforce Pardot.
    member pardot : AWS::Appflow::PardotConnectorProfileProperties, "Pardot"

    define_shape_methods
  end

  # Contains information about the configuration of the connector being
  # registered.
  class ConnectorProvisioningConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains information about the configuration of the lambda which is
    # being registered as the connector.
    member lambda : AWS::Appflow::LambdaConnectorProvisioningConfig, "lambda"

    define_shape_methods
  end

  # The type of provisioning that the connector supports, such as Lambda.
  ::AWS::Core.define_aws_enum(::AWS::Appflow::ConnectorProvisioningType, ConnectorProvisioningType,
    {Lambda, "LAMBDA", ""},
  )

  # Contains information about the connector runtime settings that are
  # required for flow execution.
  class ConnectorRuntimeSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains value information about the connector runtime setting.
    member key : ::String, "key"

    # Data type of the connector runtime setting.
    member data_type : ::String, "dataType"

    # Indicates whether this connector runtime setting is required.
    member is_required : ::Bool, "isRequired", default: false

    # A label used for connector runtime setting.
    member label : ::String, "label"

    # A description about the connector runtime setting.
    member description : ::String, "description"

    # Indicates the scope of the connector runtime setting.
    member scope : ::String, "scope"

    # Contains default values for the connector runtime setting that are
    # supplied by the connector.
    member connector_supplied_value_options : ::Array(::String), "connectorSuppliedValueOptions"

    define_shape_methods
  end

  struct ConnectorServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred when retrieving data from the connector endpoint.
  class ConnectorServerException < ServiceError
    json_error ConnectorServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::ConnectorType, ConnectorType,
    {Salesforce, "Salesforce", ""},
    {Singular, "Singular", ""},
    {Slack, "Slack", ""},
    {Redshift, "Redshift", ""},
    {S3, "S3", ""},
    {Marketo, "Marketo", ""},
    {Googleanalytics, "Googleanalytics", ""},
    {Zendesk, "Zendesk", ""},
    {Servicenow, "Servicenow", ""},
    {Datadog, "Datadog", ""},
    {Trendmicro, "Trendmicro", ""},
    {Snowflake, "Snowflake", ""},
    {Dynatrace, "Dynatrace", ""},
    {Infornexus, "Infornexus", ""},
    {Amplitude, "Amplitude", ""},
    {Veeva, "Veeva", ""},
    {Eventbridge, "EventBridge", ""},
    {Lookoutmetrics, "LookoutMetrics", ""},
    {Upsolver, "Upsolver", ""},
    {Honeycode, "Honeycode", ""},
    {Customerprofiles, "CustomerProfiles", ""},
    {Sapodata, "SAPOData", ""},
    {Customconnector, "CustomConnector", ""},
    {Pardot, "Pardot", ""},
  )

  class CreateConnectorProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the connector profile. The name is unique for each
    # `ConnectorProfile` in your Amazon Web Services account.
    member connector_profile_name : ::String, "connectorProfileName", required: true

    # The ARN (Amazon Resource Name) of the Key Management Service (KMS) key
    # you provide for encryption. This is required if you do not want to use
    # the Amazon AppFlow-managed KMS key. If you don't provide anything
    # here, Amazon AppFlow uses the Amazon AppFlow-managed KMS key.
    member kms_arn : ::String, "kmsArn"

    # **Required.**
    # The type of connector, such as Salesforce, Amplitude, and so on.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType, required: true

    # The label of the connector. The label is unique for each
    # `ConnectorRegistration` in your Amazon Web Services account. Only
    # needed if calling for CUSTOMCONNECTOR connector type/.
    member connector_label : ::String, "connectorLabel"

    # **Required.**
    # Indicates the connection mode and specifies whether it is public or
    # private. Private flows use Amazon Web Services PrivateLink to route
    # data over Amazon Web Services infrastructure without exposing it to
    # the public internet.
    member connection_mode : (AWS::Appflow::ConnectionMode | ::String), "connectionMode", converter: AWS::Appflow::Converters::ConnectionMode, required: true

    # **Required.**
    # Defines the connector-specific configuration and credentials.
    member connector_profile_config : AWS::Appflow::ConnectorProfileConfig, "connectorProfileConfig", required: true

    # The `clientToken` parameter is an idempotency token. It ensures that
    # your `CreateConnectorProfile` request completes only once. You choose
    # the value to pass. For example, if you don't receive a response from
    # your request, you can safely retry the request with the same
    # `clientToken` parameter value.
    #
    # If you omit a `clientToken` value, the Amazon Web Services SDK that
    # you are using inserts a value for you. This way, the SDK can safely
    # retry requests multiple times after a network error. You must provide
    # your own value for other use cases.
    #
    # If you specify input parameters that differ from your first request,
    # an error occurs. If you use a different value for `clientToken`,
    # Amazon AppFlow considers it a new call to `CreateConnectorProfile`.
    # The token is active for 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_profile_name="
      @connector_profile_name.inspect(io)
      io << ", kms_arn="
      @kms_arn.inspect(io)
      io << ", connector_type="
      @connector_type.inspect(io)
      io << ", connector_label="
      @connector_label.inspect(io)
      io << ", connection_mode="
      @connection_mode.inspect(io)
      io << ", connector_profile_config="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateConnectorProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector profile.
    member connector_profile_arn : ::String, "connectorProfileArn"

    define_shape_methods
  end

  class CreateFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName", required: true

    # A description of the flow you want to create.
    member description : ::String, "description"

    # The ARN (Amazon Resource Name) of the Key Management Service (KMS) key
    # you provide for encryption. This is required if you do not want to use
    # the Amazon AppFlow-managed KMS key. If you don't provide anything
    # here, Amazon AppFlow uses the Amazon AppFlow-managed KMS key.
    member kms_arn : ::String, "kmsArn"

    # **Required.**
    # The trigger settings that determine how and when the flow runs.
    member trigger_config : AWS::Appflow::TriggerConfig, "triggerConfig", required: true

    # **Required.**
    # The configuration that controls how Amazon AppFlow retrieves data from
    # the source connector.
    member source_flow_config : AWS::Appflow::SourceFlowConfig, "sourceFlowConfig", required: true

    # **Required.**
    # The configuration that controls how Amazon AppFlow places data in the
    # destination connector.
    member destination_flow_config_list : ::Array(AWS::Appflow::DestinationFlowConfig), "destinationFlowConfigList", required: true

    # **Required.**
    # A list of tasks that Amazon AppFlow performs while transferring the
    # data in the flow run.
    member tasks : ::Array(AWS::Appflow::Task), "tasks", required: true

    # The tags used to organize, track, or control access for your flow.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies the configuration that Amazon AppFlow uses when it catalogs
    # the data that's transferred by the associated flow. When Amazon
    # AppFlow catalogs the data from a flow, it stores metadata in a data
    # catalog.
    member metadata_catalog_config : AWS::Appflow::MetadataCatalogConfig, "metadataCatalogConfig"

    # The `clientToken` parameter is an idempotency token. It ensures that
    # your `CreateFlow` request completes only once. You choose the value to
    # pass. For example, if you don't receive a response from your request,
    # you can safely retry the request with the same `clientToken` parameter
    # value.
    #
    # If you omit a `clientToken` value, the Amazon Web Services SDK that
    # you are using inserts a value for you. This way, the SDK can safely
    # retry requests multiple times after a network error. You must provide
    # your own value for other use cases.
    #
    # If you specify input parameters that differ from your first request,
    # an error occurs. If you use a different value for `clientToken`,
    # Amazon AppFlow considers it a new call to `CreateFlow`. The token is
    # active for 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flow's Amazon Resource Name (ARN).
    member flow_arn : ::String, "flowArn"

    # Indicates the current status of the flow.
    member flow_status : (AWS::Appflow::FlowStatus | ::String), "flowStatus", converter: AWS::Appflow::Converters::FlowStatus

    define_shape_methods
  end

  # Configuration information required for custom authentication.
  class CustomAuthConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authentication type that the custom connector uses.
    member custom_authentication_type : ::String, "customAuthenticationType"

    # Information about authentication parameters required for
    # authentication.
    member auth_parameters : ::Array(AWS::Appflow::AuthParameter), "authParameters"

    define_shape_methods
  end

  # The custom credentials required for custom authentication.
  class CustomAuthCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom authentication type that the connector uses.
    member custom_authentication_type : ::String, "customAuthenticationType", required: true

    # A map that holds custom authentication credentials.
    member credentials_map : ::Hash(::String, ::String), "credentialsMap"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " custom_authentication_type="
      @custom_authentication_type.inspect(io)
      io << ", credentials_map="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The properties that are applied when the custom connector is being used
  # as a destination.
  class CustomConnectorDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity specified in the custom connector as a destination in the
    # flow.
    member entity_name : ::String, "entityName", required: true

    # The settings that determine how Amazon AppFlow handles an error when
    # placing data in the custom connector as destination.
    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    # Specifies the type of write operation to be performed in the custom
    # connector when it's used as destination.
    member write_operation_type : (AWS::Appflow::WriteOperationType | ::String), "writeOperationType", converter: AWS::Appflow::Converters::WriteOperationType

    # The name of the field that Amazon AppFlow uses as an ID when
    # performing a write operation such as update, delete, or upsert.
    member id_field_names : ::Array(::String), "idFieldNames"

    # The custom properties that are specific to the connector when it's
    # used as a destination in the flow.
    member custom_properties : ::Hash(::String, ::String), "customProperties"

    define_shape_methods
  end

  # The connector-specific profile credentials that are required when using
  # the custom connector.
  class CustomConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authentication type that the custom connector uses for
    # authenticating while creating a connector profile.
    member authentication_type : (AWS::Appflow::AuthenticationType | ::String), "authenticationType", converter: AWS::Appflow::Converters::AuthenticationType, required: true

    # The basic credentials that are required for the authentication of the
    # user.
    member basic : AWS::Appflow::BasicAuthCredentials, "basic"

    # The OAuth 2.0 credentials required for the authentication of the user.
    member oauth2 : AWS::Appflow::OAuth2Credentials, "oauth2"

    # The API keys required for the authentication of the user.
    member api_key : AWS::Appflow::ApiKeyCredentials, "apiKey"

    # If the connector uses the custom authentication mechanism, this holds
    # the required credentials.
    member custom : AWS::Appflow::CustomAuthCredentials, "custom"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authentication_type="
      @authentication_type.inspect(io)
      io << ", basic="
      io << "[REDACTED]"
      io << ", oauth2="
      io << "[REDACTED]"
      io << ", api_key="
      io << "[REDACTED]"
      io << ", custom="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The profile properties required by the custom connector.
  class CustomConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of properties that are required to create a profile for the
    # custom connector.
    member profile_properties : ::Hash(::String, ::String), "profileProperties"

    member o_auth2_properties : AWS::Appflow::OAuth2Properties, "oAuth2Properties"

    define_shape_methods
  end

  # The properties that are applied when the custom connector is being used
  # as a source.
  class CustomConnectorSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity specified in the custom connector as a source in the flow.
    member entity_name : ::String, "entityName", required: true

    # Custom properties that are required to use the custom connector as a
    # source.
    member custom_properties : ::Hash(::String, ::String), "customProperties"

    # The API of the connector application that Amazon AppFlow uses to
    # transfer your data.
    member data_transfer_api : AWS::Appflow::DataTransferApi, "dataTransferApi"

    define_shape_methods
  end

  # The properties that are applied when Connect Customer Customer Profiles
  # is used as a destination.
  class CustomerProfilesDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the Connect Customer Customer Profiles domain.
    member domain_name : ::String, "domainName", required: true

    # The object specified in the Connect Customer Customer Profiles flow
    # destination.
    member object_type_name : ::String, "objectTypeName"

    define_shape_methods
  end

  # The connector metadata specific to Connect Customer Customer Profiles.
  class CustomerProfilesMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::DataPullMode, DataPullMode,
    {Incremental, "Incremental", ""},
    {Complete, "Complete", ""},
  )

  # The API of the connector application that Amazon AppFlow uses to
  # transfer your data.
  class DataTransferApi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the connector application API.
    member name : ::String, "Name"

    # You can specify one of the following types:
    #
    # AUTOMATIC
    #
    # The default. Optimizes a flow for datasets that fluctuate in size from
    # small to large. For each flow run, Amazon AppFlow chooses to use the
    # SYNC or ASYNC API type based on the amount of data that the run
    # transfers.
    #
    # SYNC
    #
    # A synchronous API. This type of API optimizes a flow for small to
    # medium-sized datasets.
    #
    # ASYNC
    #
    # An asynchronous API. This type of API optimizes a flow for large
    # datasets.
    member type_ : (AWS::Appflow::DataTransferApiType | ::String), "Type", converter: AWS::Appflow::Converters::DataTransferApiType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::DataTransferApiType, DataTransferApiType,
    {Sync, "SYNC", ""},
    {Async, "ASYNC", ""},
    {Automatic, "AUTOMATIC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Appflow::DatadogConnectorOperator, DatadogConnectorOperator,
    {Projection, "PROJECTION", ""},
    {Between, "BETWEEN", ""},
    {EqualTo, "EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific credentials required by Datadog.
  class DatadogConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique alphanumeric identifier used to authenticate a user,
    # developer, or calling program to your API.
    member api_key : ::String, "apiKey", required: true

    # **Required.**
    # Application keys, in conjunction with your API key, give you full
    # access to Datadog’s programmatic API. Application keys are
    # associated with the user account that created them. The application
    # key is used to log all requests made to the API.
    member application_key : ::String, "applicationKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ", application_key="
      @application_key.inspect(io)
      io << ">"
    end
  end

  # The connector-specific profile properties required by Datadog.
  class DatadogConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the Datadog resource.
    member instance_url : ::String, "instanceUrl", required: true

    define_shape_methods
  end

  # The connector metadata specific to Datadog.
  class DatadogMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when Datadog is being used as a source.
  class DatadogSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Datadog flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  class DeleteConnectorProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the connector profile. The name is unique for each
    # `ConnectorProfile` in your account.
    member connector_profile_name : ::String, "connectorProfileName", required: true

    # Indicates whether Amazon AppFlow should delete the profile, even if it
    # is currently in use in one or more flows.
    member force_delete : ::Bool, "forceDelete"

    define_shape_methods
  end

  class DeleteConnectorProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName", required: true

    # Indicates whether Amazon AppFlow should delete the flow, even if it is
    # currently in use.
    member force_delete : ::Bool, "forceDelete"

    define_shape_methods
  end

  class DeleteFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeConnectorEntityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity name for that connector.
    member connector_entity_name : ::String, "connectorEntityName", required: true

    # The type of connector application, such as Salesforce, Amplitude, and
    # so on.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType

    # The name of the connector profile. The name is unique for each
    # `ConnectorProfile` in the Amazon Web Services account.
    member connector_profile_name : ::String, "connectorProfileName"

    # The version of the API that's used by the connector.
    member api_version : ::String, "apiVersion"

    define_shape_methods
  end

  class DescribeConnectorEntityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the fields for that connector entity. For example, for an
    # *account* entity, the fields would be *account name*, *account ID*,
    # and so on.
    member connector_entity_fields : ::Array(AWS::Appflow::ConnectorEntityField), "connectorEntityFields", required: true

    define_shape_methods
  end

  class DescribeConnectorProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the connector profile. The name is unique for each
    # `ConnectorProfile` in the Amazon Web Services account.
    member connector_profile_names : ::Array(::String), "connectorProfileNames"

    # The type of connector, such as Salesforce, Amplitude, and so on.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType

    # The name of the connector. The name is unique for each
    # `ConnectorRegistration` in your Amazon Web Services account. Only
    # needed if calling for CUSTOMCONNECTOR connector type/.
    member connector_label : ::String, "connectorLabel"

    # Specifies the maximum number of items that should be returned in the
    # result set. The default for `maxResults` is 20 (for all paginated API
    # operations).
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next page of data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeConnectorProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns information about the connector profiles associated with the
    # flow.
    member connector_profile_details : ::Array(AWS::Appflow::ConnectorProfile), "connectorProfileDetails"

    # The pagination token for the next page of data. If `nextToken=null`,
    # this means that all records have been fetched.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connector type, such as CUSTOMCONNECTOR, Saleforce, Marketo.
    # Please choose CUSTOMCONNECTOR for Lambda based custom connectors.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType, required: true

    # The label of the connector. The label is unique for each
    # `ConnectorRegistration` in your Amazon Web Services account. Only
    # needed if calling for CUSTOMCONNECTOR connector type/.
    member connector_label : ::String, "connectorLabel"

    define_shape_methods
  end

  class DescribeConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration info of all the connectors that the user requested.
    member connector_configuration : AWS::Appflow::ConnectorConfiguration, "connectorConfiguration"

    define_shape_methods
  end

  class DescribeConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of connector, such as Salesforce, Amplitude, and so on.
    member connector_types : ::Array((AWS::Appflow::ConnectorType | ::String)), "connectorTypes", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::ConnectorType)

    # The maximum number of items that should be returned in the result set.
    # The default is 20.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next page of data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration that is applied to the connectors used in the flow.
    member connector_configurations : ::Hash((AWS::Appflow::ConnectorType | ::String), AWS::Appflow::ConnectorConfiguration), "connectorConfigurations", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Appflow::ConnectorType, AWS::JSON::IdentityConverter(AWS::Appflow::ConnectorConfiguration))

    # Information about the connectors supported in Amazon AppFlow.
    member connectors : ::Array(AWS::Appflow::ConnectorDetail), "connectors"

    # The pagination token for the next page of data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeFlowExecutionRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName", required: true

    # Specifies the maximum number of items that should be returned in the
    # result set. The default for `maxResults` is 20 (for all paginated API
    # operations).
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next page of data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeFlowExecutionRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of all instances when this flow was run.
    member flow_executions : ::Array(AWS::Appflow::ExecutionRecord), "flowExecutions"

    # The pagination token for the next page of data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName", required: true

    define_shape_methods
  end

  class DescribeFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flow's Amazon Resource Name (ARN).
    member flow_arn : ::String, "flowArn"

    # A description of the flow.
    member description : ::String, "description"

    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName"

    # The ARN (Amazon Resource Name) of the Key Management Service (KMS) key
    # you provide for encryption. This is required if you do not want to use
    # the Amazon AppFlow-managed KMS key. If you don't provide anything
    # here, Amazon AppFlow uses the Amazon AppFlow-managed KMS key.
    member kms_arn : ::String, "kmsArn"

    # Indicates the current status of the flow.
    member flow_status : (AWS::Appflow::FlowStatus | ::String), "flowStatus", converter: AWS::Appflow::Converters::FlowStatus

    # Contains an error message if the flow status is in a suspended or
    # error state. This applies only to scheduled or event-triggered flows.
    member flow_status_message : ::String, "flowStatusMessage"

    # The configuration that controls how Amazon AppFlow retrieves data from
    # the source connector.
    member source_flow_config : AWS::Appflow::SourceFlowConfig, "sourceFlowConfig"

    # The configuration that controls how Amazon AppFlow transfers data to
    # the destination connector.
    member destination_flow_config_list : ::Array(AWS::Appflow::DestinationFlowConfig), "destinationFlowConfigList"

    # Describes the details of the most recent flow run.
    member last_run_execution_details : AWS::Appflow::ExecutionDetails, "lastRunExecutionDetails"

    # The trigger settings that determine how and when the flow runs.
    member trigger_config : AWS::Appflow::TriggerConfig, "triggerConfig"

    # A list of tasks that Amazon AppFlow performs while transferring the
    # data in the flow run.
    member tasks : ::Array(AWS::Appflow::Task), "tasks"

    # Specifies when the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies when the flow was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the user who created the flow.
    member created_by : ::String, "createdBy"

    # Specifies the user name of the account that performed the most recent
    # update.
    member last_updated_by : ::String, "lastUpdatedBy"

    # The tags used to organize, track, or control access for your flow.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies the configuration that Amazon AppFlow uses when it catalogs
    # the data that's transferred by the associated flow. When Amazon
    # AppFlow catalogs the data from a flow, it stores metadata in a data
    # catalog.
    member metadata_catalog_config : AWS::Appflow::MetadataCatalogConfig, "metadataCatalogConfig"

    # Describes the metadata catalog, metadata table, and data partitions
    # that Amazon AppFlow used for the associated flow run.
    member last_run_metadata_catalog_details : ::Array(AWS::Appflow::MetadataCatalogDetail), "lastRunMetadataCatalogDetails"

    # The version number of your data schema. Amazon AppFlow assigns this
    # version number. The version number increases by one when you change
    # any of the following settings in your flow configuration:
    #
    # - Source-to-destination field mappings
    # - Field data types
    # - Partition keys
    member schema_version : ::Int64, "schemaVersion"

    define_shape_methods
  end

  # This stores the information that is required to query a particular
  # connector.
  class DestinationConnectorProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The properties required to query Amazon Redshift.
    member redshift : AWS::Appflow::RedshiftDestinationProperties, "Redshift"

    # The properties required to query Amazon S3.
    member s3 : AWS::Appflow::S3DestinationProperties, "S3"

    # The properties required to query Salesforce.
    member salesforce : AWS::Appflow::SalesforceDestinationProperties, "Salesforce"

    # The properties required to query Snowflake.
    member snowflake : AWS::Appflow::SnowflakeDestinationProperties, "Snowflake"

    # The properties required to query Amazon EventBridge.
    member event_bridge : AWS::Appflow::EventBridgeDestinationProperties, "EventBridge"

    # The properties required to query Amazon Lookout for Metrics.
    member lookout_metrics : AWS::Appflow::LookoutMetricsDestinationProperties, "LookoutMetrics"

    # The properties required to query Upsolver.
    member upsolver : AWS::Appflow::UpsolverDestinationProperties, "Upsolver"

    # The properties required to query Amazon Honeycode.
    member honeycode : AWS::Appflow::HoneycodeDestinationProperties, "Honeycode"

    # The properties required to query Connect Customer Customer Profiles.
    member customer_profiles : AWS::Appflow::CustomerProfilesDestinationProperties, "CustomerProfiles"

    # The properties required to query Zendesk.
    member zendesk : AWS::Appflow::ZendeskDestinationProperties, "Zendesk"

    # The properties required to query Marketo.
    member marketo : AWS::Appflow::MarketoDestinationProperties, "Marketo"

    # The properties that are required to query the custom Connector.
    member custom_connector : AWS::Appflow::CustomConnectorDestinationProperties, "CustomConnector"

    # The properties required to query SAPOData.
    member sapo_data : AWS::Appflow::SAPODataDestinationProperties, "SAPOData"

    define_shape_methods
  end

  # The properties that can be applied to a field when connector is being
  # used as a destination.
  class DestinationFieldProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies if the destination field can be created by the current user.
    member is_creatable : ::Bool, "isCreatable", default: false

    # Specifies if the destination field can have a null value.
    member is_nullable : ::Bool, "isNullable", default: false

    # Specifies if the flow run can either insert new rows in the
    # destination field if they do not already exist, or update them if they
    # do.
    member is_upsertable : ::Bool, "isUpsertable", default: false

    # Specifies whether the field can be updated during an `UPDATE` or
    # `UPSERT` write operation.
    member is_updatable : ::Bool, "isUpdatable", default: false

    # Specifies whether the field can use the default value during a Create
    # operation.
    member is_defaulted_on_create : ::Bool, "isDefaultedOnCreate", default: false

    # A list of supported write operations. For each write operation listed,
    # this field can be used in `idFieldNames` when that write operation is
    # present as a destination option.
    member supported_write_operations : ::Array((AWS::Appflow::WriteOperationType | ::String)), "supportedWriteOperations", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::WriteOperationType)

    define_shape_methods
  end

  # Contains information about the configuration of destination connectors
  # present in the flow.
  class DestinationFlowConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of connector, such as Salesforce, Amplitude, and so on.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType, required: true

    # **Required.**
    # This stores the information that is required to query a particular
    # connector.
    member destination_connector_properties : AWS::Appflow::DestinationConnectorProperties, "destinationConnectorProperties", required: true

    # The API version that the destination connector uses.
    member api_version : ::String, "apiVersion"

    # The name of the connector profile. This name must be unique for each
    # connector profile in the Amazon Web Services account.
    member connector_profile_name : ::String, "connectorProfileName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::DynatraceConnectorOperator, DynatraceConnectorOperator,
    {Projection, "PROJECTION", ""},
    {Between, "BETWEEN", ""},
    {EqualTo, "EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required by Dynatrace.
  class DynatraceConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API tokens used by Dynatrace API to authenticate various API
    # calls.
    member api_token : ::String, "apiToken", required: true

    define_shape_methods
  end

  # The connector-specific profile properties required by Dynatrace.
  class DynatraceConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the Dynatrace resource.
    member instance_url : ::String, "instanceUrl", required: true

    define_shape_methods
  end

  # The connector metadata specific to Dynatrace.
  class DynatraceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when Dynatrace is being used as a
  # source.
  class DynatraceSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Dynatrace flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  # The settings that determine how Amazon AppFlow handles an error when
  # placing data in the destination. For example, this setting would
  # determine if the flow should fail after one insertion error, or continue
  # and attempt to insert every record regardless of the initial failure.
  # `ErrorHandlingConfig` is a part of the destination connector details.
  class ErrorHandlingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies if the flow should fail after the first instance of a
    # failure when attempting to place data in the destination.
    member fail_on_first_destination_error : ::Bool, "failOnFirstDestinationError", default: false

    # Specifies the Amazon S3 bucket prefix.
    member bucket_prefix : ::String, "bucketPrefix"

    # Specifies the name of the Amazon S3 bucket.
    member bucket_name : ::String, "bucketName"

    define_shape_methods
  end

  # Provides details in the event of a failed flow, including the failure
  # count and the related error messages.
  class ErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the failure count for the attempted flow.
    member put_failures_count : ::Int64, "putFailuresCount"

    # Specifies the error message that appears if a flow fails.
    member execution_message : ::String, "executionMessage"

    define_shape_methods
  end

  # The properties that are applied when Amazon EventBridge is being used as
  # a destination.
  class EventBridgeDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Amazon EventBridge flow destination.
    member object : ::String, "object", required: true

    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    define_shape_methods
  end

  # The connector metadata specific to Amazon EventBridge.
  class EventBridgeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes the details of the flow run, including the timestamp, status,
  # and message.
  class ExecutionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the details of the most recent flow run.
    member most_recent_execution_message : ::String, "mostRecentExecutionMessage"

    # Specifies the time of the most recent flow run.
    member most_recent_execution_time : ::Time, "mostRecentExecutionTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the status of the most recent flow run.
    member most_recent_execution_status : (AWS::Appflow::ExecutionStatus | ::String), "mostRecentExecutionStatus", converter: AWS::Appflow::Converters::ExecutionStatus

    define_shape_methods
  end

  # Specifies information about the past flow run instances for a given
  # flow.
  class ExecutionRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the identifier of the given flow run.
    member execution_id : ::String, "executionId"

    # Specifies the flow run status and whether it is in progress, has
    # completed successfully, or has failed.
    member execution_status : (AWS::Appflow::ExecutionStatus | ::String), "executionStatus", converter: AWS::Appflow::Converters::ExecutionStatus

    # Describes the result of the given flow run.
    member execution_result : AWS::Appflow::ExecutionResult, "executionResult"

    # Specifies the start time of the flow run.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the time of the most recent update.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that determines the first new or updated record to be
    # transferred in the flow run.
    member data_pull_start_time : ::Time, "dataPullStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that indicates the last new or updated record to be
    # transferred in the flow run.
    member data_pull_end_time : ::Time, "dataPullEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Describes the metadata catalog, metadata table, and data partitions
    # that Amazon AppFlow used for the associated flow run.
    member metadata_catalog_details : ::Array(AWS::Appflow::MetadataCatalogDetail), "metadataCatalogDetails"

    define_shape_methods
  end

  # Specifies the end result of the flow run.
  class ExecutionResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides any error message information related to the flow run.
    member error_info : AWS::Appflow::ErrorInfo, "errorInfo"

    # The total number of bytes processed by the flow run.
    member bytes_processed : ::Int64, "bytesProcessed"

    # The total number of bytes written as a result of the flow run.
    member bytes_written : ::Int64, "bytesWritten"

    # The number of records processed in the flow run.
    member records_processed : ::Int64, "recordsProcessed"

    # The number of processes that Amazon AppFlow ran at the same time when
    # it retrieved your data.
    member num_parallel_processes : ::Int64, "numParallelProcesses"

    # The maximum number of records that Amazon AppFlow receives in each
    # page of the response from your SAP application.
    member max_page_size : ::Int64, "maxPageSize"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::ExecutionStatus, ExecutionStatus,
    {Inprogress, "InProgress", ""},
    {Successful, "Successful", ""},
    {Error, "Error", ""},
    {Cancelstarted, "CancelStarted", ""},
    {Canceled, "Canceled", ""},
  )

  # Contains details regarding the supported field type and the operators
  # that can be applied for filtering.
  class FieldTypeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of field, such as string, integer, date, and so on.
    member field_type : ::String, "fieldType", required: true

    # **Required.**
    # The list of operators supported by a field.
    member filter_operators : ::Array((AWS::Appflow::Operator | ::String)), "filterOperators", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::Operator), required: true

    # The list of values that a field can contain. For example, a Boolean
    # `fieldType` can have two values: "true" and "false".
    member supported_values : ::Array(::String), "supportedValues"

    # The regular expression pattern for the field name.
    member value_regex_pattern : ::String, "valueRegexPattern"

    # The date format that the field supports.
    member supported_date_format : ::String, "supportedDateFormat"

    # The range of values this field can hold.
    member field_value_range : AWS::Appflow::Range, "fieldValueRange"

    # This is the allowable length range for this field's value.
    member field_length_range : AWS::Appflow::Range, "fieldLengthRange"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::FileType, FileType,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
    {Parquet, "PARQUET", ""},
  )

  # The properties of the flow, such as its source, destination, trigger
  # type, and so on.
  class FlowDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flow's Amazon Resource Name (ARN).
    member flow_arn : ::String, "flowArn"

    # A user-entered description of the flow.
    member description : ::String, "description"

    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName"

    # Indicates the current status of the flow.
    member flow_status : (AWS::Appflow::FlowStatus | ::String), "flowStatus", converter: AWS::Appflow::Converters::FlowStatus

    # Specifies the source connector type, such as Salesforce, Amazon S3,
    # Amplitude, and so on.
    member source_connector_type : (AWS::Appflow::ConnectorType | ::String), "sourceConnectorType", converter: AWS::Appflow::Converters::ConnectorType

    # The label of the source connector in the flow.
    member source_connector_label : ::String, "sourceConnectorLabel"

    # Specifies the destination connector type, such as Salesforce, Amazon
    # S3, Amplitude, and so on.
    member destination_connector_type : (AWS::Appflow::ConnectorType | ::String), "destinationConnectorType", converter: AWS::Appflow::Converters::ConnectorType

    # The label of the destination connector in the flow.
    member destination_connector_label : ::String, "destinationConnectorLabel"

    # Specifies the type of flow trigger. This can be `OnDemand`,
    # `Scheduled`, or `Event`.
    member trigger_type : (AWS::Appflow::TriggerType | ::String), "triggerType", converter: AWS::Appflow::Converters::TriggerType

    # Specifies when the flow was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies when the flow was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the user who created the flow.
    member created_by : ::String, "createdBy"

    # Specifies the account user name that most recently updated the flow.
    member last_updated_by : ::String, "lastUpdatedBy"

    # The tags used to organize, track, or control access for your flow.
    member tags : ::Hash(::String, ::String), "tags"

    # Describes the details of the most recent flow run.
    member last_run_execution_details : AWS::Appflow::ExecutionDetails, "lastRunExecutionDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::FlowStatus, FlowStatus,
    {Active, "Active", ""},
    {Deprecated, "Deprecated", ""},
    {Deleted, "Deleted", ""},
    {Draft, "Draft", ""},
    {Errored, "Errored", ""},
    {Suspended, "Suspended", ""},
  )

  # Specifies the configuration that Amazon AppFlow uses when it catalogs
  # your data with the Glue Data Catalog. When Amazon AppFlow catalogs your
  # data, it stores metadata in Data Catalog tables. This metadata
  # represents the data that's transferred by the flow that you configure
  # with these settings.
  #
  # **Note:**
  #
  # You can configure a flow with these settings only when the flow
  # destination is Amazon S3.
  class GlueDataCatalogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that grants Amazon
    # AppFlow the permissions it needs to create Data Catalog tables,
    # databases, and partitions.
    #
    # For an example IAM policy that has the required permissions, see
    # [Identity-based policy examples for Amazon
    # AppFlow](https://docs.aws.amazon.com/appflow/latest/userguide/security_iam_id-based-policy-examples.html).
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the Data Catalog database that stores the metadata tables
    # that Amazon AppFlow creates in your Amazon Web Services account. These
    # tables contain metadata for the data that's transferred by the flow
    # that you configure with this parameter.
    #
    # **Note:**
    #
    # When you configure a new flow with this parameter, you must specify an
    # existing database.
    member database_name : ::String, "databaseName", required: true

    # **Required.**
    # A naming prefix for each Data Catalog table that Amazon AppFlow
    # creates for the flow that you configure with this setting. Amazon
    # AppFlow adds the prefix to the beginning of the each table name.
    member table_prefix : ::String, "tablePrefix", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::GoogleAnalyticsConnectorOperator, GoogleAnalyticsConnectorOperator,
    {Projection, "PROJECTION", ""},
    {Between, "BETWEEN", ""},
  )

  # The connector-specific profile credentials required by Google Analytics.
  class GoogleAnalyticsConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the desired client.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The client secret used by the OAuth client to authenticate to the
    # authorization server.
    member client_secret : ::String, "clientSecret", required: true

    # The credentials used to access protected Google Analytics resources.
    member access_token : ::String, "accessToken"

    # The credentials used to acquire new access tokens. This is required
    # only for OAuth2 access tokens, and is not required for OAuth1 access
    # tokens.
    member refresh_token : ::String, "refreshToken"

    # The OAuth requirement needed to request security tokens from the
    # connector endpoint.
    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", refresh_token="
      @refresh_token.inspect(io)
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required by Google Analytics.
  class GoogleAnalyticsConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The connector metadata specific to Google Analytics.
  class GoogleAnalyticsMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired authorization scope for the Google Analytics account.
    member o_auth_scopes : ::Array(::String), "oAuthScopes"

    define_shape_methods
  end

  # The properties that are applied when Google Analytics is being used as a
  # source.
  class GoogleAnalyticsSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Google Analytics flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  # The connector-specific credentials required when using Amazon Honeycode.
  class HoneycodeConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The credentials used to access protected Amazon Honeycode resources.
    member access_token : ::String, "accessToken"

    # The credentials used to acquire new access tokens.
    member refresh_token : ::String, "refreshToken"

    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", refresh_token="
      @refresh_token.inspect(io)
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific properties required when using Amazon Honeycode.
  class HoneycodeConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The properties that are applied when Amazon Honeycode is used as a
  # destination.
  class HoneycodeDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Amazon Honeycode flow destination.
    member object : ::String, "object", required: true

    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    define_shape_methods
  end

  # The connector metadata specific to Amazon Honeycode.
  class HoneycodeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired authorization scope for the Amazon Honeycode account.
    member o_auth_scopes : ::Array(::String), "oAuthScopes"

    define_shape_methods
  end

  # Specifies the configuration used when importing incremental records from
  # the source.
  class IncrementalPullConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A field that specifies the date time or timestamp field as the
    # criteria to use when importing incremental records from the source.
    member datetime_type_field_name : ::String, "datetimeTypeFieldName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::InforNexusConnectorOperator, InforNexusConnectorOperator,
    {Projection, "PROJECTION", ""},
    {Between, "BETWEEN", ""},
    {EqualTo, "EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required by Infor Nexus.
  class InforNexusConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Access Key portion of the credentials.
    member access_key_id : ::String, "accessKeyId", required: true

    # **Required.**
    # The identifier for the user.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The secret key used to sign requests.
    member secret_access_key : ::String, "secretAccessKey", required: true

    # **Required.**
    # The encryption keys used to encrypt data.
    member datakey : ::String, "datakey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      io << "[REDACTED]"
      io << ", user_id="
      @user_id.inspect(io)
      io << ", secret_access_key="
      @secret_access_key.inspect(io)
      io << ", datakey="
      @datakey.inspect(io)
      io << ">"
    end
  end

  # The connector-specific profile properties required by Infor Nexus.
  class InforNexusConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the Infor Nexus resource.
    member instance_url : ::String, "instanceUrl", required: true

    define_shape_methods
  end

  # The connector metadata specific to Infor Nexus.
  class InforNexusMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when Infor Nexus is being used as a
  # source.
  class InforNexusSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Infor Nexus flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal service error occurred during the processing of your
  # request. Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about the configuration of the lambda which is
  # being registered as the connector.
  class LambdaConnectorProvisioningConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Lambda ARN of the connector being registered.
    member lambda_arn : ::String, "lambdaArn", required: true

    define_shape_methods
  end

  class ListConnectorEntitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the connector profile. The name is unique for each
    # `ConnectorProfile` in the Amazon Web Services account, and is used to
    # query the downstream connector.
    member connector_profile_name : ::String, "connectorProfileName"

    # The type of connector, such as Salesforce, Amplitude, and so on.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType

    # This optional parameter is specific to connector implementation. Some
    # connectors support multiple levels or categories of entities. You can
    # find out the list of roots for such providers by sending a request
    # without the `entitiesPath` parameter. If the connector supports
    # entities at different roots, this initial request returns the list of
    # roots. Otherwise, this request returns all entities supported by the
    # provider.
    member entities_path : ::String, "entitiesPath"

    # The version of the API that's used by the connector.
    member api_version : ::String, "apiVersion"

    # The maximum number of items that the operation returns in the
    # response.
    member max_results : ::Int32, "maxResults"

    # A token that was provided by your prior `ListConnectorEntities`
    # operation if the response was too big for the page size. You specify
    # this token to get the next page of results in paginated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectorEntitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The response of `ListConnectorEntities` lists entities grouped by
    # category. This map's key represents the group name, and its value
    # contains the list of entities belonging to that group.
    member connector_entity_map : ::Hash(::String, ::Array(AWS::Appflow::ConnectorEntity)), "connectorEntityMap", required: true

    # A token that you specify in your next `ListConnectorEntities`
    # operation to get the next page of results in paginated response. The
    # `ListConnectorEntities` operation provides this token if the response
    # is too big for the page size.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the maximum number of items that should be returned in the
    # result set. The default for `maxResults` is 20 (for all paginated API
    # operations).
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next page of data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the connectors supported by Amazon AppFlow.
    member connectors : ::Array(AWS::Appflow::ConnectorDetail), "connectors"

    # The pagination token for the next page of data. If nextToken=null,
    # this means that all records have been fetched.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFlowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the maximum number of items that should be returned in the
    # result set.
    member max_results : ::Int32, "maxResults"

    # The pagination token for next page of data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFlowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of flows associated with your account.
    member flows : ::Array(AWS::Appflow::FlowDefinition), "flows"

    # The pagination token for next page of data.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the specified flow.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags used to organize, track, or control access for your flow.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The properties that are applied when Amazon Lookout for Metrics is used
  # as a destination.
  class LookoutMetricsDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::MarketoConnectorOperator, MarketoConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required by Marketo.
  class MarketoConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the desired client.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The client secret used by the OAuth client to authenticate to the
    # authorization server.
    member client_secret : ::String, "clientSecret", required: true

    # The credentials used to access protected Marketo resources.
    member access_token : ::String, "accessToken"

    # The OAuth requirement needed to request security tokens from the
    # connector endpoint.
    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Marketo.
  class MarketoConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the Marketo resource.
    member instance_url : ::String, "instanceUrl", required: true

    define_shape_methods
  end

  # The properties that Amazon AppFlow applies when you use Marketo as a
  # flow destination.
  class MarketoDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Marketo flow destination.
    member object : ::String, "object", required: true

    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    define_shape_methods
  end

  # The connector metadata specific to Marketo.
  class MarketoMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when Marketo is being used as a source.
  class MarketoSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Marketo flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  # Specifies the configuration that Amazon AppFlow uses when it catalogs
  # your data. When Amazon AppFlow catalogs your data, it stores metadata in
  # a data catalog.
  class MetadataCatalogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the configuration that Amazon AppFlow uses when it catalogs
    # your data with the Glue Data Catalog.
    member glue_data_catalog : AWS::Appflow::GlueDataCatalogConfig, "glueDataCatalog"

    define_shape_methods
  end

  # Describes the metadata catalog, metadata table, and data partitions that
  # Amazon AppFlow used for the associated flow run.
  class MetadataCatalogDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of metadata catalog that Amazon AppFlow used for the
    # associated flow run. This parameter returns the following value:
    #
    # GLUE
    #
    # The metadata catalog is provided by the Glue Data Catalog. Glue
    # includes the Glue Data Catalog as a component.
    member catalog_type : (AWS::Appflow::CatalogType | ::String), "catalogType", converter: AWS::Appflow::Converters::CatalogType

    # The name of the table that stores the metadata for the associated flow
    # run. The table stores metadata that represents the data that the flow
    # transferred. Amazon AppFlow stores the table in the metadata catalog.
    member table_name : ::String, "tableName"

    # Describes the status of the attempt from Amazon AppFlow to register
    # the metadata table with the metadata catalog. Amazon AppFlow creates
    # or updates this table for the associated flow run.
    member table_registration_output : AWS::Appflow::RegistrationOutput, "tableRegistrationOutput"

    # Describes the status of the attempt from Amazon AppFlow to register
    # the data partitions with the metadata catalog. The data partitions
    # organize the flow output into a hierarchical path, such as a folder
    # path in an S3 bucket. Amazon AppFlow creates the partitions (if they
    # don't already exist) based on your flow configuration.
    member partition_registration_output : AWS::Appflow::RegistrationOutput, "partitionRegistrationOutput"

    define_shape_methods
  end

  # The OAuth 2.0 credentials required for OAuth 2.0 authentication.
  class OAuth2Credentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier for the desired client.
    member client_id : ::String, "clientId"

    # The client secret used by the OAuth client to authenticate to the
    # authorization server.
    member client_secret : ::String, "clientSecret"

    # The access token used to access the connector on your behalf.
    member access_token : ::String, "accessToken"

    # The refresh token used to refresh an expired access token.
    member refresh_token : ::String, "refreshToken"

    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", refresh_token="
      @refresh_token.inspect(io)
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Custom parameter required for OAuth 2.0 authentication.
  class OAuth2CustomParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of the custom parameter required for OAuth 2.0 authentication.
    member key : ::String, "key"

    # Indicates whether the custom parameter for OAuth 2.0 authentication is
    # required.
    member is_required : ::Bool, "isRequired", default: false

    # The label of the custom parameter used for OAuth 2.0 authentication.
    member label : ::String, "label"

    # A description about the custom parameter used for OAuth 2.0
    # authentication.
    member description : ::String, "description"

    # Indicates whether this authentication custom parameter is a sensitive
    # field.
    member is_sensitive_field : ::Bool, "isSensitiveField", default: false

    # Contains default values for this authentication parameter that are
    # supplied by the connector.
    member connector_supplied_values : ::Array(::String), "connectorSuppliedValues"

    # Indicates whether custom parameter is used with TokenUrl or AuthUrl.
    member type_ : (AWS::Appflow::OAuth2CustomPropType | ::String), "type", converter: AWS::Appflow::Converters::OAuth2CustomPropType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::OAuth2CustomPropType, OAuth2CustomPropType,
    {TokenUrl, "TOKEN_URL", ""},
    {AuthUrl, "AUTH_URL", ""},
  )

  # Contains the default values required for OAuth 2.0 authentication.
  class OAuth2Defaults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # OAuth 2.0 scopes that the connector supports.
    member oauth_scopes : ::Array(::String), "oauthScopes"

    # Token URLs that can be used for OAuth 2.0 authentication.
    member token_urls : ::Array(::String), "tokenUrls"

    # Auth code URLs that can be used for OAuth 2.0 authentication.
    member auth_code_urls : ::Array(::String), "authCodeUrls"

    # OAuth 2.0 grant types supported by the connector.
    member oauth2_grant_types_supported : ::Array((AWS::Appflow::OAuth2GrantType | ::String)), "oauth2GrantTypesSupported", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::OAuth2GrantType)

    # List of custom parameters required for OAuth 2.0 authentication.
    member oauth2_custom_properties : ::Array(AWS::Appflow::OAuth2CustomParameter), "oauth2CustomProperties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::OAuth2GrantType, OAuth2GrantType,
    {ClientCredentials, "CLIENT_CREDENTIALS", ""},
    {AuthorizationCode, "AUTHORIZATION_CODE", ""},
    {JwtBearer, "JWT_BEARER", ""},
  )

  # The OAuth 2.0 properties required for OAuth 2.0 authentication.
  class OAuth2Properties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The token URL required for OAuth 2.0 authentication.
    member token_url : ::String, "tokenUrl", required: true

    # **Required.**
    # The OAuth 2.0 grant type used by connector for OAuth 2.0
    # authentication.
    member o_auth2_grant_type : (AWS::Appflow::OAuth2GrantType | ::String), "oAuth2GrantType", converter: AWS::Appflow::Converters::OAuth2GrantType, required: true

    # Associates your token URL with a map of properties that you define.
    # Use this parameter to provide any additional details that the
    # connector requires to authenticate your request.
    member token_url_custom_properties : ::Hash(::String, ::String), "tokenUrlCustomProperties"

    define_shape_methods
  end

  # The OAuth credentials required for OAuth type authentication.
  class OAuthCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the desired client.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The client secret used by the OAuth client to authenticate to the
    # authorization server.
    member client_secret : ::String, "clientSecret", required: true

    # The access token used to access protected SAPOData resources.
    member access_token : ::String, "accessToken"

    # The refresh token used to refresh expired access token.
    member refresh_token : ::String, "refreshToken"

    # The OAuth requirement needed to request security tokens from the
    # connector endpoint.
    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", refresh_token="
      @refresh_token.inspect(io)
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The OAuth properties required for OAuth type authentication.
  class OAuthProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The token url required to fetch access/refresh tokens using
    # authorization code and also to refresh expired access token using
    # refresh token.
    member token_url : ::String, "tokenUrl", required: true

    # **Required.**
    # The authorization code url required to redirect to SAP Login Page to
    # fetch authorization code for OAuth type authentication.
    member auth_code_url : ::String, "authCodeUrl", required: true

    # **Required.**
    # The OAuth scopes required for OAuth type authentication.
    member o_auth_scopes : ::Array(::String), "oAuthScopes", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::Operator, Operator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Contains, "CONTAINS", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Appflow::OperatorPropertiesKeys, OperatorPropertiesKeys,
    {Value, "VALUE", ""},
    {Values, "VALUES", ""},
    {DataType, "DATA_TYPE", ""},
    {UpperBound, "UPPER_BOUND", ""},
    {LowerBound, "LOWER_BOUND", ""},
    {SourceDataType, "SOURCE_DATA_TYPE", ""},
    {DestinationDataType, "DESTINATION_DATA_TYPE", ""},
    {ValidationAction, "VALIDATION_ACTION", ""},
    {MaskValue, "MASK_VALUE", ""},
    {MaskLength, "MASK_LENGTH", ""},
    {TruncateLength, "TRUNCATE_LENGTH", ""},
    {MathOperationFieldsOrder, "MATH_OPERATION_FIELDS_ORDER", ""},
    {ConcatFormat, "CONCAT_FORMAT", ""},
    {SubfieldCategoryMap, "SUBFIELD_CATEGORY_MAP", ""},
    {ExcludeSourceFieldsList, "EXCLUDE_SOURCE_FIELDS_LIST", ""},
    {IncludeNewFields, "INCLUDE_NEW_FIELDS", ""},
    {OrderedPartitionKeysList, "ORDERED_PARTITION_KEYS_LIST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Appflow::Operators, Operators,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Contains, "CONTAINS", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Appflow::PardotConnectorOperator, PardotConnectorOperator,
    {Projection, "PROJECTION", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NoOp, "NO_OP", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
  )

  # The connector-specific profile credentials required when using
  # Salesforce Pardot.
  class PardotConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The credentials used to access protected Salesforce Pardot resources.
    member access_token : ::String, "accessToken"

    # The credentials used to acquire new access tokens.
    member refresh_token : ::String, "refreshToken"

    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    # The secret manager ARN, which contains the client ID and client secret
    # of the connected app.
    member client_credentials_arn : ::String, "clientCredentialsArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", refresh_token="
      @refresh_token.inspect(io)
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ", client_credentials_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Salesforce
  # Pardot.
  class PardotConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The location of the Salesforce Pardot resource.
    member instance_url : ::String, "instanceUrl"

    # Indicates whether the connector profile applies to a sandbox or
    # production environment.
    member is_sandbox_environment : ::Bool, "isSandboxEnvironment", default: false

    # The business unit id of Salesforce Pardot instance.
    member business_unit_id : ::String, "businessUnitId"

    define_shape_methods
  end

  # The connector metadata specific to Salesforce Pardot.
  class PardotMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when Salesforce Pardot is being used as
  # a source.
  class PardotSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Salesforce Pardot flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::PathPrefix, PathPrefix,
    {ExecutionId, "EXECUTION_ID", ""},
    {SchemaVersion, "SCHEMA_VERSION", ""},
  )

  # Specifies elements that Amazon AppFlow includes in the file and folder
  # names in the flow destination.
  class PrefixConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Determines the format of the prefix, and whether it applies to the
    # file name, file path, or both.
    member prefix_type : (AWS::Appflow::PrefixType | ::String), "prefixType", converter: AWS::Appflow::Converters::PrefixType

    # Determines the level of granularity for the date and time that's
    # included in the prefix.
    member prefix_format : (AWS::Appflow::PrefixFormat | ::String), "prefixFormat", converter: AWS::Appflow::Converters::PrefixFormat

    # Specifies whether the destination file path includes either or both of
    # the following elements:
    #
    # EXECUTION_ID
    #
    # The ID that Amazon AppFlow assigns to the flow run.
    #
    # SCHEMA_VERSION
    #
    # The version number of your data schema. Amazon AppFlow assigns this
    # version number. The version number increases by one when you change
    # any of the following settings in your flow configuration:
    #
    # - Source-to-destination field mappings
    # - Field data types
    # - Partition keys
    member path_prefix_hierarchy : ::Array((AWS::Appflow::PathPrefix | ::String)), "pathPrefixHierarchy", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::PathPrefix)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::PrefixFormat, PrefixFormat,
    {Year, "YEAR", ""},
    {Month, "MONTH", ""},
    {Day, "DAY", ""},
    {Hour, "HOUR", ""},
    {Minute, "MINUTE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Appflow::PrefixType, PrefixType,
    {Filename, "FILENAME", ""},
    {Path, "PATH", ""},
    {PathAndFilename, "PATH_AND_FILENAME", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Appflow::PrivateConnectionProvisioningFailureCause, PrivateConnectionProvisioningFailureCause,
    {ConnectorAuthentication, "CONNECTOR_AUTHENTICATION", ""},
    {ConnectorServer, "CONNECTOR_SERVER", ""},
    {InternalServer, "INTERNAL_SERVER", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {Validation, "VALIDATION", ""},
  )

  # Specifies the private connection provisioning state.
  class PrivateConnectionProvisioningState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the private connection provisioning status.
    member status : (AWS::Appflow::PrivateConnectionProvisioningStatus | ::String), "status", converter: AWS::Appflow::Converters::PrivateConnectionProvisioningStatus

    # Specifies the private connection provisioning failure reason.
    member failure_message : ::String, "failureMessage"

    # Specifies the private connection provisioning failure cause.
    member failure_cause : (AWS::Appflow::PrivateConnectionProvisioningFailureCause | ::String), "failureCause", converter: AWS::Appflow::Converters::PrivateConnectionProvisioningFailureCause

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::PrivateConnectionProvisioningStatus, PrivateConnectionProvisioningStatus,
    {Failed, "FAILED", ""},
    {Pending, "PENDING", ""},
    {Created, "CREATED", ""},
  )

  # The range of values that the property supports.
  class Range
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Maximum value supported by the field.
    member maximum : ::Float64, "maximum", default: 0.0, converter: AWS::JSON::Float64Converter

    # Minimum value supported by the field.
    member minimum : ::Float64, "minimum", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The connector-specific profile credentials required when using Amazon
  # Redshift.
  class RedshiftConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the user.
    member username : ::String, "username"

    # The password that corresponds to the user name.
    member password : ::String, "password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties when using Amazon Redshift.
  class RedshiftConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A name for the associated Amazon S3 bucket.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of IAM role that grants Amazon Redshift
    # read-only access to Amazon S3. For more information, and for the
    # polices that you attach to this role, see [Allow Amazon Redshift to
    # access your Amazon AppFlow data in Amazon
    # S3](https://docs.aws.amazon.com/appflow/latest/userguide/security_iam_service-role-policies.html#redshift-access-s3).
    member role_arn : ::String, "roleArn", required: true

    # The JDBC URL of the Amazon Redshift cluster.
    member database_url : ::String, "databaseUrl"

    # The object key for the destination bucket in which Amazon AppFlow
    # places the files.
    member bucket_prefix : ::String, "bucketPrefix"

    # The Amazon Resource Name (ARN) of an IAM role that permits Amazon
    # AppFlow to access your Amazon Redshift database through the Data API.
    # For more information, and for the polices that you attach to this
    # role, see [Allow Amazon AppFlow to access Amazon Redshift databases
    # with the Data
    # API](https://docs.aws.amazon.com/appflow/latest/userguide/security_iam_service-role-policies.html#access-redshift).
    member data_api_role_arn : ::String, "dataApiRoleArn"

    # Indicates whether the connector profile defines a connection to an
    # Amazon Redshift Serverless data warehouse.
    member is_redshift_serverless : ::Bool, "isRedshiftServerless", default: false

    # The unique ID that's assigned to an Amazon Redshift cluster.
    member cluster_identifier : ::String, "clusterIdentifier"

    # The name of an Amazon Redshift workgroup.
    member workgroup_name : ::String, "workgroupName"

    # The name of an Amazon Redshift database.
    member database_name : ::String, "databaseName"

    define_shape_methods
  end

  # The properties that are applied when Amazon Redshift is being used as a
  # destination.
  class RedshiftDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Amazon Redshift flow destination.
    member object : ::String, "object", required: true

    # **Required.**
    # The intermediate bucket that Amazon AppFlow uses when moving data into
    # Amazon Redshift.
    member intermediate_bucket_name : ::String, "intermediateBucketName", required: true

    # The object key for the bucket in which Amazon AppFlow places the
    # destination files.
    member bucket_prefix : ::String, "bucketPrefix"

    # The settings that determine how Amazon AppFlow handles an error when
    # placing data in the Amazon Redshift destination. For example, this
    # setting would determine if the flow should fail after one insertion
    # error, or continue and attempt to insert every record regardless of
    # the initial failure. `ErrorHandlingConfig` is a part of the
    # destination connector details.
    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    define_shape_methods
  end

  # The connector metadata specific to Amazon Redshift.
  class RedshiftMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RegisterConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the connector. The name is unique for each
    # `ConnectorRegistration` in your Amazon Web Services account.
    member connector_label : ::String, "connectorLabel"

    # A description about the connector that's being registered.
    member description : ::String, "description"

    # The provisioning type of the connector. Currently the only supported
    # value is LAMBDA.
    member connector_provisioning_type : (AWS::Appflow::ConnectorProvisioningType | ::String), "connectorProvisioningType", converter: AWS::Appflow::Converters::ConnectorProvisioningType

    # The provisioning type of the connector. Currently the only supported
    # value is LAMBDA.
    member connector_provisioning_config : AWS::Appflow::ConnectorProvisioningConfig, "connectorProvisioningConfig"

    # The `clientToken` parameter is an idempotency token. It ensures that
    # your `RegisterConnector` request completes only once. You choose the
    # value to pass. For example, if you don't receive a response from your
    # request, you can safely retry the request with the same `clientToken`
    # parameter value.
    #
    # If you omit a `clientToken` value, the Amazon Web Services SDK that
    # you are using inserts a value for you. This way, the SDK can safely
    # retry requests multiple times after a network error. You must provide
    # your own value for other use cases.
    #
    # If you specify input parameters that differ from your first request,
    # an error occurs. If you use a different value for `clientToken`,
    # Amazon AppFlow considers it a new call to `RegisterConnector`. The
    # token is active for 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RegisterConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connector being registered.
    member connector_arn : ::String, "connectorArn"

    define_shape_methods
  end

  # Describes the status of an attempt from Amazon AppFlow to register a
  # resource.
  #
  # When you run a flow that you've configured to use a metadata catalog,
  # Amazon AppFlow registers a metadata table and data partitions with that
  # catalog. This operation provides the status of that registration
  # attempt. The operation also indicates how many related resources Amazon
  # AppFlow created or updated.
  class RegistrationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Explains the status of the registration attempt from Amazon AppFlow.
    # If the attempt fails, the message explains why.
    member message : ::String, "message"

    # Indicates the number of resources that Amazon AppFlow created or
    # updated. Possible resources include metadata tables and data
    # partitions.
    member result : ::String, "result"

    # Indicates the status of the registration attempt from Amazon AppFlow.
    member status : (AWS::Appflow::ExecutionStatus | ::String), "status", converter: AWS::Appflow::Converters::ExecutionStatus

    define_shape_methods
  end

  class ResetConnectorMetadataCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the connector profile that you want to reset cached
    # metadata for.
    #
    # You can omit this parameter if you're resetting the cache for any of
    # the following connectors: Connect Customer, Amazon EventBridge, Amazon
    # Lookout for Metrics, Amazon S3, or Upsolver. If you're resetting the
    # cache for any other connector, you must include this parameter in your
    # request.
    member connector_profile_name : ::String, "connectorProfileName"

    # The type of connector to reset cached metadata for.
    #
    # You must include this parameter in your request if you're resetting
    # the cache for any of the following connectors: Connect Customer,
    # Amazon EventBridge, Amazon Lookout for Metrics, Amazon S3, or
    # Upsolver. If you're resetting the cache for any other connector, you
    # can omit this parameter from your request.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType

    # Use this parameter if you want to reset cached metadata about the
    # details for an individual entity.
    #
    # If you don't include this parameter in your request, Amazon AppFlow
    # only resets cached metadata about entity names, not entity details.
    member connector_entity_name : ::String, "connectorEntityName"

    # Use this parameter only if you’re resetting the cached metadata
    # about a nested entity. Only some connectors support nested entities. A
    # nested entity is one that has another entity as a parent. To use this
    # parameter, specify the name of the parent entity.
    #
    # To look up the parent-child relationship of entities, you can send a
    # ListConnectorEntities request that omits the entitiesPath parameter.
    # Amazon AppFlow will return a list of top-level entities. For each one,
    # it indicates whether the entity has nested entities. Then, in a
    # subsequent ListConnectorEntities request, you can specify a parent
    # entity name for the entitiesPath parameter. Amazon AppFlow will return
    # a list of the child entities for that parent.
    member entities_path : ::String, "entitiesPath"

    # The API version that you specified in the connector profile that
    # you’re resetting cached metadata for. You must use this parameter
    # only if the connector supports multiple API versions or if the
    # connector type is CustomConnector.
    #
    # To look up how many versions a connector supports, use the
    # DescribeConnectors action. In the response, find the value that Amazon
    # AppFlow returns for the connectorVersion parameter.
    #
    # To look up the connector type, use the DescribeConnectorProfiles
    # action. In the response, find the value that Amazon AppFlow returns
    # for the connectorType parameter.
    #
    # To look up the API version that you specified in a connector profile,
    # use the DescribeConnectorProfiles action.
    member api_version : ::String, "apiVersion"

    define_shape_methods
  end

  class ResetConnectorMetadataCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource specified in the request (such as the source or destination
  # connector profile) is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::S3ConnectorOperator, S3ConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The properties that are applied when Amazon S3 is used as a destination.
  class S3DestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket name in which Amazon AppFlow places the
    # transferred data.
    member bucket_name : ::String, "bucketName", required: true

    # The object key for the destination bucket in which Amazon AppFlow
    # places the files.
    member bucket_prefix : ::String, "bucketPrefix"

    member s3_output_format_config : AWS::Appflow::S3OutputFormatConfig, "s3OutputFormatConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::S3InputFileType, S3InputFileType,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
  )

  # When you use Amazon S3 as the source, the configuration format that you
  # provide the flow input data.
  class S3InputFormatConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The file type that Amazon AppFlow gets from your Amazon S3 bucket.
    member s3_input_file_type : (AWS::Appflow::S3InputFileType | ::String), "s3InputFileType", converter: AWS::Appflow::Converters::S3InputFileType

    define_shape_methods
  end

  # The connector metadata specific to Amazon S3.
  class S3Metadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration that determines how Amazon AppFlow should format the
  # flow output data when Amazon S3 is used as the destination.
  class S3OutputFormatConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates the file type that Amazon AppFlow places in the Amazon S3
    # bucket.
    member file_type : (AWS::Appflow::FileType | ::String), "fileType", converter: AWS::Appflow::Converters::FileType

    # Determines the prefix that Amazon AppFlow applies to the folder name
    # in the Amazon S3 bucket. You can name folders according to the flow
    # frequency and date.
    member prefix_config : AWS::Appflow::PrefixConfig, "prefixConfig"

    member aggregation_config : AWS::Appflow::AggregationConfig, "aggregationConfig"

    # If your file output format is Parquet, use this parameter to set
    # whether Amazon AppFlow preserves the data types in your source data
    # when it writes the output to Amazon S3.
    #
    # - `true`: Amazon AppFlow preserves the data types when it writes to
    #   Amazon S3. For example, an integer or `1` in your source data is
    #   still an integer in your output.
    # - `false`: Amazon AppFlow converts all of the source data into strings
    #   when it writes to Amazon S3. For example, an integer of `1` in your
    #   source data becomes the string `"1"` in the output.
    member preserve_source_data_typing : ::Bool, "preserveSourceDataTyping"

    define_shape_methods
  end

  # The properties that are applied when Amazon S3 is being used as the flow
  # source.
  class S3SourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket name where the source files are stored.
    member bucket_name : ::String, "bucketName", required: true

    # The object key for the Amazon S3 bucket in which the source files are
    # stored.
    member bucket_prefix : ::String, "bucketPrefix"

    member s3_input_format_config : AWS::Appflow::S3InputFormatConfig, "s3InputFormatConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::SAPODataConnectorOperator, SAPODataConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {Contains, "CONTAINS", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required when using SAPOData.
  class SAPODataConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SAPOData basic authentication credentials.
    member basic_auth_credentials : AWS::Appflow::BasicAuthCredentials, "basicAuthCredentials"

    # The SAPOData OAuth type authentication credentials.
    member o_auth_credentials : AWS::Appflow::OAuthCredentials, "oAuthCredentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " basic_auth_credentials="
      io << "[REDACTED]"
      io << ", o_auth_credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using SAPOData.
  class SAPODataConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the SAPOData resource.
    member application_host_url : ::String, "applicationHostUrl", required: true

    # **Required.**
    # The application path to catalog service.
    member application_service_path : ::String, "applicationServicePath", required: true

    # **Required.**
    # The port number of the SAPOData instance.
    member port_number : ::Int32, "portNumber", required: true

    # **Required.**
    # The client number for the client creating the connection.
    member client_number : ::String, "clientNumber", required: true

    # The logon language of SAPOData instance.
    member logon_language : ::String, "logonLanguage"

    # The SAPOData Private Link service name to be used for private data
    # transfers.
    member private_link_service_name : ::String, "privateLinkServiceName"

    # The SAPOData OAuth properties required for OAuth type authentication.
    member o_auth_properties : AWS::Appflow::OAuthProperties, "oAuthProperties"

    # If you set this parameter to `true`, Amazon AppFlow bypasses the
    # single sign-on (SSO) settings in your SAP account when it accesses
    # your SAP OData instance.
    #
    # Whether you need this option depends on the types of credentials that
    # you applied to your SAP OData connection profile. If your profile uses
    # basic authentication credentials, SAP SSO can prevent Amazon AppFlow
    # from connecting to your account with your username and password. In
    # this case, bypassing SSO makes it possible for Amazon AppFlow to
    # connect successfully. However, if your profile uses OAuth credentials,
    # this parameter has no affect.
    member disable_sso : ::Bool, "disableSSO", default: false

    define_shape_methods
  end

  # The properties that are applied when using SAPOData as a flow
  # destination
  class SAPODataDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object path specified in the SAPOData flow destination.
    member object_path : ::String, "objectPath", required: true

    # Determines how Amazon AppFlow handles the success response that it
    # gets from the connector after placing data.
    #
    # For example, this setting would determine where to write the response
    # from a destination connector upon a successful insert operation.
    member success_response_handling_config : AWS::Appflow::SuccessResponseHandlingConfig, "successResponseHandlingConfig"

    member id_field_names : ::Array(::String), "idFieldNames"

    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    member write_operation_type : (AWS::Appflow::WriteOperationType | ::String), "writeOperationType", converter: AWS::Appflow::Converters::WriteOperationType

    define_shape_methods
  end

  # The connector metadata specific to SAPOData.
  class SAPODataMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Sets the page size for each *concurrent process* that transfers OData
  # records from your SAP instance. A concurrent process is query that
  # retrieves a batch of records as part of a flow run. Amazon AppFlow can
  # run multiple concurrent processes in parallel to transfer data faster.
  class SAPODataPaginationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of records that Amazon AppFlow receives in each
    # page of the response from your SAP application. For transfers of OData
    # records, the maximum page size is 3,000. For transfers of data that
    # comes from an ODP provider, the maximum page size is 10,000.
    member max_page_size : ::Int32, "maxPageSize", required: true

    define_shape_methods
  end

  # Sets the number of *concurrent processes* that transfer OData records
  # from your SAP instance. A concurrent process is query that retrieves a
  # batch of records as part of a flow run. Amazon AppFlow can run multiple
  # concurrent processes in parallel to transfer data faster.
  class SAPODataParallelismConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of processes that Amazon AppFlow runs at the same
    # time when it retrieves your data from your SAP application.
    member max_parallelism : ::Int32, "maxParallelism", required: true

    define_shape_methods
  end

  # The properties that are applied when using SAPOData as a flow source.
  class SAPODataSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The object path specified in the SAPOData flow source.
    member object_path : ::String, "objectPath"

    # Sets the number of concurrent processes that transfers OData records
    # from your SAP instance.
    member parallelism_config : AWS::Appflow::SAPODataParallelismConfig, "parallelismConfig"

    # Sets the page size for each concurrent process that transfers OData
    # records from your SAP instance.
    member pagination_config : AWS::Appflow::SAPODataPaginationConfig, "paginationConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::SalesforceConnectorOperator, SalesforceConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {Contains, "CONTAINS", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required when using
  # Salesforce.
  class SalesforceConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The credentials used to access protected Salesforce resources.
    member access_token : ::String, "accessToken"

    # The credentials used to acquire new access tokens.
    member refresh_token : ::String, "refreshToken"

    # The OAuth requirement needed to request security tokens from the
    # connector endpoint.
    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    # The secret manager ARN, which contains the client ID and client secret
    # of the connected app.
    member client_credentials_arn : ::String, "clientCredentialsArn"

    # Specifies the OAuth 2.0 grant type that Amazon AppFlow uses when it
    # requests an access token from Salesforce. Amazon AppFlow requires an
    # access token each time it attempts to access your Salesforce records.
    #
    # You can specify one of the following values:
    #
    # AUTHORIZATION_CODE
    #
    # Amazon AppFlow passes an authorization code when it requests the
    # access token from Salesforce. Amazon AppFlow receives the
    # authorization code from Salesforce after you log in to your Salesforce
    # account and authorize Amazon AppFlow to access your records.
    #
    # JWT_BEARER
    #
    # Amazon AppFlow passes a JSON web token (JWT) when it requests the
    # access token from Salesforce. You provide the JWT to Amazon AppFlow
    # when you define the connection to your Salesforce account. When you
    # use this grant type, you don't need to log in to your Salesforce
    # account to authorize Amazon AppFlow to access your records.
    #
    # **Note:**
    #
    # The CLIENT_CREDENTIALS value is not supported for Salesforce.
    member o_auth2_grant_type : (AWS::Appflow::OAuth2GrantType | ::String), "oAuth2GrantType", converter: AWS::Appflow::Converters::OAuth2GrantType

    # A JSON web token (JWT) that authorizes Amazon AppFlow to access your
    # Salesforce records.
    member jwt_token : ::String, "jwtToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", refresh_token="
      @refresh_token.inspect(io)
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ", client_credentials_arn="
      io << "[REDACTED]"
      io << ", o_auth2_grant_type="
      @o_auth2_grant_type.inspect(io)
      io << ", jwt_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using
  # Salesforce.
  class SalesforceConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The location of the Salesforce resource.
    member instance_url : ::String, "instanceUrl"

    # Indicates whether the connector profile applies to a sandbox or
    # production environment.
    member is_sandbox_environment : ::Bool, "isSandboxEnvironment", default: false

    # If the connection mode for the connector profile is private, this
    # parameter sets whether Amazon AppFlow uses the private network to send
    # metadata and authorization calls to Salesforce. Amazon AppFlow sends
    # private calls through Amazon Web Services PrivateLink. These calls
    # travel through Amazon Web Services infrastructure without being
    # exposed to the public internet.
    #
    # Set either of the following values:
    #
    # true
    #
    # Amazon AppFlow sends all calls to Salesforce over the private network.
    #
    # These private calls are:
    #
    # - Calls to get metadata about your Salesforce records. This metadata
    #   describes your Salesforce objects and their fields.
    # - Calls to get or refresh access tokens that allow Amazon AppFlow to
    #   access your Salesforce records.
    # - Calls to transfer your Salesforce records as part of a flow run.
    #
    # false
    #
    # The default value. Amazon AppFlow sends some calls to Salesforce
    # privately and other calls over the public internet.
    #
    # The public calls are:
    #
    # - Calls to get metadata about your Salesforce records.
    # - Calls to get or refresh access tokens.
    #
    # The private calls are:
    #
    # - Calls to transfer your Salesforce records as part of a flow run.
    member use_private_link_for_metadata_and_authorization : ::Bool, "usePrivateLinkForMetadataAndAuthorization", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::SalesforceDataTransferApi, SalesforceDataTransferApi,
    {Automatic, "AUTOMATIC", ""},
    {Bulkv2, "BULKV2", ""},
    {RestSync, "REST_SYNC", ""},
  )

  # The properties that are applied when Salesforce is being used as a
  # destination.
  class SalesforceDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Salesforce flow destination.
    member object : ::String, "object", required: true

    # The name of the field that Amazon AppFlow uses as an ID when
    # performing a write operation such as update or delete.
    member id_field_names : ::Array(::String), "idFieldNames"

    # The settings that determine how Amazon AppFlow handles an error when
    # placing data in the Salesforce destination. For example, this setting
    # would determine if the flow should fail after one insertion error, or
    # continue and attempt to insert every record regardless of the initial
    # failure. `ErrorHandlingConfig` is a part of the destination connector
    # details.
    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    # This specifies the type of write operation to be performed in
    # Salesforce. When the value is `UPSERT`, then `idFieldNames` is
    # required.
    member write_operation_type : (AWS::Appflow::WriteOperationType | ::String), "writeOperationType", converter: AWS::Appflow::Converters::WriteOperationType

    # Specifies which Salesforce API is used by Amazon AppFlow when your
    # flow transfers data to Salesforce.
    #
    # AUTOMATIC
    #
    # The default. Amazon AppFlow selects which API to use based on the
    # number of records that your flow transfers to Salesforce. If your flow
    # transfers fewer than 1,000 records, Amazon AppFlow uses Salesforce
    # REST API. If your flow transfers 1,000 records or more, Amazon AppFlow
    # uses Salesforce Bulk API 2.0.
    #
    # Each of these Salesforce APIs structures data differently. If Amazon
    # AppFlow selects the API automatically, be aware that, for recurring
    # flows, the data output might vary from one flow run to the next. For
    # example, if a flow runs daily, it might use REST API on one day to
    # transfer 900 records, and it might use Bulk API 2.0 on the next day to
    # transfer 1,100 records. For each of these flow runs, the respective
    # Salesforce API formats the data differently. Some of the differences
    # include how dates are formatted and null values are represented. Also,
    # Bulk API 2.0 doesn't transfer Salesforce compound fields.
    #
    # By choosing this option, you optimize flow performance for both small
    # and large data transfers, but the tradeoff is inconsistent formatting
    # in the output.
    #
    # BULKV2
    #
    # Amazon AppFlow uses only Salesforce Bulk API 2.0. This API runs
    # asynchronous data transfers, and it's optimal for large sets of data.
    # By choosing this option, you ensure that your flow writes consistent
    # output, but you optimize performance only for large data transfers.
    #
    # Note that Bulk API 2.0 does not transfer Salesforce compound fields.
    #
    # REST_SYNC
    #
    # Amazon AppFlow uses only Salesforce REST API. By choosing this option,
    # you ensure that your flow writes consistent output, but you decrease
    # performance for large data transfers that are better suited for Bulk
    # API 2.0. In some cases, if your flow attempts to transfer a vary large
    # set of data, it might fail with a timed out error.
    member data_transfer_api : (AWS::Appflow::SalesforceDataTransferApi | ::String), "dataTransferApi", converter: AWS::Appflow::Converters::SalesforceDataTransferApi

    define_shape_methods
  end

  # The connector metadata specific to Salesforce.
  class SalesforceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired authorization scope for the Salesforce account.
    member o_auth_scopes : ::Array(::String), "oAuthScopes"

    # The Salesforce APIs that you can have Amazon AppFlow use when your
    # flows transfers data to or from Salesforce.
    member data_transfer_apis : ::Array((AWS::Appflow::SalesforceDataTransferApi | ::String)), "dataTransferApis", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::SalesforceDataTransferApi)

    # The OAuth 2.0 grant types that Amazon AppFlow can use when it requests
    # an access token from Salesforce. Amazon AppFlow requires an access
    # token each time it attempts to access your Salesforce records.
    #
    # AUTHORIZATION_CODE
    #
    # Amazon AppFlow passes an authorization code when it requests the
    # access token from Salesforce. Amazon AppFlow receives the
    # authorization code from Salesforce after you log in to your Salesforce
    # account and authorize Amazon AppFlow to access your records.
    #
    # JWT_BEARER
    #
    # Amazon AppFlow passes a JSON web token (JWT) when it requests the
    # access token from Salesforce. You provide the JWT to Amazon AppFlow
    # when you define the connection to your Salesforce account. When you
    # use this grant type, you don't need to log in to your Salesforce
    # account to authorize Amazon AppFlow to access your records.
    #
    # **Note:**
    #
    # The CLIENT_CREDENTIALS value is not supported for Salesforce.
    member oauth2_grant_types_supported : ::Array((AWS::Appflow::OAuth2GrantType | ::String)), "oauth2GrantTypesSupported", converter: ::JSON::ArrayConverter(AWS::Appflow::Converters::OAuth2GrantType)

    define_shape_methods
  end

  # The properties that are applied when Salesforce is being used as a
  # source.
  class SalesforceSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Salesforce flow source.
    member object : ::String, "object", required: true

    # The flag that enables dynamic fetching of new (recently added) fields
    # in the Salesforce objects while running a flow.
    member enable_dynamic_field_update : ::Bool, "enableDynamicFieldUpdate", default: false

    # Indicates whether Amazon AppFlow includes deleted files in the flow
    # run.
    member include_deleted_records : ::Bool, "includeDeletedRecords", default: false

    # Specifies which Salesforce API is used by Amazon AppFlow when your
    # flow transfers data from Salesforce.
    #
    # AUTOMATIC
    #
    # The default. Amazon AppFlow selects which API to use based on the
    # number of records that your flow transfers from Salesforce. If your
    # flow transfers fewer than 1,000,000 records, Amazon AppFlow uses
    # Salesforce REST API. If your flow transfers 1,000,000 records or more,
    # Amazon AppFlow uses Salesforce Bulk API 2.0.
    #
    # Each of these Salesforce APIs structures data differently. If Amazon
    # AppFlow selects the API automatically, be aware that, for recurring
    # flows, the data output might vary from one flow run to the next. For
    # example, if a flow runs daily, it might use REST API on one day to
    # transfer 900,000 records, and it might use Bulk API 2.0 on the next
    # day to transfer 1,100,000 records. For each of these flow runs, the
    # respective Salesforce API formats the data differently. Some of the
    # differences include how dates are formatted and null values are
    # represented. Also, Bulk API 2.0 doesn't transfer Salesforce compound
    # fields.
    #
    # By choosing this option, you optimize flow performance for both small
    # and large data transfers, but the tradeoff is inconsistent formatting
    # in the output.
    #
    # BULKV2
    #
    # Amazon AppFlow uses only Salesforce Bulk API 2.0. This API runs
    # asynchronous data transfers, and it's optimal for large sets of data.
    # By choosing this option, you ensure that your flow writes consistent
    # output, but you optimize performance only for large data transfers.
    #
    # Note that Bulk API 2.0 does not transfer Salesforce compound fields.
    #
    # REST_SYNC
    #
    # Amazon AppFlow uses only Salesforce REST API. By choosing this option,
    # you ensure that your flow writes consistent output, but you decrease
    # performance for large data transfers that are better suited for Bulk
    # API 2.0. In some cases, if your flow attempts to transfer a vary large
    # set of data, it might fail wituh a timed out error.
    member data_transfer_api : (AWS::Appflow::SalesforceDataTransferApi | ::String), "dataTransferApi", converter: AWS::Appflow::Converters::SalesforceDataTransferApi

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::ScheduleFrequencyType, ScheduleFrequencyType,
    {Byminute, "BYMINUTE", ""},
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
    {Once, "ONCE", ""},
  )

  # Specifies the configuration details of a schedule-triggered flow as
  # defined by the user. Currently, these settings only apply to the
  # `Scheduled` trigger type.
  class ScheduledTriggerProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The scheduling expression that determines the rate at which the
    # schedule will run, for example `rate(5minutes)`.
    member schedule_expression : ::String, "scheduleExpression", required: true

    # Specifies whether a scheduled flow has an incremental data transfer or
    # a complete data transfer for each flow run.
    member data_pull_mode : (AWS::Appflow::DataPullMode | ::String), "dataPullMode", converter: AWS::Appflow::Converters::DataPullMode

    # The time at which the scheduled flow starts. The time is formatted as
    # a timestamp that follows the ISO 8601 standard, such as
    # `2022-04-26T13:00:00-07:00`.
    member schedule_start_time : ::Time, "scheduleStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the scheduled flow ends. The time is formatted as a
    # timestamp that follows the ISO 8601 standard, such as
    # `2022-04-27T13:00:00-07:00`.
    member schedule_end_time : ::Time, "scheduleEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the time zone used when referring to the dates and times of
    # a scheduled flow, such as `America/New_York`. This time zone is only a
    # descriptive label. It doesn't affect how Amazon AppFlow interprets the
    # timestamps that you specify to schedule the flow.
    #
    # If you want to schedule a flow by using times in a particular time
    # zone, indicate the time zone as a UTC offset in your timestamps. For
    # example, the UTC offsets for the `America/New_York` timezone are
    # `-04:00` EDT and `-05:00 EST`.
    member timezone : ::String, "timezone"

    # Specifies the optional offset that is added to the time interval for a
    # schedule-triggered flow.
    member schedule_offset : ::Int64, "scheduleOffset"

    # Specifies the date range for the records to import from the connector
    # in the first flow run.
    member first_execution_from : ::Time, "firstExecutionFrom", converter: AWS::JSON::EpochSecondsConverter

    # Defines how many times a scheduled flow fails consecutively before
    # Amazon AppFlow deactivates it.
    member flow_error_deactivation_threshold : ::Int32, "flowErrorDeactivationThreshold"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::ServiceNowConnectorOperator, ServiceNowConnectorOperator,
    {Projection, "PROJECTION", ""},
    {Contains, "CONTAINS", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required when using
  # ServiceNow.
  class ServiceNowConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the user.
    member username : ::String, "username"

    # The password that corresponds to the user name.
    member password : ::String, "password"

    # The OAuth 2.0 credentials required to authenticate the user.
    member o_auth2_credentials : AWS::Appflow::OAuth2Credentials, "oAuth2Credentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", o_auth2_credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using
  # ServiceNow.
  class ServiceNowConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the ServiceNow resource.
    member instance_url : ::String, "instanceUrl", required: true

    define_shape_methods
  end

  # The connector metadata specific to ServiceNow.
  class ServiceNowMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when ServiceNow is being used as a
  # source.
  class ServiceNowSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the ServiceNow flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request would cause a service quota (such as the number of flows) to
  # be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::SingularConnectorOperator, SingularConnectorOperator,
    {Projection, "PROJECTION", ""},
    {EqualTo, "EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required when using Singular.
  class SingularConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique alphanumeric identifier used to authenticate a user,
    # developer, or calling program to your API.
    member api_key : ::String, "apiKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Singular.
  class SingularConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The connector metadata specific to Singular.
  class SingularMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when Singular is being used as a source.
  class SingularSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Singular flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::SlackConnectorOperator, SlackConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required when using Slack.
  class SlackConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the client.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The client secret used by the OAuth client to authenticate to the
    # authorization server.
    member client_secret : ::String, "clientSecret", required: true

    # The credentials used to access protected Slack resources.
    member access_token : ::String, "accessToken"

    # The OAuth requirement needed to request security tokens from the
    # connector endpoint.
    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Slack.
  class SlackConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the Slack resource.
    member instance_url : ::String, "instanceUrl", required: true

    define_shape_methods
  end

  # The connector metadata specific to Slack.
  class SlackMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired authorization scope for the Slack account.
    member o_auth_scopes : ::Array(::String), "oAuthScopes"

    define_shape_methods
  end

  # The properties that are applied when Slack is being used as a source.
  class SlackSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Slack flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  # The connector-specific profile credentials required when using
  # Snowflake.
  class SnowflakeConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the user.
    member username : ::String, "username", required: true

    # The password that corresponds to the user name.
    member password : ::String, "password"

    # The RSA private key used for key pair authentication with Snowflake.
    # Provide this instead of a password when your Snowflake account uses
    # key pair authentication.
    member private_key : ::String, "privateKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ", private_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Snowflake.
  class SnowflakeConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Snowflake warehouse.
    member warehouse : ::String, "warehouse", required: true

    # **Required.**
    # The name of the Amazon S3 stage that was created while setting up an
    # Amazon S3 stage in the Snowflake account. This is written in the
    # following format: .
    member stage : ::String, "stage", required: true

    # **Required.**
    # The name of the Amazon S3 bucket associated with Snowflake.
    member bucket_name : ::String, "bucketName", required: true

    # The bucket path that refers to the Amazon S3 bucket associated with
    # Snowflake.
    member bucket_prefix : ::String, "bucketPrefix"

    # The Snowflake Private Link service name to be used for private data
    # transfers.
    member private_link_service_name : ::String, "privateLinkServiceName"

    # The name of the account.
    member account_name : ::String, "accountName"

    # The Amazon Web Services Region of the Snowflake account.
    member region : ::String, "region"

    define_shape_methods
  end

  # The properties that are applied when Snowflake is being used as a
  # destination.
  class SnowflakeDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Snowflake flow destination.
    member object : ::String, "object", required: true

    # **Required.**
    # The intermediate bucket that Amazon AppFlow uses when moving data into
    # Snowflake.
    member intermediate_bucket_name : ::String, "intermediateBucketName", required: true

    # The object key for the destination bucket in which Amazon AppFlow
    # places the files.
    member bucket_prefix : ::String, "bucketPrefix"

    # The settings that determine how Amazon AppFlow handles an error when
    # placing data in the Snowflake destination. For example, this setting
    # would determine if the flow should fail after one insertion error, or
    # continue and attempt to insert every record regardless of the initial
    # failure. `ErrorHandlingConfig` is a part of the destination connector
    # details.
    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    define_shape_methods
  end

  # The connector metadata specific to Snowflake.
  class SnowflakeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the supported Amazon Web Services Regions when using
    # Snowflake.
    member supported_regions : ::Array(::String), "supportedRegions"

    define_shape_methods
  end

  # Specifies the information that is required to query a particular
  # connector.
  class SourceConnectorProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the information that is required for querying Amplitude.
    member amplitude : AWS::Appflow::AmplitudeSourceProperties, "Amplitude"

    # Specifies the information that is required for querying Datadog.
    member datadog : AWS::Appflow::DatadogSourceProperties, "Datadog"

    # Specifies the information that is required for querying Dynatrace.
    member dynatrace : AWS::Appflow::DynatraceSourceProperties, "Dynatrace"

    # Specifies the information that is required for querying Google
    # Analytics.
    member google_analytics : AWS::Appflow::GoogleAnalyticsSourceProperties, "GoogleAnalytics"

    # Specifies the information that is required for querying Infor Nexus.
    member infor_nexus : AWS::Appflow::InforNexusSourceProperties, "InforNexus"

    # Specifies the information that is required for querying Marketo.
    member marketo : AWS::Appflow::MarketoSourceProperties, "Marketo"

    # Specifies the information that is required for querying Amazon S3.
    member s3 : AWS::Appflow::S3SourceProperties, "S3"

    # Specifies the information that is required for querying Salesforce.
    member salesforce : AWS::Appflow::SalesforceSourceProperties, "Salesforce"

    # Specifies the information that is required for querying ServiceNow.
    member service_now : AWS::Appflow::ServiceNowSourceProperties, "ServiceNow"

    # Specifies the information that is required for querying Singular.
    member singular : AWS::Appflow::SingularSourceProperties, "Singular"

    # Specifies the information that is required for querying Slack.
    member slack : AWS::Appflow::SlackSourceProperties, "Slack"

    # Specifies the information that is required for querying Trend Micro.
    member trendmicro : AWS::Appflow::TrendmicroSourceProperties, "Trendmicro"

    # Specifies the information that is required for querying Veeva.
    member veeva : AWS::Appflow::VeevaSourceProperties, "Veeva"

    # Specifies the information that is required for querying Zendesk.
    member zendesk : AWS::Appflow::ZendeskSourceProperties, "Zendesk"

    member sapo_data : AWS::Appflow::SAPODataSourceProperties, "SAPOData"

    member custom_connector : AWS::Appflow::CustomConnectorSourceProperties, "CustomConnector"

    # Specifies the information that is required for querying Salesforce
    # Pardot.
    member pardot : AWS::Appflow::PardotSourceProperties, "Pardot"

    define_shape_methods
  end

  # The properties that can be applied to a field when the connector is
  # being used as a source.
  class SourceFieldProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the field can be returned in a search result.
    member is_retrievable : ::Bool, "isRetrievable", default: false

    # Indicates if the field can be queried.
    member is_queryable : ::Bool, "isQueryable", default: false

    # Indicates if this timestamp field can be used for incremental queries.
    member is_timestamp_field_for_incremental_queries : ::Bool, "isTimestampFieldForIncrementalQueries", default: false

    define_shape_methods
  end

  # Contains information about the configuration of the source connector
  # used in the flow.
  class SourceFlowConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of connector, such as Salesforce, Amplitude, and so on.
    member connector_type : (AWS::Appflow::ConnectorType | ::String), "connectorType", converter: AWS::Appflow::Converters::ConnectorType, required: true

    # **Required.**
    # Specifies the information that is required to query a particular
    # source connector.
    member source_connector_properties : AWS::Appflow::SourceConnectorProperties, "sourceConnectorProperties", required: true

    # The API version of the connector when it's used as a source in the
    # flow.
    member api_version : ::String, "apiVersion"

    # The name of the connector profile. This name must be unique for each
    # connector profile in the Amazon Web Services account.
    member connector_profile_name : ::String, "connectorProfileName"

    # Defines the configuration for a scheduled incremental data pull. If a
    # valid configuration is provided, the fields specified in the
    # configuration are used when querying for the incremental data pull.
    member incremental_pull_config : AWS::Appflow::IncrementalPullConfig, "incrementalPullConfig"

    define_shape_methods
  end

  class StartFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName", required: true

    # The `clientToken` parameter is an idempotency token. It ensures that
    # your `StartFlow` request completes only once. You choose the value to
    # pass. For example, if you don't receive a response from your request,
    # you can safely retry the request with the same `clientToken` parameter
    # value.
    #
    # If you omit a `clientToken` value, the Amazon Web Services SDK that
    # you are using inserts a value for you. This way, the SDK can safely
    # retry requests multiple times after a network error. You must provide
    # your own value for other use cases.
    #
    # If you specify input parameters that differ from your first request,
    # an error occurs for flows that run on a schedule or based on an event.
    # However, the error doesn't occur for flows that run on demand. You set
    # the conditions that initiate your flow for the `triggerConfig`
    # parameter.
    #
    # If you use a different value for `clientToken`, Amazon AppFlow
    # considers it a new call to `StartFlow`. The token is active for 8
    # hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flow's Amazon Resource Name (ARN).
    member flow_arn : ::String, "flowArn"

    # Indicates the current status of the flow.
    member flow_status : (AWS::Appflow::FlowStatus | ::String), "flowStatus", converter: AWS::Appflow::Converters::FlowStatus

    # Returns the internal execution ID of an on-demand flow when the flow
    # is started. For scheduled or event-triggered flows, this value is
    # null.
    member execution_id : ::String, "executionId"

    define_shape_methods
  end

  class StopFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName", required: true

    define_shape_methods
  end

  class StopFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The flow's Amazon Resource Name (ARN).
    member flow_arn : ::String, "flowArn"

    # Indicates the current status of the flow.
    member flow_status : (AWS::Appflow::FlowStatus | ::String), "flowStatus", converter: AWS::Appflow::Converters::FlowStatus

    define_shape_methods
  end

  # Determines how Amazon AppFlow handles the success response that it gets
  # from the connector after placing data.
  #
  # For example, this setting would determine where to write the response
  # from the destination connector upon a successful insert operation.
  class SuccessResponseHandlingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 bucket prefix.
    member bucket_prefix : ::String, "bucketPrefix"

    # The name of the Amazon S3 bucket.
    member bucket_name : ::String, "bucketName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::SupportedDataTransferType, SupportedDataTransferType,
    {Record, "RECORD", ""},
    {File, "FILE", ""},
  )

  # Contains details regarding all the supported `FieldTypes` and their
  # corresponding `filterOperators` and `supportedValues`.
  class SupportedFieldTypeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The initial supported version for `fieldType`. If this is later
    # changed to a different version, v2 will be introduced.
    member v1 : AWS::Appflow::FieldTypeDetails, "v1", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags used to organize, track, or control access for your flow.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A class for modeling different type of tasks. Task implementation varies
  # based on the `TaskType`.
  class Task
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source fields to which a particular task is applied.
    member source_fields : ::Array(::String), "sourceFields", required: true

    # **Required.**
    # Specifies the particular task implementation that Amazon AppFlow
    # performs.
    member task_type : (AWS::Appflow::TaskType | ::String), "taskType", converter: AWS::Appflow::Converters::TaskType, required: true

    # The operation to be performed on the provided source fields.
    member connector_operator : AWS::Appflow::ConnectorOperator, "connectorOperator"

    # A field in a destination connector, or a field value against which
    # Amazon AppFlow validates a source field.
    member destination_field : ::String, "destinationField"

    # A map used to store task-related information. The execution service
    # looks for particular information based on the `TaskType`.
    member task_properties : ::Hash((AWS::Appflow::OperatorPropertiesKeys | ::String), ::String), "taskProperties", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Appflow::OperatorPropertiesKeys, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::TaskType, TaskType,
    {Arithmetic, "Arithmetic", ""},
    {Filter, "Filter", ""},
    {Map, "Map", ""},
    {MapAll, "Map_all", ""},
    {Mask, "Mask", ""},
    {Merge, "Merge", ""},
    {Passthrough, "Passthrough", ""},
    {Truncate, "Truncate", ""},
    {Validate, "Validate", ""},
    {Partition, "Partition", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # API calls have exceeded the maximum allowed API request rate per account
  # and per Region.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::TrendmicroConnectorOperator, TrendmicroConnectorOperator,
    {Projection, "PROJECTION", ""},
    {EqualTo, "EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required when using Trend
  # Micro.
  class TrendmicroConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Secret Access Key portion of the credentials.
    member api_secret_key : ::String, "apiSecretKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_secret_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Trend
  # Micro.
  class TrendmicroConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The connector metadata specific to Trend Micro.
  class TrendmicroMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when using Trend Micro as a flow source.
  class TrendmicroSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Trend Micro flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end

  # The trigger settings that determine how and when Amazon AppFlow runs the
  # specified flow.
  class TriggerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the type of flow trigger. This can be `OnDemand`,
    # `Scheduled`, or `Event`.
    member trigger_type : (AWS::Appflow::TriggerType | ::String), "triggerType", converter: AWS::Appflow::Converters::TriggerType, required: true

    # Specifies the configuration details of a schedule-triggered flow as
    # defined by the user. Currently, these settings only apply to the
    # `Scheduled` trigger type.
    member trigger_properties : AWS::Appflow::TriggerProperties, "triggerProperties"

    define_shape_methods
  end

  # Specifies the configuration details that control the trigger for a flow.
  # Currently, these settings only apply to the `Scheduled` trigger type.
  class TriggerProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the configuration details of a schedule-triggered flow as
    # defined by the user.
    member scheduled : AWS::Appflow::ScheduledTriggerProperties, "Scheduled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::TriggerType, TriggerType,
    {Scheduled, "Scheduled", ""},
    {Event, "Event", ""},
    {Ondemand, "OnDemand", ""},
  )

  class UnregisterConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The label of the connector. The label is unique for each
    # `ConnectorRegistration` in your Amazon Web Services account.
    member connector_label : ::String, "connectorLabel", required: true

    # Indicates whether Amazon AppFlow should unregister the connector, even
    # if it is currently in use in one or more connector profiles. The
    # default value is false.
    member force_delete : ::Bool, "forceDelete"

    define_shape_methods
  end

  class UnregisterConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation is not supported for the current flow.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the flow that you want to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys associated with the tag that you want to remove from your
    # flow.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateConnectorProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the connector profile and is unique for each
    # `ConnectorProfile` in the Amazon Web Services account.
    member connector_profile_name : ::String, "connectorProfileName", required: true

    # **Required.**
    # Indicates the connection mode and if it is public or private.
    member connection_mode : (AWS::Appflow::ConnectionMode | ::String), "connectionMode", converter: AWS::Appflow::Converters::ConnectionMode, required: true

    # **Required.**
    # Defines the connector-specific profile configuration and credentials.
    member connector_profile_config : AWS::Appflow::ConnectorProfileConfig, "connectorProfileConfig", required: true

    # The `clientToken` parameter is an idempotency token. It ensures that
    # your `UpdateConnectorProfile` request completes only once. You choose
    # the value to pass. For example, if you don't receive a response from
    # your request, you can safely retry the request with the same
    # `clientToken` parameter value.
    #
    # If you omit a `clientToken` value, the Amazon Web Services SDK that
    # you are using inserts a value for you. This way, the SDK can safely
    # retry requests multiple times after a network error. You must provide
    # your own value for other use cases.
    #
    # If you specify input parameters that differ from your first request,
    # an error occurs. If you use a different value for `clientToken`,
    # Amazon AppFlow considers it a new call to `UpdateConnectorProfile`.
    # The token is active for 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " connector_profile_name="
      @connector_profile_name.inspect(io)
      io << ", connection_mode="
      @connection_mode.inspect(io)
      io << ", connector_profile_config="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateConnectorProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the connector profile.
    member connector_profile_arn : ::String, "connectorProfileArn"

    define_shape_methods
  end

  class UpdateConnectorRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the connector. The name is unique for each connector
    # registration in your AWS account.
    member connector_label : ::String, "connectorLabel", required: true

    # A description about the update that you're applying to the connector.
    member description : ::String, "description"

    member connector_provisioning_config : AWS::Appflow::ConnectorProvisioningConfig, "connectorProvisioningConfig"

    # The `clientToken` parameter is an idempotency token. It ensures that
    # your `UpdateConnectorRegistration` request completes only once. You
    # choose the value to pass. For example, if you don't receive a response
    # from your request, you can safely retry the request with the same
    # `clientToken` parameter value.
    #
    # If you omit a `clientToken` value, the Amazon Web Services SDK that
    # you are using inserts a value for you. This way, the SDK can safely
    # retry requests multiple times after a network error. You must provide
    # your own value for other use cases.
    #
    # If you specify input parameters that differ from your first request,
    # an error occurs. If you use a different value for `clientToken`,
    # Amazon AppFlow considers it a new call to
    # `UpdateConnectorRegistration`. The token is active for 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateConnectorRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connector being updated.
    member connector_arn : ::String, "connectorArn"

    define_shape_methods
  end

  class UpdateFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified name of the flow. Spaces are not allowed. Use
    # underscores (_) or hyphens (-) only.
    member flow_name : ::String, "flowName", required: true

    # A description of the flow.
    member description : ::String, "description"

    # **Required.**
    # The trigger settings that determine how and when the flow runs.
    member trigger_config : AWS::Appflow::TriggerConfig, "triggerConfig", required: true

    # **Required.**
    member source_flow_config : AWS::Appflow::SourceFlowConfig, "sourceFlowConfig", required: true

    # **Required.**
    # The configuration that controls how Amazon AppFlow transfers data to
    # the destination connector.
    member destination_flow_config_list : ::Array(AWS::Appflow::DestinationFlowConfig), "destinationFlowConfigList", required: true

    # **Required.**
    # A list of tasks that Amazon AppFlow performs while transferring the
    # data in the flow run.
    member tasks : ::Array(AWS::Appflow::Task), "tasks", required: true

    # Specifies the configuration that Amazon AppFlow uses when it catalogs
    # the data that's transferred by the associated flow. When Amazon
    # AppFlow catalogs the data from a flow, it stores metadata in a data
    # catalog.
    member metadata_catalog_config : AWS::Appflow::MetadataCatalogConfig, "metadataCatalogConfig"

    # The `clientToken` parameter is an idempotency token. It ensures that
    # your `UpdateFlow` request completes only once. You choose the value to
    # pass. For example, if you don't receive a response from your request,
    # you can safely retry the request with the same `clientToken` parameter
    # value.
    #
    # If you omit a `clientToken` value, the Amazon Web Services SDK that
    # you are using inserts a value for you. This way, the SDK can safely
    # retry requests multiple times after a network error. You must provide
    # your own value for other use cases.
    #
    # If you specify input parameters that differ from your first request,
    # an error occurs. If you use a different value for `clientToken`,
    # Amazon AppFlow considers it a new call to `UpdateFlow`. The token is
    # active for 8 hours.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the current status of the flow.
    member flow_status : (AWS::Appflow::FlowStatus | ::String), "flowStatus", converter: AWS::Appflow::Converters::FlowStatus

    define_shape_methods
  end

  # The properties that are applied when Upsolver is used as a destination.
  class UpsolverDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Upsolver Amazon S3 bucket name in which Amazon AppFlow places the
    # transferred data.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The configuration that determines how data is formatted when Upsolver
    # is used as the flow destination.
    member s3_output_format_config : AWS::Appflow::UpsolverS3OutputFormatConfig, "s3OutputFormatConfig", required: true

    # The object key for the destination Upsolver Amazon S3 bucket in which
    # Amazon AppFlow places the files.
    member bucket_prefix : ::String, "bucketPrefix"

    define_shape_methods
  end

  # The connector metadata specific to Upsolver.
  class UpsolverMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The configuration that determines how Amazon AppFlow formats the flow
  # output data when Upsolver is used as the destination.
  class UpsolverS3OutputFormatConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member prefix_config : AWS::Appflow::PrefixConfig, "prefixConfig", required: true

    # Indicates the file type that Amazon AppFlow places in the Upsolver
    # Amazon S3 bucket.
    member file_type : (AWS::Appflow::FileType | ::String), "fileType", converter: AWS::Appflow::Converters::FileType

    member aggregation_config : AWS::Appflow::AggregationConfig, "aggregationConfig"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request has invalid or missing parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Appflow::VeevaConnectorOperator, VeevaConnectorOperator,
    {Projection, "PROJECTION", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Contains, "CONTAINS", ""},
    {Between, "BETWEEN", ""},
    {LessThanOrEqualTo, "LESS_THAN_OR_EQUAL_TO", ""},
    {GreaterThanOrEqualTo, "GREATER_THAN_OR_EQUAL_TO", ""},
    {EqualTo, "EQUAL_TO", ""},
    {NotEqualTo, "NOT_EQUAL_TO", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required when using Veeva.
  class VeevaConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the user.
    member username : ::String, "username", required: true

    # **Required.**
    # The password that corresponds to the user name.
    member password : ::String, "password", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      @username.inspect(io)
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Veeva.
  class VeevaConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the Veeva resource.
    member instance_url : ::String, "instanceUrl", required: true

    define_shape_methods
  end

  # The connector metadata specific to Veeva.
  class VeevaMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The properties that are applied when using Veeva as a flow source.
  class VeevaSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Veeva flow source.
    member object : ::String, "object", required: true

    # The document type specified in the Veeva document extract flow.
    member document_type : ::String, "documentType"

    # Boolean value to include source files in Veeva document extract flow.
    member include_source_files : ::Bool, "includeSourceFiles", default: false

    # Boolean value to include file renditions in Veeva document extract
    # flow.
    member include_renditions : ::Bool, "includeRenditions", default: false

    # Boolean value to include All Versions of files in Veeva document
    # extract flow.
    member include_all_versions : ::Bool, "includeAllVersions", default: false

    define_shape_methods
  end

  # The possible write operations in the destination connector. When this
  # value is not provided, this defaults to the `INSERT` operation.
  ::AWS::Core.define_aws_enum(::AWS::Appflow::WriteOperationType, WriteOperationType,
    {Insert, "INSERT", ""},
    {Upsert, "UPSERT", ""},
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Appflow::ZendeskConnectorOperator, ZendeskConnectorOperator,
    {Projection, "PROJECTION", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {Addition, "ADDITION", ""},
    {Multiplication, "MULTIPLICATION", ""},
    {Division, "DIVISION", ""},
    {Subtraction, "SUBTRACTION", ""},
    {MaskAll, "MASK_ALL", ""},
    {MaskFirstN, "MASK_FIRST_N", ""},
    {MaskLastN, "MASK_LAST_N", ""},
    {ValidateNonNull, "VALIDATE_NON_NULL", ""},
    {ValidateNonZero, "VALIDATE_NON_ZERO", ""},
    {ValidateNonNegative, "VALIDATE_NON_NEGATIVE", ""},
    {ValidateNumeric, "VALIDATE_NUMERIC", ""},
    {NoOp, "NO_OP", ""},
  )

  # The connector-specific profile credentials required when using Zendesk.
  class ZendeskConnectorProfileCredentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the desired client.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The client secret used by the OAuth client to authenticate to the
    # authorization server.
    member client_secret : ::String, "clientSecret", required: true

    # The credentials used to access protected Zendesk resources.
    member access_token : ::String, "accessToken"

    # The OAuth requirement needed to request security tokens from the
    # connector endpoint.
    member o_auth_request : AWS::Appflow::ConnectorOAuthRequest, "oAuthRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", o_auth_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The connector-specific profile properties required when using Zendesk.
  class ZendeskConnectorProfileProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location of the Zendesk resource.
    member instance_url : ::String, "instanceUrl", required: true

    define_shape_methods
  end

  # The properties that are applied when Zendesk is used as a destination.
  class ZendeskDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Zendesk flow destination.
    member object : ::String, "object", required: true

    member id_field_names : ::Array(::String), "idFieldNames"

    member error_handling_config : AWS::Appflow::ErrorHandlingConfig, "errorHandlingConfig"

    member write_operation_type : (AWS::Appflow::WriteOperationType | ::String), "writeOperationType", converter: AWS::Appflow::Converters::WriteOperationType

    define_shape_methods
  end

  # The connector metadata specific to Zendesk.
  class ZendeskMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired authorization scope for the Zendesk account.
    member o_auth_scopes : ::Array(::String), "oAuthScopes"

    define_shape_methods
  end

  # The properties that are applied when using Zendesk as a flow source.
  class ZendeskSourceProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The object specified in the Zendesk flow source.
    member object : ::String, "object", required: true

    define_shape_methods
  end
end
