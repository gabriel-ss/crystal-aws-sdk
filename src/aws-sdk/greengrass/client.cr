require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Greengrass
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("greengrass", config, sdk_id: "Greengrass")
    end

    # Associates a role with a group. Your Greengrass core will use the role
    # to access AWS cloud services. The role's permissions should allow
    # Greengrass core Lambda functions to perform actions against the cloud.
    rest_operation associate_role_to_group, "AssociateRoleToGroup", ::AWS::Greengrass::AssociateRoleToGroupRequest, ::AWS::Greengrass::AssociateRoleToGroupResponse, "PUT", "/greengrass/groups/{GroupId}/role", path_shape: "AssociateRoleToGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Associates a role with your account. AWS IoT Greengrass will use the
    # role to access your Lambda functions and AWS IoT resources. This is
    # necessary for deployments to succeed. The role must have at least
    # minimum permissions in the policy
    # ''AWSGreengrassResourceAccessRolePolicy''.
    rest_operation associate_service_role_to_account, "AssociateServiceRoleToAccount", ::AWS::Greengrass::AssociateServiceRoleToAccountRequest, ::AWS::Greengrass::AssociateServiceRoleToAccountResponse, "PUT", "/greengrass/servicerole",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Creates a connector definition. You may provide the initial version of
    # the connector definition now or use
    # ''CreateConnectorDefinitionVersion'' at a later time.
    rest_operation create_connector_definition, "CreateConnectorDefinition", ::AWS::Greengrass::CreateConnectorDefinitionRequest, ::AWS::Greengrass::CreateConnectorDefinitionResponse, "POST", "/greengrass/definition/connectors",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a version of a connector definition which has already been
    # defined.
    rest_operation create_connector_definition_version, "CreateConnectorDefinitionVersion", ::AWS::Greengrass::CreateConnectorDefinitionVersionRequest, ::AWS::Greengrass::CreateConnectorDefinitionVersionResponse, "POST", "/greengrass/definition/connectors/{ConnectorDefinitionId}/versions", path_shape: "CreateConnectorDefinitionVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a core definition. You may provide the initial version of the
    # core definition now or use ''CreateCoreDefinitionVersion'' at a later
    # time. Greengrass groups must each contain exactly one Greengrass core.
    rest_operation create_core_definition, "CreateCoreDefinition", ::AWS::Greengrass::CreateCoreDefinitionRequest, ::AWS::Greengrass::CreateCoreDefinitionResponse, "POST", "/greengrass/definition/cores",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a version of a core definition that has already been defined.
    # Greengrass groups must each contain exactly one Greengrass core.
    rest_operation create_core_definition_version, "CreateCoreDefinitionVersion", ::AWS::Greengrass::CreateCoreDefinitionVersionRequest, ::AWS::Greengrass::CreateCoreDefinitionVersionResponse, "POST", "/greengrass/definition/cores/{CoreDefinitionId}/versions", path_shape: "CreateCoreDefinitionVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a deployment. ''CreateDeployment'' requests are idempotent
    # with respect to the ''X-Amzn-Client-Token'' token and the request
    # parameters.
    rest_operation create_deployment, "CreateDeployment", ::AWS::Greengrass::CreateDeploymentRequest, ::AWS::Greengrass::CreateDeploymentResponse, "POST", "/greengrass/groups/{GroupId}/deployments", path_shape: "CreateDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a device definition. You may provide the initial version of
    # the device definition now or use ''CreateDeviceDefinitionVersion'' at
    # a later time.
    rest_operation create_device_definition, "CreateDeviceDefinition", ::AWS::Greengrass::CreateDeviceDefinitionRequest, ::AWS::Greengrass::CreateDeviceDefinitionResponse, "POST", "/greengrass/definition/devices",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a version of a device definition that has already been
    # defined.
    rest_operation create_device_definition_version, "CreateDeviceDefinitionVersion", ::AWS::Greengrass::CreateDeviceDefinitionVersionRequest, ::AWS::Greengrass::CreateDeviceDefinitionVersionResponse, "POST", "/greengrass/definition/devices/{DeviceDefinitionId}/versions", path_shape: "CreateDeviceDefinitionVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a Lambda function definition which contains a list of Lambda
    # functions and their configurations to be used in a group. You can
    # create an initial version of the definition by providing a list of
    # Lambda functions and their configurations now, or use
    # ''CreateFunctionDefinitionVersion'' later.
    rest_operation create_function_definition, "CreateFunctionDefinition", ::AWS::Greengrass::CreateFunctionDefinitionRequest, ::AWS::Greengrass::CreateFunctionDefinitionResponse, "POST", "/greengrass/definition/functions",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a version of a Lambda function definition that has already
    # been defined.
    rest_operation create_function_definition_version, "CreateFunctionDefinitionVersion", ::AWS::Greengrass::CreateFunctionDefinitionVersionRequest, ::AWS::Greengrass::CreateFunctionDefinitionVersionResponse, "POST", "/greengrass/definition/functions/{FunctionDefinitionId}/versions", path_shape: "CreateFunctionDefinitionVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a group. You may provide the initial version of the group or
    # use ''CreateGroupVersion'' at a later time. Tip: You can use the
    # ''gg_group_setup'' package
    # (https://github.com/awslabs/aws-greengrass-group-setup) as a library
    # or command-line application to create and deploy Greengrass groups.
    rest_operation create_group, "CreateGroup", ::AWS::Greengrass::CreateGroupRequest, ::AWS::Greengrass::CreateGroupResponse, "POST", "/greengrass/groups",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a CA for the group. If a CA already exists, it will rotate the
    # existing CA.
    rest_operation create_group_certificate_authority, "CreateGroupCertificateAuthority", ::AWS::Greengrass::CreateGroupCertificateAuthorityRequest, ::AWS::Greengrass::CreateGroupCertificateAuthorityResponse, "POST", "/greengrass/groups/{GroupId}/certificateauthorities", path_shape: "CreateGroupCertificateAuthorityRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Creates a version of a group which has already been defined.
    rest_operation create_group_version, "CreateGroupVersion", ::AWS::Greengrass::CreateGroupVersionRequest, ::AWS::Greengrass::CreateGroupVersionResponse, "POST", "/greengrass/groups/{GroupId}/versions", path_shape: "CreateGroupVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a logger definition. You may provide the initial version of
    # the logger definition now or use ''CreateLoggerDefinitionVersion'' at
    # a later time.
    rest_operation create_logger_definition, "CreateLoggerDefinition", ::AWS::Greengrass::CreateLoggerDefinitionRequest, ::AWS::Greengrass::CreateLoggerDefinitionResponse, "POST", "/greengrass/definition/loggers",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a version of a logger definition that has already been
    # defined.
    rest_operation create_logger_definition_version, "CreateLoggerDefinitionVersion", ::AWS::Greengrass::CreateLoggerDefinitionVersionRequest, ::AWS::Greengrass::CreateLoggerDefinitionVersionResponse, "POST", "/greengrass/definition/loggers/{LoggerDefinitionId}/versions", path_shape: "CreateLoggerDefinitionVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a resource definition which contains a list of resources to be
    # used in a group. You can create an initial version of the definition
    # by providing a list of resources now, or use
    # ''CreateResourceDefinitionVersion'' later.
    rest_operation create_resource_definition, "CreateResourceDefinition", ::AWS::Greengrass::CreateResourceDefinitionRequest, ::AWS::Greengrass::CreateResourceDefinitionResponse, "POST", "/greengrass/definition/resources",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a version of a resource definition that has already been
    # defined.
    rest_operation create_resource_definition_version, "CreateResourceDefinitionVersion", ::AWS::Greengrass::CreateResourceDefinitionVersionRequest, ::AWS::Greengrass::CreateResourceDefinitionVersionResponse, "POST", "/greengrass/definition/resources/{ResourceDefinitionId}/versions", path_shape: "CreateResourceDefinitionVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a software update for a core or group of cores (specified as
    # an IoT thing group.) Use this to update the OTA Agent as well as the
    # Greengrass core software. It makes use of the IoT Jobs feature which
    # provides additional commands to manage a Greengrass core software
    # update job.
    rest_operation create_software_update_job, "CreateSoftwareUpdateJob", ::AWS::Greengrass::CreateSoftwareUpdateJobRequest, ::AWS::Greengrass::CreateSoftwareUpdateJobResponse, "POST", "/greengrass/updates",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Creates a subscription definition. You may provide the initial version
    # of the subscription definition now or use
    # ''CreateSubscriptionDefinitionVersion'' at a later time.
    rest_operation create_subscription_definition, "CreateSubscriptionDefinition", ::AWS::Greengrass::CreateSubscriptionDefinitionRequest, ::AWS::Greengrass::CreateSubscriptionDefinitionResponse, "POST", "/greengrass/definition/subscriptions",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Creates a version of a subscription definition which has already been
    # defined.
    rest_operation create_subscription_definition_version, "CreateSubscriptionDefinitionVersion", ::AWS::Greengrass::CreateSubscriptionDefinitionVersionRequest, ::AWS::Greengrass::CreateSubscriptionDefinitionVersionResponse, "POST", "/greengrass/definition/subscriptions/{SubscriptionDefinitionId}/versions", path_shape: "CreateSubscriptionDefinitionVersionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Deletes a connector definition.
    rest_operation delete_connector_definition, "DeleteConnectorDefinition", ::AWS::Greengrass::DeleteConnectorDefinitionRequest, ::AWS::Greengrass::DeleteConnectorDefinitionResponse, "DELETE", "/greengrass/definition/connectors/{ConnectorDefinitionId}", path_shape: "DeleteConnectorDefinitionRequest",
      errors: [BadRequestException]

    # Deletes a core definition.
    rest_operation delete_core_definition, "DeleteCoreDefinition", ::AWS::Greengrass::DeleteCoreDefinitionRequest, ::AWS::Greengrass::DeleteCoreDefinitionResponse, "DELETE", "/greengrass/definition/cores/{CoreDefinitionId}", path_shape: "DeleteCoreDefinitionRequest",
      errors: [BadRequestException]

    # Deletes a device definition.
    rest_operation delete_device_definition, "DeleteDeviceDefinition", ::AWS::Greengrass::DeleteDeviceDefinitionRequest, ::AWS::Greengrass::DeleteDeviceDefinitionResponse, "DELETE", "/greengrass/definition/devices/{DeviceDefinitionId}", path_shape: "DeleteDeviceDefinitionRequest",
      errors: [BadRequestException]

    # Deletes a Lambda function definition.
    rest_operation delete_function_definition, "DeleteFunctionDefinition", ::AWS::Greengrass::DeleteFunctionDefinitionRequest, ::AWS::Greengrass::DeleteFunctionDefinitionResponse, "DELETE", "/greengrass/definition/functions/{FunctionDefinitionId}", path_shape: "DeleteFunctionDefinitionRequest",
      errors: [BadRequestException]

    # Deletes a group.
    rest_operation delete_group, "DeleteGroup", ::AWS::Greengrass::DeleteGroupRequest, ::AWS::Greengrass::DeleteGroupResponse, "DELETE", "/greengrass/groups/{GroupId}", path_shape: "DeleteGroupRequest",
      errors: [BadRequestException]

    # Deletes a logger definition.
    rest_operation delete_logger_definition, "DeleteLoggerDefinition", ::AWS::Greengrass::DeleteLoggerDefinitionRequest, ::AWS::Greengrass::DeleteLoggerDefinitionResponse, "DELETE", "/greengrass/definition/loggers/{LoggerDefinitionId}", path_shape: "DeleteLoggerDefinitionRequest",
      errors: [BadRequestException]

    # Deletes a resource definition.
    rest_operation delete_resource_definition, "DeleteResourceDefinition", ::AWS::Greengrass::DeleteResourceDefinitionRequest, ::AWS::Greengrass::DeleteResourceDefinitionResponse, "DELETE", "/greengrass/definition/resources/{ResourceDefinitionId}", path_shape: "DeleteResourceDefinitionRequest",
      errors: [BadRequestException]

    # Deletes a subscription definition.
    rest_operation delete_subscription_definition, "DeleteSubscriptionDefinition", ::AWS::Greengrass::DeleteSubscriptionDefinitionRequest, ::AWS::Greengrass::DeleteSubscriptionDefinitionResponse, "DELETE", "/greengrass/definition/subscriptions/{SubscriptionDefinitionId}", path_shape: "DeleteSubscriptionDefinitionRequest",
      errors: [BadRequestException]

    # Disassociates the role from a group.
    rest_operation disassociate_role_from_group, "DisassociateRoleFromGroup", ::AWS::Greengrass::DisassociateRoleFromGroupRequest, ::AWS::Greengrass::DisassociateRoleFromGroupResponse, "DELETE", "/greengrass/groups/{GroupId}/role", path_shape: "DisassociateRoleFromGroupRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Disassociates the service role from your account. Without a service
    # role, deployments will not work.
    rest_operation disassociate_service_role_from_account, "DisassociateServiceRoleFromAccount", ::AWS::Greengrass::DisassociateServiceRoleFromAccountRequest, ::AWS::Greengrass::DisassociateServiceRoleFromAccountResponse, "DELETE", "/greengrass/servicerole",
      errors: [InternalServerErrorException]

    # Retrieves the role associated with a particular group.
    rest_operation get_associated_role, "GetAssociatedRole", ::AWS::Greengrass::GetAssociatedRoleRequest, ::AWS::Greengrass::GetAssociatedRoleResponse, "GET", "/greengrass/groups/{GroupId}/role", path_shape: "GetAssociatedRoleRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Returns the status of a bulk deployment.
    rest_operation get_bulk_deployment_status, "GetBulkDeploymentStatus", ::AWS::Greengrass::GetBulkDeploymentStatusRequest, ::AWS::Greengrass::GetBulkDeploymentStatusResponse, "GET", "/greengrass/bulk/deployments/{BulkDeploymentId}/status", path_shape: "GetBulkDeploymentStatusRequest",
      errors: [BadRequestException]

    # Retrieves the connectivity information for a core.
    rest_operation get_connectivity_info, "GetConnectivityInfo", ::AWS::Greengrass::GetConnectivityInfoRequest, ::AWS::Greengrass::GetConnectivityInfoResponse, "GET", "/greengrass/things/{ThingName}/connectivityInfo", path_shape: "GetConnectivityInfoRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves information about a connector definition.
    rest_operation get_connector_definition, "GetConnectorDefinition", ::AWS::Greengrass::GetConnectorDefinitionRequest, ::AWS::Greengrass::GetConnectorDefinitionResponse, "GET", "/greengrass/definition/connectors/{ConnectorDefinitionId}", path_shape: "GetConnectorDefinitionRequest",
      errors: [BadRequestException]

    # Retrieves information about a connector definition version, including
    # the connectors that the version contains. Connectors are prebuilt
    # modules that interact with local infrastructure, device protocols,
    # AWS, and other cloud services.
    rest_operation get_connector_definition_version, "GetConnectorDefinitionVersion", ::AWS::Greengrass::GetConnectorDefinitionVersionRequest, ::AWS::Greengrass::GetConnectorDefinitionVersionResponse, "GET", "/greengrass/definition/connectors/{ConnectorDefinitionId}/versions/{ConnectorDefinitionVersionId}", path_shape: "GetConnectorDefinitionVersionRequest",
      errors: [BadRequestException]

    # Retrieves information about a core definition version.
    rest_operation get_core_definition, "GetCoreDefinition", ::AWS::Greengrass::GetCoreDefinitionRequest, ::AWS::Greengrass::GetCoreDefinitionResponse, "GET", "/greengrass/definition/cores/{CoreDefinitionId}", path_shape: "GetCoreDefinitionRequest",
      errors: [BadRequestException]

    # Retrieves information about a core definition version.
    rest_operation get_core_definition_version, "GetCoreDefinitionVersion", ::AWS::Greengrass::GetCoreDefinitionVersionRequest, ::AWS::Greengrass::GetCoreDefinitionVersionResponse, "GET", "/greengrass/definition/cores/{CoreDefinitionId}/versions/{CoreDefinitionVersionId}", path_shape: "GetCoreDefinitionVersionRequest",
      errors: [BadRequestException]

    # Returns the status of a deployment.
    rest_operation get_deployment_status, "GetDeploymentStatus", ::AWS::Greengrass::GetDeploymentStatusRequest, ::AWS::Greengrass::GetDeploymentStatusResponse, "GET", "/greengrass/groups/{GroupId}/deployments/{DeploymentId}/status", path_shape: "GetDeploymentStatusRequest",
      errors: [BadRequestException]

    # Retrieves information about a device definition.
    rest_operation get_device_definition, "GetDeviceDefinition", ::AWS::Greengrass::GetDeviceDefinitionRequest, ::AWS::Greengrass::GetDeviceDefinitionResponse, "GET", "/greengrass/definition/devices/{DeviceDefinitionId}", path_shape: "GetDeviceDefinitionRequest",
      errors: [BadRequestException]

    # Retrieves information about a device definition version.
    rest_operation get_device_definition_version, "GetDeviceDefinitionVersion", ::AWS::Greengrass::GetDeviceDefinitionVersionRequest, ::AWS::Greengrass::GetDeviceDefinitionVersionResponse, "GET", "/greengrass/definition/devices/{DeviceDefinitionId}/versions/{DeviceDefinitionVersionId}", path_shape: "GetDeviceDefinitionVersionRequest",
      errors: [BadRequestException]

    # Retrieves information about a Lambda function definition, including
    # its creation time and latest version.
    rest_operation get_function_definition, "GetFunctionDefinition", ::AWS::Greengrass::GetFunctionDefinitionRequest, ::AWS::Greengrass::GetFunctionDefinitionResponse, "GET", "/greengrass/definition/functions/{FunctionDefinitionId}", path_shape: "GetFunctionDefinitionRequest",
      errors: [BadRequestException]

    # Retrieves information about a Lambda function definition version,
    # including which Lambda functions are included in the version and their
    # configurations.
    rest_operation get_function_definition_version, "GetFunctionDefinitionVersion", ::AWS::Greengrass::GetFunctionDefinitionVersionRequest, ::AWS::Greengrass::GetFunctionDefinitionVersionResponse, "GET", "/greengrass/definition/functions/{FunctionDefinitionId}/versions/{FunctionDefinitionVersionId}", path_shape: "GetFunctionDefinitionVersionRequest",
      errors: [BadRequestException]

    # Retrieves information about a group.
    rest_operation get_group, "GetGroup", ::AWS::Greengrass::GetGroupRequest, ::AWS::Greengrass::GetGroupResponse, "GET", "/greengrass/groups/{GroupId}", path_shape: "GetGroupRequest",
      errors: [BadRequestException]

    # Retreives the CA associated with a group. Returns the public key of
    # the CA.
    rest_operation get_group_certificate_authority, "GetGroupCertificateAuthority", ::AWS::Greengrass::GetGroupCertificateAuthorityRequest, ::AWS::Greengrass::GetGroupCertificateAuthorityResponse, "GET", "/greengrass/groups/{GroupId}/certificateauthorities/{CertificateAuthorityId}", path_shape: "GetGroupCertificateAuthorityRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves the current configuration for the CA used by the group.
    rest_operation get_group_certificate_configuration, "GetGroupCertificateConfiguration", ::AWS::Greengrass::GetGroupCertificateConfigurationRequest, ::AWS::Greengrass::GetGroupCertificateConfigurationResponse, "GET", "/greengrass/groups/{GroupId}/certificateauthorities/configuration/expiry", path_shape: "GetGroupCertificateConfigurationRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves information about a group version.
    rest_operation get_group_version, "GetGroupVersion", ::AWS::Greengrass::GetGroupVersionRequest, ::AWS::Greengrass::GetGroupVersionResponse, "GET", "/greengrass/groups/{GroupId}/versions/{GroupVersionId}", path_shape: "GetGroupVersionRequest",
      errors: [BadRequestException]

    # Retrieves information about a logger definition.
    rest_operation get_logger_definition, "GetLoggerDefinition", ::AWS::Greengrass::GetLoggerDefinitionRequest, ::AWS::Greengrass::GetLoggerDefinitionResponse, "GET", "/greengrass/definition/loggers/{LoggerDefinitionId}", path_shape: "GetLoggerDefinitionRequest",
      errors: [BadRequestException]

    # Retrieves information about a logger definition version.
    rest_operation get_logger_definition_version, "GetLoggerDefinitionVersion", ::AWS::Greengrass::GetLoggerDefinitionVersionRequest, ::AWS::Greengrass::GetLoggerDefinitionVersionResponse, "GET", "/greengrass/definition/loggers/{LoggerDefinitionId}/versions/{LoggerDefinitionVersionId}", path_shape: "GetLoggerDefinitionVersionRequest",
      errors: [BadRequestException]

    # Retrieves information about a resource definition, including its
    # creation time and latest version.
    rest_operation get_resource_definition, "GetResourceDefinition", ::AWS::Greengrass::GetResourceDefinitionRequest, ::AWS::Greengrass::GetResourceDefinitionResponse, "GET", "/greengrass/definition/resources/{ResourceDefinitionId}", path_shape: "GetResourceDefinitionRequest",
      errors: [BadRequestException]

    # Retrieves information about a resource definition version, including
    # which resources are included in the version.
    rest_operation get_resource_definition_version, "GetResourceDefinitionVersion", ::AWS::Greengrass::GetResourceDefinitionVersionRequest, ::AWS::Greengrass::GetResourceDefinitionVersionResponse, "GET", "/greengrass/definition/resources/{ResourceDefinitionId}/versions/{ResourceDefinitionVersionId}", path_shape: "GetResourceDefinitionVersionRequest",
      errors: [BadRequestException]

    # Retrieves the service role that is attached to your account.
    rest_operation get_service_role_for_account, "GetServiceRoleForAccount", ::AWS::Greengrass::GetServiceRoleForAccountRequest, ::AWS::Greengrass::GetServiceRoleForAccountResponse, "GET", "/greengrass/servicerole",
      errors: [InternalServerErrorException]

    # Retrieves information about a subscription definition.
    rest_operation get_subscription_definition, "GetSubscriptionDefinition", ::AWS::Greengrass::GetSubscriptionDefinitionRequest, ::AWS::Greengrass::GetSubscriptionDefinitionResponse, "GET", "/greengrass/definition/subscriptions/{SubscriptionDefinitionId}", path_shape: "GetSubscriptionDefinitionRequest",
      errors: [BadRequestException]

    # Retrieves information about a subscription definition version.
    rest_operation get_subscription_definition_version, "GetSubscriptionDefinitionVersion", ::AWS::Greengrass::GetSubscriptionDefinitionVersionRequest, ::AWS::Greengrass::GetSubscriptionDefinitionVersionResponse, "GET", "/greengrass/definition/subscriptions/{SubscriptionDefinitionId}/versions/{SubscriptionDefinitionVersionId}", path_shape: "GetSubscriptionDefinitionVersionRequest",
      errors: [BadRequestException]

    # Get the runtime configuration of a thing.
    rest_operation get_thing_runtime_configuration, "GetThingRuntimeConfiguration", ::AWS::Greengrass::GetThingRuntimeConfigurationRequest, ::AWS::Greengrass::GetThingRuntimeConfigurationResponse, "GET", "/greengrass/things/{ThingName}/runtimeconfig", path_shape: "GetThingRuntimeConfigurationRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Gets a paginated list of the deployments that have been started in a
    # bulk deployment operation, and their current deployment status.
    rest_operation list_bulk_deployment_detailed_reports, "ListBulkDeploymentDetailedReports", ::AWS::Greengrass::ListBulkDeploymentDetailedReportsRequest, ::AWS::Greengrass::ListBulkDeploymentDetailedReportsResponse, "GET", "/greengrass/bulk/deployments/{BulkDeploymentId}/detailed-reports", path_shape: "ListBulkDeploymentDetailedReportsRequest",
      errors: [BadRequestException]

    # Returns a list of bulk deployments.
    rest_operation list_bulk_deployments, "ListBulkDeployments", ::AWS::Greengrass::ListBulkDeploymentsRequest, ::AWS::Greengrass::ListBulkDeploymentsResponse, "GET", "/greengrass/bulk/deployments",
      errors: [BadRequestException]

    # Retrieves a list of connector definitions.
    rest_operation list_connector_definitions, "ListConnectorDefinitions", ::AWS::Greengrass::ListConnectorDefinitionsRequest, ::AWS::Greengrass::ListConnectorDefinitionsResponse, "GET", "/greengrass/definition/connectors"

    # Lists the versions of a connector definition, which are containers for
    # connectors. Connectors run on the Greengrass core and contain built-in
    # integration with local infrastructure, device protocols, AWS, and
    # other cloud services.
    rest_operation list_connector_definition_versions, "ListConnectorDefinitionVersions", ::AWS::Greengrass::ListConnectorDefinitionVersionsRequest, ::AWS::Greengrass::ListConnectorDefinitionVersionsResponse, "GET", "/greengrass/definition/connectors/{ConnectorDefinitionId}/versions", path_shape: "ListConnectorDefinitionVersionsRequest",
      errors: [BadRequestException]

    # Retrieves a list of core definitions.
    rest_operation list_core_definitions, "ListCoreDefinitions", ::AWS::Greengrass::ListCoreDefinitionsRequest, ::AWS::Greengrass::ListCoreDefinitionsResponse, "GET", "/greengrass/definition/cores"

    # Lists the versions of a core definition.
    rest_operation list_core_definition_versions, "ListCoreDefinitionVersions", ::AWS::Greengrass::ListCoreDefinitionVersionsRequest, ::AWS::Greengrass::ListCoreDefinitionVersionsResponse, "GET", "/greengrass/definition/cores/{CoreDefinitionId}/versions", path_shape: "ListCoreDefinitionVersionsRequest",
      errors: [BadRequestException]

    # Returns a history of deployments for the group.
    rest_operation list_deployments, "ListDeployments", ::AWS::Greengrass::ListDeploymentsRequest, ::AWS::Greengrass::ListDeploymentsResponse, "GET", "/greengrass/groups/{GroupId}/deployments", path_shape: "ListDeploymentsRequest",
      errors: [BadRequestException]

    # Retrieves a list of device definitions.
    rest_operation list_device_definitions, "ListDeviceDefinitions", ::AWS::Greengrass::ListDeviceDefinitionsRequest, ::AWS::Greengrass::ListDeviceDefinitionsResponse, "GET", "/greengrass/definition/devices"

    # Lists the versions of a device definition.
    rest_operation list_device_definition_versions, "ListDeviceDefinitionVersions", ::AWS::Greengrass::ListDeviceDefinitionVersionsRequest, ::AWS::Greengrass::ListDeviceDefinitionVersionsResponse, "GET", "/greengrass/definition/devices/{DeviceDefinitionId}/versions", path_shape: "ListDeviceDefinitionVersionsRequest",
      errors: [BadRequestException]

    # Retrieves a list of Lambda function definitions.
    rest_operation list_function_definitions, "ListFunctionDefinitions", ::AWS::Greengrass::ListFunctionDefinitionsRequest, ::AWS::Greengrass::ListFunctionDefinitionsResponse, "GET", "/greengrass/definition/functions"

    # Lists the versions of a Lambda function definition.
    rest_operation list_function_definition_versions, "ListFunctionDefinitionVersions", ::AWS::Greengrass::ListFunctionDefinitionVersionsRequest, ::AWS::Greengrass::ListFunctionDefinitionVersionsResponse, "GET", "/greengrass/definition/functions/{FunctionDefinitionId}/versions", path_shape: "ListFunctionDefinitionVersionsRequest",
      errors: [BadRequestException]

    # Retrieves the current CAs for a group.
    rest_operation list_group_certificate_authorities, "ListGroupCertificateAuthorities", ::AWS::Greengrass::ListGroupCertificateAuthoritiesRequest, ::AWS::Greengrass::ListGroupCertificateAuthoritiesResponse, "GET", "/greengrass/groups/{GroupId}/certificateauthorities", path_shape: "ListGroupCertificateAuthoritiesRequest",
      errors: [BadRequestException, InternalServerErrorException]

    # Retrieves a list of groups.
    rest_operation list_groups, "ListGroups", ::AWS::Greengrass::ListGroupsRequest, ::AWS::Greengrass::ListGroupsResponse, "GET", "/greengrass/groups"

    # Lists the versions of a group.
    rest_operation list_group_versions, "ListGroupVersions", ::AWS::Greengrass::ListGroupVersionsRequest, ::AWS::Greengrass::ListGroupVersionsResponse, "GET", "/greengrass/groups/{GroupId}/versions", path_shape: "ListGroupVersionsRequest",
      errors: [BadRequestException]

    # Retrieves a list of logger definitions.
    rest_operation list_logger_definitions, "ListLoggerDefinitions", ::AWS::Greengrass::ListLoggerDefinitionsRequest, ::AWS::Greengrass::ListLoggerDefinitionsResponse, "GET", "/greengrass/definition/loggers"

    # Lists the versions of a logger definition.
    rest_operation list_logger_definition_versions, "ListLoggerDefinitionVersions", ::AWS::Greengrass::ListLoggerDefinitionVersionsRequest, ::AWS::Greengrass::ListLoggerDefinitionVersionsResponse, "GET", "/greengrass/definition/loggers/{LoggerDefinitionId}/versions", path_shape: "ListLoggerDefinitionVersionsRequest",
      errors: [BadRequestException]

    # Retrieves a list of resource definitions.
    rest_operation list_resource_definitions, "ListResourceDefinitions", ::AWS::Greengrass::ListResourceDefinitionsRequest, ::AWS::Greengrass::ListResourceDefinitionsResponse, "GET", "/greengrass/definition/resources"

    # Lists the versions of a resource definition.
    rest_operation list_resource_definition_versions, "ListResourceDefinitionVersions", ::AWS::Greengrass::ListResourceDefinitionVersionsRequest, ::AWS::Greengrass::ListResourceDefinitionVersionsResponse, "GET", "/greengrass/definition/resources/{ResourceDefinitionId}/versions", path_shape: "ListResourceDefinitionVersionsRequest",
      errors: [BadRequestException]

    # Retrieves a list of subscription definitions.
    rest_operation list_subscription_definitions, "ListSubscriptionDefinitions", ::AWS::Greengrass::ListSubscriptionDefinitionsRequest, ::AWS::Greengrass::ListSubscriptionDefinitionsResponse, "GET", "/greengrass/definition/subscriptions"

    # Lists the versions of a subscription definition.
    rest_operation list_subscription_definition_versions, "ListSubscriptionDefinitionVersions", ::AWS::Greengrass::ListSubscriptionDefinitionVersionsRequest, ::AWS::Greengrass::ListSubscriptionDefinitionVersionsResponse, "GET", "/greengrass/definition/subscriptions/{SubscriptionDefinitionId}/versions", path_shape: "ListSubscriptionDefinitionVersionsRequest",
      errors: [BadRequestException]

    # Retrieves a list of resource tags for a resource arn.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Greengrass::ListTagsForResourceRequest, ::AWS::Greengrass::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException]

    # Resets a group's deployments.
    rest_operation reset_deployments, "ResetDeployments", ::AWS::Greengrass::ResetDeploymentsRequest, ::AWS::Greengrass::ResetDeploymentsResponse, "POST", "/greengrass/groups/{GroupId}/deployments/$reset", path_shape: "ResetDeploymentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Deploys multiple groups in one operation. This action starts the bulk
    # deployment of a specified set of group versions. Each group version
    # deployment will be triggered with an adaptive rate that has a fixed
    # upper limit. We recommend that you include an ''X-Amzn-Client-Token''
    # token in every ''StartBulkDeployment'' request. These requests are
    # idempotent with respect to the token and the request parameters.
    rest_operation start_bulk_deployment, "StartBulkDeployment", ::AWS::Greengrass::StartBulkDeploymentRequest, ::AWS::Greengrass::StartBulkDeploymentResponse, "POST", "/greengrass/bulk/deployments",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Stops the execution of a bulk deployment. This action returns a status
    # of ''Stopping'' until the deployment is stopped. You cannot start a
    # new bulk deployment while a previous deployment is in the ''Stopping''
    # state. This action doesn't rollback completed deployments or cancel
    # pending deployments.
    rest_operation stop_bulk_deployment, "StopBulkDeployment", ::AWS::Greengrass::StopBulkDeploymentRequest, ::AWS::Greengrass::StopBulkDeploymentResponse, "PUT", "/greengrass/bulk/deployments/{BulkDeploymentId}/$stop", path_shape: "StopBulkDeploymentRequest",
      errors: [BadRequestException]

    # Adds tags to a Greengrass resource. Valid resources are 'Group',
    # 'ConnectorDefinition', 'CoreDefinition', 'DeviceDefinition',
    # 'FunctionDefinition', 'LoggerDefinition', 'SubscriptionDefinition',
    # 'ResourceDefinition', and 'BulkDeployment'.
    rest_operation tag_resource, "TagResource", ::AWS::Greengrass::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Remove resource tags from a Greengrass Resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Greengrass::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestException]

    # Updates the connectivity information for the core. Any devices that
    # belong to the group which has this core will receive this information
    # in order to find the location of the core and connect to it.
    rest_operation update_connectivity_info, "UpdateConnectivityInfo", ::AWS::Greengrass::UpdateConnectivityInfoRequest, ::AWS::Greengrass::UpdateConnectivityInfoResponse, "PUT", "/greengrass/things/{ThingName}/connectivityInfo", path_shape: "UpdateConnectivityInfoRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Updates a connector definition.
    rest_operation update_connector_definition, "UpdateConnectorDefinition", ::AWS::Greengrass::UpdateConnectorDefinitionRequest, ::AWS::Greengrass::UpdateConnectorDefinitionResponse, "PUT", "/greengrass/definition/connectors/{ConnectorDefinitionId}", path_shape: "UpdateConnectorDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Updates a core definition.
    rest_operation update_core_definition, "UpdateCoreDefinition", ::AWS::Greengrass::UpdateCoreDefinitionRequest, ::AWS::Greengrass::UpdateCoreDefinitionResponse, "PUT", "/greengrass/definition/cores/{CoreDefinitionId}", path_shape: "UpdateCoreDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Updates a device definition.
    rest_operation update_device_definition, "UpdateDeviceDefinition", ::AWS::Greengrass::UpdateDeviceDefinitionRequest, ::AWS::Greengrass::UpdateDeviceDefinitionResponse, "PUT", "/greengrass/definition/devices/{DeviceDefinitionId}", path_shape: "UpdateDeviceDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Updates a Lambda function definition.
    rest_operation update_function_definition, "UpdateFunctionDefinition", ::AWS::Greengrass::UpdateFunctionDefinitionRequest, ::AWS::Greengrass::UpdateFunctionDefinitionResponse, "PUT", "/greengrass/definition/functions/{FunctionDefinitionId}", path_shape: "UpdateFunctionDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Updates a group.
    rest_operation update_group, "UpdateGroup", ::AWS::Greengrass::UpdateGroupRequest, ::AWS::Greengrass::UpdateGroupResponse, "PUT", "/greengrass/groups/{GroupId}", path_shape: "UpdateGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Updates the Certificate expiry time for a group.
    rest_operation update_group_certificate_configuration, "UpdateGroupCertificateConfiguration", ::AWS::Greengrass::UpdateGroupCertificateConfigurationRequest, ::AWS::Greengrass::UpdateGroupCertificateConfigurationResponse, "PUT", "/greengrass/groups/{GroupId}/certificateauthorities/configuration/expiry", path_shape: "UpdateGroupCertificateConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    # Updates a logger definition.
    rest_operation update_logger_definition, "UpdateLoggerDefinition", ::AWS::Greengrass::UpdateLoggerDefinitionRequest, ::AWS::Greengrass::UpdateLoggerDefinitionResponse, "PUT", "/greengrass/definition/loggers/{LoggerDefinitionId}", path_shape: "UpdateLoggerDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Updates a resource definition.
    rest_operation update_resource_definition, "UpdateResourceDefinition", ::AWS::Greengrass::UpdateResourceDefinitionRequest, ::AWS::Greengrass::UpdateResourceDefinitionResponse, "PUT", "/greengrass/definition/resources/{ResourceDefinitionId}", path_shape: "UpdateResourceDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Updates a subscription definition.
    rest_operation update_subscription_definition, "UpdateSubscriptionDefinition", ::AWS::Greengrass::UpdateSubscriptionDefinitionRequest, ::AWS::Greengrass::UpdateSubscriptionDefinitionResponse, "PUT", "/greengrass/definition/subscriptions/{SubscriptionDefinitionId}", path_shape: "UpdateSubscriptionDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # Updates the runtime configuration of a thing.
    rest_operation update_thing_runtime_configuration, "UpdateThingRuntimeConfiguration", ::AWS::Greengrass::UpdateThingRuntimeConfigurationRequest, ::AWS::Greengrass::UpdateThingRuntimeConfigurationResponse, "PUT", "/greengrass/things/{ThingName}/runtimeconfig", path_shape: "UpdateThingRuntimeConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerErrorException]

    OPERATIONS = {
      {name: :associate_role_to_group, input: AssociateRoleToGroupRequest, output: AssociateRoleToGroupResponse, kind: :request},
      {name: :associate_service_role_to_account, input: AssociateServiceRoleToAccountRequest, output: AssociateServiceRoleToAccountResponse, kind: :request},
      {name: :create_connector_definition, input: CreateConnectorDefinitionRequest, output: CreateConnectorDefinitionResponse, kind: :request},
      {name: :create_connector_definition_version, input: CreateConnectorDefinitionVersionRequest, output: CreateConnectorDefinitionVersionResponse, kind: :request},
      {name: :create_core_definition, input: CreateCoreDefinitionRequest, output: CreateCoreDefinitionResponse, kind: :request},
      {name: :create_core_definition_version, input: CreateCoreDefinitionVersionRequest, output: CreateCoreDefinitionVersionResponse, kind: :request},
      {name: :create_deployment, input: CreateDeploymentRequest, output: CreateDeploymentResponse, kind: :request},
      {name: :create_device_definition, input: CreateDeviceDefinitionRequest, output: CreateDeviceDefinitionResponse, kind: :request},
      {name: :create_device_definition_version, input: CreateDeviceDefinitionVersionRequest, output: CreateDeviceDefinitionVersionResponse, kind: :request},
      {name: :create_function_definition, input: CreateFunctionDefinitionRequest, output: CreateFunctionDefinitionResponse, kind: :request},
      {name: :create_function_definition_version, input: CreateFunctionDefinitionVersionRequest, output: CreateFunctionDefinitionVersionResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :create_group_certificate_authority, input: CreateGroupCertificateAuthorityRequest, output: CreateGroupCertificateAuthorityResponse, kind: :request},
      {name: :create_group_version, input: CreateGroupVersionRequest, output: CreateGroupVersionResponse, kind: :request},
      {name: :create_logger_definition, input: CreateLoggerDefinitionRequest, output: CreateLoggerDefinitionResponse, kind: :request},
      {name: :create_logger_definition_version, input: CreateLoggerDefinitionVersionRequest, output: CreateLoggerDefinitionVersionResponse, kind: :request},
      {name: :create_resource_definition, input: CreateResourceDefinitionRequest, output: CreateResourceDefinitionResponse, kind: :request},
      {name: :create_resource_definition_version, input: CreateResourceDefinitionVersionRequest, output: CreateResourceDefinitionVersionResponse, kind: :request},
      {name: :create_software_update_job, input: CreateSoftwareUpdateJobRequest, output: CreateSoftwareUpdateJobResponse, kind: :request},
      {name: :create_subscription_definition, input: CreateSubscriptionDefinitionRequest, output: CreateSubscriptionDefinitionResponse, kind: :request},
      {name: :create_subscription_definition_version, input: CreateSubscriptionDefinitionVersionRequest, output: CreateSubscriptionDefinitionVersionResponse, kind: :request},
      {name: :delete_connector_definition, input: DeleteConnectorDefinitionRequest, output: DeleteConnectorDefinitionResponse, kind: :request},
      {name: :delete_core_definition, input: DeleteCoreDefinitionRequest, output: DeleteCoreDefinitionResponse, kind: :request},
      {name: :delete_device_definition, input: DeleteDeviceDefinitionRequest, output: DeleteDeviceDefinitionResponse, kind: :request},
      {name: :delete_function_definition, input: DeleteFunctionDefinitionRequest, output: DeleteFunctionDefinitionResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :delete_logger_definition, input: DeleteLoggerDefinitionRequest, output: DeleteLoggerDefinitionResponse, kind: :request},
      {name: :delete_resource_definition, input: DeleteResourceDefinitionRequest, output: DeleteResourceDefinitionResponse, kind: :request},
      {name: :delete_subscription_definition, input: DeleteSubscriptionDefinitionRequest, output: DeleteSubscriptionDefinitionResponse, kind: :request},
      {name: :disassociate_role_from_group, input: DisassociateRoleFromGroupRequest, output: DisassociateRoleFromGroupResponse, kind: :request},
      {name: :disassociate_service_role_from_account, input: DisassociateServiceRoleFromAccountRequest, output: DisassociateServiceRoleFromAccountResponse, kind: :request},
      {name: :get_associated_role, input: GetAssociatedRoleRequest, output: GetAssociatedRoleResponse, kind: :request},
      {name: :get_bulk_deployment_status, input: GetBulkDeploymentStatusRequest, output: GetBulkDeploymentStatusResponse, kind: :request},
      {name: :get_connectivity_info, input: GetConnectivityInfoRequest, output: GetConnectivityInfoResponse, kind: :request},
      {name: :get_connector_definition, input: GetConnectorDefinitionRequest, output: GetConnectorDefinitionResponse, kind: :request},
      {name: :get_connector_definition_version, input: GetConnectorDefinitionVersionRequest, output: GetConnectorDefinitionVersionResponse, kind: :request},
      {name: :get_core_definition, input: GetCoreDefinitionRequest, output: GetCoreDefinitionResponse, kind: :request},
      {name: :get_core_definition_version, input: GetCoreDefinitionVersionRequest, output: GetCoreDefinitionVersionResponse, kind: :request},
      {name: :get_deployment_status, input: GetDeploymentStatusRequest, output: GetDeploymentStatusResponse, kind: :request},
      {name: :get_device_definition, input: GetDeviceDefinitionRequest, output: GetDeviceDefinitionResponse, kind: :request},
      {name: :get_device_definition_version, input: GetDeviceDefinitionVersionRequest, output: GetDeviceDefinitionVersionResponse, kind: :request},
      {name: :get_function_definition, input: GetFunctionDefinitionRequest, output: GetFunctionDefinitionResponse, kind: :request},
      {name: :get_function_definition_version, input: GetFunctionDefinitionVersionRequest, output: GetFunctionDefinitionVersionResponse, kind: :request},
      {name: :get_group, input: GetGroupRequest, output: GetGroupResponse, kind: :request},
      {name: :get_group_certificate_authority, input: GetGroupCertificateAuthorityRequest, output: GetGroupCertificateAuthorityResponse, kind: :request},
      {name: :get_group_certificate_configuration, input: GetGroupCertificateConfigurationRequest, output: GetGroupCertificateConfigurationResponse, kind: :request},
      {name: :get_group_version, input: GetGroupVersionRequest, output: GetGroupVersionResponse, kind: :request},
      {name: :get_logger_definition, input: GetLoggerDefinitionRequest, output: GetLoggerDefinitionResponse, kind: :request},
      {name: :get_logger_definition_version, input: GetLoggerDefinitionVersionRequest, output: GetLoggerDefinitionVersionResponse, kind: :request},
      {name: :get_resource_definition, input: GetResourceDefinitionRequest, output: GetResourceDefinitionResponse, kind: :request},
      {name: :get_resource_definition_version, input: GetResourceDefinitionVersionRequest, output: GetResourceDefinitionVersionResponse, kind: :request},
      {name: :get_service_role_for_account, input: GetServiceRoleForAccountRequest, output: GetServiceRoleForAccountResponse, kind: :request},
      {name: :get_subscription_definition, input: GetSubscriptionDefinitionRequest, output: GetSubscriptionDefinitionResponse, kind: :request},
      {name: :get_subscription_definition_version, input: GetSubscriptionDefinitionVersionRequest, output: GetSubscriptionDefinitionVersionResponse, kind: :request},
      {name: :get_thing_runtime_configuration, input: GetThingRuntimeConfigurationRequest, output: GetThingRuntimeConfigurationResponse, kind: :request},
      {name: :list_bulk_deployment_detailed_reports, input: ListBulkDeploymentDetailedReportsRequest, output: ListBulkDeploymentDetailedReportsResponse, kind: :request},
      {name: :list_bulk_deployments, input: ListBulkDeploymentsRequest, output: ListBulkDeploymentsResponse, kind: :request},
      {name: :list_connector_definitions, input: ListConnectorDefinitionsRequest, output: ListConnectorDefinitionsResponse, kind: :request},
      {name: :list_connector_definition_versions, input: ListConnectorDefinitionVersionsRequest, output: ListConnectorDefinitionVersionsResponse, kind: :request},
      {name: :list_core_definitions, input: ListCoreDefinitionsRequest, output: ListCoreDefinitionsResponse, kind: :request},
      {name: :list_core_definition_versions, input: ListCoreDefinitionVersionsRequest, output: ListCoreDefinitionVersionsResponse, kind: :request},
      {name: :list_deployments, input: ListDeploymentsRequest, output: ListDeploymentsResponse, kind: :request},
      {name: :list_device_definitions, input: ListDeviceDefinitionsRequest, output: ListDeviceDefinitionsResponse, kind: :request},
      {name: :list_device_definition_versions, input: ListDeviceDefinitionVersionsRequest, output: ListDeviceDefinitionVersionsResponse, kind: :request},
      {name: :list_function_definitions, input: ListFunctionDefinitionsRequest, output: ListFunctionDefinitionsResponse, kind: :request},
      {name: :list_function_definition_versions, input: ListFunctionDefinitionVersionsRequest, output: ListFunctionDefinitionVersionsResponse, kind: :request},
      {name: :list_group_certificate_authorities, input: ListGroupCertificateAuthoritiesRequest, output: ListGroupCertificateAuthoritiesResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_group_versions, input: ListGroupVersionsRequest, output: ListGroupVersionsResponse, kind: :request},
      {name: :list_logger_definitions, input: ListLoggerDefinitionsRequest, output: ListLoggerDefinitionsResponse, kind: :request},
      {name: :list_logger_definition_versions, input: ListLoggerDefinitionVersionsRequest, output: ListLoggerDefinitionVersionsResponse, kind: :request},
      {name: :list_resource_definitions, input: ListResourceDefinitionsRequest, output: ListResourceDefinitionsResponse, kind: :request},
      {name: :list_resource_definition_versions, input: ListResourceDefinitionVersionsRequest, output: ListResourceDefinitionVersionsResponse, kind: :request},
      {name: :list_subscription_definitions, input: ListSubscriptionDefinitionsRequest, output: ListSubscriptionDefinitionsResponse, kind: :request},
      {name: :list_subscription_definition_versions, input: ListSubscriptionDefinitionVersionsRequest, output: ListSubscriptionDefinitionVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :reset_deployments, input: ResetDeploymentsRequest, output: ResetDeploymentsResponse, kind: :request},
      {name: :start_bulk_deployment, input: StartBulkDeploymentRequest, output: StartBulkDeploymentResponse, kind: :request},
      {name: :stop_bulk_deployment, input: StopBulkDeploymentRequest, output: StopBulkDeploymentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_connectivity_info, input: UpdateConnectivityInfoRequest, output: UpdateConnectivityInfoResponse, kind: :request},
      {name: :update_connector_definition, input: UpdateConnectorDefinitionRequest, output: UpdateConnectorDefinitionResponse, kind: :request},
      {name: :update_core_definition, input: UpdateCoreDefinitionRequest, output: UpdateCoreDefinitionResponse, kind: :request},
      {name: :update_device_definition, input: UpdateDeviceDefinitionRequest, output: UpdateDeviceDefinitionResponse, kind: :request},
      {name: :update_function_definition, input: UpdateFunctionDefinitionRequest, output: UpdateFunctionDefinitionResponse, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: UpdateGroupResponse, kind: :request},
      {name: :update_group_certificate_configuration, input: UpdateGroupCertificateConfigurationRequest, output: UpdateGroupCertificateConfigurationResponse, kind: :request},
      {name: :update_logger_definition, input: UpdateLoggerDefinitionRequest, output: UpdateLoggerDefinitionResponse, kind: :request},
      {name: :update_resource_definition, input: UpdateResourceDefinitionRequest, output: UpdateResourceDefinitionResponse, kind: :request},
      {name: :update_subscription_definition, input: UpdateSubscriptionDefinitionRequest, output: UpdateSubscriptionDefinitionResponse, kind: :request},
      {name: :update_thing_runtime_configuration, input: UpdateThingRuntimeConfigurationRequest, output: UpdateThingRuntimeConfigurationResponse, kind: :request},
    }
  end
end
