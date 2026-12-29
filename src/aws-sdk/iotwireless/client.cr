require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTWireless
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("api.iotwireless", config, signing_name: "iotwireless", sdk_id: "IoT Wireless")
    end

    # Associates a partner account with your AWS account.
    rest_operation associate_aws_account_with_partner_account, "AssociateAwsAccountWithPartnerAccount", ::AWS::IoTWireless::AssociateAwsAccountWithPartnerAccountRequest, ::AWS::IoTWireless::AssociateAwsAccountWithPartnerAccountResponse, "POST", "/partner-accounts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Associate a multicast group with a FUOTA task.
    rest_operation associate_multicast_group_with_fuota_task, "AssociateMulticastGroupWithFuotaTask", ::AWS::IoTWireless::AssociateMulticastGroupWithFuotaTaskRequest, ::AWS::IoTWireless::AssociateMulticastGroupWithFuotaTaskResponse, "PUT", "/fuota-tasks/{Id}/multicast-group", path_shape: "AssociateMulticastGroupWithFuotaTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associate a wireless device with a FUOTA task.
    rest_operation associate_wireless_device_with_fuota_task, "AssociateWirelessDeviceWithFuotaTask", ::AWS::IoTWireless::AssociateWirelessDeviceWithFuotaTaskRequest, ::AWS::IoTWireless::AssociateWirelessDeviceWithFuotaTaskResponse, "PUT", "/fuota-tasks/{Id}/wireless-device", path_shape: "AssociateWirelessDeviceWithFuotaTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a wireless device with a multicast group.
    rest_operation associate_wireless_device_with_multicast_group, "AssociateWirelessDeviceWithMulticastGroup", ::AWS::IoTWireless::AssociateWirelessDeviceWithMulticastGroupRequest, ::AWS::IoTWireless::AssociateWirelessDeviceWithMulticastGroupResponse, "PUT", "/multicast-groups/{Id}/wireless-device", path_shape: "AssociateWirelessDeviceWithMulticastGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a wireless device with a thing.
    rest_operation associate_wireless_device_with_thing, "AssociateWirelessDeviceWithThing", ::AWS::IoTWireless::AssociateWirelessDeviceWithThingRequest, ::AWS::IoTWireless::AssociateWirelessDeviceWithThingResponse, "PUT", "/wireless-devices/{Id}/thing", path_shape: "AssociateWirelessDeviceWithThingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a wireless gateway with a certificate.
    rest_operation associate_wireless_gateway_with_certificate, "AssociateWirelessGatewayWithCertificate", ::AWS::IoTWireless::AssociateWirelessGatewayWithCertificateRequest, ::AWS::IoTWireless::AssociateWirelessGatewayWithCertificateResponse, "PUT", "/wireless-gateways/{Id}/certificate", path_shape: "AssociateWirelessGatewayWithCertificateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associates a wireless gateway with a thing.
    rest_operation associate_wireless_gateway_with_thing, "AssociateWirelessGatewayWithThing", ::AWS::IoTWireless::AssociateWirelessGatewayWithThingRequest, ::AWS::IoTWireless::AssociateWirelessGatewayWithThingResponse, "PUT", "/wireless-gateways/{Id}/thing", path_shape: "AssociateWirelessGatewayWithThingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels an existing multicast group session.
    rest_operation cancel_multicast_group_session, "CancelMulticastGroupSession", ::AWS::IoTWireless::CancelMulticastGroupSessionRequest, ::AWS::IoTWireless::CancelMulticastGroupSessionResponse, "DELETE", "/multicast-groups/{Id}/session", path_shape: "CancelMulticastGroupSessionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new destination that maps a device message to an AWS IoT
    # rule.
    rest_operation create_destination, "CreateDestination", ::AWS::IoTWireless::CreateDestinationRequest, ::AWS::IoTWireless::CreateDestinationResponse, "POST", "/destinations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new device profile.
    rest_operation create_device_profile, "CreateDeviceProfile", ::AWS::IoTWireless::CreateDeviceProfileRequest, ::AWS::IoTWireless::CreateDeviceProfileResponse, "POST", "/device-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a FUOTA task.
    rest_operation create_fuota_task, "CreateFuotaTask", ::AWS::IoTWireless::CreateFuotaTaskRequest, ::AWS::IoTWireless::CreateFuotaTaskResponse, "POST", "/fuota-tasks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a multicast group.
    rest_operation create_multicast_group, "CreateMulticastGroup", ::AWS::IoTWireless::CreateMulticastGroupRequest, ::AWS::IoTWireless::CreateMulticastGroupResponse, "POST", "/multicast-groups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new network analyzer configuration.
    rest_operation create_network_analyzer_configuration, "CreateNetworkAnalyzerConfiguration", ::AWS::IoTWireless::CreateNetworkAnalyzerConfigurationRequest, ::AWS::IoTWireless::CreateNetworkAnalyzerConfigurationResponse, "POST", "/network-analyzer-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new service profile.
    rest_operation create_service_profile, "CreateServiceProfile", ::AWS::IoTWireless::CreateServiceProfileRequest, ::AWS::IoTWireless::CreateServiceProfileResponse, "POST", "/service-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Provisions a wireless device.
    rest_operation create_wireless_device, "CreateWirelessDevice", ::AWS::IoTWireless::CreateWirelessDeviceRequest, ::AWS::IoTWireless::CreateWirelessDeviceResponse, "POST", "/wireless-devices",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Provisions a wireless gateway.
    #
    # **Note:**
    #
    # When provisioning a wireless gateway, you might run into duplication
    # errors for the following reasons.
    #
    # - If you specify a `GatewayEui` value that already exists.
    # - If you used a `ClientRequestToken` with the same parameters within
    #   the last 10 minutes.
    #
    # To avoid this error, make sure that you use unique identifiers and
    # parameters for each request within the specified time period.
    rest_operation create_wireless_gateway, "CreateWirelessGateway", ::AWS::IoTWireless::CreateWirelessGatewayRequest, ::AWS::IoTWireless::CreateWirelessGatewayResponse, "POST", "/wireless-gateways",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a task for a wireless gateway.
    rest_operation create_wireless_gateway_task, "CreateWirelessGatewayTask", ::AWS::IoTWireless::CreateWirelessGatewayTaskRequest, ::AWS::IoTWireless::CreateWirelessGatewayTaskResponse, "POST", "/wireless-gateways/{Id}/tasks", path_shape: "CreateWirelessGatewayTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a gateway task definition.
    rest_operation create_wireless_gateway_task_definition, "CreateWirelessGatewayTaskDefinition", ::AWS::IoTWireless::CreateWirelessGatewayTaskDefinitionRequest, ::AWS::IoTWireless::CreateWirelessGatewayTaskDefinitionResponse, "POST", "/wireless-gateway-task-definitions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a destination.
    rest_operation delete_destination, "DeleteDestination", ::AWS::IoTWireless::DeleteDestinationRequest, ::AWS::IoTWireless::DeleteDestinationResponse, "DELETE", "/destinations/{Name}", path_shape: "DeleteDestinationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a device profile.
    rest_operation delete_device_profile, "DeleteDeviceProfile", ::AWS::IoTWireless::DeleteDeviceProfileRequest, ::AWS::IoTWireless::DeleteDeviceProfileResponse, "DELETE", "/device-profiles/{Id}", path_shape: "DeleteDeviceProfileRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a FUOTA task.
    rest_operation delete_fuota_task, "DeleteFuotaTask", ::AWS::IoTWireless::DeleteFuotaTaskRequest, ::AWS::IoTWireless::DeleteFuotaTaskResponse, "DELETE", "/fuota-tasks/{Id}", path_shape: "DeleteFuotaTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a multicast group if it is not in use by a FUOTA task.
    rest_operation delete_multicast_group, "DeleteMulticastGroup", ::AWS::IoTWireless::DeleteMulticastGroupRequest, ::AWS::IoTWireless::DeleteMulticastGroupResponse, "DELETE", "/multicast-groups/{Id}", path_shape: "DeleteMulticastGroupRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a network analyzer configuration.
    rest_operation delete_network_analyzer_configuration, "DeleteNetworkAnalyzerConfiguration", ::AWS::IoTWireless::DeleteNetworkAnalyzerConfigurationRequest, ::AWS::IoTWireless::DeleteNetworkAnalyzerConfigurationResponse, "DELETE", "/network-analyzer-configurations/{ConfigurationName}", path_shape: "DeleteNetworkAnalyzerConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Remove queued messages from the downlink queue.
    rest_operation delete_queued_messages, "DeleteQueuedMessages", ::AWS::IoTWireless::DeleteQueuedMessagesRequest, ::AWS::IoTWireless::DeleteQueuedMessagesResponse, "DELETE", "/wireless-devices/{Id}/data", path_shape: "DeleteQueuedMessagesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a service profile.
    rest_operation delete_service_profile, "DeleteServiceProfile", ::AWS::IoTWireless::DeleteServiceProfileRequest, ::AWS::IoTWireless::DeleteServiceProfileResponse, "DELETE", "/service-profiles/{Id}", path_shape: "DeleteServiceProfileRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a wireless device.
    rest_operation delete_wireless_device, "DeleteWirelessDevice", ::AWS::IoTWireless::DeleteWirelessDeviceRequest, ::AWS::IoTWireless::DeleteWirelessDeviceResponse, "DELETE", "/wireless-devices/{Id}", path_shape: "DeleteWirelessDeviceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete an import task.
    rest_operation delete_wireless_device_import_task, "DeleteWirelessDeviceImportTask", ::AWS::IoTWireless::DeleteWirelessDeviceImportTaskRequest, ::AWS::IoTWireless::DeleteWirelessDeviceImportTaskResponse, "DELETE", "/wireless_device_import_task/{Id}", path_shape: "DeleteWirelessDeviceImportTaskRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a wireless gateway.
    #
    # **Note:**
    #
    # When deleting a wireless gateway, you might run into duplication
    # errors for the following reasons.
    #
    # - If you specify a `GatewayEui` value that already exists.
    # - If you used a `ClientRequestToken` with the same parameters within
    #   the last 10 minutes.
    #
    # To avoid this error, make sure that you use unique identifiers and
    # parameters for each request within the specified time period.
    rest_operation delete_wireless_gateway, "DeleteWirelessGateway", ::AWS::IoTWireless::DeleteWirelessGatewayRequest, ::AWS::IoTWireless::DeleteWirelessGatewayResponse, "DELETE", "/wireless-gateways/{Id}", path_shape: "DeleteWirelessGatewayRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a wireless gateway task.
    rest_operation delete_wireless_gateway_task, "DeleteWirelessGatewayTask", ::AWS::IoTWireless::DeleteWirelessGatewayTaskRequest, ::AWS::IoTWireless::DeleteWirelessGatewayTaskResponse, "DELETE", "/wireless-gateways/{Id}/tasks", path_shape: "DeleteWirelessGatewayTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a wireless gateway task definition. Deleting this task
    # definition does not affect tasks that are currently in progress.
    rest_operation delete_wireless_gateway_task_definition, "DeleteWirelessGatewayTaskDefinition", ::AWS::IoTWireless::DeleteWirelessGatewayTaskDefinitionRequest, ::AWS::IoTWireless::DeleteWirelessGatewayTaskDefinitionResponse, "DELETE", "/wireless-gateway-task-definitions/{Id}", path_shape: "DeleteWirelessGatewayTaskDefinitionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deregister a wireless device from AWS IoT Wireless.
    rest_operation deregister_wireless_device, "DeregisterWirelessDevice", ::AWS::IoTWireless::DeregisterWirelessDeviceRequest, ::AWS::IoTWireless::DeregisterWirelessDeviceResponse, "PATCH", "/wireless-devices/{Identifier}/deregister", path_shape: "DeregisterWirelessDeviceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates your AWS account from a partner account. If
    # `PartnerAccountId` and `PartnerType` are `null`, disassociates your
    # AWS account from all partner accounts.
    rest_operation disassociate_aws_account_from_partner_account, "DisassociateAwsAccountFromPartnerAccount", ::AWS::IoTWireless::DisassociateAwsAccountFromPartnerAccountRequest, ::AWS::IoTWireless::DisassociateAwsAccountFromPartnerAccountResponse, "DELETE", "/partner-accounts/{PartnerAccountId}", path_shape: "DisassociateAwsAccountFromPartnerAccountRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a multicast group from a FUOTA task.
    rest_operation disassociate_multicast_group_from_fuota_task, "DisassociateMulticastGroupFromFuotaTask", ::AWS::IoTWireless::DisassociateMulticastGroupFromFuotaTaskRequest, ::AWS::IoTWireless::DisassociateMulticastGroupFromFuotaTaskResponse, "DELETE", "/fuota-tasks/{Id}/multicast-groups/{MulticastGroupId}", path_shape: "DisassociateMulticastGroupFromFuotaTaskRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Disassociates a wireless device from a FUOTA task.
    rest_operation disassociate_wireless_device_from_fuota_task, "DisassociateWirelessDeviceFromFuotaTask", ::AWS::IoTWireless::DisassociateWirelessDeviceFromFuotaTaskRequest, ::AWS::IoTWireless::DisassociateWirelessDeviceFromFuotaTaskResponse, "DELETE", "/fuota-tasks/{Id}/wireless-devices/{WirelessDeviceId}", path_shape: "DisassociateWirelessDeviceFromFuotaTaskRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a wireless device from a multicast group.
    rest_operation disassociate_wireless_device_from_multicast_group, "DisassociateWirelessDeviceFromMulticastGroup", ::AWS::IoTWireless::DisassociateWirelessDeviceFromMulticastGroupRequest, ::AWS::IoTWireless::DisassociateWirelessDeviceFromMulticastGroupResponse, "DELETE", "/multicast-groups/{Id}/wireless-devices/{WirelessDeviceId}", path_shape: "DisassociateWirelessDeviceFromMulticastGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a wireless device from its currently associated thing.
    rest_operation disassociate_wireless_device_from_thing, "DisassociateWirelessDeviceFromThing", ::AWS::IoTWireless::DisassociateWirelessDeviceFromThingRequest, ::AWS::IoTWireless::DisassociateWirelessDeviceFromThingResponse, "DELETE", "/wireless-devices/{Id}/thing", path_shape: "DisassociateWirelessDeviceFromThingRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a wireless gateway from its currently associated
    # certificate.
    rest_operation disassociate_wireless_gateway_from_certificate, "DisassociateWirelessGatewayFromCertificate", ::AWS::IoTWireless::DisassociateWirelessGatewayFromCertificateRequest, ::AWS::IoTWireless::DisassociateWirelessGatewayFromCertificateResponse, "DELETE", "/wireless-gateways/{Id}/certificate", path_shape: "DisassociateWirelessGatewayFromCertificateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociates a wireless gateway from its currently associated thing.
    rest_operation disassociate_wireless_gateway_from_thing, "DisassociateWirelessGatewayFromThing", ::AWS::IoTWireless::DisassociateWirelessGatewayFromThingRequest, ::AWS::IoTWireless::DisassociateWirelessGatewayFromThingResponse, "DELETE", "/wireless-gateways/{Id}/thing", path_shape: "DisassociateWirelessGatewayFromThingRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a destination.
    rest_operation get_destination, "GetDestination", ::AWS::IoTWireless::GetDestinationRequest, ::AWS::IoTWireless::GetDestinationResponse, "GET", "/destinations/{Name}", path_shape: "GetDestinationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a device profile.
    rest_operation get_device_profile, "GetDeviceProfile", ::AWS::IoTWireless::GetDeviceProfileRequest, ::AWS::IoTWireless::GetDeviceProfileResponse, "GET", "/device-profiles/{Id}", path_shape: "GetDeviceProfileRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Get the event configuration based on resource types.
    rest_operation get_event_configuration_by_resource_types, "GetEventConfigurationByResourceTypes", ::AWS::IoTWireless::GetEventConfigurationByResourceTypesRequest, ::AWS::IoTWireless::GetEventConfigurationByResourceTypesResponse, "GET", "/event-configurations-resource-types",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException]

    # Gets information about a FUOTA task.
    rest_operation get_fuota_task, "GetFuotaTask", ::AWS::IoTWireless::GetFuotaTaskRequest, ::AWS::IoTWireless::GetFuotaTaskResponse, "GET", "/fuota-tasks/{Id}", path_shape: "GetFuotaTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns current default log levels or log levels by resource types.
    # Based on the resource type, log levels can be returned for wireless
    # device, wireless gateway, or FUOTA task log options.
    rest_operation get_log_levels_by_resource_types, "GetLogLevelsByResourceTypes", ::AWS::IoTWireless::GetLogLevelsByResourceTypesRequest, ::AWS::IoTWireless::GetLogLevelsByResourceTypesResponse, "GET", "/log-levels",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get the metric configuration status for this AWS account.
    rest_operation get_metric_configuration, "GetMetricConfiguration", ::AWS::IoTWireless::GetMetricConfigurationRequest, ::AWS::IoTWireless::GetMetricConfigurationResponse, "GET", "/metric-configuration",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get the summary metrics for this AWS account.
    rest_operation get_metrics, "GetMetrics", ::AWS::IoTWireless::GetMetricsRequest, ::AWS::IoTWireless::GetMetricsResponse, "POST", "/metrics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a multicast group.
    rest_operation get_multicast_group, "GetMulticastGroup", ::AWS::IoTWireless::GetMulticastGroupRequest, ::AWS::IoTWireless::GetMulticastGroupResponse, "GET", "/multicast-groups/{Id}", path_shape: "GetMulticastGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a multicast group session.
    rest_operation get_multicast_group_session, "GetMulticastGroupSession", ::AWS::IoTWireless::GetMulticastGroupSessionRequest, ::AWS::IoTWireless::GetMulticastGroupSessionResponse, "GET", "/multicast-groups/{Id}/session", path_shape: "GetMulticastGroupSessionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get network analyzer configuration.
    rest_operation get_network_analyzer_configuration, "GetNetworkAnalyzerConfiguration", ::AWS::IoTWireless::GetNetworkAnalyzerConfigurationRequest, ::AWS::IoTWireless::GetNetworkAnalyzerConfigurationResponse, "GET", "/network-analyzer-configurations/{ConfigurationName}", path_shape: "GetNetworkAnalyzerConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a partner account. If `PartnerAccountId` and
    # `PartnerType` are `null`, returns all partner accounts.
    rest_operation get_partner_account, "GetPartnerAccount", ::AWS::IoTWireless::GetPartnerAccountRequest, ::AWS::IoTWireless::GetPartnerAccountResponse, "GET", "/partner-accounts/{PartnerAccountId}", path_shape: "GetPartnerAccountRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Deprecated.** This operation is no longer supported.
    #
    # Get the position information for a given resource.
    #
    # **Important:**
    #
    # This action is no longer supported. Calls to retrieve the position
    # information should use the
    # [GetResourcePosition](https://docs.aws.amazon.com/iot-wireless/latest/apireference/API_GetResourcePosition.html)
    # API operation instead.
    @[Deprecated("This operation is no longer supported.")]
    rest_operation get_position, "GetPosition", ::AWS::IoTWireless::GetPositionRequest, ::AWS::IoTWireless::GetPositionResponse, "GET", "/positions/{ResourceIdentifier}", path_shape: "GetPositionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated.** This operation is no longer supported.
    #
    # Get position configuration for a given resource.
    #
    # **Important:**
    #
    # This action is no longer supported. Calls to retrieve the position
    # configuration should use the
    # [GetResourcePosition](https://docs.aws.amazon.com/iot-wireless/latest/apireference/API_GetResourcePosition.html)
    # API operation instead.
    @[Deprecated("This operation is no longer supported.")]
    rest_operation get_position_configuration, "GetPositionConfiguration", ::AWS::IoTWireless::GetPositionConfigurationRequest, ::AWS::IoTWireless::GetPositionConfigurationResponse, "GET", "/position-configurations/{ResourceIdentifier}", path_shape: "GetPositionConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get estimated position information as a payload in GeoJSON format. The
    # payload measurement data is resolved using solvers that are provided
    # by third-party vendors.
    rest_operation get_position_estimate, "GetPositionEstimate", ::AWS::IoTWireless::GetPositionEstimateRequest, ::AWS::IoTWireless::GetPositionEstimateResponse, "POST", "/position-estimate", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get the event configuration for a particular resource identifier.
    rest_operation get_resource_event_configuration, "GetResourceEventConfiguration", ::AWS::IoTWireless::GetResourceEventConfigurationRequest, ::AWS::IoTWireless::GetResourceEventConfigurationResponse, "GET", "/event-configurations/{Identifier}", path_shape: "GetResourceEventConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Fetches the log-level override, if any, for a given resource ID and
    # resource type..
    rest_operation get_resource_log_level, "GetResourceLogLevel", ::AWS::IoTWireless::GetResourceLogLevelRequest, ::AWS::IoTWireless::GetResourceLogLevelResponse, "GET", "/log-levels/{ResourceIdentifier}", path_shape: "GetResourceLogLevelRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get the position information for a given wireless device or a wireless
    # gateway resource. The position information uses the [World Geodetic
    # System
    # (WGS84)](https://gisgeography.com/wgs84-world-geodetic-system/).
    rest_operation get_resource_position, "GetResourcePosition", ::AWS::IoTWireless::GetResourcePositionRequest, ::AWS::IoTWireless::GetResourcePositionResponse, "GET", "/resource-positions/{ResourceIdentifier}", path_shape: "GetResourcePositionRequest", decode: :response,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the account-specific endpoint for Configuration and Update Server
    # (CUPS) protocol or LoRaWAN Network Server (LNS) connections.
    rest_operation get_service_endpoint, "GetServiceEndpoint", ::AWS::IoTWireless::GetServiceEndpointRequest, ::AWS::IoTWireless::GetServiceEndpointResponse, "GET", "/service-endpoint",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Gets information about a service profile.
    rest_operation get_service_profile, "GetServiceProfile", ::AWS::IoTWireless::GetServiceProfileRequest, ::AWS::IoTWireless::GetServiceProfileResponse, "GET", "/service-profiles/{Id}", path_shape: "GetServiceProfileRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a wireless device.
    rest_operation get_wireless_device, "GetWirelessDevice", ::AWS::IoTWireless::GetWirelessDeviceRequest, ::AWS::IoTWireless::GetWirelessDeviceResponse, "GET", "/wireless-devices/{Identifier}", path_shape: "GetWirelessDeviceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get information about an import task and count of device onboarding
    # summary information for the import task.
    rest_operation get_wireless_device_import_task, "GetWirelessDeviceImportTask", ::AWS::IoTWireless::GetWirelessDeviceImportTaskRequest, ::AWS::IoTWireless::GetWirelessDeviceImportTaskResponse, "GET", "/wireless_device_import_task/{Id}", path_shape: "GetWirelessDeviceImportTaskRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets operating information about a wireless device.
    rest_operation get_wireless_device_statistics, "GetWirelessDeviceStatistics", ::AWS::IoTWireless::GetWirelessDeviceStatisticsRequest, ::AWS::IoTWireless::GetWirelessDeviceStatisticsResponse, "GET", "/wireless-devices/{WirelessDeviceId}/statistics", path_shape: "GetWirelessDeviceStatisticsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a wireless gateway.
    rest_operation get_wireless_gateway, "GetWirelessGateway", ::AWS::IoTWireless::GetWirelessGatewayRequest, ::AWS::IoTWireless::GetWirelessGatewayResponse, "GET", "/wireless-gateways/{Identifier}", path_shape: "GetWirelessGatewayRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the ID of the certificate that is currently associated with a
    # wireless gateway.
    rest_operation get_wireless_gateway_certificate, "GetWirelessGatewayCertificate", ::AWS::IoTWireless::GetWirelessGatewayCertificateRequest, ::AWS::IoTWireless::GetWirelessGatewayCertificateResponse, "GET", "/wireless-gateways/{Id}/certificate", path_shape: "GetWirelessGatewayCertificateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets the firmware version and other information about a wireless
    # gateway.
    rest_operation get_wireless_gateway_firmware_information, "GetWirelessGatewayFirmwareInformation", ::AWS::IoTWireless::GetWirelessGatewayFirmwareInformationRequest, ::AWS::IoTWireless::GetWirelessGatewayFirmwareInformationResponse, "GET", "/wireless-gateways/{Id}/firmware-information", path_shape: "GetWirelessGatewayFirmwareInformationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets operating information about a wireless gateway.
    rest_operation get_wireless_gateway_statistics, "GetWirelessGatewayStatistics", ::AWS::IoTWireless::GetWirelessGatewayStatisticsRequest, ::AWS::IoTWireless::GetWirelessGatewayStatisticsResponse, "GET", "/wireless-gateways/{WirelessGatewayId}/statistics", path_shape: "GetWirelessGatewayStatisticsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a wireless gateway task.
    rest_operation get_wireless_gateway_task, "GetWirelessGatewayTask", ::AWS::IoTWireless::GetWirelessGatewayTaskRequest, ::AWS::IoTWireless::GetWirelessGatewayTaskResponse, "GET", "/wireless-gateways/{Id}/tasks", path_shape: "GetWirelessGatewayTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets information about a wireless gateway task definition.
    rest_operation get_wireless_gateway_task_definition, "GetWirelessGatewayTaskDefinition", ::AWS::IoTWireless::GetWirelessGatewayTaskDefinitionRequest, ::AWS::IoTWireless::GetWirelessGatewayTaskDefinitionResponse, "GET", "/wireless-gateway-task-definitions/{Id}", path_shape: "GetWirelessGatewayTaskDefinitionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the destinations registered to your AWS account.
    rest_operation list_destinations, "ListDestinations", ::AWS::IoTWireless::ListDestinationsRequest, ::AWS::IoTWireless::ListDestinationsResponse, "GET", "/destinations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the device profiles registered to your AWS account.
    rest_operation list_device_profiles, "ListDeviceProfiles", ::AWS::IoTWireless::ListDeviceProfilesRequest, ::AWS::IoTWireless::ListDeviceProfilesResponse, "GET", "/device-profiles",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List the Sidewalk devices in an import task and their onboarding
    # status.
    rest_operation list_devices_for_wireless_device_import_task, "ListDevicesForWirelessDeviceImportTask", ::AWS::IoTWireless::ListDevicesForWirelessDeviceImportTaskRequest, ::AWS::IoTWireless::ListDevicesForWirelessDeviceImportTaskResponse, "GET", "/wireless_device_import_task",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List event configurations where at least one event topic has been
    # enabled.
    rest_operation list_event_configurations, "ListEventConfigurations", ::AWS::IoTWireless::ListEventConfigurationsRequest, ::AWS::IoTWireless::ListEventConfigurationsResponse, "GET", "/event-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the FUOTA tasks registered to your AWS account.
    rest_operation list_fuota_tasks, "ListFuotaTasks", ::AWS::IoTWireless::ListFuotaTasksRequest, ::AWS::IoTWireless::ListFuotaTasksResponse, "GET", "/fuota-tasks",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the multicast groups registered to your AWS account.
    rest_operation list_multicast_groups, "ListMulticastGroups", ::AWS::IoTWireless::ListMulticastGroupsRequest, ::AWS::IoTWireless::ListMulticastGroupsResponse, "GET", "/multicast-groups",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List all multicast groups associated with a FUOTA task.
    rest_operation list_multicast_groups_by_fuota_task, "ListMulticastGroupsByFuotaTask", ::AWS::IoTWireless::ListMulticastGroupsByFuotaTaskRequest, ::AWS::IoTWireless::ListMulticastGroupsByFuotaTaskResponse, "GET", "/fuota-tasks/{Id}/multicast-groups", path_shape: "ListMulticastGroupsByFuotaTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the network analyzer configurations.
    rest_operation list_network_analyzer_configurations, "ListNetworkAnalyzerConfigurations", ::AWS::IoTWireless::ListNetworkAnalyzerConfigurationsRequest, ::AWS::IoTWireless::ListNetworkAnalyzerConfigurationsResponse, "GET", "/network-analyzer-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the partner accounts associated with your AWS account.
    rest_operation list_partner_accounts, "ListPartnerAccounts", ::AWS::IoTWireless::ListPartnerAccountsRequest, ::AWS::IoTWireless::ListPartnerAccountsResponse, "GET", "/partner-accounts",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # **Deprecated.** This operation is no longer supported.
    #
    # List position configurations for a given resource, such as positioning
    # solvers.
    #
    # **Important:**
    #
    # This action is no longer supported. Calls to retrieve position
    # information should use the
    # [GetResourcePosition](https://docs.aws.amazon.com/iot-wireless/latest/apireference/API_GetResourcePosition.html)
    # API operation instead.
    @[Deprecated("This operation is no longer supported.")]
    rest_operation list_position_configurations, "ListPositionConfigurations", ::AWS::IoTWireless::ListPositionConfigurationsRequest, ::AWS::IoTWireless::ListPositionConfigurationsResponse, "GET", "/position-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List queued messages in the downlink queue.
    rest_operation list_queued_messages, "ListQueuedMessages", ::AWS::IoTWireless::ListQueuedMessagesRequest, ::AWS::IoTWireless::ListQueuedMessagesResponse, "GET", "/wireless-devices/{Id}/data", path_shape: "ListQueuedMessagesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the service profiles registered to your AWS account.
    rest_operation list_service_profiles, "ListServiceProfiles", ::AWS::IoTWireless::ListServiceProfilesRequest, ::AWS::IoTWireless::ListServiceProfilesResponse, "GET", "/service-profiles",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the tags (metadata) you have assigned to the resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoTWireless::ListTagsForResourceRequest, ::AWS::IoTWireless::ListTagsForResourceResponse, "GET", "/tags",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List of import tasks and summary information of onboarding status of
    # devices in each import task.
    rest_operation list_wireless_device_import_tasks, "ListWirelessDeviceImportTasks", ::AWS::IoTWireless::ListWirelessDeviceImportTasksRequest, ::AWS::IoTWireless::ListWirelessDeviceImportTasksResponse, "GET", "/wireless_device_import_tasks",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the wireless devices registered to your AWS account.
    rest_operation list_wireless_devices, "ListWirelessDevices", ::AWS::IoTWireless::ListWirelessDevicesRequest, ::AWS::IoTWireless::ListWirelessDevicesResponse, "GET", "/wireless-devices",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the wireless gateways registered to your AWS account.
    rest_operation list_wireless_gateways, "ListWirelessGateways", ::AWS::IoTWireless::ListWirelessGatewaysRequest, ::AWS::IoTWireless::ListWirelessGatewaysResponse, "GET", "/wireless-gateways",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List the wireless gateway tasks definitions registered to your AWS
    # account.
    rest_operation list_wireless_gateway_task_definitions, "ListWirelessGatewayTaskDefinitions", ::AWS::IoTWireless::ListWirelessGatewayTaskDefinitionsRequest, ::AWS::IoTWireless::ListWirelessGatewayTaskDefinitionsResponse, "GET", "/wireless-gateway-task-definitions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # **Deprecated.** This operation is no longer supported.
    #
    # Put position configuration for a given resource.
    #
    # **Important:**
    #
    # This action is no longer supported. Calls to update the position
    # configuration should use the
    # [UpdateResourcePosition](https://docs.aws.amazon.com/iot-wireless/latest/apireference/API_UpdateResourcePosition.html)
    # API operation instead.
    @[Deprecated("This operation is no longer supported.")]
    rest_operation put_position_configuration, "PutPositionConfiguration", ::AWS::IoTWireless::PutPositionConfigurationRequest, ::AWS::IoTWireless::PutPositionConfigurationResponse, "PUT", "/position-configurations/{ResourceIdentifier}", path_shape: "PutPositionConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sets the log-level override for a resource ID and resource type. A
    # limit of 200 log level override can be set per account.
    rest_operation put_resource_log_level, "PutResourceLogLevel", ::AWS::IoTWireless::PutResourceLogLevelRequest, ::AWS::IoTWireless::PutResourceLogLevelResponse, "PUT", "/log-levels/{ResourceIdentifier}", path_shape: "PutResourceLogLevelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes the log-level overrides for all resources; wireless devices,
    # wireless gateways, and FUOTA tasks.
    rest_operation reset_all_resource_log_levels, "ResetAllResourceLogLevels", ::AWS::IoTWireless::ResetAllResourceLogLevelsRequest, ::AWS::IoTWireless::ResetAllResourceLogLevelsResponse, "DELETE", "/log-levels",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes the log-level override, if any, for a specific resource ID and
    # resource type. It can be used for a wireless device, a wireless
    # gateway, or a FUOTA task.
    rest_operation reset_resource_log_level, "ResetResourceLogLevel", ::AWS::IoTWireless::ResetResourceLogLevelRequest, ::AWS::IoTWireless::ResetResourceLogLevelResponse, "DELETE", "/log-levels/{ResourceIdentifier}", path_shape: "ResetResourceLogLevelRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sends the specified data to a multicast group.
    rest_operation send_data_to_multicast_group, "SendDataToMulticastGroup", ::AWS::IoTWireless::SendDataToMulticastGroupRequest, ::AWS::IoTWireless::SendDataToMulticastGroupResponse, "POST", "/multicast-groups/{Id}/data", path_shape: "SendDataToMulticastGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sends a decrypted application data frame to a device.
    rest_operation send_data_to_wireless_device, "SendDataToWirelessDevice", ::AWS::IoTWireless::SendDataToWirelessDeviceRequest, ::AWS::IoTWireless::SendDataToWirelessDeviceResponse, "POST", "/wireless-devices/{Id}/data", path_shape: "SendDataToWirelessDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a bulk association of all qualifying wireless devices with a
    # multicast group.
    rest_operation start_bulk_associate_wireless_device_with_multicast_group, "StartBulkAssociateWirelessDeviceWithMulticastGroup", ::AWS::IoTWireless::StartBulkAssociateWirelessDeviceWithMulticastGroupRequest, ::AWS::IoTWireless::StartBulkAssociateWirelessDeviceWithMulticastGroupResponse, "PATCH", "/multicast-groups/{Id}/bulk", path_shape: "StartBulkAssociateWirelessDeviceWithMulticastGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a bulk disassociatin of all qualifying wireless devices from a
    # multicast group.
    rest_operation start_bulk_disassociate_wireless_device_from_multicast_group, "StartBulkDisassociateWirelessDeviceFromMulticastGroup", ::AWS::IoTWireless::StartBulkDisassociateWirelessDeviceFromMulticastGroupRequest, ::AWS::IoTWireless::StartBulkDisassociateWirelessDeviceFromMulticastGroupResponse, "POST", "/multicast-groups/{Id}/bulk", path_shape: "StartBulkDisassociateWirelessDeviceFromMulticastGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a FUOTA task.
    rest_operation start_fuota_task, "StartFuotaTask", ::AWS::IoTWireless::StartFuotaTaskRequest, ::AWS::IoTWireless::StartFuotaTaskResponse, "PUT", "/fuota-tasks/{Id}", path_shape: "StartFuotaTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts a multicast group session.
    rest_operation start_multicast_group_session, "StartMulticastGroupSession", ::AWS::IoTWireless::StartMulticastGroupSessionRequest, ::AWS::IoTWireless::StartMulticastGroupSessionResponse, "PUT", "/multicast-groups/{Id}/session", path_shape: "StartMulticastGroupSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Start import task for a single wireless device.
    rest_operation start_single_wireless_device_import_task, "StartSingleWirelessDeviceImportTask", ::AWS::IoTWireless::StartSingleWirelessDeviceImportTaskRequest, ::AWS::IoTWireless::StartSingleWirelessDeviceImportTaskResponse, "POST", "/wireless_single_device_import_task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Start import task for provisioning Sidewalk devices in bulk using an
    # S3 CSV file.
    rest_operation start_wireless_device_import_task, "StartWirelessDeviceImportTask", ::AWS::IoTWireless::StartWirelessDeviceImportTaskRequest, ::AWS::IoTWireless::StartWirelessDeviceImportTaskResponse, "POST", "/wireless_device_import_task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds a tag to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::IoTWireless::TagResourceRequest, ::AWS::IoTWireless::TagResourceResponse, "POST", "/tags",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, TooManyTagsException, ValidationException]

    # Simulates a provisioned device by sending an uplink data payload of
    # `Hello`.
    rest_operation test_wireless_device, "TestWirelessDevice", ::AWS::IoTWireless::TestWirelessDeviceRequest, ::AWS::IoTWireless::TestWirelessDeviceResponse, "POST", "/wireless-devices/{Id}/test", path_shape: "TestWirelessDeviceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes one or more tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::IoTWireless::UntagResourceRequest, ::AWS::IoTWireless::UntagResourceResponse, "DELETE", "/tags",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates properties of a destination.
    rest_operation update_destination, "UpdateDestination", ::AWS::IoTWireless::UpdateDestinationRequest, ::AWS::IoTWireless::UpdateDestinationResponse, "PATCH", "/destinations/{Name}", path_shape: "UpdateDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the event configuration based on resource types.
    rest_operation update_event_configuration_by_resource_types, "UpdateEventConfigurationByResourceTypes", ::AWS::IoTWireless::UpdateEventConfigurationByResourceTypesRequest, ::AWS::IoTWireless::UpdateEventConfigurationByResourceTypesResponse, "PATCH", "/event-configurations-resource-types",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates properties of a FUOTA task.
    rest_operation update_fuota_task, "UpdateFuotaTask", ::AWS::IoTWireless::UpdateFuotaTaskRequest, ::AWS::IoTWireless::UpdateFuotaTaskResponse, "PATCH", "/fuota-tasks/{Id}", path_shape: "UpdateFuotaTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Set default log level, or log levels by resource types. This can be
    # for wireless device, wireless gateway, or FUOTA task log options, and
    # is used to control the log messages that'll be displayed in
    # CloudWatch.
    rest_operation update_log_levels_by_resource_types, "UpdateLogLevelsByResourceTypes", ::AWS::IoTWireless::UpdateLogLevelsByResourceTypesRequest, ::AWS::IoTWireless::UpdateLogLevelsByResourceTypesResponse, "POST", "/log-levels",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the summary metric configuration.
    rest_operation update_metric_configuration, "UpdateMetricConfiguration", ::AWS::IoTWireless::UpdateMetricConfigurationRequest, ::AWS::IoTWireless::UpdateMetricConfigurationResponse, "PUT", "/metric-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates properties of a multicast group session.
    rest_operation update_multicast_group, "UpdateMulticastGroup", ::AWS::IoTWireless::UpdateMulticastGroupRequest, ::AWS::IoTWireless::UpdateMulticastGroupResponse, "PATCH", "/multicast-groups/{Id}", path_shape: "UpdateMulticastGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update network analyzer configuration.
    rest_operation update_network_analyzer_configuration, "UpdateNetworkAnalyzerConfiguration", ::AWS::IoTWireless::UpdateNetworkAnalyzerConfigurationRequest, ::AWS::IoTWireless::UpdateNetworkAnalyzerConfigurationResponse, "PATCH", "/network-analyzer-configurations/{ConfigurationName}", path_shape: "UpdateNetworkAnalyzerConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates properties of a partner account.
    rest_operation update_partner_account, "UpdatePartnerAccount", ::AWS::IoTWireless::UpdatePartnerAccountRequest, ::AWS::IoTWireless::UpdatePartnerAccountResponse, "PATCH", "/partner-accounts/{PartnerAccountId}", path_shape: "UpdatePartnerAccountRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # **Deprecated.** This operation is no longer supported.
    #
    # Update the position information of a resource.
    #
    # **Important:**
    #
    # This action is no longer supported. Calls to update the position
    # information should use the
    # [UpdateResourcePosition](https://docs.aws.amazon.com/iot-wireless/latest/apireference/API_UpdateResourcePosition.html)
    # API operation instead.
    @[Deprecated("This operation is no longer supported.")]
    rest_operation update_position, "UpdatePosition", ::AWS::IoTWireless::UpdatePositionRequest, ::AWS::IoTWireless::UpdatePositionResponse, "PATCH", "/positions/{ResourceIdentifier}", path_shape: "UpdatePositionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the event configuration for a particular resource identifier.
    rest_operation update_resource_event_configuration, "UpdateResourceEventConfiguration", ::AWS::IoTWireless::UpdateResourceEventConfigurationRequest, ::AWS::IoTWireless::UpdateResourceEventConfigurationResponse, "PATCH", "/event-configurations/{Identifier}", path_shape: "UpdateResourceEventConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the position information of a given wireless device or a
    # wireless gateway resource. The position coordinates are based on the
    # [World Geodetic System
    # (WGS84)](https://gisgeography.com/wgs84-world-geodetic-system/).
    rest_operation update_resource_position, "UpdateResourcePosition", ::AWS::IoTWireless::UpdateResourcePositionRequest, ::AWS::IoTWireless::UpdateResourcePositionResponse, "PATCH", "/resource-positions/{ResourceIdentifier}", path_shape: "UpdateResourcePositionRequest",
      body: input.geo_json_payload, content_type: "application/octet-stream",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates properties of a wireless device.
    rest_operation update_wireless_device, "UpdateWirelessDevice", ::AWS::IoTWireless::UpdateWirelessDeviceRequest, ::AWS::IoTWireless::UpdateWirelessDeviceResponse, "PATCH", "/wireless-devices/{Id}", path_shape: "UpdateWirelessDeviceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update an import task to add more devices to the task.
    rest_operation update_wireless_device_import_task, "UpdateWirelessDeviceImportTask", ::AWS::IoTWireless::UpdateWirelessDeviceImportTaskRequest, ::AWS::IoTWireless::UpdateWirelessDeviceImportTaskResponse, "PATCH", "/wireless_device_import_task/{Id}", path_shape: "UpdateWirelessDeviceImportTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates properties of a wireless gateway.
    rest_operation update_wireless_gateway, "UpdateWirelessGateway", ::AWS::IoTWireless::UpdateWirelessGatewayRequest, ::AWS::IoTWireless::UpdateWirelessGatewayResponse, "PATCH", "/wireless-gateways/{Id}", path_shape: "UpdateWirelessGatewayRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_destinations_pages(input : ListDestinationsRequest) : ::Iterator(ListDestinationsResponse)
      Paginators::ListDestinations.new(self, input)
    end

    define_kwargs_overload(:list_destinations_pages, ListDestinationsRequest, ::Iterator(ListDestinationsResponse))

    def list_destinations_each_item(input : ListDestinationsRequest) : ::Iterator(Destinations)
      list_destinations_pages(input).flat_map do |page|
        page.destination_list || ::Array(Destinations?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_destinations_each_item, ListDestinationsRequest, ::Iterator(Destinations))

    def list_device_profiles_pages(input : ListDeviceProfilesRequest) : ::Iterator(ListDeviceProfilesResponse)
      Paginators::ListDeviceProfiles.new(self, input)
    end

    define_kwargs_overload(:list_device_profiles_pages, ListDeviceProfilesRequest, ::Iterator(ListDeviceProfilesResponse))

    def list_device_profiles_each_item(input : ListDeviceProfilesRequest) : ::Iterator(DeviceProfile)
      list_device_profiles_pages(input).flat_map do |page|
        page.device_profile_list || ::Array(DeviceProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_device_profiles_each_item, ListDeviceProfilesRequest, ::Iterator(DeviceProfile))

    def list_fuota_tasks_pages(input : ListFuotaTasksRequest) : ::Iterator(ListFuotaTasksResponse)
      Paginators::ListFuotaTasks.new(self, input)
    end

    define_kwargs_overload(:list_fuota_tasks_pages, ListFuotaTasksRequest, ::Iterator(ListFuotaTasksResponse))

    def list_fuota_tasks_each_item(input : ListFuotaTasksRequest) : ::Iterator(FuotaTask)
      list_fuota_tasks_pages(input).flat_map do |page|
        page.fuota_task_list || ::Array(FuotaTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fuota_tasks_each_item, ListFuotaTasksRequest, ::Iterator(FuotaTask))

    def list_multicast_groups_pages(input : ListMulticastGroupsRequest) : ::Iterator(ListMulticastGroupsResponse)
      Paginators::ListMulticastGroups.new(self, input)
    end

    define_kwargs_overload(:list_multicast_groups_pages, ListMulticastGroupsRequest, ::Iterator(ListMulticastGroupsResponse))

    def list_multicast_groups_each_item(input : ListMulticastGroupsRequest) : ::Iterator(MulticastGroup)
      list_multicast_groups_pages(input).flat_map do |page|
        page.multicast_group_list || ::Array(MulticastGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_multicast_groups_each_item, ListMulticastGroupsRequest, ::Iterator(MulticastGroup))

    def list_multicast_groups_by_fuota_task_pages(input : ListMulticastGroupsByFuotaTaskRequest) : ::Iterator(ListMulticastGroupsByFuotaTaskResponse)
      Paginators::ListMulticastGroupsByFuotaTask.new(self, input)
    end

    define_kwargs_overload(:list_multicast_groups_by_fuota_task_pages, ListMulticastGroupsByFuotaTaskRequest, ::Iterator(ListMulticastGroupsByFuotaTaskResponse))

    def list_multicast_groups_by_fuota_task_each_item(input : ListMulticastGroupsByFuotaTaskRequest) : ::Iterator(MulticastGroupByFuotaTask)
      list_multicast_groups_by_fuota_task_pages(input).flat_map do |page|
        page.multicast_group_list || ::Array(MulticastGroupByFuotaTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_multicast_groups_by_fuota_task_each_item, ListMulticastGroupsByFuotaTaskRequest, ::Iterator(MulticastGroupByFuotaTask))

    def list_network_analyzer_configurations_pages(input : ListNetworkAnalyzerConfigurationsRequest) : ::Iterator(ListNetworkAnalyzerConfigurationsResponse)
      Paginators::ListNetworkAnalyzerConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_network_analyzer_configurations_pages, ListNetworkAnalyzerConfigurationsRequest, ::Iterator(ListNetworkAnalyzerConfigurationsResponse))

    def list_network_analyzer_configurations_each_item(input : ListNetworkAnalyzerConfigurationsRequest) : ::Iterator(NetworkAnalyzerConfigurations)
      list_network_analyzer_configurations_pages(input).flat_map do |page|
        page.network_analyzer_configuration_list || ::Array(NetworkAnalyzerConfigurations?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_network_analyzer_configurations_each_item, ListNetworkAnalyzerConfigurationsRequest, ::Iterator(NetworkAnalyzerConfigurations))

    def list_position_configurations_pages(input : ListPositionConfigurationsRequest) : ::Iterator(ListPositionConfigurationsResponse)
      Paginators::ListPositionConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_position_configurations_pages, ListPositionConfigurationsRequest, ::Iterator(ListPositionConfigurationsResponse))

    def list_position_configurations_each_item(input : ListPositionConfigurationsRequest) : ::Iterator(PositionConfigurationItem)
      list_position_configurations_pages(input).flat_map do |page|
        page.position_configuration_list || ::Array(PositionConfigurationItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_position_configurations_each_item, ListPositionConfigurationsRequest, ::Iterator(PositionConfigurationItem))

    def list_queued_messages_pages(input : ListQueuedMessagesRequest) : ::Iterator(ListQueuedMessagesResponse)
      Paginators::ListQueuedMessages.new(self, input)
    end

    define_kwargs_overload(:list_queued_messages_pages, ListQueuedMessagesRequest, ::Iterator(ListQueuedMessagesResponse))

    def list_queued_messages_each_item(input : ListQueuedMessagesRequest) : ::Iterator(DownlinkQueueMessage)
      list_queued_messages_pages(input).flat_map do |page|
        page.downlink_queue_messages_list || ::Array(DownlinkQueueMessage?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_queued_messages_each_item, ListQueuedMessagesRequest, ::Iterator(DownlinkQueueMessage))

    def list_service_profiles_pages(input : ListServiceProfilesRequest) : ::Iterator(ListServiceProfilesResponse)
      Paginators::ListServiceProfiles.new(self, input)
    end

    define_kwargs_overload(:list_service_profiles_pages, ListServiceProfilesRequest, ::Iterator(ListServiceProfilesResponse))

    def list_service_profiles_each_item(input : ListServiceProfilesRequest) : ::Iterator(ServiceProfile)
      list_service_profiles_pages(input).flat_map do |page|
        page.service_profile_list || ::Array(ServiceProfile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_profiles_each_item, ListServiceProfilesRequest, ::Iterator(ServiceProfile))

    def list_wireless_devices_pages(input : ListWirelessDevicesRequest) : ::Iterator(ListWirelessDevicesResponse)
      Paginators::ListWirelessDevices.new(self, input)
    end

    define_kwargs_overload(:list_wireless_devices_pages, ListWirelessDevicesRequest, ::Iterator(ListWirelessDevicesResponse))

    def list_wireless_devices_each_item(input : ListWirelessDevicesRequest) : ::Iterator(WirelessDeviceStatistics)
      list_wireless_devices_pages(input).flat_map do |page|
        page.wireless_device_list || ::Array(WirelessDeviceStatistics?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_wireless_devices_each_item, ListWirelessDevicesRequest, ::Iterator(WirelessDeviceStatistics))

    def list_wireless_gateways_pages(input : ListWirelessGatewaysRequest) : ::Iterator(ListWirelessGatewaysResponse)
      Paginators::ListWirelessGateways.new(self, input)
    end

    define_kwargs_overload(:list_wireless_gateways_pages, ListWirelessGatewaysRequest, ::Iterator(ListWirelessGatewaysResponse))

    def list_wireless_gateways_each_item(input : ListWirelessGatewaysRequest) : ::Iterator(WirelessGatewayStatistics)
      list_wireless_gateways_pages(input).flat_map do |page|
        page.wireless_gateway_list || ::Array(WirelessGatewayStatistics?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_wireless_gateways_each_item, ListWirelessGatewaysRequest, ::Iterator(WirelessGatewayStatistics))
    OPERATIONS = {
      {name: :associate_aws_account_with_partner_account, input: AssociateAwsAccountWithPartnerAccountRequest, output: AssociateAwsAccountWithPartnerAccountResponse, kind: :request},
      {name: :associate_multicast_group_with_fuota_task, input: AssociateMulticastGroupWithFuotaTaskRequest, output: AssociateMulticastGroupWithFuotaTaskResponse, kind: :request},
      {name: :associate_wireless_device_with_fuota_task, input: AssociateWirelessDeviceWithFuotaTaskRequest, output: AssociateWirelessDeviceWithFuotaTaskResponse, kind: :request},
      {name: :associate_wireless_device_with_multicast_group, input: AssociateWirelessDeviceWithMulticastGroupRequest, output: AssociateWirelessDeviceWithMulticastGroupResponse, kind: :request},
      {name: :associate_wireless_device_with_thing, input: AssociateWirelessDeviceWithThingRequest, output: AssociateWirelessDeviceWithThingResponse, kind: :request},
      {name: :associate_wireless_gateway_with_certificate, input: AssociateWirelessGatewayWithCertificateRequest, output: AssociateWirelessGatewayWithCertificateResponse, kind: :request},
      {name: :associate_wireless_gateway_with_thing, input: AssociateWirelessGatewayWithThingRequest, output: AssociateWirelessGatewayWithThingResponse, kind: :request},
      {name: :cancel_multicast_group_session, input: CancelMulticastGroupSessionRequest, output: CancelMulticastGroupSessionResponse, kind: :request},
      {name: :create_destination, input: CreateDestinationRequest, output: CreateDestinationResponse, kind: :request},
      {name: :create_device_profile, input: CreateDeviceProfileRequest, output: CreateDeviceProfileResponse, kind: :request},
      {name: :create_fuota_task, input: CreateFuotaTaskRequest, output: CreateFuotaTaskResponse, kind: :request},
      {name: :create_multicast_group, input: CreateMulticastGroupRequest, output: CreateMulticastGroupResponse, kind: :request},
      {name: :create_network_analyzer_configuration, input: CreateNetworkAnalyzerConfigurationRequest, output: CreateNetworkAnalyzerConfigurationResponse, kind: :request},
      {name: :create_service_profile, input: CreateServiceProfileRequest, output: CreateServiceProfileResponse, kind: :request},
      {name: :create_wireless_device, input: CreateWirelessDeviceRequest, output: CreateWirelessDeviceResponse, kind: :request},
      {name: :create_wireless_gateway, input: CreateWirelessGatewayRequest, output: CreateWirelessGatewayResponse, kind: :request},
      {name: :create_wireless_gateway_task, input: CreateWirelessGatewayTaskRequest, output: CreateWirelessGatewayTaskResponse, kind: :request},
      {name: :create_wireless_gateway_task_definition, input: CreateWirelessGatewayTaskDefinitionRequest, output: CreateWirelessGatewayTaskDefinitionResponse, kind: :request},
      {name: :delete_destination, input: DeleteDestinationRequest, output: DeleteDestinationResponse, kind: :request},
      {name: :delete_device_profile, input: DeleteDeviceProfileRequest, output: DeleteDeviceProfileResponse, kind: :request},
      {name: :delete_fuota_task, input: DeleteFuotaTaskRequest, output: DeleteFuotaTaskResponse, kind: :request},
      {name: :delete_multicast_group, input: DeleteMulticastGroupRequest, output: DeleteMulticastGroupResponse, kind: :request},
      {name: :delete_network_analyzer_configuration, input: DeleteNetworkAnalyzerConfigurationRequest, output: DeleteNetworkAnalyzerConfigurationResponse, kind: :request},
      {name: :delete_queued_messages, input: DeleteQueuedMessagesRequest, output: DeleteQueuedMessagesResponse, kind: :request},
      {name: :delete_service_profile, input: DeleteServiceProfileRequest, output: DeleteServiceProfileResponse, kind: :request},
      {name: :delete_wireless_device, input: DeleteWirelessDeviceRequest, output: DeleteWirelessDeviceResponse, kind: :request},
      {name: :delete_wireless_device_import_task, input: DeleteWirelessDeviceImportTaskRequest, output: DeleteWirelessDeviceImportTaskResponse, kind: :request},
      {name: :delete_wireless_gateway, input: DeleteWirelessGatewayRequest, output: DeleteWirelessGatewayResponse, kind: :request},
      {name: :delete_wireless_gateway_task, input: DeleteWirelessGatewayTaskRequest, output: DeleteWirelessGatewayTaskResponse, kind: :request},
      {name: :delete_wireless_gateway_task_definition, input: DeleteWirelessGatewayTaskDefinitionRequest, output: DeleteWirelessGatewayTaskDefinitionResponse, kind: :request},
      {name: :deregister_wireless_device, input: DeregisterWirelessDeviceRequest, output: DeregisterWirelessDeviceResponse, kind: :request},
      {name: :disassociate_aws_account_from_partner_account, input: DisassociateAwsAccountFromPartnerAccountRequest, output: DisassociateAwsAccountFromPartnerAccountResponse, kind: :request},
      {name: :disassociate_multicast_group_from_fuota_task, input: DisassociateMulticastGroupFromFuotaTaskRequest, output: DisassociateMulticastGroupFromFuotaTaskResponse, kind: :request},
      {name: :disassociate_wireless_device_from_fuota_task, input: DisassociateWirelessDeviceFromFuotaTaskRequest, output: DisassociateWirelessDeviceFromFuotaTaskResponse, kind: :request},
      {name: :disassociate_wireless_device_from_multicast_group, input: DisassociateWirelessDeviceFromMulticastGroupRequest, output: DisassociateWirelessDeviceFromMulticastGroupResponse, kind: :request},
      {name: :disassociate_wireless_device_from_thing, input: DisassociateWirelessDeviceFromThingRequest, output: DisassociateWirelessDeviceFromThingResponse, kind: :request},
      {name: :disassociate_wireless_gateway_from_certificate, input: DisassociateWirelessGatewayFromCertificateRequest, output: DisassociateWirelessGatewayFromCertificateResponse, kind: :request},
      {name: :disassociate_wireless_gateway_from_thing, input: DisassociateWirelessGatewayFromThingRequest, output: DisassociateWirelessGatewayFromThingResponse, kind: :request},
      {name: :get_destination, input: GetDestinationRequest, output: GetDestinationResponse, kind: :request},
      {name: :get_device_profile, input: GetDeviceProfileRequest, output: GetDeviceProfileResponse, kind: :request},
      {name: :get_event_configuration_by_resource_types, input: GetEventConfigurationByResourceTypesRequest, output: GetEventConfigurationByResourceTypesResponse, kind: :request},
      {name: :get_fuota_task, input: GetFuotaTaskRequest, output: GetFuotaTaskResponse, kind: :request},
      {name: :get_log_levels_by_resource_types, input: GetLogLevelsByResourceTypesRequest, output: GetLogLevelsByResourceTypesResponse, kind: :request},
      {name: :get_metric_configuration, input: GetMetricConfigurationRequest, output: GetMetricConfigurationResponse, kind: :request},
      {name: :get_metrics, input: GetMetricsRequest, output: GetMetricsResponse, kind: :request},
      {name: :get_multicast_group, input: GetMulticastGroupRequest, output: GetMulticastGroupResponse, kind: :request},
      {name: :get_multicast_group_session, input: GetMulticastGroupSessionRequest, output: GetMulticastGroupSessionResponse, kind: :request},
      {name: :get_network_analyzer_configuration, input: GetNetworkAnalyzerConfigurationRequest, output: GetNetworkAnalyzerConfigurationResponse, kind: :request},
      {name: :get_partner_account, input: GetPartnerAccountRequest, output: GetPartnerAccountResponse, kind: :request},
      {name: :get_position, input: GetPositionRequest, output: GetPositionResponse, kind: :request},
      {name: :get_position_configuration, input: GetPositionConfigurationRequest, output: GetPositionConfigurationResponse, kind: :request},
      {name: :get_position_estimate, input: GetPositionEstimateRequest, output: GetPositionEstimateResponse, kind: :request},
      {name: :get_resource_event_configuration, input: GetResourceEventConfigurationRequest, output: GetResourceEventConfigurationResponse, kind: :request},
      {name: :get_resource_log_level, input: GetResourceLogLevelRequest, output: GetResourceLogLevelResponse, kind: :request},
      {name: :get_resource_position, input: GetResourcePositionRequest, output: GetResourcePositionResponse, kind: :request},
      {name: :get_service_endpoint, input: GetServiceEndpointRequest, output: GetServiceEndpointResponse, kind: :request},
      {name: :get_service_profile, input: GetServiceProfileRequest, output: GetServiceProfileResponse, kind: :request},
      {name: :get_wireless_device, input: GetWirelessDeviceRequest, output: GetWirelessDeviceResponse, kind: :request},
      {name: :get_wireless_device_import_task, input: GetWirelessDeviceImportTaskRequest, output: GetWirelessDeviceImportTaskResponse, kind: :request},
      {name: :get_wireless_device_statistics, input: GetWirelessDeviceStatisticsRequest, output: GetWirelessDeviceStatisticsResponse, kind: :request},
      {name: :get_wireless_gateway, input: GetWirelessGatewayRequest, output: GetWirelessGatewayResponse, kind: :request},
      {name: :get_wireless_gateway_certificate, input: GetWirelessGatewayCertificateRequest, output: GetWirelessGatewayCertificateResponse, kind: :request},
      {name: :get_wireless_gateway_firmware_information, input: GetWirelessGatewayFirmwareInformationRequest, output: GetWirelessGatewayFirmwareInformationResponse, kind: :request},
      {name: :get_wireless_gateway_statistics, input: GetWirelessGatewayStatisticsRequest, output: GetWirelessGatewayStatisticsResponse, kind: :request},
      {name: :get_wireless_gateway_task, input: GetWirelessGatewayTaskRequest, output: GetWirelessGatewayTaskResponse, kind: :request},
      {name: :get_wireless_gateway_task_definition, input: GetWirelessGatewayTaskDefinitionRequest, output: GetWirelessGatewayTaskDefinitionResponse, kind: :request},
      {name: :list_destinations, input: ListDestinationsRequest, output: ListDestinationsResponse, kind: :request},
      {name: :list_device_profiles, input: ListDeviceProfilesRequest, output: ListDeviceProfilesResponse, kind: :request},
      {name: :list_devices_for_wireless_device_import_task, input: ListDevicesForWirelessDeviceImportTaskRequest, output: ListDevicesForWirelessDeviceImportTaskResponse, kind: :request},
      {name: :list_event_configurations, input: ListEventConfigurationsRequest, output: ListEventConfigurationsResponse, kind: :request},
      {name: :list_fuota_tasks, input: ListFuotaTasksRequest, output: ListFuotaTasksResponse, kind: :request},
      {name: :list_multicast_groups, input: ListMulticastGroupsRequest, output: ListMulticastGroupsResponse, kind: :request},
      {name: :list_multicast_groups_by_fuota_task, input: ListMulticastGroupsByFuotaTaskRequest, output: ListMulticastGroupsByFuotaTaskResponse, kind: :request},
      {name: :list_network_analyzer_configurations, input: ListNetworkAnalyzerConfigurationsRequest, output: ListNetworkAnalyzerConfigurationsResponse, kind: :request},
      {name: :list_partner_accounts, input: ListPartnerAccountsRequest, output: ListPartnerAccountsResponse, kind: :request},
      {name: :list_position_configurations, input: ListPositionConfigurationsRequest, output: ListPositionConfigurationsResponse, kind: :request},
      {name: :list_queued_messages, input: ListQueuedMessagesRequest, output: ListQueuedMessagesResponse, kind: :request},
      {name: :list_service_profiles, input: ListServiceProfilesRequest, output: ListServiceProfilesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_wireless_device_import_tasks, input: ListWirelessDeviceImportTasksRequest, output: ListWirelessDeviceImportTasksResponse, kind: :request},
      {name: :list_wireless_devices, input: ListWirelessDevicesRequest, output: ListWirelessDevicesResponse, kind: :request},
      {name: :list_wireless_gateways, input: ListWirelessGatewaysRequest, output: ListWirelessGatewaysResponse, kind: :request},
      {name: :list_wireless_gateway_task_definitions, input: ListWirelessGatewayTaskDefinitionsRequest, output: ListWirelessGatewayTaskDefinitionsResponse, kind: :request},
      {name: :put_position_configuration, input: PutPositionConfigurationRequest, output: PutPositionConfigurationResponse, kind: :request},
      {name: :put_resource_log_level, input: PutResourceLogLevelRequest, output: PutResourceLogLevelResponse, kind: :request},
      {name: :reset_all_resource_log_levels, input: ResetAllResourceLogLevelsRequest, output: ResetAllResourceLogLevelsResponse, kind: :request},
      {name: :reset_resource_log_level, input: ResetResourceLogLevelRequest, output: ResetResourceLogLevelResponse, kind: :request},
      {name: :send_data_to_multicast_group, input: SendDataToMulticastGroupRequest, output: SendDataToMulticastGroupResponse, kind: :request},
      {name: :send_data_to_wireless_device, input: SendDataToWirelessDeviceRequest, output: SendDataToWirelessDeviceResponse, kind: :request},
      {name: :start_bulk_associate_wireless_device_with_multicast_group, input: StartBulkAssociateWirelessDeviceWithMulticastGroupRequest, output: StartBulkAssociateWirelessDeviceWithMulticastGroupResponse, kind: :request},
      {name: :start_bulk_disassociate_wireless_device_from_multicast_group, input: StartBulkDisassociateWirelessDeviceFromMulticastGroupRequest, output: StartBulkDisassociateWirelessDeviceFromMulticastGroupResponse, kind: :request},
      {name: :start_fuota_task, input: StartFuotaTaskRequest, output: StartFuotaTaskResponse, kind: :request},
      {name: :start_multicast_group_session, input: StartMulticastGroupSessionRequest, output: StartMulticastGroupSessionResponse, kind: :request},
      {name: :start_single_wireless_device_import_task, input: StartSingleWirelessDeviceImportTaskRequest, output: StartSingleWirelessDeviceImportTaskResponse, kind: :request},
      {name: :start_wireless_device_import_task, input: StartWirelessDeviceImportTaskRequest, output: StartWirelessDeviceImportTaskResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :test_wireless_device, input: TestWirelessDeviceRequest, output: TestWirelessDeviceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_destination, input: UpdateDestinationRequest, output: UpdateDestinationResponse, kind: :request},
      {name: :update_event_configuration_by_resource_types, input: UpdateEventConfigurationByResourceTypesRequest, output: UpdateEventConfigurationByResourceTypesResponse, kind: :request},
      {name: :update_fuota_task, input: UpdateFuotaTaskRequest, output: UpdateFuotaTaskResponse, kind: :request},
      {name: :update_log_levels_by_resource_types, input: UpdateLogLevelsByResourceTypesRequest, output: UpdateLogLevelsByResourceTypesResponse, kind: :request},
      {name: :update_metric_configuration, input: UpdateMetricConfigurationRequest, output: UpdateMetricConfigurationResponse, kind: :request},
      {name: :update_multicast_group, input: UpdateMulticastGroupRequest, output: UpdateMulticastGroupResponse, kind: :request},
      {name: :update_network_analyzer_configuration, input: UpdateNetworkAnalyzerConfigurationRequest, output: UpdateNetworkAnalyzerConfigurationResponse, kind: :request},
      {name: :update_partner_account, input: UpdatePartnerAccountRequest, output: UpdatePartnerAccountResponse, kind: :request},
      {name: :update_position, input: UpdatePositionRequest, output: UpdatePositionResponse, kind: :request},
      {name: :update_resource_event_configuration, input: UpdateResourceEventConfigurationRequest, output: UpdateResourceEventConfigurationResponse, kind: :request},
      {name: :update_resource_position, input: UpdateResourcePositionRequest, output: UpdateResourcePositionResponse, kind: :request},
      {name: :update_wireless_device, input: UpdateWirelessDeviceRequest, output: UpdateWirelessDeviceResponse, kind: :request},
      {name: :update_wireless_device_import_task, input: UpdateWirelessDeviceImportTaskRequest, output: UpdateWirelessDeviceImportTaskResponse, kind: :request},
      {name: :update_wireless_gateway, input: UpdateWirelessGatewayRequest, output: UpdateWirelessGatewayResponse, kind: :request},
    }
  end
end
