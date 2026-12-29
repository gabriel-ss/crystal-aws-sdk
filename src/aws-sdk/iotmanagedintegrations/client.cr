require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTManagedIntegrations
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("api.iotmanagedintegrations", config, signing_name: "iotmanagedintegrations", sdk_id: "IoT Managed Integrations")
    end

    # Returns the IoT managed integrations custom endpoint.
    rest_operation get_custom_endpoint, "GetCustomEndpoint", ::AWS::IoTManagedIntegrations::GetCustomEndpointRequest, ::AWS::IoTManagedIntegrations::GetCustomEndpointResponse, "GET", "/custom-endpoint",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists the tags for a specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoTManagedIntegrations::ListTagsForResourceRequest, ::AWS::IoTManagedIntegrations::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException],
      traits: {response_contains_sensitive: true}

    # Customers can request IoT managed integrations to manage the server
    # trust for them or bring their own external server trusts for the
    # custom domain. Returns an IoT managed integrations endpoint.
    rest_operation register_custom_endpoint, "RegisterCustomEndpoint", ::AWS::IoTManagedIntegrations::RegisterCustomEndpointRequest, ::AWS::IoTManagedIntegrations::RegisterCustomEndpointResponse, "POST", "/custom-endpoint",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Relays third-party device events for a connector such as a new device
    # or a device state change event.
    rest_operation send_connector_event, "SendConnectorEvent", ::AWS::IoTManagedIntegrations::SendConnectorEventRequest, ::AWS::IoTManagedIntegrations::SendConnectorEventResponse, "POST", "/connector-event/{ConnectorId}", path_shape: "SendConnectorEventRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Adds tags to a specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::IoTManagedIntegrations::TagResourceRequest, ::AWS::IoTManagedIntegrations::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Removes tags from a specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::IoTManagedIntegrations::UntagResourceRequest, ::AWS::IoTManagedIntegrations::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [ConflictException, InvalidRequestException, ResourceNotFoundException, ThrottlingException, UnauthorizedException]

    # Creates a new account association via the destination id.
    rest_operation create_account_association, "CreateAccountAssociation", ::AWS::IoTManagedIntegrations::CreateAccountAssociationRequest, ::AWS::IoTManagedIntegrations::CreateAccountAssociationResponse, "POST", "/account-associations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Get an account association for an Amazon Web Services account linked
    # to a customer-managed destination.
    rest_operation get_account_association, "GetAccountAssociation", ::AWS::IoTManagedIntegrations::GetAccountAssociationRequest, ::AWS::IoTManagedIntegrations::GetAccountAssociationResponse, "GET", "/account-associations/{AccountAssociationId}", path_shape: "GetAccountAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the properties of an existing account association.
    rest_operation update_account_association, "UpdateAccountAssociation", ::AWS::IoTManagedIntegrations::UpdateAccountAssociationRequest, nil, "PUT", "/account-associations/{AccountAssociationId}", return_type: Nil, path_shape: "UpdateAccountAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Remove a third-party account association for an end user.
    #
    # **Note:**
    #
    # You must first call the `DeregisterAccountAssociation` to remove the
    # connection between the managed thing and the third-party account
    # before calling the `DeleteAccountAssociation` API.
    rest_operation delete_account_association, "DeleteAccountAssociation", ::AWS::IoTManagedIntegrations::DeleteAccountAssociationRequest, nil, "DELETE", "/account-associations/{AccountAssociationId}", return_type: Nil, path_shape: "DeleteAccountAssociationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Lists all account associations, with optional filtering by connector
    # destination ID.
    rest_operation list_account_associations, "ListAccountAssociations", ::AWS::IoTManagedIntegrations::ListAccountAssociationsRequest, ::AWS::IoTManagedIntegrations::ListAccountAssociationsResponse, "GET", "/account-associations",
      errors: [AccessDeniedException, InternalServerException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Initiates a refresh of an existing account association to update its
    # authorization and connection status.
    rest_operation start_account_association_refresh, "StartAccountAssociationRefresh", ::AWS::IoTManagedIntegrations::StartAccountAssociationRefreshRequest, ::AWS::IoTManagedIntegrations::StartAccountAssociationRefreshResponse, "POST", "/account-associations/{AccountAssociationId}/refresh", path_shape: "StartAccountAssociationRefreshRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a C2C (cloud-to-cloud) connector.
    rest_operation create_cloud_connector, "CreateCloudConnector", ::AWS::IoTManagedIntegrations::CreateCloudConnectorRequest, ::AWS::IoTManagedIntegrations::CreateCloudConnectorResponse, "POST", "/cloud-connectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Get configuration details for a cloud connector.
    rest_operation get_cloud_connector, "GetCloudConnector", ::AWS::IoTManagedIntegrations::GetCloudConnectorRequest, ::AWS::IoTManagedIntegrations::GetCloudConnectorResponse, "GET", "/cloud-connectors/{Identifier}", path_shape: "GetCloudConnectorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update an existing cloud connector.
    rest_operation update_cloud_connector, "UpdateCloudConnector", ::AWS::IoTManagedIntegrations::UpdateCloudConnectorRequest, nil, "PUT", "/cloud-connectors/{Identifier}", return_type: Nil, path_shape: "UpdateCloudConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Delete a cloud connector.
    rest_operation delete_cloud_connector, "DeleteCloudConnector", ::AWS::IoTManagedIntegrations::DeleteCloudConnectorRequest, nil, "DELETE", "/cloud-connectors/{Identifier}", return_type: Nil, path_shape: "DeleteCloudConnectorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException]

    # Returns a list of connectors filtered by its Lambda Amazon Resource
    # Name (ARN) and `type`.
    rest_operation list_cloud_connectors, "ListCloudConnectors", ::AWS::IoTManagedIntegrations::ListCloudConnectorsRequest, ::AWS::IoTManagedIntegrations::ListCloudConnectorsResponse, "GET", "/cloud-connectors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Create a connector destination for connecting a cloud-to-cloud (C2C)
    # connector to the customer's Amazon Web Services account.
    rest_operation create_connector_destination, "CreateConnectorDestination", ::AWS::IoTManagedIntegrations::CreateConnectorDestinationRequest, ::AWS::IoTManagedIntegrations::CreateConnectorDestinationResponse, "POST", "/connector-destinations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Get connector destination details linked to a cloud-to-cloud (C2C)
    # connector.
    rest_operation get_connector_destination, "GetConnectorDestination", ::AWS::IoTManagedIntegrations::GetConnectorDestinationRequest, ::AWS::IoTManagedIntegrations::GetConnectorDestinationResponse, "GET", "/connector-destinations/{Identifier}", path_shape: "GetConnectorDestinationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the properties of an existing connector destination.
    rest_operation update_connector_destination, "UpdateConnectorDestination", ::AWS::IoTManagedIntegrations::UpdateConnectorDestinationRequest, nil, "PUT", "/connector-destinations/{Identifier}", return_type: Nil, path_shape: "UpdateConnectorDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete a connector destination linked to a cloud-to-cloud (C2C)
    # connector.
    #
    # **Note:**
    #
    # Deletion can't be done if the account association has used this
    # connector destination.
    rest_operation delete_connector_destination, "DeleteConnectorDestination", ::AWS::IoTManagedIntegrations::DeleteConnectorDestinationRequest, nil, "DELETE", "/connector-destinations/{Identifier}", return_type: Nil, path_shape: "DeleteConnectorDestinationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all connector destinations, with optional filtering by cloud
    # connector ID.
    rest_operation list_connector_destinations, "ListConnectorDestinations", ::AWS::IoTManagedIntegrations::ListConnectorDestinationsRequest, ::AWS::IoTManagedIntegrations::ListConnectorDestinationsResponse, "GET", "/connector-destinations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Create a credential locker.
    #
    # **Note:**
    #
    # This operation will not trigger the creation of all the manufacturing
    # resources.
    rest_operation create_credential_locker, "CreateCredentialLocker", ::AWS::IoTManagedIntegrations::CreateCredentialLockerRequest, ::AWS::IoTManagedIntegrations::CreateCredentialLockerResponse, "POST", "/credential-lockers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ServiceUnavailableException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Get information on an existing credential locker
    rest_operation get_credential_locker, "GetCredentialLocker", ::AWS::IoTManagedIntegrations::GetCredentialLockerRequest, ::AWS::IoTManagedIntegrations::GetCredentialLockerResponse, "GET", "/credential-lockers/{Identifier}", path_shape: "GetCredentialLockerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Delete a credential locker.
    #
    # **Note:**
    #
    # This operation can't be undone and any existing device won't be able
    # to use IoT managed integrations.
    rest_operation delete_credential_locker, "DeleteCredentialLocker", ::AWS::IoTManagedIntegrations::DeleteCredentialLockerRequest, nil, "DELETE", "/credential-lockers/{Identifier}", return_type: Nil, path_shape: "DeleteCredentialLockerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # List information on an existing credential locker.
    rest_operation list_credential_lockers, "ListCredentialLockers", ::AWS::IoTManagedIntegrations::ListCredentialLockersRequest, ::AWS::IoTManagedIntegrations::ListCredentialLockersResponse, "GET", "/credential-lockers",
      errors: [AccessDeniedException, InternalServerException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Create a notification destination such as Kinesis Data Streams that
    # receive events and notifications from Managed integrations. Managed
    # integrations uses the destination to determine where to deliver
    # notifications.
    rest_operation create_destination, "CreateDestination", ::AWS::IoTManagedIntegrations::CreateDestinationRequest, ::AWS::IoTManagedIntegrations::CreateDestinationResponse, "POST", "/destinations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a notification destination specified by name.
    rest_operation delete_destination, "DeleteDestination", ::AWS::IoTManagedIntegrations::DeleteDestinationRequest, nil, "DELETE", "/destinations/{Name}", return_type: Nil, path_shape: "DeleteDestinationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a destination by name.
    rest_operation get_destination, "GetDestination", ::AWS::IoTManagedIntegrations::GetDestinationRequest, ::AWS::IoTManagedIntegrations::GetDestinationResponse, "GET", "/destinations/{Name}", path_shape: "GetDestinationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # List all notification destinations.
    rest_operation list_destinations, "ListDestinations", ::AWS::IoTManagedIntegrations::ListDestinationsRequest, ::AWS::IoTManagedIntegrations::ListDestinationsResponse, "GET", "/destinations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Update a destination specified by name.
    rest_operation update_destination, "UpdateDestination", ::AWS::IoTManagedIntegrations::UpdateDestinationRequest, nil, "PUT", "/destinations/{Name}", return_type: Nil, path_shape: "UpdateDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # This API is used to start device discovery for hub-connected and
    # third-party-connected devices. The authentication material (install
    # code) is delivered as a message to the controller instructing it to
    # start the discovery.
    rest_operation start_device_discovery, "StartDeviceDiscovery", ::AWS::IoTManagedIntegrations::StartDeviceDiscoveryRequest, ::AWS::IoTManagedIntegrations::StartDeviceDiscoveryResponse, "POST", "/device-discoveries",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Get the current state of a device discovery.
    rest_operation get_device_discovery, "GetDeviceDiscovery", ::AWS::IoTManagedIntegrations::GetDeviceDiscoveryRequest, ::AWS::IoTManagedIntegrations::GetDeviceDiscoveryResponse, "GET", "/device-discoveries/{Identifier}", path_shape: "GetDeviceDiscoveryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists all device discovery tasks, with optional filtering by type and
    # status.
    rest_operation list_device_discoveries, "ListDeviceDiscoveries", ::AWS::IoTManagedIntegrations::ListDeviceDiscoveriesRequest, ::AWS::IoTManagedIntegrations::ListDeviceDiscoveriesResponse, "GET", "/device-discoveries",
      errors: [AccessDeniedException, InternalServerException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Lists all devices discovered during a specific device discovery task.
    rest_operation list_discovered_devices, "ListDiscoveredDevices", ::AWS::IoTManagedIntegrations::ListDiscoveredDevicesRequest, ::AWS::IoTManagedIntegrations::ListDiscoveredDevicesResponse, "GET", "/device-discoveries/{Identifier}/devices", path_shape: "ListDiscoveredDevicesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Set the event log configuration for the account, resource type, or
    # specific resource.
    rest_operation create_event_log_configuration, "CreateEventLogConfiguration", ::AWS::IoTManagedIntegrations::CreateEventLogConfigurationRequest, ::AWS::IoTManagedIntegrations::CreateEventLogConfigurationResponse, "POST", "/event-log-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete an event log configuration.
    rest_operation delete_event_log_configuration, "DeleteEventLogConfiguration", ::AWS::IoTManagedIntegrations::DeleteEventLogConfigurationRequest, nil, "DELETE", "/event-log-configurations/{Id}", return_type: Nil, path_shape: "DeleteEventLogConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get an event log configuration.
    rest_operation get_event_log_configuration, "GetEventLogConfiguration", ::AWS::IoTManagedIntegrations::GetEventLogConfigurationRequest, ::AWS::IoTManagedIntegrations::GetEventLogConfigurationResponse, "GET", "/event-log-configurations/{Id}", path_shape: "GetEventLogConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List all event log configurations for an account.
    rest_operation list_event_log_configurations, "ListEventLogConfigurations", ::AWS::IoTManagedIntegrations::ListEventLogConfigurationsRequest, ::AWS::IoTManagedIntegrations::ListEventLogConfigurationsResponse, "GET", "/event-log-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Update an event log configuration by log configuration ID.
    rest_operation update_event_log_configuration, "UpdateEventLogConfiguration", ::AWS::IoTManagedIntegrations::UpdateEventLogConfigurationRequest, nil, "PATCH", "/event-log-configurations/{Id}", return_type: Nil, path_shape: "UpdateEventLogConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get a hub configuration.
    rest_operation get_hub_configuration, "GetHubConfiguration", ::AWS::IoTManagedIntegrations::GetHubConfigurationRequest, ::AWS::IoTManagedIntegrations::GetHubConfigurationResponse, "GET", "/hub-configuration",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Update a hub configuration.
    rest_operation put_hub_configuration, "PutHubConfiguration", ::AWS::IoTManagedIntegrations::PutHubConfigurationRequest, ::AWS::IoTManagedIntegrations::PutHubConfigurationResponse, "PUT", "/hub-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Retrieves information about the default encryption configuration for
    # the Amazon Web Services account in the default or specified region.
    # For more information, see [Key
    # management](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/key-management.html)
    # in the *AWS IoT SiteWise User Guide*.
    rest_operation get_default_encryption_configuration, "GetDefaultEncryptionConfiguration", ::AWS::IoTManagedIntegrations::GetDefaultEncryptionConfigurationRequest, ::AWS::IoTManagedIntegrations::GetDefaultEncryptionConfigurationResponse, "GET", "/configuration/account/encryption",
      errors: [AccessDeniedException, InternalFailureException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Sets the default encryption configuration for the Amazon Web Services
    # account. For more information, see [Key
    # management](https://docs.aws.amazon.com/iot-sitewise/latest/userguide/key-management.html)
    # in the AWS IoT SiteWise User Guide.
    rest_operation put_default_encryption_configuration, "PutDefaultEncryptionConfiguration", ::AWS::IoTManagedIntegrations::PutDefaultEncryptionConfigurationRequest, ::AWS::IoTManagedIntegrations::PutDefaultEncryptionConfigurationResponse, "POST", "/configuration/account/encryption",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalFailureException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Deregister an account association from a managed thing.
    rest_operation deregister_account_association, "DeregisterAccountAssociation", ::AWS::IoTManagedIntegrations::DeregisterAccountAssociationRequest, nil, "PUT", "/managed-thing-associations/deregister", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all account associations for a specific managed thing.
    rest_operation list_managed_thing_account_associations, "ListManagedThingAccountAssociations", ::AWS::IoTManagedIntegrations::ListManagedThingAccountAssociationsRequest, ::AWS::IoTManagedIntegrations::ListManagedThingAccountAssociationsResponse, "GET", "/managed-thing-associations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Registers an account association with a managed thing, establishing a
    # connection between a device and a third-party account.
    rest_operation register_account_association, "RegisterAccountAssociation", ::AWS::IoTManagedIntegrations::RegisterAccountAssociationRequest, ::AWS::IoTManagedIntegrations::RegisterAccountAssociationResponse, "PUT", "/managed-thing-associations/register",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Send the command to the device represented by the managed thing.
    rest_operation send_managed_thing_command, "SendManagedThingCommand", ::AWS::IoTManagedIntegrations::SendManagedThingCommandRequest, ::AWS::IoTManagedIntegrations::SendManagedThingCommandResponse, "POST", "/managed-things-command/{ManagedThingId}", path_shape: "SendManagedThingCommandRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Creates a managed thing. A managed thing contains the device
    # identifier, protocol supported, and capabilities of the device in a
    # data model format defined by Managed integrations.
    rest_operation create_managed_thing, "CreateManagedThing", ::AWS::IoTManagedIntegrations::CreateManagedThingRequest, ::AWS::IoTManagedIntegrations::CreateManagedThingResponse, "POST", "/managed-things",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Get details of a managed thing including its attributes and
    # capabilities.
    rest_operation get_managed_thing, "GetManagedThing", ::AWS::IoTManagedIntegrations::GetManagedThingRequest, ::AWS::IoTManagedIntegrations::GetManagedThingResponse, "GET", "/managed-things/{Identifier}", path_shape: "GetManagedThingRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Update the attributes and capabilities associated with a managed
    # thing.
    rest_operation update_managed_thing, "UpdateManagedThing", ::AWS::IoTManagedIntegrations::UpdateManagedThingRequest, nil, "PUT", "/managed-things/{Identifier}", return_type: Nil, path_shape: "UpdateManagedThingRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Delete a managed thing. For direct-connected and hub-connected devices
    # connecting with Managed integrations via a controller, all of the
    # devices connected to it will have their status changed to `PENDING`.
    # It is not possible to remove a cloud-to-cloud device.
    rest_operation delete_managed_thing, "DeleteManagedThing", ::AWS::IoTManagedIntegrations::DeleteManagedThingRequest, nil, "DELETE", "/managed-things/{Identifier}", return_type: Nil, path_shape: "DeleteManagedThingRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Listing all managed things with provision for filters.
    rest_operation list_managed_things, "ListManagedThings", ::AWS::IoTManagedIntegrations::ListManagedThingsRequest, ::AWS::IoTManagedIntegrations::ListManagedThingsResponse, "GET", "/managed-things",
      errors: [AccessDeniedException, InternalServerException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Get the capabilities for a managed thing using the device ID.
    rest_operation get_managed_thing_capabilities, "GetManagedThingCapabilities", ::AWS::IoTManagedIntegrations::GetManagedThingCapabilitiesRequest, ::AWS::IoTManagedIntegrations::GetManagedThingCapabilitiesResponse, "GET", "/managed-things-capabilities/{Identifier}", path_shape: "GetManagedThingCapabilitiesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Retrieves the certificate PEM for a managed IoT thing.
    rest_operation get_managed_thing_certificate, "GetManagedThingCertificate", ::AWS::IoTManagedIntegrations::GetManagedThingCertificateRequest, ::AWS::IoTManagedIntegrations::GetManagedThingCertificateResponse, "GET", "/managed-things-certificate/{Identifier}", path_shape: "GetManagedThingCertificateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Get the connectivity status of a managed thing.
    rest_operation get_managed_thing_connectivity_data, "GetManagedThingConnectivityData", ::AWS::IoTManagedIntegrations::GetManagedThingConnectivityDataRequest, ::AWS::IoTManagedIntegrations::GetManagedThingConnectivityDataResponse, "POST", "/managed-things-connectivity-data/{Identifier}", path_shape: "GetManagedThingConnectivityDataRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Get the metadata information for a managed thing.
    #
    # **Note:**
    #
    # The `managedThing` `metadata` parameter is used for associating
    # attributes with a `managedThing` that can be used for grouping
    # over-the-air (OTA) tasks. Name value pairs in `metadata` can be used
    # in the `OtaTargetQueryString` parameter for the `CreateOtaTask` API
    # operation.
    rest_operation get_managed_thing_meta_data, "GetManagedThingMetaData", ::AWS::IoTManagedIntegrations::GetManagedThingMetaDataRequest, ::AWS::IoTManagedIntegrations::GetManagedThingMetaDataResponse, "GET", "/managed-things-metadata/{Identifier}", path_shape: "GetManagedThingMetaDataRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # List schemas associated with a managed thing.
    rest_operation list_managed_thing_schemas, "ListManagedThingSchemas", ::AWS::IoTManagedIntegrations::ListManagedThingSchemasRequest, ::AWS::IoTManagedIntegrations::ListManagedThingSchemasResponse, "GET", "/managed-thing-schemas/{Identifier}", path_shape: "ListManagedThingSchemasRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Returns the managed thing state for the given device Id.
    rest_operation get_managed_thing_state, "GetManagedThingState", ::AWS::IoTManagedIntegrations::GetManagedThingStateRequest, ::AWS::IoTManagedIntegrations::GetManagedThingStateResponse, "GET", "/managed-thing-states/{ManagedThingId}", path_shape: "GetManagedThingStateRequest",
      errors: [AccessDeniedException, InternalFailureException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a notification configuration. A configuration is a connection
    # between an event type and a destination that you have already created.
    rest_operation create_notification_configuration, "CreateNotificationConfiguration", ::AWS::IoTManagedIntegrations::CreateNotificationConfigurationRequest, ::AWS::IoTManagedIntegrations::CreateNotificationConfigurationResponse, "POST", "/notification-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a notification configuration.
    rest_operation delete_notification_configuration, "DeleteNotificationConfiguration", ::AWS::IoTManagedIntegrations::DeleteNotificationConfigurationRequest, nil, "DELETE", "/notification-configurations/{EventType}", return_type: Nil, path_shape: "DeleteNotificationConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get a notification configuration for a specified event type.
    rest_operation get_notification_configuration, "GetNotificationConfiguration", ::AWS::IoTManagedIntegrations::GetNotificationConfigurationRequest, ::AWS::IoTManagedIntegrations::GetNotificationConfigurationResponse, "GET", "/notification-configurations/{EventType}", path_shape: "GetNotificationConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # List all notification configurations.
    rest_operation list_notification_configurations, "ListNotificationConfigurations", ::AWS::IoTManagedIntegrations::ListNotificationConfigurationsRequest, ::AWS::IoTManagedIntegrations::ListNotificationConfigurationsResponse, "GET", "/notification-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Update a notification configuration.
    rest_operation update_notification_configuration, "UpdateNotificationConfiguration", ::AWS::IoTManagedIntegrations::UpdateNotificationConfigurationRequest, nil, "PUT", "/notification-configurations/{EventType}", return_type: Nil, path_shape: "UpdateNotificationConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Create a configuraiton for the over-the-air (OTA) task.
    rest_operation create_ota_task_configuration, "CreateOtaTaskConfiguration", ::AWS::IoTManagedIntegrations::CreateOtaTaskConfigurationRequest, ::AWS::IoTManagedIntegrations::CreateOtaTaskConfigurationResponse, "POST", "/ota-task-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete the over-the-air (OTA) task configuration.
    rest_operation delete_ota_task_configuration, "DeleteOtaTaskConfiguration", ::AWS::IoTManagedIntegrations::DeleteOtaTaskConfigurationRequest, nil, "DELETE", "/ota-task-configurations/{Identifier}", return_type: Nil, path_shape: "DeleteOtaTaskConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get a configuraiton for the over-the-air (OTA) task.
    rest_operation get_ota_task_configuration, "GetOtaTaskConfiguration", ::AWS::IoTManagedIntegrations::GetOtaTaskConfigurationRequest, ::AWS::IoTManagedIntegrations::GetOtaTaskConfigurationResponse, "GET", "/ota-task-configurations/{Identifier}", path_shape: "GetOtaTaskConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # List all of the over-the-air (OTA) task configurations.
    rest_operation list_ota_task_configurations, "ListOtaTaskConfigurations", ::AWS::IoTManagedIntegrations::ListOtaTaskConfigurationsRequest, ::AWS::IoTManagedIntegrations::ListOtaTaskConfigurationsResponse, "GET", "/ota-task-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Create an over-the-air (OTA) task to target a device.
    rest_operation create_ota_task, "CreateOtaTask", ::AWS::IoTManagedIntegrations::CreateOtaTaskRequest, ::AWS::IoTManagedIntegrations::CreateOtaTaskResponse, "POST", "/ota-tasks",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      idempotency_token: true

    # Get details of the over-the-air (OTA) task by its task id.
    rest_operation get_ota_task, "GetOtaTask", ::AWS::IoTManagedIntegrations::GetOtaTaskRequest, ::AWS::IoTManagedIntegrations::GetOtaTaskResponse, "GET", "/ota-tasks/{Identifier}", path_shape: "GetOtaTaskRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Update an over-the-air (OTA) task.
    rest_operation update_ota_task, "UpdateOtaTask", ::AWS::IoTManagedIntegrations::UpdateOtaTaskRequest, nil, "PUT", "/ota-tasks/{Identifier}", return_type: Nil, path_shape: "UpdateOtaTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete the over-the-air (OTA) task.
    rest_operation delete_ota_task, "DeleteOtaTask", ::AWS::IoTManagedIntegrations::DeleteOtaTaskRequest, nil, "DELETE", "/ota-tasks/{Identifier}", return_type: Nil, path_shape: "DeleteOtaTaskRequest",
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List all of the over-the-air (OTA) tasks.
    rest_operation list_ota_tasks, "ListOtaTasks", ::AWS::IoTManagedIntegrations::ListOtaTasksRequest, ::AWS::IoTManagedIntegrations::ListOtaTasksResponse, "GET", "/ota-tasks",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List all of the over-the-air (OTA) task executions.
    rest_operation list_ota_task_executions, "ListOtaTaskExecutions", ::AWS::IoTManagedIntegrations::ListOtaTaskExecutionsRequest, ::AWS::IoTManagedIntegrations::ListOtaTaskExecutionsResponse, "GET", "/ota-tasks/{Identifier}/devices", path_shape: "ListOtaTaskExecutionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Create a provisioning profile for executing device provisioning flows.
    # The provisioning profile is a document that defines the set of
    # resources and policies applied to a device during the provisioning
    # process.
    rest_operation create_provisioning_profile, "CreateProvisioningProfile", ::AWS::IoTManagedIntegrations::CreateProvisioningProfileRequest, ::AWS::IoTManagedIntegrations::CreateProvisioningProfileResponse, "POST", "/provisioning-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Get details of a provisioning profile.
    rest_operation get_provisioning_profile, "GetProvisioningProfile", ::AWS::IoTManagedIntegrations::GetProvisioningProfileRequest, ::AWS::IoTManagedIntegrations::GetProvisioningProfileResponse, "GET", "/provisioning-profiles/{Identifier}", path_shape: "GetProvisioningProfileRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Delete a provisioning profile.
    rest_operation delete_provisioning_profile, "DeleteProvisioningProfile", ::AWS::IoTManagedIntegrations::DeleteProvisioningProfileRequest, nil, "DELETE", "/provisioning-profiles/{Identifier}", return_type: Nil, path_shape: "DeleteProvisioningProfileRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # List the provisioning profiles within the Amazon Web Services account.
    rest_operation list_provisioning_profiles, "ListProvisioningProfiles", ::AWS::IoTManagedIntegrations::ListProvisioningProfilesRequest, ::AWS::IoTManagedIntegrations::ListProvisioningProfilesResponse, "GET", "/provisioning-profiles",
      errors: [AccessDeniedException, InternalServerException, ServiceUnavailableException, ThrottlingException, UnauthorizedException, ValidationException]

    # Get the runtime log configuration for a specific managed thing.
    rest_operation get_runtime_log_configuration, "GetRuntimeLogConfiguration", ::AWS::IoTManagedIntegrations::GetRuntimeLogConfigurationRequest, ::AWS::IoTManagedIntegrations::GetRuntimeLogConfigurationResponse, "GET", "/runtime-log-configurations/{ManagedThingId}", path_shape: "GetRuntimeLogConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Set the runtime log configuration for a specific managed thing.
    rest_operation put_runtime_log_configuration, "PutRuntimeLogConfiguration", ::AWS::IoTManagedIntegrations::PutRuntimeLogConfigurationRequest, nil, "PUT", "/runtime-log-configurations/{ManagedThingId}", return_type: Nil, path_shape: "PutRuntimeLogConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Reset a runtime log configuration for a specific managed thing.
    rest_operation reset_runtime_log_configuration, "ResetRuntimeLogConfiguration", ::AWS::IoTManagedIntegrations::ResetRuntimeLogConfigurationRequest, nil, "DELETE", "/runtime-log-configurations/{ManagedThingId}", return_type: Nil, path_shape: "ResetRuntimeLogConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets a schema version with the provided information.
    rest_operation get_schema_version, "GetSchemaVersion", ::AWS::IoTManagedIntegrations::GetSchemaVersionRequest, ::AWS::IoTManagedIntegrations::GetSchemaVersionResponse, "GET", "/schema-versions/{Type}/{SchemaVersionedId}", path_shape: "GetSchemaVersionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException]

    # Lists schema versions with the provided information.
    rest_operation list_schema_versions, "ListSchemaVersions", ::AWS::IoTManagedIntegrations::ListSchemaVersionsRequest, ::AWS::IoTManagedIntegrations::ListSchemaVersionsResponse, "GET", "/schema-versions/{Type}", path_shape: "ListSchemaVersionsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceUnavailableException, ThrottlingException, ValidationException]

    def list_account_associations_pages(input : ListAccountAssociationsRequest) : ::Iterator(ListAccountAssociationsResponse)
      Paginators::ListAccountAssociations.new(self, input)
    end

    define_kwargs_overload(:list_account_associations_pages, ListAccountAssociationsRequest, ::Iterator(ListAccountAssociationsResponse))

    def list_account_associations_each_item(input : ListAccountAssociationsRequest) : ::Iterator(AccountAssociationItem)
      list_account_associations_pages(input).flat_map do |page|
        page.items || ::Array(AccountAssociationItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_account_associations_each_item, ListAccountAssociationsRequest, ::Iterator(AccountAssociationItem))

    def list_cloud_connectors_pages(input : ListCloudConnectorsRequest) : ::Iterator(ListCloudConnectorsResponse)
      Paginators::ListCloudConnectors.new(self, input)
    end

    define_kwargs_overload(:list_cloud_connectors_pages, ListCloudConnectorsRequest, ::Iterator(ListCloudConnectorsResponse))

    def list_cloud_connectors_each_item(input : ListCloudConnectorsRequest) : ::Iterator(ConnectorItem)
      list_cloud_connectors_pages(input).flat_map do |page|
        page.items || ::Array(ConnectorItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cloud_connectors_each_item, ListCloudConnectorsRequest, ::Iterator(ConnectorItem))

    def list_connector_destinations_pages(input : ListConnectorDestinationsRequest) : ::Iterator(ListConnectorDestinationsResponse)
      Paginators::ListConnectorDestinations.new(self, input)
    end

    define_kwargs_overload(:list_connector_destinations_pages, ListConnectorDestinationsRequest, ::Iterator(ListConnectorDestinationsResponse))

    def list_connector_destinations_each_item(input : ListConnectorDestinationsRequest) : ::Iterator(ConnectorDestinationSummary)
      list_connector_destinations_pages(input).flat_map do |page|
        page.connector_destination_list || ::Array(ConnectorDestinationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connector_destinations_each_item, ListConnectorDestinationsRequest, ::Iterator(ConnectorDestinationSummary))

    def list_credential_lockers_pages(input : ListCredentialLockersRequest) : ::Iterator(ListCredentialLockersResponse)
      Paginators::ListCredentialLockers.new(self, input)
    end

    define_kwargs_overload(:list_credential_lockers_pages, ListCredentialLockersRequest, ::Iterator(ListCredentialLockersResponse))

    def list_credential_lockers_each_item(input : ListCredentialLockersRequest) : ::Iterator(CredentialLockerSummary)
      list_credential_lockers_pages(input).flat_map do |page|
        page.items || ::Array(CredentialLockerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_credential_lockers_each_item, ListCredentialLockersRequest, ::Iterator(CredentialLockerSummary))

    def list_destinations_pages(input : ListDestinationsRequest) : ::Iterator(ListDestinationsResponse)
      Paginators::ListDestinations.new(self, input)
    end

    define_kwargs_overload(:list_destinations_pages, ListDestinationsRequest, ::Iterator(ListDestinationsResponse))

    def list_destinations_each_item(input : ListDestinationsRequest) : ::Iterator(DestinationSummary)
      list_destinations_pages(input).flat_map do |page|
        page.destination_list || ::Array(DestinationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_destinations_each_item, ListDestinationsRequest, ::Iterator(DestinationSummary))

    def list_device_discoveries_pages(input : ListDeviceDiscoveriesRequest) : ::Iterator(ListDeviceDiscoveriesResponse)
      Paginators::ListDeviceDiscoveries.new(self, input)
    end

    define_kwargs_overload(:list_device_discoveries_pages, ListDeviceDiscoveriesRequest, ::Iterator(ListDeviceDiscoveriesResponse))

    def list_device_discoveries_each_item(input : ListDeviceDiscoveriesRequest) : ::Iterator(DeviceDiscoverySummary)
      list_device_discoveries_pages(input).flat_map do |page|
        page.items || ::Array(DeviceDiscoverySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_device_discoveries_each_item, ListDeviceDiscoveriesRequest, ::Iterator(DeviceDiscoverySummary))

    def list_discovered_devices_pages(input : ListDiscoveredDevicesRequest) : ::Iterator(ListDiscoveredDevicesResponse)
      Paginators::ListDiscoveredDevices.new(self, input)
    end

    define_kwargs_overload(:list_discovered_devices_pages, ListDiscoveredDevicesRequest, ::Iterator(ListDiscoveredDevicesResponse))

    def list_discovered_devices_each_item(input : ListDiscoveredDevicesRequest) : ::Iterator(DiscoveredDeviceSummary)
      list_discovered_devices_pages(input).flat_map do |page|
        page.items || ::Array(DiscoveredDeviceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_discovered_devices_each_item, ListDiscoveredDevicesRequest, ::Iterator(DiscoveredDeviceSummary))

    def list_event_log_configurations_pages(input : ListEventLogConfigurationsRequest) : ::Iterator(ListEventLogConfigurationsResponse)
      Paginators::ListEventLogConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_event_log_configurations_pages, ListEventLogConfigurationsRequest, ::Iterator(ListEventLogConfigurationsResponse))

    def list_event_log_configurations_each_item(input : ListEventLogConfigurationsRequest) : ::Iterator(EventLogConfigurationSummary)
      list_event_log_configurations_pages(input).flat_map do |page|
        page.event_log_configuration_list || ::Array(EventLogConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_log_configurations_each_item, ListEventLogConfigurationsRequest, ::Iterator(EventLogConfigurationSummary))

    def list_managed_thing_account_associations_pages(input : ListManagedThingAccountAssociationsRequest) : ::Iterator(ListManagedThingAccountAssociationsResponse)
      Paginators::ListManagedThingAccountAssociations.new(self, input)
    end

    define_kwargs_overload(:list_managed_thing_account_associations_pages, ListManagedThingAccountAssociationsRequest, ::Iterator(ListManagedThingAccountAssociationsResponse))

    def list_managed_thing_account_associations_each_item(input : ListManagedThingAccountAssociationsRequest) : ::Iterator(ManagedThingAssociation)
      list_managed_thing_account_associations_pages(input).flat_map do |page|
        page.items || ::Array(ManagedThingAssociation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_thing_account_associations_each_item, ListManagedThingAccountAssociationsRequest, ::Iterator(ManagedThingAssociation))

    def list_managed_things_pages(input : ListManagedThingsRequest) : ::Iterator(ListManagedThingsResponse)
      Paginators::ListManagedThings.new(self, input)
    end

    define_kwargs_overload(:list_managed_things_pages, ListManagedThingsRequest, ::Iterator(ListManagedThingsResponse))

    def list_managed_things_each_item(input : ListManagedThingsRequest) : ::Iterator(ManagedThingSummary)
      list_managed_things_pages(input).flat_map do |page|
        page.items || ::Array(ManagedThingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_things_each_item, ListManagedThingsRequest, ::Iterator(ManagedThingSummary))

    def list_managed_thing_schemas_pages(input : ListManagedThingSchemasRequest) : ::Iterator(ListManagedThingSchemasResponse)
      Paginators::ListManagedThingSchemas.new(self, input)
    end

    define_kwargs_overload(:list_managed_thing_schemas_pages, ListManagedThingSchemasRequest, ::Iterator(ListManagedThingSchemasResponse))

    def list_managed_thing_schemas_each_item(input : ListManagedThingSchemasRequest) : ::Iterator(ManagedThingSchemaListItem)
      list_managed_thing_schemas_pages(input).flat_map do |page|
        page.items || ::Array(ManagedThingSchemaListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_thing_schemas_each_item, ListManagedThingSchemasRequest, ::Iterator(ManagedThingSchemaListItem))

    def list_notification_configurations_pages(input : ListNotificationConfigurationsRequest) : ::Iterator(ListNotificationConfigurationsResponse)
      Paginators::ListNotificationConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_notification_configurations_pages, ListNotificationConfigurationsRequest, ::Iterator(ListNotificationConfigurationsResponse))

    def list_notification_configurations_each_item(input : ListNotificationConfigurationsRequest) : ::Iterator(NotificationConfigurationSummary)
      list_notification_configurations_pages(input).flat_map do |page|
        page.notification_configuration_list || ::Array(NotificationConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notification_configurations_each_item, ListNotificationConfigurationsRequest, ::Iterator(NotificationConfigurationSummary))

    def list_ota_task_configurations_pages(input : ListOtaTaskConfigurationsRequest) : ::Iterator(ListOtaTaskConfigurationsResponse)
      Paginators::ListOtaTaskConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_ota_task_configurations_pages, ListOtaTaskConfigurationsRequest, ::Iterator(ListOtaTaskConfigurationsResponse))

    def list_ota_task_configurations_each_item(input : ListOtaTaskConfigurationsRequest) : ::Iterator(OtaTaskConfigurationSummary)
      list_ota_task_configurations_pages(input).flat_map do |page|
        page.items || ::Array(OtaTaskConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ota_task_configurations_each_item, ListOtaTaskConfigurationsRequest, ::Iterator(OtaTaskConfigurationSummary))

    def list_ota_tasks_pages(input : ListOtaTasksRequest) : ::Iterator(ListOtaTasksResponse)
      Paginators::ListOtaTasks.new(self, input)
    end

    define_kwargs_overload(:list_ota_tasks_pages, ListOtaTasksRequest, ::Iterator(ListOtaTasksResponse))

    def list_ota_tasks_each_item(input : ListOtaTasksRequest) : ::Iterator(OtaTaskSummary)
      list_ota_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(OtaTaskSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ota_tasks_each_item, ListOtaTasksRequest, ::Iterator(OtaTaskSummary))

    def list_ota_task_executions_pages(input : ListOtaTaskExecutionsRequest) : ::Iterator(ListOtaTaskExecutionsResponse)
      Paginators::ListOtaTaskExecutions.new(self, input)
    end

    define_kwargs_overload(:list_ota_task_executions_pages, ListOtaTaskExecutionsRequest, ::Iterator(ListOtaTaskExecutionsResponse))

    def list_ota_task_executions_each_item(input : ListOtaTaskExecutionsRequest) : ::Iterator(OtaTaskExecutionSummaries)
      list_ota_task_executions_pages(input).flat_map do |page|
        page.execution_summaries || ::Array(OtaTaskExecutionSummaries?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ota_task_executions_each_item, ListOtaTaskExecutionsRequest, ::Iterator(OtaTaskExecutionSummaries))

    def list_provisioning_profiles_pages(input : ListProvisioningProfilesRequest) : ::Iterator(ListProvisioningProfilesResponse)
      Paginators::ListProvisioningProfiles.new(self, input)
    end

    define_kwargs_overload(:list_provisioning_profiles_pages, ListProvisioningProfilesRequest, ::Iterator(ListProvisioningProfilesResponse))

    def list_provisioning_profiles_each_item(input : ListProvisioningProfilesRequest) : ::Iterator(ProvisioningProfileSummary)
      list_provisioning_profiles_pages(input).flat_map do |page|
        page.items || ::Array(ProvisioningProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provisioning_profiles_each_item, ListProvisioningProfilesRequest, ::Iterator(ProvisioningProfileSummary))

    def list_schema_versions_pages(input : ListSchemaVersionsRequest) : ::Iterator(ListSchemaVersionsResponse)
      Paginators::ListSchemaVersions.new(self, input)
    end

    define_kwargs_overload(:list_schema_versions_pages, ListSchemaVersionsRequest, ::Iterator(ListSchemaVersionsResponse))

    def list_schema_versions_each_item(input : ListSchemaVersionsRequest) : ::Iterator(SchemaVersionListItem)
      list_schema_versions_pages(input).flat_map do |page|
        page.items || ::Array(SchemaVersionListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schema_versions_each_item, ListSchemaVersionsRequest, ::Iterator(SchemaVersionListItem))
    OPERATIONS = {
      {name: :get_custom_endpoint, input: GetCustomEndpointRequest, output: GetCustomEndpointResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_custom_endpoint, input: RegisterCustomEndpointRequest, output: RegisterCustomEndpointResponse, kind: :request},
      {name: :send_connector_event, input: SendConnectorEventRequest, output: SendConnectorEventResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_account_association, input: CreateAccountAssociationRequest, output: CreateAccountAssociationResponse, kind: :request},
      {name: :get_account_association, input: GetAccountAssociationRequest, output: GetAccountAssociationResponse, kind: :request},
      {name: :update_account_association, input: UpdateAccountAssociationRequest, output: Nil, kind: :request},
      {name: :delete_account_association, input: DeleteAccountAssociationRequest, output: Nil, kind: :request},
      {name: :list_account_associations, input: ListAccountAssociationsRequest, output: ListAccountAssociationsResponse, kind: :request},
      {name: :start_account_association_refresh, input: StartAccountAssociationRefreshRequest, output: StartAccountAssociationRefreshResponse, kind: :request},
      {name: :create_cloud_connector, input: CreateCloudConnectorRequest, output: CreateCloudConnectorResponse, kind: :request},
      {name: :get_cloud_connector, input: GetCloudConnectorRequest, output: GetCloudConnectorResponse, kind: :request},
      {name: :update_cloud_connector, input: UpdateCloudConnectorRequest, output: Nil, kind: :request},
      {name: :delete_cloud_connector, input: DeleteCloudConnectorRequest, output: Nil, kind: :request},
      {name: :list_cloud_connectors, input: ListCloudConnectorsRequest, output: ListCloudConnectorsResponse, kind: :request},
      {name: :create_connector_destination, input: CreateConnectorDestinationRequest, output: CreateConnectorDestinationResponse, kind: :request},
      {name: :get_connector_destination, input: GetConnectorDestinationRequest, output: GetConnectorDestinationResponse, kind: :request},
      {name: :update_connector_destination, input: UpdateConnectorDestinationRequest, output: Nil, kind: :request},
      {name: :delete_connector_destination, input: DeleteConnectorDestinationRequest, output: Nil, kind: :request},
      {name: :list_connector_destinations, input: ListConnectorDestinationsRequest, output: ListConnectorDestinationsResponse, kind: :request},
      {name: :create_credential_locker, input: CreateCredentialLockerRequest, output: CreateCredentialLockerResponse, kind: :request},
      {name: :get_credential_locker, input: GetCredentialLockerRequest, output: GetCredentialLockerResponse, kind: :request},
      {name: :delete_credential_locker, input: DeleteCredentialLockerRequest, output: Nil, kind: :request},
      {name: :list_credential_lockers, input: ListCredentialLockersRequest, output: ListCredentialLockersResponse, kind: :request},
      {name: :create_destination, input: CreateDestinationRequest, output: CreateDestinationResponse, kind: :request},
      {name: :delete_destination, input: DeleteDestinationRequest, output: Nil, kind: :request},
      {name: :get_destination, input: GetDestinationRequest, output: GetDestinationResponse, kind: :request},
      {name: :list_destinations, input: ListDestinationsRequest, output: ListDestinationsResponse, kind: :request},
      {name: :update_destination, input: UpdateDestinationRequest, output: Nil, kind: :request},
      {name: :start_device_discovery, input: StartDeviceDiscoveryRequest, output: StartDeviceDiscoveryResponse, kind: :request},
      {name: :get_device_discovery, input: GetDeviceDiscoveryRequest, output: GetDeviceDiscoveryResponse, kind: :request},
      {name: :list_device_discoveries, input: ListDeviceDiscoveriesRequest, output: ListDeviceDiscoveriesResponse, kind: :request},
      {name: :list_discovered_devices, input: ListDiscoveredDevicesRequest, output: ListDiscoveredDevicesResponse, kind: :request},
      {name: :create_event_log_configuration, input: CreateEventLogConfigurationRequest, output: CreateEventLogConfigurationResponse, kind: :request},
      {name: :delete_event_log_configuration, input: DeleteEventLogConfigurationRequest, output: Nil, kind: :request},
      {name: :get_event_log_configuration, input: GetEventLogConfigurationRequest, output: GetEventLogConfigurationResponse, kind: :request},
      {name: :list_event_log_configurations, input: ListEventLogConfigurationsRequest, output: ListEventLogConfigurationsResponse, kind: :request},
      {name: :update_event_log_configuration, input: UpdateEventLogConfigurationRequest, output: Nil, kind: :request},
      {name: :get_hub_configuration, input: GetHubConfigurationRequest, output: GetHubConfigurationResponse, kind: :request},
      {name: :put_hub_configuration, input: PutHubConfigurationRequest, output: PutHubConfigurationResponse, kind: :request},
      {name: :get_default_encryption_configuration, input: GetDefaultEncryptionConfigurationRequest, output: GetDefaultEncryptionConfigurationResponse, kind: :request},
      {name: :put_default_encryption_configuration, input: PutDefaultEncryptionConfigurationRequest, output: PutDefaultEncryptionConfigurationResponse, kind: :request},
      {name: :deregister_account_association, input: DeregisterAccountAssociationRequest, output: Nil, kind: :request},
      {name: :list_managed_thing_account_associations, input: ListManagedThingAccountAssociationsRequest, output: ListManagedThingAccountAssociationsResponse, kind: :request},
      {name: :register_account_association, input: RegisterAccountAssociationRequest, output: RegisterAccountAssociationResponse, kind: :request},
      {name: :send_managed_thing_command, input: SendManagedThingCommandRequest, output: SendManagedThingCommandResponse, kind: :request},
      {name: :create_managed_thing, input: CreateManagedThingRequest, output: CreateManagedThingResponse, kind: :request},
      {name: :get_managed_thing, input: GetManagedThingRequest, output: GetManagedThingResponse, kind: :request},
      {name: :update_managed_thing, input: UpdateManagedThingRequest, output: Nil, kind: :request},
      {name: :delete_managed_thing, input: DeleteManagedThingRequest, output: Nil, kind: :request},
      {name: :list_managed_things, input: ListManagedThingsRequest, output: ListManagedThingsResponse, kind: :request},
      {name: :get_managed_thing_capabilities, input: GetManagedThingCapabilitiesRequest, output: GetManagedThingCapabilitiesResponse, kind: :request},
      {name: :get_managed_thing_certificate, input: GetManagedThingCertificateRequest, output: GetManagedThingCertificateResponse, kind: :request},
      {name: :get_managed_thing_connectivity_data, input: GetManagedThingConnectivityDataRequest, output: GetManagedThingConnectivityDataResponse, kind: :request},
      {name: :get_managed_thing_meta_data, input: GetManagedThingMetaDataRequest, output: GetManagedThingMetaDataResponse, kind: :request},
      {name: :list_managed_thing_schemas, input: ListManagedThingSchemasRequest, output: ListManagedThingSchemasResponse, kind: :request},
      {name: :get_managed_thing_state, input: GetManagedThingStateRequest, output: GetManagedThingStateResponse, kind: :request},
      {name: :create_notification_configuration, input: CreateNotificationConfigurationRequest, output: CreateNotificationConfigurationResponse, kind: :request},
      {name: :delete_notification_configuration, input: DeleteNotificationConfigurationRequest, output: Nil, kind: :request},
      {name: :get_notification_configuration, input: GetNotificationConfigurationRequest, output: GetNotificationConfigurationResponse, kind: :request},
      {name: :list_notification_configurations, input: ListNotificationConfigurationsRequest, output: ListNotificationConfigurationsResponse, kind: :request},
      {name: :update_notification_configuration, input: UpdateNotificationConfigurationRequest, output: Nil, kind: :request},
      {name: :create_ota_task_configuration, input: CreateOtaTaskConfigurationRequest, output: CreateOtaTaskConfigurationResponse, kind: :request},
      {name: :delete_ota_task_configuration, input: DeleteOtaTaskConfigurationRequest, output: Nil, kind: :request},
      {name: :get_ota_task_configuration, input: GetOtaTaskConfigurationRequest, output: GetOtaTaskConfigurationResponse, kind: :request},
      {name: :list_ota_task_configurations, input: ListOtaTaskConfigurationsRequest, output: ListOtaTaskConfigurationsResponse, kind: :request},
      {name: :create_ota_task, input: CreateOtaTaskRequest, output: CreateOtaTaskResponse, kind: :request},
      {name: :get_ota_task, input: GetOtaTaskRequest, output: GetOtaTaskResponse, kind: :request},
      {name: :update_ota_task, input: UpdateOtaTaskRequest, output: Nil, kind: :request},
      {name: :delete_ota_task, input: DeleteOtaTaskRequest, output: Nil, kind: :request},
      {name: :list_ota_tasks, input: ListOtaTasksRequest, output: ListOtaTasksResponse, kind: :request},
      {name: :list_ota_task_executions, input: ListOtaTaskExecutionsRequest, output: ListOtaTaskExecutionsResponse, kind: :request},
      {name: :create_provisioning_profile, input: CreateProvisioningProfileRequest, output: CreateProvisioningProfileResponse, kind: :request},
      {name: :get_provisioning_profile, input: GetProvisioningProfileRequest, output: GetProvisioningProfileResponse, kind: :request},
      {name: :delete_provisioning_profile, input: DeleteProvisioningProfileRequest, output: Nil, kind: :request},
      {name: :list_provisioning_profiles, input: ListProvisioningProfilesRequest, output: ListProvisioningProfilesResponse, kind: :request},
      {name: :get_runtime_log_configuration, input: GetRuntimeLogConfigurationRequest, output: GetRuntimeLogConfigurationResponse, kind: :request},
      {name: :put_runtime_log_configuration, input: PutRuntimeLogConfigurationRequest, output: Nil, kind: :request},
      {name: :reset_runtime_log_configuration, input: ResetRuntimeLogConfigurationRequest, output: Nil, kind: :request},
      {name: :get_schema_version, input: GetSchemaVersionRequest, output: GetSchemaVersionResponse, kind: :request},
      {name: :list_schema_versions, input: ListSchemaVersionsRequest, output: ListSchemaVersionsResponse, kind: :request},
    }
  end
end
