require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Greengrass
  class AssociateRoleToGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    # **Required.**
    # The ARN of the role you wish to associate with this group. The
    # existence of the role is not validated.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  class AssociateRoleToGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds since the epoch, when the role ARN was
    # associated with the group.
    member associated_at : ::String, "AssociatedAt"

    define_shape_methods
  end

  class AssociateServiceRoleToAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the service role you wish to associate with your account.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  class AssociateServiceRoleToAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the service role was associated with the account.
    member associated_at : ::String, "AssociatedAt"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the error.
    member error_details : ::Array(AWS::Greengrass::ErrorDetail), "ErrorDetails"

    # A message containing information about the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # General error information.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a bulk deployment. You cannot start a new bulk
  # deployment while another one is still running or in a non-terminal
  # state.
  class BulkDeployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the bulk deployment.
    member bulk_deployment_arn : ::String, "BulkDeploymentArn"

    # The ID of the bulk deployment.
    member bulk_deployment_id : ::String, "BulkDeploymentId"

    # The time, in ISO format, when the deployment was created.
    member created_at : ::String, "CreatedAt"

    define_shape_methods
  end

  # Relevant metrics on input records processed during bulk deployment.
  class BulkDeploymentMetrics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of records that returned a non-retryable error. For
    # example, this can occur if a group record from the input file uses an
    # invalid format or specifies a nonexistent group version, or if the
    # execution role doesn't grant permission to deploy a group or group
    # version.
    member invalid_input_records : ::Int32, "InvalidInputRecords"

    # The total number of group records from the input file that have been
    # processed so far, or attempted.
    member records_processed : ::Int32, "RecordsProcessed"

    # The total number of deployment attempts that returned a retryable
    # error. For example, a retry is triggered if the attempt to deploy a
    # group returns a throttling error. ''StartBulkDeployment'' retries a
    # group deployment up to five times.
    member retry_attempts : ::Int32, "RetryAttempts"

    define_shape_methods
  end

  # Information about an individual group deployment in a bulk deployment
  # operation.
  class BulkDeploymentResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in ISO format, when the deployment was created.
    member created_at : ::String, "CreatedAt"

    # The ARN of the group deployment.
    member deployment_arn : ::String, "DeploymentArn"

    # The ID of the group deployment.
    member deployment_id : ::String, "DeploymentId"

    # The current status of the group deployment: ''InProgress'',
    # ''Building'', ''Success'', or ''Failure''.
    member deployment_status : ::String, "DeploymentStatus"

    # The type of the deployment.
    member deployment_type : (AWS::Greengrass::DeploymentType | ::String), "DeploymentType", converter: AWS::Greengrass::Converters::DeploymentType

    # Details about the error.
    member error_details : ::Array(AWS::Greengrass::ErrorDetail), "ErrorDetails"

    # The error message for a failed deployment
    member error_message : ::String, "ErrorMessage"

    # The ARN of the Greengrass group.
    member group_arn : ::String, "GroupArn"

    define_shape_methods
  end

  # The current status of the bulk deployment.
  ::AWS::Core.define_aws_enum(::AWS::Greengrass::BulkDeploymentStatus, BulkDeploymentStatus,
    {Initializing, "Initializing", ""},
    {Running, "Running", ""},
    {Completed, "Completed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Greengrass::ConfigurationSyncStatus, ConfigurationSyncStatus,
    {InSync, "InSync", ""},
    {OutOfSync, "OutOfSync", ""},
  )

  # Information about a Greengrass core's connectivity.
  class ConnectivityInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The endpoint for the Greengrass core. Can be an IP address or DNS.
    member host_address : ::String, "HostAddress"

    # The ID of the connectivity information.
    member id : ::String, "Id"

    # Metadata for this endpoint.
    member metadata : ::String, "Metadata"

    # The port of the Greengrass core. Usually 8883.
    member port_number : ::Int32, "PortNumber"

    define_shape_methods
  end

  # Information about a connector. Connectors run on the Greengrass core and
  # contain built-in integration with local infrastructure, device
  # protocols, AWS, and other cloud services.
  class Connector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the connector.
    member connector_arn : ::String, "ConnectorArn", required: true

    # **Required.**
    # A descriptive or arbitrary ID for the connector. This value must be
    # unique within the connector definition version. Max length is 128
    # characters with pattern [a-zA-Z0-9:_-]+.
    member id : ::String, "Id", required: true

    # The parameters or configuration that the connector uses.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  # Information about the connector definition version, which is a container
  # for connectors.
  class ConnectorDefinitionVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of references to connectors in this version, with their
    # corresponding configuration settings.
    member connectors : ::Array(AWS::Greengrass::Connector), "Connectors"

    define_shape_methods
  end

  # Information about a core.
  class Core
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the certificate associated with the core.
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # A descriptive or arbitrary ID for the core. This value must be unique
    # within the core definition version. Max length is 128 characters with
    # pattern ''[a-zA-Z0-9:_-]+''.
    member id : ::String, "Id", required: true

    # If true, the core's local shadow is automatically synced with the
    # cloud.
    member sync_shadow : ::Bool, "SyncShadow"

    # **Required.**
    # The ARN of the thing which is the core.
    member thing_arn : ::String, "ThingArn", required: true

    define_shape_methods
  end

  # Information about a core definition version.
  class CoreDefinitionVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of cores in the core definition version.
    member cores : ::Array(AWS::Greengrass::Core), "Cores"

    define_shape_methods
  end

  class CreateConnectorDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # Information about the initial version of the connector definition.
    member initial_version : AWS::Greengrass::ConnectorDefinitionVersion, "InitialVersion"

    # The name of the connector definition.
    member name : ::String, "Name"

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateConnectorDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateConnectorDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The ID of the connector definition.
    member connector_definition_id : ::String, "ConnectorDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorDefinitionId"}

    # A list of references to connectors in this version, with their
    # corresponding configuration settings.
    member connectors : ::Array(AWS::Greengrass::Connector), "Connectors"

    define_shape_methods
  end

  class CreateConnectorDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end

  # Information needed to create a core definition.
  class CreateCoreDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # Information about the initial version of the core definition.
    member initial_version : AWS::Greengrass::CoreDefinitionVersion, "InitialVersion"

    # The name of the core definition.
    member name : ::String, "Name"

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateCoreDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateCoreDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The ID of the core definition.
    member core_definition_id : ::String, "CoreDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreDefinitionId"}

    # A list of cores in the core definition version.
    member cores : ::Array(AWS::Greengrass::Core), "Cores"

    define_shape_methods
  end

  class CreateCoreDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # The ID of the deployment if you wish to redeploy a previous
    # deployment.
    member deployment_id : ::String, "DeploymentId"

    # **Required.**
    # The type of deployment. When used for ''CreateDeployment'', only
    # ''NewDeployment'' and ''Redeployment'' are valid.
    member deployment_type : (AWS::Greengrass::DeploymentType | ::String), "DeploymentType", converter: AWS::Greengrass::Converters::DeploymentType, required: true

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    # The ID of the group version to be deployed.
    member group_version_id : ::String, "GroupVersionId"

    define_shape_methods
  end

  class CreateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the deployment.
    member deployment_arn : ::String, "DeploymentArn"

    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId"

    define_shape_methods
  end

  class CreateDeviceDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # Information about the initial version of the device definition.
    member initial_version : AWS::Greengrass::DeviceDefinitionVersion, "InitialVersion"

    # The name of the device definition.
    member name : ::String, "Name"

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateDeviceDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateDeviceDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The ID of the device definition.
    member device_definition_id : ::String, "DeviceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceDefinitionId"}

    # A list of devices in the definition version.
    member devices : ::Array(AWS::Greengrass::Device), "Devices"

    define_shape_methods
  end

  class CreateDeviceDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateFunctionDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # Information about the initial version of the function definition.
    member initial_version : AWS::Greengrass::FunctionDefinitionVersion, "InitialVersion"

    # The name of the function definition.
    member name : ::String, "Name"

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateFunctionDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Information needed to create a function definition version.
  class CreateFunctionDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # The default configuration that applies to all Lambda functions in this
    # function definition version. Individual Lambda functions can override
    # these settings.
    member default_config : AWS::Greengrass::FunctionDefaultConfig, "DefaultConfig"

    # **Required.**
    # The ID of the Lambda function definition.
    member function_definition_id : ::String, "FunctionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionDefinitionId"}

    # A list of Lambda functions in this function definition version.
    member functions : ::Array(AWS::Greengrass::Function), "Functions"

    define_shape_methods
  end

  class CreateFunctionDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateGroupCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class CreateGroupCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the group certificate authority.
    member group_certificate_authority_arn : ::String, "GroupCertificateAuthorityArn"

    define_shape_methods
  end

  class CreateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # Information about the initial version of the group.
    member initial_version : AWS::Greengrass::GroupVersion, "InitialVersion"

    # **Required.**
    # The name of the group.
    member name : ::String, "Name", required: true

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateGroupVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # The ARN of the connector definition version for this group.
    member connector_definition_version_arn : ::String, "ConnectorDefinitionVersionArn"

    # The ARN of the core definition version for this group.
    member core_definition_version_arn : ::String, "CoreDefinitionVersionArn"

    # The ARN of the device definition version for this group.
    member device_definition_version_arn : ::String, "DeviceDefinitionVersionArn"

    # The ARN of the function definition version for this group.
    member function_definition_version_arn : ::String, "FunctionDefinitionVersionArn"

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    # The ARN of the logger definition version for this group.
    member logger_definition_version_arn : ::String, "LoggerDefinitionVersionArn"

    # The ARN of the resource definition version for this group.
    member resource_definition_version_arn : ::String, "ResourceDefinitionVersionArn"

    # The ARN of the subscription definition version for this group.
    member subscription_definition_version_arn : ::String, "SubscriptionDefinitionVersionArn"

    define_shape_methods
  end

  class CreateGroupVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateLoggerDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # Information about the initial version of the logger definition.
    member initial_version : AWS::Greengrass::LoggerDefinitionVersion, "InitialVersion"

    # The name of the logger definition.
    member name : ::String, "Name"

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateLoggerDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateLoggerDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The ID of the logger definition.
    member logger_definition_id : ::String, "LoggerDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "LoggerDefinitionId"}

    # A list of loggers.
    member loggers : ::Array(AWS::Greengrass::Logger), "Loggers"

    define_shape_methods
  end

  class CreateLoggerDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateResourceDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # Information about the initial version of the resource definition.
    member initial_version : AWS::Greengrass::ResourceDefinitionVersion, "InitialVersion"

    # The name of the resource definition.
    member name : ::String, "Name"

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateResourceDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateResourceDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The ID of the resource definition.
    member resource_definition_id : ::String, "ResourceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceDefinitionId"}

    # A list of resources.
    member resources : ::Array(AWS::Greengrass::Resource), "Resources"

    define_shape_methods
  end

  class CreateResourceDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateSoftwareUpdateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    member s3_url_signer_role : ::String, "S3UrlSignerRole", required: true

    # **Required.**
    member software_to_update : (AWS::Greengrass::SoftwareToUpdate | ::String), "SoftwareToUpdate", converter: AWS::Greengrass::Converters::SoftwareToUpdate, required: true

    member update_agent_log_level : (AWS::Greengrass::UpdateAgentLogLevel | ::String), "UpdateAgentLogLevel", converter: AWS::Greengrass::Converters::UpdateAgentLogLevel

    # **Required.**
    member update_targets : ::Array(::String), "UpdateTargets", required: true

    # **Required.**
    member update_targets_architecture : (AWS::Greengrass::UpdateTargetsArchitecture | ::String), "UpdateTargetsArchitecture", converter: AWS::Greengrass::Converters::UpdateTargetsArchitecture, required: true

    # **Required.**
    member update_targets_operating_system : (AWS::Greengrass::UpdateTargetsOperatingSystem | ::String), "UpdateTargetsOperatingSystem", converter: AWS::Greengrass::Converters::UpdateTargetsOperatingSystem, required: true

    define_shape_methods
  end

  class CreateSoftwareUpdateJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IoT Job ARN corresponding to this update.
    member iot_job_arn : ::String, "IotJobArn"

    # The IoT Job Id corresponding to this update.
    member iot_job_id : ::String, "IotJobId"

    # The software version installed on the device or devices after the
    # update.
    member platform_software_version : ::String, "PlatformSoftwareVersion"

    define_shape_methods
  end

  class CreateSubscriptionDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # Information about the initial version of the subscription definition.
    member initial_version : AWS::Greengrass::SubscriptionDefinitionVersion, "InitialVersion"

    # The name of the subscription definition.
    member name : ::String, "Name"

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateSubscriptionDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateSubscriptionDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The ID of the subscription definition.
    member subscription_definition_id : ::String, "SubscriptionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscriptionDefinitionId"}

    # A list of subscriptions.
    member subscriptions : ::Array(AWS::Greengrass::Subscription), "Subscriptions"

    define_shape_methods
  end

  class CreateSubscriptionDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end

  # Information about a definition.
  class DefinitionInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class DeleteConnectorDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the connector definition.
    member connector_definition_id : ::String, "ConnectorDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorDefinitionId"}

    define_shape_methods
  end

  class DeleteConnectorDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCoreDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core definition.
    member core_definition_id : ::String, "CoreDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreDefinitionId"}

    define_shape_methods
  end

  class DeleteCoreDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDeviceDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device definition.
    member device_definition_id : ::String, "DeviceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceDefinitionId"}

    define_shape_methods
  end

  class DeleteDeviceDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFunctionDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Lambda function definition.
    member function_definition_id : ::String, "FunctionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionDefinitionId"}

    define_shape_methods
  end

  class DeleteFunctionDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class DeleteGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLoggerDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the logger definition.
    member logger_definition_id : ::String, "LoggerDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "LoggerDefinitionId"}

    define_shape_methods
  end

  class DeleteLoggerDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourceDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource definition.
    member resource_definition_id : ::String, "ResourceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceDefinitionId"}

    define_shape_methods
  end

  class DeleteResourceDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSubscriptionDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the subscription definition.
    member subscription_definition_id : ::String, "SubscriptionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscriptionDefinitionId"}

    define_shape_methods
  end

  class DeleteSubscriptionDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a deployment.
  class Deployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds since the epoch, when the deployment was
    # created.
    member created_at : ::String, "CreatedAt"

    # The ARN of the deployment.
    member deployment_arn : ::String, "DeploymentArn"

    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId"

    # The type of the deployment.
    member deployment_type : (AWS::Greengrass::DeploymentType | ::String), "DeploymentType", converter: AWS::Greengrass::Converters::DeploymentType

    # The ARN of the group for this deployment.
    member group_arn : ::String, "GroupArn"

    define_shape_methods
  end

  # The type of deployment. When used for ''CreateDeployment'', only
  # ''NewDeployment'' and ''Redeployment'' are valid.
  ::AWS::Core.define_aws_enum(::AWS::Greengrass::DeploymentType, DeploymentType,
    {NewDeployment, "NewDeployment", ""},
    {Redeployment, "Redeployment", ""},
    {ResetDeployment, "ResetDeployment", ""},
    {ForceResetDeployment, "ForceResetDeployment", ""},
  )

  # Information about a device.
  class Device
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the certificate associated with the device.
    member certificate_arn : ::String, "CertificateArn", required: true

    # **Required.**
    # A descriptive or arbitrary ID for the device. This value must be
    # unique within the device definition version. Max length is 128
    # characters with pattern ''[a-zA-Z0-9:_-]+''.
    member id : ::String, "Id", required: true

    # If true, the device's local shadow will be automatically synced with
    # the cloud.
    member sync_shadow : ::Bool, "SyncShadow"

    # **Required.**
    # The thing ARN of the device.
    member thing_arn : ::String, "ThingArn", required: true

    define_shape_methods
  end

  # Information about a device definition version.
  class DeviceDefinitionVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of devices in the definition version.
    member devices : ::Array(AWS::Greengrass::Device), "Devices"

    define_shape_methods
  end

  class DisassociateRoleFromGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class DisassociateRoleFromGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time, in milliseconds since the epoch, when the role was
    # disassociated from the group.
    member disassociated_at : ::String, "DisassociatedAt"

    define_shape_methods
  end

  class DisassociateServiceRoleFromAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DisassociateServiceRoleFromAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the service role was disassociated from the account.
    member disassociated_at : ::String, "DisassociatedAt"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Greengrass::EncodingType, EncodingType,
    {Binary, "binary", ""},
    {Json, "json", ""},
  )

  # Details about the error.
  class ErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A detailed error code.
    member detailed_error_code : ::String, "DetailedErrorCode"

    # A detailed error message.
    member detailed_error_message : ::String, "DetailedErrorMessage"

    define_shape_methods
  end

  # Information about a Lambda function.
  class Function
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the Lambda function.
    member function_arn : ::String, "FunctionArn"

    # The configuration of the Lambda function.
    member function_configuration : AWS::Greengrass::FunctionConfiguration, "FunctionConfiguration"

    # **Required.**
    # A descriptive or arbitrary ID for the function. This value must be
    # unique within the function definition version. Max length is 128
    # characters with pattern ''[a-zA-Z0-9:_-]+''.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  # The configuration of the Lambda function.
  class FunctionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The expected encoding type of the input payload for the function. The
    # default is ''json''.
    member encoding_type : (AWS::Greengrass::EncodingType | ::String), "EncodingType", converter: AWS::Greengrass::Converters::EncodingType

    # The environment configuration of the function.
    member environment : AWS::Greengrass::FunctionConfigurationEnvironment, "Environment"

    # The execution arguments.
    member exec_args : ::String, "ExecArgs"

    # The name of the function executable.
    member executable : ::String, "Executable"

    # The memory size, in KB, which the function requires. This setting is
    # not applicable and should be cleared when you run the Lambda function
    # without containerization.
    member memory_size : ::Int32, "MemorySize"

    # True if the function is pinned. Pinned means the function is
    # long-lived and starts when the core starts.
    member pinned : ::Bool, "Pinned"

    # The allowed function execution time, after which Lambda should
    # terminate the function. This timeout still applies to pinned Lambda
    # functions for each request.
    member timeout : ::Int32, "Timeout"

    # The Lambda runtime supported by Greengrass which is to be used instead
    # of the one specified in the Lambda function.
    member function_runtime_override : ::String, "FunctionRuntimeOverride"

    define_shape_methods
  end

  # The environment configuration of the function.
  class FunctionConfigurationEnvironment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If true, the Lambda function is allowed to access the host's /sys
    # folder. Use this when the Lambda function needs to read device
    # information from /sys. This setting applies only when you run the
    # Lambda function in a Greengrass container.
    member access_sysfs : ::Bool, "AccessSysfs"

    # Configuration related to executing the Lambda function
    member execution : AWS::Greengrass::FunctionExecutionConfig, "Execution"

    # A list of the resources, with their permissions, to which the Lambda
    # function will be granted access. A Lambda function can have at most 10
    # resources. ResourceAccessPolicies apply only when you run the Lambda
    # function in a Greengrass container.
    member resource_access_policies : ::Array(AWS::Greengrass::ResourceAccessPolicy), "ResourceAccessPolicies"

    # Environment variables for the Lambda function's configuration.
    member variables : ::Hash(::String, ::String), "Variables"

    define_shape_methods
  end

  # The default configuration that applies to all Lambda functions in the
  # group. Individual Lambda functions can override these settings.
  class FunctionDefaultConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member execution : AWS::Greengrass::FunctionDefaultExecutionConfig, "Execution"

    define_shape_methods
  end

  # Configuration information that specifies how a Lambda function runs.
  class FunctionDefaultExecutionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member isolation_mode : (AWS::Greengrass::FunctionIsolationMode | ::String), "IsolationMode", converter: AWS::Greengrass::Converters::FunctionIsolationMode

    member run_as : AWS::Greengrass::FunctionRunAsConfig, "RunAs"

    define_shape_methods
  end

  # Information about a function definition version.
  class FunctionDefinitionVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default configuration that applies to all Lambda functions in this
    # function definition version. Individual Lambda functions can override
    # these settings.
    member default_config : AWS::Greengrass::FunctionDefaultConfig, "DefaultConfig"

    # A list of Lambda functions in this function definition version.
    member functions : ::Array(AWS::Greengrass::Function), "Functions"

    define_shape_methods
  end

  # Configuration information that specifies how a Lambda function runs.
  class FunctionExecutionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member isolation_mode : (AWS::Greengrass::FunctionIsolationMode | ::String), "IsolationMode", converter: AWS::Greengrass::Converters::FunctionIsolationMode

    member run_as : AWS::Greengrass::FunctionRunAsConfig, "RunAs"

    define_shape_methods
  end

  # Specifies whether the Lambda function runs in a Greengrass container
  # (default) or without containerization. Unless your scenario requires
  # that you run without containerization, we recommend that you run in a
  # Greengrass container. Omit this value to run the Lambda function with
  # the default containerization for the group.
  ::AWS::Core.define_aws_enum(::AWS::Greengrass::FunctionIsolationMode, FunctionIsolationMode,
    {GreengrassContainer, "GreengrassContainer", ""},
    {NoContainer, "NoContainer", ""},
  )

  # Specifies the user and group whose permissions are used when running the
  # Lambda function. You can specify one or both values to override the
  # default values. We recommend that you avoid running as root unless
  # absolutely necessary to minimize the risk of unintended changes or
  # malicious attacks. To run as root, you must set ''IsolationMode'' to
  # ''NoContainer'' and update config.json in ''greengrass-root/config'' to
  # set ''allowFunctionsToRunAsRoot'' to ''yes''.
  class FunctionRunAsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The group ID whose permissions are used to run a Lambda function.
    member gid : ::Int32, "Gid"

    # The user ID whose permissions are used to run a Lambda function.
    member uid : ::Int32, "Uid"

    define_shape_methods
  end

  class GetAssociatedRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class GetAssociatedRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the role was associated with the group.
    member associated_at : ::String, "AssociatedAt"

    # The ARN of the role that is associated with the group.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class GetBulkDeploymentStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the bulk deployment.
    member bulk_deployment_id : ::String, "BulkDeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "BulkDeploymentId"}

    define_shape_methods
  end

  class GetBulkDeploymentStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Relevant metrics on input records processed during bulk deployment.
    member bulk_deployment_metrics : AWS::Greengrass::BulkDeploymentMetrics, "BulkDeploymentMetrics"

    # The status of the bulk deployment.
    member bulk_deployment_status : (AWS::Greengrass::BulkDeploymentStatus | ::String), "BulkDeploymentStatus", converter: AWS::Greengrass::Converters::BulkDeploymentStatus

    # The time, in ISO format, when the deployment was created.
    member created_at : ::String, "CreatedAt"

    # Error details
    member error_details : ::Array(AWS::Greengrass::ErrorDetail), "ErrorDetails"

    # Error message
    member error_message : ::String, "ErrorMessage"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetConnectivityInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The thing name.
    member thing_name : ::String, "ThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "ThingName"}

    define_shape_methods
  end

  class GetConnectivityInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Connectivity info list.
    member connectivity_info : ::Array(AWS::Greengrass::ConnectivityInfo), "ConnectivityInfo"

    # A message about the connectivity info request.
    member message : ::String, "message"

    define_shape_methods
  end

  class GetConnectorDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the connector definition.
    member connector_definition_id : ::String, "ConnectorDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorDefinitionId"}

    define_shape_methods
  end

  class GetConnectorDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetConnectorDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the connector definition.
    member connector_definition_id : ::String, "ConnectorDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorDefinitionId"}

    # **Required.**
    # The ID of the connector definition version. This value maps to the
    # ''Version'' property of the corresponding ''VersionInformation''
    # object, which is returned by ''ListConnectorDefinitionVersions''
    # requests. If the version is the last one that was associated with a
    # connector definition, the value also maps to the ''LatestVersion''
    # property of the corresponding ''DefinitionInformation'' object.
    member connector_definition_version_id : ::String, "ConnectorDefinitionVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorDefinitionVersionId"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class GetConnectorDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the connector definition version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the connector
    # definition version was created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # Information about the connector definition version.
    member definition : AWS::Greengrass::ConnectorDefinitionVersion, "Definition"

    # The ID of the connector definition version.
    member id : ::String, "Id"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # The version of the connector definition version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetCoreDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core definition.
    member core_definition_id : ::String, "CoreDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreDefinitionId"}

    define_shape_methods
  end

  class GetCoreDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetCoreDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core definition.
    member core_definition_id : ::String, "CoreDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreDefinitionId"}

    # **Required.**
    # The ID of the core definition version. This value maps to the
    # ''Version'' property of the corresponding ''VersionInformation''
    # object, which is returned by ''ListCoreDefinitionVersions'' requests.
    # If the version is the last one that was associated with a core
    # definition, the value also maps to the ''LatestVersion'' property of
    # the corresponding ''DefinitionInformation'' object.
    member core_definition_version_id : ::String, "CoreDefinitionVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreDefinitionVersionId"}

    define_shape_methods
  end

  class GetCoreDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the core definition version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the core definition
    # version was created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # Information about the core definition version.
    member definition : AWS::Greengrass::CoreDefinitionVersion, "Definition"

    # The ID of the core definition version.
    member id : ::String, "Id"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # The version of the core definition version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetDeploymentStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentId"}

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class GetDeploymentStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the deployment: ''InProgress'', ''Building'',
    # ''Success'', or ''Failure''.
    member deployment_status : ::String, "DeploymentStatus"

    # The type of the deployment.
    member deployment_type : (AWS::Greengrass::DeploymentType | ::String), "DeploymentType", converter: AWS::Greengrass::Converters::DeploymentType

    # Error details
    member error_details : ::Array(AWS::Greengrass::ErrorDetail), "ErrorDetails"

    # Error message
    member error_message : ::String, "ErrorMessage"

    # The time, in milliseconds since the epoch, when the deployment status
    # was updated.
    member updated_at : ::String, "UpdatedAt"

    define_shape_methods
  end

  class GetDeviceDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device definition.
    member device_definition_id : ::String, "DeviceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceDefinitionId"}

    define_shape_methods
  end

  class GetDeviceDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetDeviceDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device definition.
    member device_definition_id : ::String, "DeviceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceDefinitionId"}

    # **Required.**
    # The ID of the device definition version. This value maps to the
    # ''Version'' property of the corresponding ''VersionInformation''
    # object, which is returned by ''ListDeviceDefinitionVersions''
    # requests. If the version is the last one that was associated with a
    # device definition, the value also maps to the ''LatestVersion''
    # property of the corresponding ''DefinitionInformation'' object.
    member device_definition_version_id : ::String, "DeviceDefinitionVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceDefinitionVersionId"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class GetDeviceDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the device definition version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the device definition
    # version was created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # Information about the device definition version.
    member definition : AWS::Greengrass::DeviceDefinitionVersion, "Definition"

    # The ID of the device definition version.
    member id : ::String, "Id"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # The version of the device definition version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetFunctionDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Lambda function definition.
    member function_definition_id : ::String, "FunctionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionDefinitionId"}

    define_shape_methods
  end

  class GetFunctionDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetFunctionDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Lambda function definition.
    member function_definition_id : ::String, "FunctionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionDefinitionId"}

    # **Required.**
    # The ID of the function definition version. This value maps to the
    # ''Version'' property of the corresponding ''VersionInformation''
    # object, which is returned by ''ListFunctionDefinitionVersions''
    # requests. If the version is the last one that was associated with a
    # function definition, the value also maps to the ''LatestVersion''
    # property of the corresponding ''DefinitionInformation'' object.
    member function_definition_version_id : ::String, "FunctionDefinitionVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionDefinitionVersionId"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class GetFunctionDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the function definition version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the function
    # definition version was created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # Information on the definition.
    member definition : AWS::Greengrass::FunctionDefinitionVersion, "Definition"

    # The ID of the function definition version.
    member id : ::String, "Id"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # The version of the function definition version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetGroupCertificateAuthorityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate authority.
    member certificate_authority_id : ::String, "CertificateAuthorityId", ignore_serialize: true, required: true, http: {location: :label, wire: "CertificateAuthorityId"}

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class GetGroupCertificateAuthorityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the certificate authority for the group.
    member group_certificate_authority_arn : ::String, "GroupCertificateAuthorityArn"

    # The ID of the certificate authority for the group.
    member group_certificate_authority_id : ::String, "GroupCertificateAuthorityId"

    # The PEM encoded certificate for the group.
    member pem_encoded_certificate : ::String, "PemEncodedCertificate"

    define_shape_methods
  end

  class GetGroupCertificateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class GetGroupCertificateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of time remaining before the certificate authority expires,
    # in milliseconds.
    member certificate_authority_expiry_in_milliseconds : ::String, "CertificateAuthorityExpiryInMilliseconds"

    # The amount of time remaining before the certificate expires, in
    # milliseconds.
    member certificate_expiry_in_milliseconds : ::String, "CertificateExpiryInMilliseconds"

    # The ID of the group certificate configuration.
    member group_id : ::String, "GroupId"

    define_shape_methods
  end

  class GetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class GetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetGroupVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    # **Required.**
    # The ID of the group version. This value maps to the ''Version''
    # property of the corresponding ''VersionInformation'' object, which is
    # returned by ''ListGroupVersions'' requests. If the version is the last
    # one that was associated with a group, the value also maps to the
    # ''LatestVersion'' property of the corresponding ''GroupInformation''
    # object.
    member group_version_id : ::String, "GroupVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupVersionId"}

    define_shape_methods
  end

  class GetGroupVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the group version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the group version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # Information about the group version definition.
    member definition : AWS::Greengrass::GroupVersion, "Definition"

    # The ID of the group that the version is associated with.
    member id : ::String, "Id"

    # The ID of the group version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetLoggerDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the logger definition.
    member logger_definition_id : ::String, "LoggerDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "LoggerDefinitionId"}

    define_shape_methods
  end

  class GetLoggerDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetLoggerDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the logger definition.
    member logger_definition_id : ::String, "LoggerDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "LoggerDefinitionId"}

    # **Required.**
    # The ID of the logger definition version. This value maps to the
    # ''Version'' property of the corresponding ''VersionInformation''
    # object, which is returned by ''ListLoggerDefinitionVersions''
    # requests. If the version is the last one that was associated with a
    # logger definition, the value also maps to the ''LatestVersion''
    # property of the corresponding ''DefinitionInformation'' object.
    member logger_definition_version_id : ::String, "LoggerDefinitionVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "LoggerDefinitionVersionId"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class GetLoggerDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the logger definition version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the logger definition
    # version was created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # Information about the logger definition version.
    member definition : AWS::Greengrass::LoggerDefinitionVersion, "Definition"

    # The ID of the logger definition version.
    member id : ::String, "Id"

    # The version of the logger definition version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetResourceDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource definition.
    member resource_definition_id : ::String, "ResourceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceDefinitionId"}

    define_shape_methods
  end

  class GetResourceDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetResourceDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource definition.
    member resource_definition_id : ::String, "ResourceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceDefinitionId"}

    # **Required.**
    # The ID of the resource definition version. This value maps to the
    # ''Version'' property of the corresponding ''VersionInformation''
    # object, which is returned by ''ListResourceDefinitionVersions''
    # requests. If the version is the last one that was associated with a
    # resource definition, the value also maps to the ''LatestVersion''
    # property of the corresponding ''DefinitionInformation'' object.
    member resource_definition_version_id : ::String, "ResourceDefinitionVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceDefinitionVersionId"}

    define_shape_methods
  end

  class GetResourceDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Arn of the resource definition version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the resource
    # definition version was created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # Information about the definition.
    member definition : AWS::Greengrass::ResourceDefinitionVersion, "Definition"

    # The ID of the resource definition version.
    member id : ::String, "Id"

    # The version of the resource definition version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetServiceRoleForAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetServiceRoleForAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the service role was associated with the account.
    member associated_at : ::String, "AssociatedAt"

    # The ARN of the role which is associated with the account.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class GetSubscriptionDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the subscription definition.
    member subscription_definition_id : ::String, "SubscriptionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscriptionDefinitionId"}

    define_shape_methods
  end

  class GetSubscriptionDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the definition.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the definition was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the definition.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the definition was
    # last updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the definition.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the definition.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the definition.
    member name : ::String, "Name"

    # Tag(s) attached to the resource arn.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class GetSubscriptionDefinitionVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The ID of the subscription definition.
    member subscription_definition_id : ::String, "SubscriptionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscriptionDefinitionId"}

    # **Required.**
    # The ID of the subscription definition version. This value maps to the
    # ''Version'' property of the corresponding ''VersionInformation''
    # object, which is returned by ''ListSubscriptionDefinitionVersions''
    # requests. If the version is the last one that was associated with a
    # subscription definition, the value also maps to the ''LatestVersion''
    # property of the corresponding ''DefinitionInformation'' object.
    member subscription_definition_version_id : ::String, "SubscriptionDefinitionVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscriptionDefinitionVersionId"}

    define_shape_methods
  end

  class GetSubscriptionDefinitionVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the subscription definition version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the subscription
    # definition version was created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # Information about the subscription definition version.
    member definition : AWS::Greengrass::SubscriptionDefinitionVersion, "Definition"

    # The ID of the subscription definition version.
    member id : ::String, "Id"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # The version of the subscription definition version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetThingRuntimeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The thing name.
    member thing_name : ::String, "ThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "ThingName"}

    define_shape_methods
  end

  class GetThingRuntimeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Runtime configuration for a thing.
    member runtime_configuration : AWS::Greengrass::RuntimeConfiguration, "RuntimeConfiguration"

    define_shape_methods
  end

  # Information about a certificate authority for a group.
  class GroupCertificateAuthorityProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the certificate authority for the group.
    member group_certificate_authority_arn : ::String, "GroupCertificateAuthorityArn"

    # The ID of the certificate authority for the group.
    member group_certificate_authority_id : ::String, "GroupCertificateAuthorityId"

    define_shape_methods
  end

  # Information about a group.
  class GroupInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the group.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the group was created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the group.
    member id : ::String, "Id"

    # The time, in milliseconds since the epoch, when the group was last
    # updated.
    member last_updated_timestamp : ::String, "LastUpdatedTimestamp"

    # The ID of the latest version associated with the group.
    member latest_version : ::String, "LatestVersion"

    # The ARN of the latest version associated with the group.
    member latest_version_arn : ::String, "LatestVersionArn"

    # The name of the group.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Group owner related settings for local resources.
  class GroupOwnerSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If true, AWS IoT Greengrass automatically adds the specified Linux OS
    # group owner of the resource to the Lambda process privileges. Thus the
    # Lambda process will have the file access permissions of the added
    # Linux group.
    member auto_add_group_owner : ::Bool, "AutoAddGroupOwner"

    # The name of the Linux OS group whose privileges will be added to the
    # Lambda process. This field is optional.
    member group_owner : ::String, "GroupOwner"

    define_shape_methods
  end

  # Information about a group version.
  class GroupVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the connector definition version for this group.
    member connector_definition_version_arn : ::String, "ConnectorDefinitionVersionArn"

    # The ARN of the core definition version for this group.
    member core_definition_version_arn : ::String, "CoreDefinitionVersionArn"

    # The ARN of the device definition version for this group.
    member device_definition_version_arn : ::String, "DeviceDefinitionVersionArn"

    # The ARN of the function definition version for this group.
    member function_definition_version_arn : ::String, "FunctionDefinitionVersionArn"

    # The ARN of the logger definition version for this group.
    member logger_definition_version_arn : ::String, "LoggerDefinitionVersionArn"

    # The ARN of the resource definition version for this group.
    member resource_definition_version_arn : ::String, "ResourceDefinitionVersionArn"

    # The ARN of the subscription definition version for this group.
    member subscription_definition_version_arn : ::String, "SubscriptionDefinitionVersionArn"

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the error.
    member error_details : ::Array(AWS::Greengrass::ErrorDetail), "ErrorDetails"

    # A message containing information about the error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # General error information.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "Message"
  end

  class ListBulkDeploymentDetailedReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the bulk deployment.
    member bulk_deployment_id : ::String, "BulkDeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "BulkDeploymentId"}

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListBulkDeploymentDetailedReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the individual group deployments in the bulk deployment
    # operation.
    member deployments : ::Array(AWS::Greengrass::BulkDeploymentResult), "Deployments"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBulkDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListBulkDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of bulk deployments.
    member bulk_deployments : ::Array(AWS::Greengrass::BulkDeployment), "BulkDeployments"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectorDefinitionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the connector definition.
    member connector_definition_id : ::String, "ConnectorDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorDefinitionId"}

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListConnectorDefinitionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # Information about a version.
    member versions : ::Array(AWS::Greengrass::VersionInformation), "Versions"

    define_shape_methods
  end

  class ListConnectorDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListConnectorDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a definition.
    member definitions : ::Array(AWS::Greengrass::DefinitionInformation), "Definitions"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCoreDefinitionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core definition.
    member core_definition_id : ::String, "CoreDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreDefinitionId"}

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListCoreDefinitionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # Information about a version.
    member versions : ::Array(AWS::Greengrass::VersionInformation), "Versions"

    define_shape_methods
  end

  class ListCoreDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListCoreDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a definition.
    member definitions : ::Array(AWS::Greengrass::DefinitionInformation), "Definitions"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of deployments for the requested groups.
    member deployments : ::Array(AWS::Greengrass::Deployment), "Deployments"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDeviceDefinitionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device definition.
    member device_definition_id : ::String, "DeviceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceDefinitionId"}

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListDeviceDefinitionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # Information about a version.
    member versions : ::Array(AWS::Greengrass::VersionInformation), "Versions"

    define_shape_methods
  end

  class ListDeviceDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListDeviceDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a definition.
    member definitions : ::Array(AWS::Greengrass::DefinitionInformation), "Definitions"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFunctionDefinitionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Lambda function definition.
    member function_definition_id : ::String, "FunctionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionDefinitionId"}

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListFunctionDefinitionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # Information about a version.
    member versions : ::Array(AWS::Greengrass::VersionInformation), "Versions"

    define_shape_methods
  end

  class ListFunctionDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListFunctionDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a definition.
    member definitions : ::Array(AWS::Greengrass::DefinitionInformation), "Definitions"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGroupCertificateAuthoritiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class ListGroupCertificateAuthoritiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of certificate authorities associated with the group.
    member group_certificate_authorities : ::Array(AWS::Greengrass::GroupCertificateAuthorityProperties), "GroupCertificateAuthorities"

    define_shape_methods
  end

  class ListGroupVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListGroupVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # Information about a version.
    member versions : ::Array(AWS::Greengrass::VersionInformation), "Versions"

    define_shape_methods
  end

  class ListGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a group.
    member groups : ::Array(AWS::Greengrass::GroupInformation), "Groups"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLoggerDefinitionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the logger definition.
    member logger_definition_id : ::String, "LoggerDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "LoggerDefinitionId"}

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListLoggerDefinitionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # Information about a version.
    member versions : ::Array(AWS::Greengrass::VersionInformation), "Versions"

    define_shape_methods
  end

  class ListLoggerDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListLoggerDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a definition.
    member definitions : ::Array(AWS::Greengrass::DefinitionInformation), "Definitions"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceDefinitionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The ID of the resource definition.
    member resource_definition_id : ::String, "ResourceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceDefinitionId"}

    define_shape_methods
  end

  class ListResourceDefinitionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # Information about a version.
    member versions : ::Array(AWS::Greengrass::VersionInformation), "Versions"

    define_shape_methods
  end

  class ListResourceDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListResourceDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a definition.
    member definitions : ::Array(AWS::Greengrass::DefinitionInformation), "Definitions"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSubscriptionDefinitionVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The ID of the subscription definition.
    member subscription_definition_id : ::String, "SubscriptionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscriptionDefinitionId"}

    define_shape_methods
  end

  class ListSubscriptionDefinitionVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    # Information about a version.
    member versions : ::Array(AWS::Greengrass::VersionInformation), "Versions"

    define_shape_methods
  end

  class ListSubscriptionDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be returned per request.
    member max_results : ::String, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListSubscriptionDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a definition.
    member definitions : ::Array(AWS::Greengrass::DefinitionInformation), "Definitions"

    # The token for the next set of results, or ''null'' if there are no
    # additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Attributes that define a local device resource.
  class LocalDeviceResourceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Group/owner related settings for local resources.
    member group_owner_setting : AWS::Greengrass::GroupOwnerSetting, "GroupOwnerSetting"

    # The local absolute path of the device resource. The source path for a
    # device resource can refer only to a character device or block device
    # under ''/dev''.
    member source_path : ::String, "SourcePath"

    define_shape_methods
  end

  # Attributes that define a local volume resource.
  class LocalVolumeResourceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The absolute local path of the resource inside the Lambda environment.
    member destination_path : ::String, "DestinationPath"

    # Allows you to configure additional group privileges for the Lambda
    # process. This field is optional.
    member group_owner_setting : AWS::Greengrass::GroupOwnerSetting, "GroupOwnerSetting"

    # The local absolute path of the volume resource on the host. The source
    # path for a volume resource type cannot start with ''/sys''.
    member source_path : ::String, "SourcePath"

    define_shape_methods
  end

  # Information about a logger
  class Logger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The component that will be subject to logging.
    member component : (AWS::Greengrass::LoggerComponent | ::String), "Component", converter: AWS::Greengrass::Converters::LoggerComponent, required: true

    # **Required.**
    # A descriptive or arbitrary ID for the logger. This value must be
    # unique within the logger definition version. Max length is 128
    # characters with pattern ''[a-zA-Z0-9:_-]+''.
    member id : ::String, "Id", required: true

    # **Required.**
    # The level of the logs.
    member level : (AWS::Greengrass::LoggerLevel | ::String), "Level", converter: AWS::Greengrass::Converters::LoggerLevel, required: true

    # The amount of file space, in KB, to use if the local file system is
    # used for logging purposes.
    member space : ::Int32, "Space"

    # **Required.**
    # The type of log output which will be used.
    member type_ : (AWS::Greengrass::LoggerType | ::String), "Type", converter: AWS::Greengrass::Converters::LoggerType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Greengrass::LoggerComponent, LoggerComponent,
    {GreengrassSystem, "GreengrassSystem", ""},
    {Lambda, "Lambda", ""},
  )

  # Information about a logger definition version.
  class LoggerDefinitionVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of loggers.
    member loggers : ::Array(AWS::Greengrass::Logger), "Loggers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Greengrass::LoggerLevel, LoggerLevel,
    {Debug, "DEBUG", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
    {Error, "ERROR", ""},
    {Fatal, "FATAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Greengrass::LoggerType, LoggerType,
    {FileSystem, "FileSystem", ""},
    {AwsCloudWatch, "AWSCloudWatch", ""},
  )

  # The type of permission a function has to access a resource.
  ::AWS::Core.define_aws_enum(::AWS::Greengrass::Permission, Permission,
    {Ro, "ro", ""},
    {Rw, "rw", ""},
  )

  # Information needed to reset deployments.
  class ResetDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # If true, performs a best-effort only core reset.
    member force : ::Bool, "Force"

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class ResetDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the deployment.
    member deployment_arn : ::String, "DeploymentArn"

    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId"

    define_shape_methods
  end

  # Information about a resource.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ID, used to refer to a resource in the Lambda function
    # configuration. Max length is 128 characters with pattern
    # ''[a-zA-Z0-9:_-]+''. This must be unique within a Greengrass group.
    member id : ::String, "Id", required: true

    # **Required.**
    # The descriptive resource name, which is displayed on the AWS IoT
    # Greengrass console. Max length 128 characters with pattern
    # ''[a-zA-Z0-9:_-]+''. This must be unique within a Greengrass group.
    member name : ::String, "Name", required: true

    # **Required.**
    # A container of data for all resource types.
    member resource_data_container : AWS::Greengrass::ResourceDataContainer, "ResourceDataContainer", required: true

    define_shape_methods
  end

  # A policy used by the function to access a resource.
  class ResourceAccessPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The permissions that the Lambda function has to the resource. Can be
    # one of ''rw'' (read/write) or ''ro'' (read-only).
    member permission : (AWS::Greengrass::Permission | ::String), "Permission", converter: AWS::Greengrass::Converters::Permission

    # **Required.**
    # The ID of the resource. (This ID is assigned to the resource when you
    # create the resource definiton.)
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  # A container for resource data. The container takes only one of the
  # following supported resource data types: ''LocalDeviceResourceData'',
  # ''LocalVolumeResourceData'',
  # ''SageMakerMachineLearningModelResourceData'',
  # ''S3MachineLearningModelResourceData'',
  # ''SecretsManagerSecretResourceData''.
  class ResourceDataContainer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Attributes that define the local device resource.
    member local_device_resource_data : AWS::Greengrass::LocalDeviceResourceData, "LocalDeviceResourceData"

    # Attributes that define the local volume resource.
    member local_volume_resource_data : AWS::Greengrass::LocalVolumeResourceData, "LocalVolumeResourceData"

    # Attributes that define an Amazon S3 machine learning resource.
    member s3_machine_learning_model_resource_data : AWS::Greengrass::S3MachineLearningModelResourceData, "S3MachineLearningModelResourceData"

    # Attributes that define an Amazon SageMaker machine learning resource.
    member sage_maker_machine_learning_model_resource_data : AWS::Greengrass::SageMakerMachineLearningModelResourceData, "SageMakerMachineLearningModelResourceData"

    # Attributes that define a secret resource, which references a secret
    # from AWS Secrets Manager.
    member secrets_manager_secret_resource_data : AWS::Greengrass::SecretsManagerSecretResourceData, "SecretsManagerSecretResourceData"

    define_shape_methods
  end

  # Information about a resource definition version.
  class ResourceDefinitionVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of resources.
    member resources : ::Array(AWS::Greengrass::Resource), "Resources"

    define_shape_methods
  end

  # The owner setting for downloaded machine learning resources.
  class ResourceDownloadOwnerSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The group owner of the resource. This is the name of an existing Linux
    # OS group on the system or a GID. The group's permissions are added to
    # the Lambda process.
    member group_owner : ::String, "GroupOwner", required: true

    # **Required.**
    # The permissions that the group owner has to the resource. Valid values
    # are ''rw'' (read/write) or ''ro'' (read-only).
    member group_permission : (AWS::Greengrass::Permission | ::String), "GroupPermission", converter: AWS::Greengrass::Converters::Permission, required: true

    define_shape_methods
  end

  # Runtime configuration for a thing.
  class RuntimeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration for telemetry service.
    member telemetry_configuration : AWS::Greengrass::TelemetryConfiguration, "TelemetryConfiguration"

    define_shape_methods
  end

  # Attributes that define an Amazon S3 machine learning resource.
  class S3MachineLearningModelResourceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The absolute local path of the resource inside the Lambda environment.
    member destination_path : ::String, "DestinationPath"

    member owner_setting : AWS::Greengrass::ResourceDownloadOwnerSetting, "OwnerSetting"

    # The URI of the source model in an S3 bucket. The model package must be
    # in tar.gz or .zip format.
    member s3_uri : ::String, "S3Uri"

    define_shape_methods
  end

  # Attributes that define an Amazon SageMaker machine learning resource.
  class SageMakerMachineLearningModelResourceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The absolute local path of the resource inside the Lambda environment.
    member destination_path : ::String, "DestinationPath"

    member owner_setting : AWS::Greengrass::ResourceDownloadOwnerSetting, "OwnerSetting"

    # The ARN of the Amazon SageMaker training job that represents the
    # source model.
    member sage_maker_job_arn : ::String, "SageMakerJobArn"

    define_shape_methods
  end

  # Attributes that define a secret resource, which references a secret from
  # AWS Secrets Manager. AWS IoT Greengrass stores a local, encrypted copy
  # of the secret on the Greengrass core, where it can be securely accessed
  # by connectors and Lambda functions.
  class SecretsManagerSecretResourceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the Secrets Manager secret to make available on the core.
    # The value of the secret's latest version (represented by the
    # ''AWSCURRENT'' staging label) is included by default.
    member arn : ::String, "ARN"

    # Optional. The staging labels whose values you want to make available
    # on the core, in addition to ''AWSCURRENT''.
    member additional_staging_labels_to_download : ::Array(::String), "AdditionalStagingLabelsToDownload"

    define_shape_methods
  end

  # The piece of software on the Greengrass core that will be updated.
  ::AWS::Core.define_aws_enum(::AWS::Greengrass::SoftwareToUpdate, SoftwareToUpdate,
    {Core, "core", ""},
    {OtaAgent, "ota_agent", ""},
  )

  class StartBulkDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A client token used to correlate requests and responses.
    member amzn_client_token : ::String, "AmznClientToken", ignore_serialize: true, http: {location: :header, wire: "X-Amzn-Client-Token"}

    # **Required.**
    # The ARN of the execution role to associate with the bulk deployment
    # operation. This IAM role must allow the
    # ''greengrass:CreateDeployment'' action for all group versions that are
    # listed in the input file. This IAM role must have access to the S3
    # bucket containing the input file.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # **Required.**
    # The URI of the input file contained in the S3 bucket. The execution
    # role must have ''getObject'' permissions on this bucket to access the
    # input file. The input file is a JSON-serialized, line delimited file
    # with UTF-8 encoding that provides a list of group and version IDs and
    # the deployment type. This file must be less than 100 MB. Currently,
    # AWS IoT Greengrass supports only ''NewDeployment'' deployment types.
    member input_file_uri : ::String, "InputFileUri", required: true

    # Tag(s) to add to the new resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class StartBulkDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the bulk deployment.
    member bulk_deployment_arn : ::String, "BulkDeploymentArn"

    # The ID of the bulk deployment.
    member bulk_deployment_id : ::String, "BulkDeploymentId"

    define_shape_methods
  end

  class StopBulkDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the bulk deployment.
    member bulk_deployment_id : ::String, "BulkDeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "BulkDeploymentId"}

    define_shape_methods
  end

  class StopBulkDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a subscription.
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A descriptive or arbitrary ID for the subscription. This value must be
    # unique within the subscription definition version. Max length is 128
    # characters with pattern ''[a-zA-Z0-9:_-]+''.
    member id : ::String, "Id", required: true

    # **Required.**
    # The source of the subscription. Can be a thing ARN, a Lambda function
    # ARN, a connector ARN, 'cloud' (which represents the AWS IoT cloud), or
    # 'GGShadowService'.
    member source : ::String, "Source", required: true

    # **Required.**
    # The MQTT topic used to route the message.
    member subject : ::String, "Subject", required: true

    # **Required.**
    # Where the message is sent to. Can be a thing ARN, a Lambda function
    # ARN, a connector ARN, 'cloud' (which represents the AWS IoT cloud), or
    # 'GGShadowService'.
    member target : ::String, "Target", required: true

    define_shape_methods
  end

  # Information about a subscription definition version.
  class SubscriptionDefinitionVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of subscriptions.
    member subscriptions : ::Array(AWS::Greengrass::Subscription), "Subscriptions"

    define_shape_methods
  end

  # A map of the key-value pairs for the resource tag.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Greengrass::Telemetry, Telemetry,
    {On, "On", ""},
    {Off, "Off", ""},
  )

  # Configuration settings for running telemetry.
  class TelemetryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Synchronization status of the device reported configuration with the
    # desired configuration.
    member configuration_sync_status : (AWS::Greengrass::ConfigurationSyncStatus | ::String), "ConfigurationSyncStatus", converter: AWS::Greengrass::Converters::ConfigurationSyncStatus

    # **Required.**
    # Configure telemetry to be on or off.
    member telemetry : (AWS::Greengrass::Telemetry | ::String), "Telemetry", converter: AWS::Greengrass::Converters::Telemetry, required: true

    define_shape_methods
  end

  # Configuration settings for running telemetry.
  class TelemetryConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configure telemetry to be on or off.
    member telemetry : (AWS::Greengrass::Telemetry | ::String), "Telemetry", converter: AWS::Greengrass::Converters::Telemetry, required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # An array of tag keys to delete
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # The minimum level of log statements that should be logged by the OTA
  # Agent during an update.
  ::AWS::Core.define_aws_enum(::AWS::Greengrass::UpdateAgentLogLevel, UpdateAgentLogLevel,
    {None, "NONE", ""},
    {Trace, "TRACE", ""},
    {Debug, "DEBUG", ""},
    {Verbose, "VERBOSE", ""},
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
    {Error, "ERROR", ""},
    {Fatal, "FATAL", ""},
  )

  # Connectivity information.
  class UpdateConnectivityInfoRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of connectivity info.
    member connectivity_info : ::Array(AWS::Greengrass::ConnectivityInfo), "ConnectivityInfo"

    # **Required.**
    # The thing name.
    member thing_name : ::String, "ThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "ThingName"}

    define_shape_methods
  end

  class UpdateConnectivityInfoResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message about the connectivity info update request.
    member message : ::String, "message"

    # The new version of the connectivity info.
    member version : ::String, "Version"

    define_shape_methods
  end

  class UpdateConnectorDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the connector definition.
    member connector_definition_id : ::String, "ConnectorDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectorDefinitionId"}

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateConnectorDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCoreDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the core definition.
    member core_definition_id : ::String, "CoreDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CoreDefinitionId"}

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateCoreDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDeviceDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the device definition.
    member device_definition_id : ::String, "DeviceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeviceDefinitionId"}

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateDeviceDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFunctionDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Lambda function definition.
    member function_definition_id : ::String, "FunctionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "FunctionDefinitionId"}

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateFunctionDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateGroupCertificateConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time remaining before the certificate expires, in
    # milliseconds.
    member certificate_expiry_in_milliseconds : ::String, "CertificateExpiryInMilliseconds"

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    define_shape_methods
  end

  class UpdateGroupCertificateConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The amount of time remaining before the certificate authority expires,
    # in milliseconds.
    member certificate_authority_expiry_in_milliseconds : ::String, "CertificateAuthorityExpiryInMilliseconds"

    # The amount of time remaining before the certificate expires, in
    # milliseconds.
    member certificate_expiry_in_milliseconds : ::String, "CertificateExpiryInMilliseconds"

    # The ID of the group certificate configuration.
    member group_id : ::String, "GroupId"

    define_shape_methods
  end

  class UpdateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Greengrass group.
    member group_id : ::String, "GroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "GroupId"}

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLoggerDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the logger definition.
    member logger_definition_id : ::String, "LoggerDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "LoggerDefinitionId"}

    # The name of the definition.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateLoggerDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResourceDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the definition.
    member name : ::String, "Name"

    # **Required.**
    # The ID of the resource definition.
    member resource_definition_id : ::String, "ResourceDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceDefinitionId"}

    define_shape_methods
  end

  class UpdateResourceDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateSubscriptionDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the definition.
    member name : ::String, "Name"

    # **Required.**
    # The ID of the subscription definition.
    member subscription_definition_id : ::String, "SubscriptionDefinitionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SubscriptionDefinitionId"}

    define_shape_methods
  end

  class UpdateSubscriptionDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The architecture of the cores which are the targets of an update.
  ::AWS::Core.define_aws_enum(::AWS::Greengrass::UpdateTargetsArchitecture, UpdateTargetsArchitecture,
    {Armv6l, "armv6l", ""},
    {Armv7l, "armv7l", ""},
    {X8664, "x86_64", ""},
    {Aarch64, "aarch64", ""},
  )

  # The operating system of the cores which are the targets of an update.
  ::AWS::Core.define_aws_enum(::AWS::Greengrass::UpdateTargetsOperatingSystem, UpdateTargetsOperatingSystem,
    {Ubuntu, "ubuntu", ""},
    {Raspbian, "raspbian", ""},
    {AmazonLinux, "amazon_linux", ""},
    {Openwrt, "openwrt", ""},
  )

  class UpdateThingRuntimeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for telemetry service.
    member telemetry_configuration : AWS::Greengrass::TelemetryConfigurationUpdate, "TelemetryConfiguration"

    # **Required.**
    # The thing name.
    member thing_name : ::String, "ThingName", ignore_serialize: true, required: true, http: {location: :label, wire: "ThingName"}

    define_shape_methods
  end

  class UpdateThingRuntimeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a version.
  class VersionInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the version.
    member arn : ::String, "Arn"

    # The time, in milliseconds since the epoch, when the version was
    # created.
    member creation_timestamp : ::String, "CreationTimestamp"

    # The ID of the parent definition that the version is associated with.
    member id : ::String, "Id"

    # The ID of the version.
    member version : ::String, "Version"

    define_shape_methods
  end
end
