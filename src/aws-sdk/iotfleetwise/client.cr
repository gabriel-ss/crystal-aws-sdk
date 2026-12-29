require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IoTFleetWise
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("IoTAutobahnControlPlane", "iotfleetwise", "1.0", config, sdk_id: "IoTFleetWise")
    end

    # Creates a group, or batch, of vehicles.
    #
    # **Note:**
    #
    # You must specify a decoder manifest and a vehicle model (model
    # manifest) for each vehicle.
    #
    # For more information, see [Create multiple vehicles (AWS
    # CLI)](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/create-vehicles-cli.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation batch_create_vehicle, "BatchCreateVehicle", ::AWS::IoTFleetWise::BatchCreateVehicleRequest, ::AWS::IoTFleetWise::BatchCreateVehicleResponse,
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ThrottlingException, ValidationException]

    # Updates a group, or batch, of vehicles.
    #
    # **Note:**
    #
    # You must specify a decoder manifest and a vehicle model (model
    # manifest) for each vehicle.
    #
    # For more information, see [Update multiple vehicles (AWS
    # CLI)](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/update-vehicles-cli.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation batch_update_vehicle, "BatchUpdateVehicle", ::AWS::IoTFleetWise::BatchUpdateVehicleRequest, ::AWS::IoTFleetWise::BatchUpdateVehicleResponse,
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ThrottlingException, ValidationException]

    # Retrieves the encryption configuration for resources and data in
    # Amazon Web Services IoT FleetWise.
    json_operation get_encryption_configuration, "GetEncryptionConfiguration", ::AWS::IoTFleetWise::GetEncryptionConfigurationRequest, ::AWS::IoTFleetWise::GetEncryptionConfigurationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the logging options.
    json_operation get_logging_options, "GetLoggingOptions", ::AWS::IoTFleetWise::GetLoggingOptionsRequest, ::AWS::IoTFleetWise::GetLoggingOptionsResponse,
      errors: [AccessDeniedException, ThrottlingException, InternalServerException]

    # Retrieves information about the status of registering your Amazon Web
    # Services account, IAM, and Amazon Timestream resources so that Amazon
    # Web Services IoT FleetWise can transfer your vehicle data to the
    # Amazon Web Services Cloud.
    #
    # For more information, including step-by-step procedures, see [Setting
    # up Amazon Web Services IoT
    # FleetWise](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/setting-up.html).
    #
    # **Note:**
    #
    # This API operation doesn't require input parameters.
    json_operation get_register_account_status, "GetRegisterAccountStatus", ::AWS::IoTFleetWise::GetRegisterAccountStatusRequest, ::AWS::IoTFleetWise::GetRegisterAccountStatusResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about the status of campaigns, decoder
    # manifests, or state templates associated with a vehicle.
    json_operation get_vehicle_status, "GetVehicleStatus", ::AWS::IoTFleetWise::GetVehicleStatusRequest, ::AWS::IoTFleetWise::GetVehicleStatusResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Lists the tags (metadata) you have assigned to the resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IoTFleetWise::ListTagsForResourceRequest, ::AWS::IoTFleetWise::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates or updates the encryption configuration. Amazon Web Services
    # IoT FleetWise can encrypt your data and resources using an Amazon Web
    # Services managed key. Or, you can use a KMS key that you own and
    # manage. For more information, see [Data
    # encryption](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/data-encryption.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation put_encryption_configuration, "PutEncryptionConfiguration", ::AWS::IoTFleetWise::PutEncryptionConfigurationRequest, ::AWS::IoTFleetWise::PutEncryptionConfigurationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates or updates the logging option.
    json_operation put_logging_options, "PutLoggingOptions", ::AWS::IoTFleetWise::PutLoggingOptionsRequest, ::AWS::IoTFleetWise::PutLoggingOptionsResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # **Important:**
    #
    # This API operation contains deprecated parameters. Register your
    # account again without the Timestream resources parameter so that
    # Amazon Web Services IoT FleetWise can remove the Timestream metadata
    # stored. You should then pass the data destination into the
    # [CreateCampaign](https://docs.aws.amazon.com/iot-fleetwise/latest/APIReference/API_CreateCampaign.html)
    # API operation.
    #
    # You must delete any existing campaigns that include an empty data
    # destination before you register your account again. For more
    # information, see the
    # [DeleteCampaign](https://docs.aws.amazon.com/iot-fleetwise/latest/APIReference/API_DeleteCampaign.html)
    # API operation.
    #
    # If you want to delete the Timestream inline policy from the
    # service-linked role, such as to mitigate an overly permissive policy,
    # you must first delete any existing campaigns. Then delete the
    # service-linked role and register your account again to enable
    # CloudWatch metrics. For more information, see
    # [DeleteServiceLinkedRole](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteServiceLinkedRole.html)
    # in the *Identity and Access Management API Reference*.
    #
    # Registers your Amazon Web Services account, IAM, and Amazon Timestream
    # resources so Amazon Web Services IoT FleetWise can transfer your
    # vehicle data to the Amazon Web Services Cloud. For more information,
    # including step-by-step procedures, see [Setting up Amazon Web Services
    # IoT
    # FleetWise](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/setting-up.html).
    #
    # **Note:**
    #
    # An Amazon Web Services account is **not** the same thing as a "user."
    # An [Amazon Web Services
    # user](https://docs.aws.amazon.com/IAM/latest/UserGuide/introduction_identity-management.html#intro-identity-users)
    # is an identity that you create using Identity and Access Management
    # (IAM) and takes the form of either an [IAM
    # user](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_users.html)
    # or an [IAM role, both with
    # credentials](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html).
    # A single Amazon Web Services account can, and typically does, contain
    # many users and roles.
    json_operation register_account, "RegisterAccount", ::AWS::IoTFleetWise::RegisterAccountRequest, ::AWS::IoTFleetWise::RegisterAccountResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds to or modifies the tags of the given resource. Tags are metadata
    # which can be used to manage a resource.
    json_operation tag_resource, "TagResource", ::AWS::IoTFleetWise::TagResourceRequest, ::AWS::IoTFleetWise::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes the given tags (metadata) from the resource.
    json_operation untag_resource, "UntagResource", ::AWS::IoTFleetWise::UntagResourceRequest, ::AWS::IoTFleetWise::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a campaign.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation get_campaign, "GetCampaign", ::AWS::IoTFleetWise::GetCampaignRequest, ::AWS::IoTFleetWise::GetCampaignResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException],
      traits: {response_contains_sensitive: true}

    # Updates a campaign.
    json_operation update_campaign, "UpdateCampaign", ::AWS::IoTFleetWise::UpdateCampaignRequest, ::AWS::IoTFleetWise::UpdateCampaignResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Deletes a data collection campaign. Deleting a campaign suspends all
    # data collection and removes it from any vehicles.
    json_operation delete_campaign, "DeleteCampaign", ::AWS::IoTFleetWise::DeleteCampaignRequest, ::AWS::IoTFleetWise::DeleteCampaignResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Creates an orchestration of data collection rules. The Amazon Web
    # Services IoT FleetWise Edge Agent software running in vehicles uses
    # campaigns to decide how to collect and transfer data to the cloud. You
    # create campaigns in the cloud. After you or your team approve
    # campaigns, Amazon Web Services IoT FleetWise automatically deploys
    # them to vehicles.
    #
    # For more information, see [Collect and transfer data with
    # campaigns](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/campaigns.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation create_campaign, "CreateCampaign", ::AWS::IoTFleetWise::CreateCampaignRequest, ::AWS::IoTFleetWise::CreateCampaignResponse,
      errors: [AccessDeniedException, ConflictException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Lists information about created campaigns.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_campaigns, "ListCampaigns", ::AWS::IoTFleetWise::ListCampaignsRequest, ::AWS::IoTFleetWise::ListCampaignsResponse,
      errors: [AccessDeniedException, ThrottlingException, ValidationException, InternalServerException]

    # Retrieves information about a created decoder manifest.
    json_operation get_decoder_manifest, "GetDecoderManifest", ::AWS::IoTFleetWise::GetDecoderManifestRequest, ::AWS::IoTFleetWise::GetDecoderManifestResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Updates a decoder manifest.
    #
    # A decoder manifest can only be updated when the status is `DRAFT`.
    # Only `ACTIVE` decoder manifests can be associated with vehicles.
    json_operation update_decoder_manifest, "UpdateDecoderManifest", ::AWS::IoTFleetWise::UpdateDecoderManifestRequest, ::AWS::IoTFleetWise::UpdateDecoderManifestResponse,
      errors: [AccessDeniedException, ConflictException, DecoderManifestValidationException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Deletes a decoder manifest. You can't delete a decoder manifest if it
    # has vehicles associated with it.
    json_operation delete_decoder_manifest, "DeleteDecoderManifest", ::AWS::IoTFleetWise::DeleteDecoderManifestRequest, ::AWS::IoTFleetWise::DeleteDecoderManifestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates the decoder manifest associated with a model manifest. To
    # create a decoder manifest, the following must be true:
    #
    # - Every signal decoder has a unique name.
    # - Each signal decoder is associated with a network interface.
    # - Each network interface has a unique ID.
    # - The signal decoders are specified in the model manifest.
    json_operation create_decoder_manifest, "CreateDecoderManifest", ::AWS::IoTFleetWise::CreateDecoderManifestRequest, ::AWS::IoTFleetWise::CreateDecoderManifestResponse,
      errors: [AccessDeniedException, ConflictException, DecoderManifestValidationException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Lists decoder manifests.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_decoder_manifests, "ListDecoderManifests", ::AWS::IoTFleetWise::ListDecoderManifestsRequest, ::AWS::IoTFleetWise::ListDecoderManifestsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a decoder manifest using your existing CAN DBC file from your
    # local device.
    #
    # The CAN signal name must be unique and not repeated across CAN message
    # definitions in a .dbc file.
    json_operation import_decoder_manifest, "ImportDecoderManifest", ::AWS::IoTFleetWise::ImportDecoderManifestRequest, ::AWS::IoTFleetWise::ImportDecoderManifestResponse,
      errors: [AccessDeniedException, ConflictException, DecoderManifestValidationException, InvalidSignalsException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Lists the network interfaces specified in a decoder manifest.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_decoder_manifest_network_interfaces, "ListDecoderManifestNetworkInterfaces", ::AWS::IoTFleetWise::ListDecoderManifestNetworkInterfacesRequest, ::AWS::IoTFleetWise::ListDecoderManifestNetworkInterfacesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # A list of information about signal decoders specified in a decoder
    # manifest.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_decoder_manifest_signals, "ListDecoderManifestSignals", ::AWS::IoTFleetWise::ListDecoderManifestSignalsRequest, ::AWS::IoTFleetWise::ListDecoderManifestSignalsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a fleet.
    json_operation get_fleet, "GetFleet", ::AWS::IoTFleetWise::GetFleetRequest, ::AWS::IoTFleetWise::GetFleetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the description of an existing fleet.
    json_operation update_fleet, "UpdateFleet", ::AWS::IoTFleetWise::UpdateFleetRequest, ::AWS::IoTFleetWise::UpdateFleetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a fleet. Before you delete a fleet, all vehicles must be
    # dissociated from the fleet. For more information, see [Delete a fleet
    # (AWS
    # CLI)](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/delete-fleet-cli.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation delete_fleet, "DeleteFleet", ::AWS::IoTFleetWise::DeleteFleetRequest, ::AWS::IoTFleetWise::DeleteFleetResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a fleet that represents a group of vehicles.
    #
    # **Note:**
    #
    # You must create both a signal catalog and vehicles before you can
    # create a fleet.
    #
    # For more information, see
    # [Fleets](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleets.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation create_fleet, "CreateFleet", ::AWS::IoTFleetWise::CreateFleetRequest, ::AWS::IoTFleetWise::CreateFleetResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information for each created fleet in an Amazon Web Services
    # account.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_fleets, "ListFleets", ::AWS::IoTFleetWise::ListFleetsRequest, ::AWS::IoTFleetWise::ListFleetsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of summaries of all vehicles associated with a fleet.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_vehicles_in_fleet, "ListVehiclesInFleet", ::AWS::IoTFleetWise::ListVehiclesInFleetRequest, ::AWS::IoTFleetWise::ListVehiclesInFleetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a vehicle model (model manifest).
    json_operation get_model_manifest, "GetModelManifest", ::AWS::IoTFleetWise::GetModelManifestRequest, ::AWS::IoTFleetWise::GetModelManifestResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Updates a vehicle model (model manifest). If created vehicles are
    # associated with a vehicle model, it can't be updated.
    json_operation update_model_manifest, "UpdateModelManifest", ::AWS::IoTFleetWise::UpdateModelManifestRequest, ::AWS::IoTFleetWise::UpdateModelManifestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidSignalsException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a vehicle model (model manifest).
    json_operation delete_model_manifest, "DeleteModelManifest", ::AWS::IoTFleetWise::DeleteModelManifestRequest, ::AWS::IoTFleetWise::DeleteModelManifestResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a vehicle model (model manifest) that specifies signals
    # (attributes, branches, sensors, and actuators).
    #
    # For more information, see [Vehicle
    # models](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/vehicle-models.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation create_model_manifest, "CreateModelManifest", ::AWS::IoTFleetWise::CreateModelManifestRequest, ::AWS::IoTFleetWise::CreateModelManifestResponse,
      errors: [AccessDeniedException, ConflictException, InvalidSignalsException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Retrieves a list of vehicle models (model manifests).
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_model_manifests, "ListModelManifests", ::AWS::IoTFleetWise::ListModelManifestsRequest, ::AWS::IoTFleetWise::ListModelManifestsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists information about nodes specified in a vehicle model (model
    # manifest).
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_model_manifest_nodes, "ListModelManifestNodes", ::AWS::IoTFleetWise::ListModelManifestNodesRequest, ::AWS::IoTFleetWise::ListModelManifestNodesResponse,
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a signal catalog.
    json_operation get_signal_catalog, "GetSignalCatalog", ::AWS::IoTFleetWise::GetSignalCatalogRequest, ::AWS::IoTFleetWise::GetSignalCatalogResponse,
      errors: [AccessDeniedException, ResourceNotFoundException, ThrottlingException, ValidationException, InternalServerException]

    # Updates a signal catalog.
    json_operation update_signal_catalog, "UpdateSignalCatalog", ::AWS::IoTFleetWise::UpdateSignalCatalogRequest, ::AWS::IoTFleetWise::UpdateSignalCatalogResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidNodeException, InvalidSignalsException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a signal catalog.
    json_operation delete_signal_catalog, "DeleteSignalCatalog", ::AWS::IoTFleetWise::DeleteSignalCatalogRequest, ::AWS::IoTFleetWise::DeleteSignalCatalogResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a collection of standardized signals that can be reused to
    # create vehicle models.
    json_operation create_signal_catalog, "CreateSignalCatalog", ::AWS::IoTFleetWise::CreateSignalCatalogRequest, ::AWS::IoTFleetWise::CreateSignalCatalogResponse,
      errors: [AccessDeniedException, ConflictException, InvalidNodeException, InvalidSignalsException, LimitExceededException, ThrottlingException, ValidationException, InternalServerException]

    # Lists all the created signal catalogs in an Amazon Web Services
    # account.
    #
    # You can use to list information about each signal (node) specified in
    # a signal catalog.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_signal_catalogs, "ListSignalCatalogs", ::AWS::IoTFleetWise::ListSignalCatalogsRequest, ::AWS::IoTFleetWise::ListSignalCatalogsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a signal catalog using your existing VSS formatted content
    # from your local device.
    json_operation import_signal_catalog, "ImportSignalCatalog", ::AWS::IoTFleetWise::ImportSignalCatalogRequest, ::AWS::IoTFleetWise::ImportSignalCatalogResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidSignalsException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists of information about the signals (nodes) specified in a signal
    # catalog.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_signal_catalog_nodes, "ListSignalCatalogNodes", ::AWS::IoTFleetWise::ListSignalCatalogNodesRequest, ::AWS::IoTFleetWise::ListSignalCatalogNodesResponse,
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a state template. State templates contain state properties,
    # which are signals that belong to a signal catalog that is synchronized
    # between the Amazon Web Services IoT FleetWise Edge and the Amazon Web
    # Services Cloud.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation create_state_template, "CreateStateTemplate", ::AWS::IoTFleetWise::CreateStateTemplateRequest, ::AWS::IoTFleetWise::CreateStateTemplateResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidSignalsException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about a state template.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation get_state_template, "GetStateTemplate", ::AWS::IoTFleetWise::GetStateTemplateRequest, ::AWS::IoTFleetWise::GetStateTemplateResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a state template.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation update_state_template, "UpdateStateTemplate", ::AWS::IoTFleetWise::UpdateStateTemplateRequest, ::AWS::IoTFleetWise::UpdateStateTemplateResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidSignalsException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a state template.
    json_operation delete_state_template, "DeleteStateTemplate", ::AWS::IoTFleetWise::DeleteStateTemplateRequest, ::AWS::IoTFleetWise::DeleteStateTemplateResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists information about created state templates.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation list_state_templates, "ListStateTemplates", ::AWS::IoTFleetWise::ListStateTemplatesRequest, ::AWS::IoTFleetWise::ListStateTemplatesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves information about a vehicle.
    json_operation get_vehicle, "GetVehicle", ::AWS::IoTFleetWise::GetVehicleRequest, ::AWS::IoTFleetWise::GetVehicleResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a vehicle.
    #
    # **Important:**
    #
    # Access to certain Amazon Web Services IoT FleetWise features is
    # currently gated. For more information, see [Amazon Web Services Region
    # and feature
    # availability](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/fleetwise-regions.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation update_vehicle, "UpdateVehicle", ::AWS::IoTFleetWise::UpdateVehicleRequest, ::AWS::IoTFleetWise::UpdateVehicleResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a vehicle and removes it from any campaigns.
    json_operation delete_vehicle, "DeleteVehicle", ::AWS::IoTFleetWise::DeleteVehicleRequest, ::AWS::IoTFleetWise::DeleteVehicleResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates a vehicle, which is an instance of a vehicle model (model
    # manifest). Vehicles created from the same vehicle model consist of the
    # same signals inherited from the vehicle model.
    #
    # **Note:**
    #
    # If you have an existing Amazon Web Services IoT thing, you can use
    # Amazon Web Services IoT FleetWise to create a vehicle and collect data
    # from your thing.
    #
    # For more information, see [Create a vehicle (AWS
    # CLI)](https://docs.aws.amazon.com/iot-fleetwise/latest/developerguide/create-vehicle-cli.html)
    # in the *Amazon Web Services IoT FleetWise Developer Guide*.
    json_operation create_vehicle, "CreateVehicle", ::AWS::IoTFleetWise::CreateVehicleRequest, ::AWS::IoTFleetWise::CreateVehicleResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of summaries of created vehicles.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_vehicles, "ListVehicles", ::AWS::IoTFleetWise::ListVehiclesRequest, ::AWS::IoTFleetWise::ListVehiclesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Adds, or associates, a vehicle with a fleet.
    json_operation associate_vehicle_fleet, "AssociateVehicleFleet", ::AWS::IoTFleetWise::AssociateVehicleFleetRequest, ::AWS::IoTFleetWise::AssociateVehicleFleetResponse,
      errors: [AccessDeniedException, InternalServerException, LimitExceededException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes, or disassociates, a vehicle from a fleet. Disassociating a
    # vehicle from a fleet doesn't delete the vehicle.
    json_operation disassociate_vehicle_fleet, "DisassociateVehicleFleet", ::AWS::IoTFleetWise::DisassociateVehicleFleetRequest, ::AWS::IoTFleetWise::DisassociateVehicleFleetResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of IDs for all fleets that the vehicle is associated
    # with.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the request to return more results.
    json_operation list_fleets_for_vehicle, "ListFleetsForVehicle", ::AWS::IoTFleetWise::ListFleetsForVehicleRequest, ::AWS::IoTFleetWise::ListFleetsForVehicleResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_vehicle_status_pages(input : GetVehicleStatusRequest) : ::Iterator(GetVehicleStatusResponse)
      Paginators::GetVehicleStatus.new(self, input)
    end

    define_kwargs_overload(:get_vehicle_status_pages, GetVehicleStatusRequest, ::Iterator(GetVehicleStatusResponse))

    def get_vehicle_status_each_item(input : GetVehicleStatusRequest) : ::Iterator(VehicleStatus)
      get_vehicle_status_pages(input).flat_map do |page|
        page.campaigns || ::Array(VehicleStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_vehicle_status_each_item, GetVehicleStatusRequest, ::Iterator(VehicleStatus))

    def list_campaigns_pages(input : ListCampaignsRequest) : ::Iterator(ListCampaignsResponse)
      Paginators::ListCampaigns.new(self, input)
    end

    define_kwargs_overload(:list_campaigns_pages, ListCampaignsRequest, ::Iterator(ListCampaignsResponse))

    def list_campaigns_each_item(input : ListCampaignsRequest) : ::Iterator(CampaignSummary)
      list_campaigns_pages(input).flat_map do |page|
        page.campaign_summaries || ::Array(CampaignSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_campaigns_each_item, ListCampaignsRequest, ::Iterator(CampaignSummary))

    def list_decoder_manifests_pages(input : ListDecoderManifestsRequest) : ::Iterator(ListDecoderManifestsResponse)
      Paginators::ListDecoderManifests.new(self, input)
    end

    define_kwargs_overload(:list_decoder_manifests_pages, ListDecoderManifestsRequest, ::Iterator(ListDecoderManifestsResponse))

    def list_decoder_manifests_each_item(input : ListDecoderManifestsRequest) : ::Iterator(DecoderManifestSummary)
      list_decoder_manifests_pages(input).flat_map do |page|
        page.summaries || ::Array(DecoderManifestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_decoder_manifests_each_item, ListDecoderManifestsRequest, ::Iterator(DecoderManifestSummary))

    def list_decoder_manifest_network_interfaces_pages(input : ListDecoderManifestNetworkInterfacesRequest) : ::Iterator(ListDecoderManifestNetworkInterfacesResponse)
      Paginators::ListDecoderManifestNetworkInterfaces.new(self, input)
    end

    define_kwargs_overload(:list_decoder_manifest_network_interfaces_pages, ListDecoderManifestNetworkInterfacesRequest, ::Iterator(ListDecoderManifestNetworkInterfacesResponse))

    def list_decoder_manifest_network_interfaces_each_item(input : ListDecoderManifestNetworkInterfacesRequest) : ::Iterator(NetworkInterface)
      list_decoder_manifest_network_interfaces_pages(input).flat_map do |page|
        page.network_interfaces || ::Array(NetworkInterface?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_decoder_manifest_network_interfaces_each_item, ListDecoderManifestNetworkInterfacesRequest, ::Iterator(NetworkInterface))

    def list_decoder_manifest_signals_pages(input : ListDecoderManifestSignalsRequest) : ::Iterator(ListDecoderManifestSignalsResponse)
      Paginators::ListDecoderManifestSignals.new(self, input)
    end

    define_kwargs_overload(:list_decoder_manifest_signals_pages, ListDecoderManifestSignalsRequest, ::Iterator(ListDecoderManifestSignalsResponse))

    def list_decoder_manifest_signals_each_item(input : ListDecoderManifestSignalsRequest) : ::Iterator(SignalDecoder)
      list_decoder_manifest_signals_pages(input).flat_map do |page|
        page.signal_decoders || ::Array(SignalDecoder?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_decoder_manifest_signals_each_item, ListDecoderManifestSignalsRequest, ::Iterator(SignalDecoder))

    def list_fleets_pages(input : ListFleetsRequest) : ::Iterator(ListFleetsResponse)
      Paginators::ListFleets.new(self, input)
    end

    define_kwargs_overload(:list_fleets_pages, ListFleetsRequest, ::Iterator(ListFleetsResponse))

    def list_fleets_each_item(input : ListFleetsRequest) : ::Iterator(FleetSummary)
      list_fleets_pages(input).flat_map do |page|
        page.fleet_summaries || ::Array(FleetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fleets_each_item, ListFleetsRequest, ::Iterator(FleetSummary))

    def list_vehicles_in_fleet_pages(input : ListVehiclesInFleetRequest) : ::Iterator(ListVehiclesInFleetResponse)
      Paginators::ListVehiclesInFleet.new(self, input)
    end

    define_kwargs_overload(:list_vehicles_in_fleet_pages, ListVehiclesInFleetRequest, ::Iterator(ListVehiclesInFleetResponse))

    def list_vehicles_in_fleet_each_item(input : ListVehiclesInFleetRequest) : ::Iterator(::String)
      list_vehicles_in_fleet_pages(input).flat_map do |page|
        page.vehicles || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vehicles_in_fleet_each_item, ListVehiclesInFleetRequest, ::Iterator(::String))

    def list_model_manifests_pages(input : ListModelManifestsRequest) : ::Iterator(ListModelManifestsResponse)
      Paginators::ListModelManifests.new(self, input)
    end

    define_kwargs_overload(:list_model_manifests_pages, ListModelManifestsRequest, ::Iterator(ListModelManifestsResponse))

    def list_model_manifests_each_item(input : ListModelManifestsRequest) : ::Iterator(ModelManifestSummary)
      list_model_manifests_pages(input).flat_map do |page|
        page.summaries || ::Array(ModelManifestSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_manifests_each_item, ListModelManifestsRequest, ::Iterator(ModelManifestSummary))

    def list_model_manifest_nodes_pages(input : ListModelManifestNodesRequest) : ::Iterator(ListModelManifestNodesResponse)
      Paginators::ListModelManifestNodes.new(self, input)
    end

    define_kwargs_overload(:list_model_manifest_nodes_pages, ListModelManifestNodesRequest, ::Iterator(ListModelManifestNodesResponse))

    def list_model_manifest_nodes_each_item(input : ListModelManifestNodesRequest) : ::Iterator(Node::Type)
      list_model_manifest_nodes_pages(input).flat_map do |page|
        page.nodes || ::Array(Node::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_model_manifest_nodes_each_item, ListModelManifestNodesRequest, ::Iterator(Node::Type))

    def list_signal_catalogs_pages(input : ListSignalCatalogsRequest) : ::Iterator(ListSignalCatalogsResponse)
      Paginators::ListSignalCatalogs.new(self, input)
    end

    define_kwargs_overload(:list_signal_catalogs_pages, ListSignalCatalogsRequest, ::Iterator(ListSignalCatalogsResponse))

    def list_signal_catalogs_each_item(input : ListSignalCatalogsRequest) : ::Iterator(SignalCatalogSummary)
      list_signal_catalogs_pages(input).flat_map do |page|
        page.summaries || ::Array(SignalCatalogSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_signal_catalogs_each_item, ListSignalCatalogsRequest, ::Iterator(SignalCatalogSummary))

    def list_signal_catalog_nodes_pages(input : ListSignalCatalogNodesRequest) : ::Iterator(ListSignalCatalogNodesResponse)
      Paginators::ListSignalCatalogNodes.new(self, input)
    end

    define_kwargs_overload(:list_signal_catalog_nodes_pages, ListSignalCatalogNodesRequest, ::Iterator(ListSignalCatalogNodesResponse))

    def list_signal_catalog_nodes_each_item(input : ListSignalCatalogNodesRequest) : ::Iterator(Node::Type)
      list_signal_catalog_nodes_pages(input).flat_map do |page|
        page.nodes || ::Array(Node::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_signal_catalog_nodes_each_item, ListSignalCatalogNodesRequest, ::Iterator(Node::Type))

    def list_state_templates_pages(input : ListStateTemplatesRequest) : ::Iterator(ListStateTemplatesResponse)
      Paginators::ListStateTemplates.new(self, input)
    end

    define_kwargs_overload(:list_state_templates_pages, ListStateTemplatesRequest, ::Iterator(ListStateTemplatesResponse))

    def list_state_templates_each_item(input : ListStateTemplatesRequest) : ::Iterator(StateTemplateSummary)
      list_state_templates_pages(input).flat_map do |page|
        page.summaries || ::Array(StateTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_state_templates_each_item, ListStateTemplatesRequest, ::Iterator(StateTemplateSummary))

    def list_vehicles_pages(input : ListVehiclesRequest) : ::Iterator(ListVehiclesResponse)
      Paginators::ListVehicles.new(self, input)
    end

    define_kwargs_overload(:list_vehicles_pages, ListVehiclesRequest, ::Iterator(ListVehiclesResponse))

    def list_vehicles_each_item(input : ListVehiclesRequest) : ::Iterator(VehicleSummary)
      list_vehicles_pages(input).flat_map do |page|
        page.vehicle_summaries || ::Array(VehicleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vehicles_each_item, ListVehiclesRequest, ::Iterator(VehicleSummary))

    def list_fleets_for_vehicle_pages(input : ListFleetsForVehicleRequest) : ::Iterator(ListFleetsForVehicleResponse)
      Paginators::ListFleetsForVehicle.new(self, input)
    end

    define_kwargs_overload(:list_fleets_for_vehicle_pages, ListFleetsForVehicleRequest, ::Iterator(ListFleetsForVehicleResponse))

    def list_fleets_for_vehicle_each_item(input : ListFleetsForVehicleRequest) : ::Iterator(::String)
      list_fleets_for_vehicle_pages(input).flat_map do |page|
        page.fleets || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fleets_for_vehicle_each_item, ListFleetsForVehicleRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :batch_create_vehicle, input: BatchCreateVehicleRequest, output: BatchCreateVehicleResponse, kind: :request},
      {name: :batch_update_vehicle, input: BatchUpdateVehicleRequest, output: BatchUpdateVehicleResponse, kind: :request},
      {name: :get_encryption_configuration, input: GetEncryptionConfigurationRequest, output: GetEncryptionConfigurationResponse, kind: :request},
      {name: :get_logging_options, input: GetLoggingOptionsRequest, output: GetLoggingOptionsResponse, kind: :request},
      {name: :get_register_account_status, input: GetRegisterAccountStatusRequest, output: GetRegisterAccountStatusResponse, kind: :request},
      {name: :get_vehicle_status, input: GetVehicleStatusRequest, output: GetVehicleStatusResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_encryption_configuration, input: PutEncryptionConfigurationRequest, output: PutEncryptionConfigurationResponse, kind: :request},
      {name: :put_logging_options, input: PutLoggingOptionsRequest, output: PutLoggingOptionsResponse, kind: :request},
      {name: :register_account, input: RegisterAccountRequest, output: RegisterAccountResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_campaign, input: GetCampaignRequest, output: GetCampaignResponse, kind: :request},
      {name: :update_campaign, input: UpdateCampaignRequest, output: UpdateCampaignResponse, kind: :request},
      {name: :delete_campaign, input: DeleteCampaignRequest, output: DeleteCampaignResponse, kind: :request},
      {name: :create_campaign, input: CreateCampaignRequest, output: CreateCampaignResponse, kind: :request},
      {name: :list_campaigns, input: ListCampaignsRequest, output: ListCampaignsResponse, kind: :request},
      {name: :get_decoder_manifest, input: GetDecoderManifestRequest, output: GetDecoderManifestResponse, kind: :request},
      {name: :update_decoder_manifest, input: UpdateDecoderManifestRequest, output: UpdateDecoderManifestResponse, kind: :request},
      {name: :delete_decoder_manifest, input: DeleteDecoderManifestRequest, output: DeleteDecoderManifestResponse, kind: :request},
      {name: :create_decoder_manifest, input: CreateDecoderManifestRequest, output: CreateDecoderManifestResponse, kind: :request},
      {name: :list_decoder_manifests, input: ListDecoderManifestsRequest, output: ListDecoderManifestsResponse, kind: :request},
      {name: :import_decoder_manifest, input: ImportDecoderManifestRequest, output: ImportDecoderManifestResponse, kind: :request},
      {name: :list_decoder_manifest_network_interfaces, input: ListDecoderManifestNetworkInterfacesRequest, output: ListDecoderManifestNetworkInterfacesResponse, kind: :request},
      {name: :list_decoder_manifest_signals, input: ListDecoderManifestSignalsRequest, output: ListDecoderManifestSignalsResponse, kind: :request},
      {name: :get_fleet, input: GetFleetRequest, output: GetFleetResponse, kind: :request},
      {name: :update_fleet, input: UpdateFleetRequest, output: UpdateFleetResponse, kind: :request},
      {name: :delete_fleet, input: DeleteFleetRequest, output: DeleteFleetResponse, kind: :request},
      {name: :create_fleet, input: CreateFleetRequest, output: CreateFleetResponse, kind: :request},
      {name: :list_fleets, input: ListFleetsRequest, output: ListFleetsResponse, kind: :request},
      {name: :list_vehicles_in_fleet, input: ListVehiclesInFleetRequest, output: ListVehiclesInFleetResponse, kind: :request},
      {name: :get_model_manifest, input: GetModelManifestRequest, output: GetModelManifestResponse, kind: :request},
      {name: :update_model_manifest, input: UpdateModelManifestRequest, output: UpdateModelManifestResponse, kind: :request},
      {name: :delete_model_manifest, input: DeleteModelManifestRequest, output: DeleteModelManifestResponse, kind: :request},
      {name: :create_model_manifest, input: CreateModelManifestRequest, output: CreateModelManifestResponse, kind: :request},
      {name: :list_model_manifests, input: ListModelManifestsRequest, output: ListModelManifestsResponse, kind: :request},
      {name: :list_model_manifest_nodes, input: ListModelManifestNodesRequest, output: ListModelManifestNodesResponse, kind: :request},
      {name: :get_signal_catalog, input: GetSignalCatalogRequest, output: GetSignalCatalogResponse, kind: :request},
      {name: :update_signal_catalog, input: UpdateSignalCatalogRequest, output: UpdateSignalCatalogResponse, kind: :request},
      {name: :delete_signal_catalog, input: DeleteSignalCatalogRequest, output: DeleteSignalCatalogResponse, kind: :request},
      {name: :create_signal_catalog, input: CreateSignalCatalogRequest, output: CreateSignalCatalogResponse, kind: :request},
      {name: :list_signal_catalogs, input: ListSignalCatalogsRequest, output: ListSignalCatalogsResponse, kind: :request},
      {name: :import_signal_catalog, input: ImportSignalCatalogRequest, output: ImportSignalCatalogResponse, kind: :request},
      {name: :list_signal_catalog_nodes, input: ListSignalCatalogNodesRequest, output: ListSignalCatalogNodesResponse, kind: :request},
      {name: :create_state_template, input: CreateStateTemplateRequest, output: CreateStateTemplateResponse, kind: :request},
      {name: :get_state_template, input: GetStateTemplateRequest, output: GetStateTemplateResponse, kind: :request},
      {name: :update_state_template, input: UpdateStateTemplateRequest, output: UpdateStateTemplateResponse, kind: :request},
      {name: :delete_state_template, input: DeleteStateTemplateRequest, output: DeleteStateTemplateResponse, kind: :request},
      {name: :list_state_templates, input: ListStateTemplatesRequest, output: ListStateTemplatesResponse, kind: :request},
      {name: :get_vehicle, input: GetVehicleRequest, output: GetVehicleResponse, kind: :request},
      {name: :update_vehicle, input: UpdateVehicleRequest, output: UpdateVehicleResponse, kind: :request},
      {name: :delete_vehicle, input: DeleteVehicleRequest, output: DeleteVehicleResponse, kind: :request},
      {name: :create_vehicle, input: CreateVehicleRequest, output: CreateVehicleResponse, kind: :request},
      {name: :list_vehicles, input: ListVehiclesRequest, output: ListVehiclesResponse, kind: :request},
      {name: :associate_vehicle_fleet, input: AssociateVehicleFleetRequest, output: AssociateVehicleFleetResponse, kind: :request},
      {name: :disassociate_vehicle_fleet, input: DisassociateVehicleFleetRequest, output: DisassociateVehicleFleetResponse, kind: :request},
      {name: :list_fleets_for_vehicle, input: ListFleetsForVehicleRequest, output: ListFleetsForVehicleResponse, kind: :request},
    }
  end
end
