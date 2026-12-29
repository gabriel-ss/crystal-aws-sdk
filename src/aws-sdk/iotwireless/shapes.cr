require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoTWireless
  # ABP device object for LoRaWAN specification v1.0.x
  class AbpV1_0_x
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The DevAddr value.
    member dev_addr : ::String, "DevAddr"

    # Session keys for ABP v1.0.x
    member session_keys : AWS::IoTWireless::SessionKeysAbpV1_0_x, "SessionKeys"

    # The FCnt init value.
    member f_cnt_start : ::Int32, "FCntStart"

    define_shape_methods
  end

  # ABP device object for LoRaWAN specification v1.1
  class AbpV1_1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The DevAddr value.
    member dev_addr : ::String, "DevAddr"

    # Session keys for ABP v1.1
    member session_keys : AWS::IoTWireless::SessionKeysAbpV1_1, "SessionKeys"

    # The FCnt init value.
    member f_cnt_start : ::Int32, "FCntStart"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # User does not have permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The accuracy of the estimated position in meters. An empty value
  # indicates that no position data is available. A value of ‘0.0’ value
  # indicates that position data is available. This data corresponds to the
  # position information that you specified instead of the position computed
  # by solver.
  class Accuracy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The horizontal accuracy of the estimated position, which is the
    # difference between the estimated location and the actual device
    # location.
    member horizontal_accuracy : ::Float32, "HorizontalAccuracy", converter: AWS::JSON::Float32Converter

    # The vertical accuracy of the estimated position, which is the
    # difference between the estimated altitude and actual device latitude
    # in meters.
    member vertical_accuracy : ::Float32, "VerticalAccuracy", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Optional configuration for customizing position estimates, including
  # parameters that affect the accuracy and uncertainty of WiFi and
  # cellular-based location estimates.
  class AdvancedConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for WiFi and cellular-based location estimate payloads
    # resolved by HERE's solvers.
    member wi_fi_cellular : AWS::IoTWireless::WiFiCellular, "WiFiCellular"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::AggregationPeriod, AggregationPeriod,
    {OneHour, "OneHour", ""},
    {OneDay, "OneDay", ""},
    {OneWeek, "OneWeek", ""},
  )

  # LoRaWAN application configuration, which can be used to perform
  # geolocation.
  class ApplicationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member f_port : ::Int32, "FPort"

    # Application type, which can be specified to obtain real-time position
    # information of your LoRaWAN device.
    member type_ : (AWS::IoTWireless::ApplicationConfigType | ::String), "Type", converter: AWS::IoTWireless::Converters::ApplicationConfigType

    # The name of the position data destination that describes the AWS IoT
    # rule that processes the device's position data for use by AWS IoT Core
    # for LoRaWAN.
    member destination_name : ::String, "DestinationName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::ApplicationConfigType, ApplicationConfigType,
    {SemtechGeoLocation, "SemtechGeolocation", ""},
  )

  class AssociateAwsAccountWithPartnerAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Sidewalk account credentials.
    member sidewalk : AWS::IoTWireless::SidewalkAccountInfo, "Sidewalk", required: true

    # Each resource must have a unique client request token. The client
    # token is used to implement idempotency. It ensures that the request
    # completes no more than one time. If you retry a request with the same
    # token and the same parameters, the request will complete successfully.
    # However, if you try to create a new resource using the same token but
    # different parameters, an HTTP 409 conflict occurs. If you omit this
    # value, AWS SDKs will automatically generate a unique client request.
    # For more information about idempotency, see [Ensuring idempotency in
    # Amazon EC2 API
    # requests](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    member client_request_token : ::String, "ClientRequestToken"

    # The tags to attach to the specified resource. Tags are metadata that
    # you can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sidewalk="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class AssociateAwsAccountWithPartnerAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Sidewalk account credentials.
    member sidewalk : AWS::IoTWireless::SidewalkAccountInfo, "Sidewalk"

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sidewalk="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ">"
    end
  end

  class AssociateMulticastGroupWithFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    member multicast_group_id : ::String, "MulticastGroupId", required: true

    define_shape_methods
  end

  class AssociateMulticastGroupWithFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateWirelessDeviceWithFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    member wireless_device_id : ::String, "WirelessDeviceId", required: true

    define_shape_methods
  end

  class AssociateWirelessDeviceWithFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateWirelessDeviceWithMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    member wireless_device_id : ::String, "WirelessDeviceId", required: true

    define_shape_methods
  end

  class AssociateWirelessDeviceWithMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateWirelessDeviceWithThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # The ARN of the thing to associate with the wireless device.
    member thing_arn : ::String, "ThingArn", required: true

    define_shape_methods
  end

  class AssociateWirelessDeviceWithThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateWirelessGatewayWithCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # The ID of the certificate to associate with the wireless gateway.
    member iot_certificate_id : ::String, "IotCertificateId", required: true

    define_shape_methods
  end

  class AssociateWirelessGatewayWithCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the certificate associated with the wireless gateway.
    member iot_certificate_id : ::String, "IotCertificateId"

    define_shape_methods
  end

  class AssociateWirelessGatewayWithThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # The ARN of the thing to associate with the wireless gateway.
    member thing_arn : ::String, "ThingArn", required: true

    define_shape_methods
  end

  class AssociateWirelessGatewayWithThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Sidewalk device battery level.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::BatteryLevel, BatteryLevel,
    {Normal, "normal", ""},
    {Low, "low", ""},
    {Critical, "critical", ""},
  )

  # Beaconing parameters for configuring the wireless gateways.
  class Beaconing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The data rate for gateways that are sending the beacons.
    member data_rate : ::Int32, "DataRate"

    # The frequency list for the gateways to send the beacons.
    member frequencies : ::Array(::Int32), "Frequencies"

    define_shape_methods
  end

  class CancelMulticastGroupSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class CancelMulticastGroupSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # CDMA local ID information, which corresponds to the local identification
  # parameters of a CDMA cell.
  class CdmaLocalId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Pseudo-noise offset, which is a characteristic of the signal from a
    # cell on a radio tower.
    member pn_offset : ::Int32, "PnOffset", required: true

    # **Required.**
    # CDMA channel information.
    member cdma_channel : ::Int32, "CdmaChannel", required: true

    define_shape_methods
  end

  # CDMA object for network measurement reports.
  class CdmaNmrObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Pseudo-noise offset, which is a characteristic of the signal from a
    # cell on a radio tower.
    member pn_offset : ::Int32, "PnOffset", required: true

    # **Required.**
    # CDMA channel information.
    member cdma_channel : ::Int32, "CdmaChannel", required: true

    # Transmit power level of the pilot signal, measured in dBm
    # (decibel-milliwatts).
    member pilot_power : ::Int32, "PilotPower"

    # CDMA base station ID (BSID).
    member base_station_id : ::Int32, "BaseStationId"

    define_shape_methods
  end

  # CDMA (Code-division multiple access) object.
  class CdmaObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # CDMA system ID (SID).
    member system_id : ::Int32, "SystemId", required: true

    # **Required.**
    # CDMA network ID (NID).
    member network_id : ::Int32, "NetworkId", required: true

    # **Required.**
    # CDMA base station ID (BSID).
    member base_station_id : ::Int32, "BaseStationId", required: true

    # CDMA registration zone (RZ).
    member registration_zone : ::Int32, "RegistrationZone"

    # CDMA local identification (local ID) parameters.
    member cdma_local_id : AWS::IoTWireless::CdmaLocalId, "CdmaLocalId"

    # Transmit power level of the pilot signal, measured in dBm
    # (decibel-milliwatts).
    member pilot_power : ::Int32, "PilotPower"

    # CDMA base station latitude in degrees.
    member base_lat : ::Float32, "BaseLat", converter: AWS::JSON::Float32Converter

    # CDMA base station longitude in degrees.
    member base_lng : ::Float32, "BaseLng", converter: AWS::JSON::Float32Converter

    # CDMA network measurement reports.
    member cdma_nmr : ::Array(AWS::IoTWireless::CdmaNmrObj), "CdmaNmr"

    define_shape_methods
  end

  # The cell towers that were used to perform the measurements.
  class CellTowers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # GSM object information.
    member gsm : ::Array(AWS::IoTWireless::GsmObj), "Gsm"

    # WCDMA object information.
    member wcdma : ::Array(AWS::IoTWireless::WcdmaObj), "Wcdma"

    # TD-SCDMA object information.
    member tdscdma : ::Array(AWS::IoTWireless::TdscdmaObj), "Tdscdma"

    # LTE object information.
    member lte : ::Array(AWS::IoTWireless::LteObj), "Lte"

    # CDMA object information.
    member cdma : ::Array(AWS::IoTWireless::CdmaObj), "Cdma"

    define_shape_methods
  end

  # List of sidewalk certificates.
  class CertificateList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The certificate chain algorithm provided by sidewalk.
    member signing_alg : (AWS::IoTWireless::SigningAlg | ::String), "SigningAlg", converter: AWS::IoTWireless::Converters::SigningAlg, required: true

    # **Required.**
    # The value of the chosen sidewalk certificate.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Id of the resource in the conflicting operation.
    member resource_id : ::String, "ResourceId"

    # Type of the resource in the conflicting operation.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # Adding, updating, or deleting the resource can cause an inconsistent
  # state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::ConnectionStatus, ConnectionStatus,
    {Connected, "Connected", ""},
    {Disconnected, "Disconnected", ""},
  )

  # Connection status event configuration object for enabling or disabling
  # topic.
  class ConnectionStatusEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Connection status event configuration object for enabling or disabling
    # LoRaWAN related event topics.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANConnectionStatusEventNotificationConfigurations, "LoRaWAN"

    # Denotes whether the wireless gateway ID connection status event topic
    # is enabled or disabled.
    member wireless_gateway_id_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "WirelessGatewayIdEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Connection status resource type event configuration object for enabling
  # or disabling topic.
  class ConnectionStatusResourceTypeEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Connection status resource type event configuration object for
    # enabling or disabling LoRaWAN related event topics.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANConnectionStatusResourceTypeEventConfiguration, "LoRaWAN"

    define_shape_methods
  end

  class CreateDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new resource.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of value in `Expression`.
    member expression_type : (AWS::IoTWireless::ExpressionType | ::String), "ExpressionType", converter: AWS::IoTWireless::Converters::ExpressionType, required: true

    # **Required.**
    # The rule name or topic rule to send messages to.
    member expression : ::String, "Expression", required: true

    # The description of the new resource.
    member description : ::String, "Description"

    # **Required.**
    # The ARN of the IAM Role that authorizes the destination.
    member role_arn : ::String, "RoleArn", required: true

    # The tags to attach to the new destination. Tags are metadata that you
    # can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    # Each resource must have a unique client request token. The client
    # token is used to implement idempotency. It ensures that the request
    # completes no more than one time. If you retry a request with the same
    # token and the same parameters, the request will complete successfully.
    # However, if you try to create a new resource using the same token but
    # different parameters, an HTTP 409 conflict occurs. If you omit this
    # value, AWS SDKs will automatically generate a unique client request.
    # For more information about idempotency, see [Ensuring idempotency in
    # Amazon EC2 API
    # requests](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the new resource.
    member arn : ::String, "Arn"

    # The name of the new resource.
    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateDeviceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the new resource.
    #
    # **Note:**
    #
    # The following special characters aren't accepted: `<>^#~$`
    member name : ::String, "Name"

    # The device profile information to use to create the device profile.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANDeviceProfile, "LoRaWAN"

    # The tags to attach to the new device profile. Tags are metadata that
    # you can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    # Each resource must have a unique client request token. The client
    # token is used to implement idempotency. It ensures that the request
    # completes no more than one time. If you retry a request with the same
    # token and the same parameters, the request will complete successfully.
    # However, if you try to create a new resource using the same token but
    # different parameters, an HTTP 409 conflict occurs. If you omit this
    # value, AWS SDKs will automatically generate a unique client request.
    # For more information about idempotency, see [Ensuring idempotency in
    # Amazon EC2 API
    # requests](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    member client_request_token : ::String, "ClientRequestToken"

    # The Sidewalk-related information for creating the Sidewalk device
    # profile.
    member sidewalk : AWS::IoTWireless::SidewalkCreateDeviceProfile, "Sidewalk"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDeviceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the new resource.
    member arn : ::String, "Arn"

    # The ID of the new device profile.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member name : ::String, "Name"

    member description : ::String, "Description"

    member client_request_token : ::String, "ClientRequestToken"

    member lo_ra_wan : AWS::IoTWireless::LoRaWANFuotaTask, "LoRaWAN"

    # **Required.**
    member firmware_update_image : ::String, "FirmwareUpdateImage", required: true

    # **Required.**
    member firmware_update_role : ::String, "FirmwareUpdateRole", required: true

    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    member redundancy_percent : ::Int32, "RedundancyPercent"

    member fragment_size_bytes : ::Int32, "FragmentSizeBytes"

    member fragment_interval_ms : ::Int32, "FragmentIntervalMS"

    member descriptor : ::String, "Descriptor"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member arn : ::String, "Arn"

    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member name : ::String, "Name"

    # The description of the multicast group.
    member description : ::String, "Description"

    # Each resource must have a unique client request token. The client
    # token is used to implement idempotency. It ensures that the request
    # completes no more than one time. If you retry a request with the same
    # token and the same parameters, the request will complete successfully.
    # However, if you try to create a new resource using the same token but
    # different parameters, an HTTP 409 conflict occurs. If you omit this
    # value, AWS SDKs will automatically generate a unique client request.
    # For more information about idempotency, see [Ensuring idempotency in
    # Amazon EC2 API
    # requests](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    member lo_ra_wan : AWS::IoTWireless::LoRaWANMulticast, "LoRaWAN", required: true

    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member arn : ::String, "Arn"

    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateNetworkAnalyzerConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "Name", required: true

    member trace_content : AWS::IoTWireless::TraceContent, "TraceContent"

    # Wireless device resources to add to the network analyzer
    # configuration. Provide the `WirelessDeviceId` of the resource to add
    # in the input array.
    member wireless_devices : ::Array(::String), "WirelessDevices"

    # Wireless gateway resources to add to the network analyzer
    # configuration. Provide the `WirelessGatewayId` of the resource to add
    # in the input array.
    member wireless_gateways : ::Array(::String), "WirelessGateways"

    member description : ::String, "Description"

    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    member client_request_token : ::String, "ClientRequestToken"

    # Multicast Group resources to add to the network analyzer
    # configruation. Provide the `MulticastGroupId` of the resource to add
    # in the input array.
    member multicast_groups : ::Array(::String), "MulticastGroups"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateNetworkAnalyzerConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the new resource.
    member arn : ::String, "Arn"

    member name : ::String, "Name"

    define_shape_methods
  end

  class CreateServiceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the new resource.
    #
    # **Note:**
    #
    # The following special characters aren't accepted: `<>^#~$`
    member name : ::String, "Name"

    # The service profile information to use to create the service profile.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANServiceProfile, "LoRaWAN"

    # The tags to attach to the new service profile. Tags are metadata that
    # you can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    # Each resource must have a unique client request token. The client
    # token is used to implement idempotency. It ensures that the request
    # completes no more than one time. If you retry a request with the same
    # token and the same parameters, the request will complete successfully.
    # However, if you try to create a new resource using the same token but
    # different parameters, an HTTP 409 conflict occurs. If you omit this
    # value, AWS SDKs will automatically generate a unique client request.
    # For more information about idempotency, see [Ensuring idempotency in
    # Amazon EC2 API
    # requests](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the new resource.
    member arn : ::String, "Arn"

    # The ID of the new service profile.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateWirelessDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The wireless device type.
    member type_ : (AWS::IoTWireless::WirelessDeviceType | ::String), "Type", converter: AWS::IoTWireless::Converters::WirelessDeviceType, required: true

    # The name of the new resource.
    #
    # **Note:**
    #
    # The following special characters aren't accepted: `<>^#~$`
    member name : ::String, "Name"

    # The description of the new resource.
    member description : ::String, "Description"

    # **Required.**
    # The name of the destination to assign to the new wireless device.
    member destination_name : ::String, "DestinationName", required: true

    # Each resource must have a unique client request token. The client
    # token is used to implement idempotency. It ensures that the request
    # completes no more than one time. If you retry a request with the same
    # token and the same parameters, the request will complete successfully.
    # However, if you try to create a new resource using the same token but
    # different parameters, an HTTP 409 conflict occurs. If you omit this
    # value, AWS SDKs will automatically generate a unique client request.
    # For more information about idempotency, see [Ensuring idempotency in
    # Amazon EC2 API
    # requests](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    member client_request_token : ::String, "ClientRequestToken"

    # The device configuration information to use to create the wireless
    # device.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANDevice, "LoRaWAN"

    # The tags to attach to the new wireless device. Tags are metadata that
    # you can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    # The integration status of the Device Location feature for LoRaWAN and
    # Sidewalk devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    # The device configuration information to use to create the Sidewalk
    # device.
    member sidewalk : AWS::IoTWireless::SidewalkCreateWirelessDevice, "Sidewalk"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWirelessDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the new resource.
    member arn : ::String, "Arn"

    # The ID of the new wireless device.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateWirelessGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the new resource.
    #
    # **Note:**
    #
    # The following special characters aren't accepted: `<>^#~$`
    member name : ::String, "Name"

    # The description of the new resource.
    member description : ::String, "Description"

    # **Required.**
    # The gateway configuration information to use to create the wireless
    # gateway.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANGateway, "LoRaWAN", required: true

    # The tags to attach to the new wireless gateway. Tags are metadata that
    # you can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    # Each resource must have a unique client request token. The client
    # token is used to implement idempotency. It ensures that the request
    # completes no more than one time. If you retry a request with the same
    # token and the same parameters, the request will complete successfully.
    # However, if you try to create a new resource using the same token but
    # different parameters, an HTTP 409 conflict occurs. If you omit this
    # value, AWS SDKs will automatically generate a unique client request.
    # For more information about idempotency, see [Ensuring idempotency in
    # Amazon EC2 API
    # requests](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWirelessGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the new resource.
    member arn : ::String, "Arn"

    # The ID of the new wireless gateway.
    member id : ::String, "Id"

    define_shape_methods
  end

  class CreateWirelessGatewayTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether to automatically create tasks using this task definition for
    # all gateways with the specified current version. If `false`, the task
    # must me created by calling `CreateWirelessGatewayTask`.
    member auto_create_tasks : ::Bool, "AutoCreateTasks", required: true

    # The name of the new resource.
    member name : ::String, "Name"

    # Information about the gateways to update.
    member update : AWS::IoTWireless::UpdateWirelessGatewayTaskCreate, "Update"

    # Each resource must have a unique client request token. The client
    # token is used to implement idempotency. It ensures that the request
    # completes no more than one time. If you retry a request with the same
    # token and the same parameters, the request will complete successfully.
    # However, if you try to create a new resource using the same token but
    # different parameters, an HTTP 409 conflict occurs. If you omit this
    # value, AWS SDKs will automatically generate a unique client request.
    # For more information about idempotency, see [Ensuring idempotency in
    # Amazon EC2 API
    # requests](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    member client_request_token : ::String, "ClientRequestToken"

    # The tags to attach to the specified resource. Tags are metadata that
    # you can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWirelessGatewayTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the new wireless gateway task definition.
    member id : ::String, "Id"

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class CreateWirelessGatewayTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # The ID of the WirelessGatewayTaskDefinition.
    member wireless_gateway_task_definition_id : ::String, "WirelessGatewayTaskDefinitionId", required: true

    define_shape_methods
  end

  class CreateWirelessGatewayTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the WirelessGatewayTaskDefinition.
    member wireless_gateway_task_definition_id : ::String, "WirelessGatewayTaskDefinitionId"

    # The status of the request.
    member status : (AWS::IoTWireless::WirelessGatewayTaskStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::WirelessGatewayTaskStatus

    define_shape_methods
  end

  # The device attestation key (DAK) information.
  class DakCertificateMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The certificate ID for the DAK.
    member certificate_id : ::String, "CertificateId", required: true

    # The maximum number of signatures that the DAK can sign. A value of
    # `-1` indicates that there's no device limit.
    member max_allowed_signature : ::Int32, "MaxAllowedSignature"

    # Whether factory support has been enabled.
    member factory_support : ::Bool, "FactorySupport"

    # The advertised product ID (APID) that's used for pre-production and
    # production applications.
    member ap_id : ::String, "ApId"

    # The device type ID that's used for prototyping applications.
    member device_type_id : ::String, "DeviceTypeId"

    define_shape_methods
  end

  # The default session parameters for the multicast group.
  class DefaultSessionParametersMulticast
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member dl_dr : ::Int32, "DlDr"

    member dl_freq : ::Int32, "DlFreq"

    define_shape_methods
  end

  class DeleteDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the resource to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDeviceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteDeviceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNetworkAnalyzerConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member configuration_name : ::String, "ConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationName"}

    define_shape_methods
  end

  class DeleteNetworkAnalyzerConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQueuedMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a given wireless device for which downlink messages will be
    # deleted.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # If message ID is `"*"`, it cleares the entire downlink queue for a
    # given device, specified by the wireless device ID. Otherwise, the
    # downlink message with the specified message ID will be deleted.
    member message_id : ::String, "MessageId", ignore_serialize: true, required: true, http: {location: :query, wire: "messageId"}

    # The wireless device type, which can be either Sidewalk or LoRaWAN.
    member wireless_device_type : (AWS::IoTWireless::WirelessDeviceType | ::String), "WirelessDeviceType", converter: AWS::IoTWireless::Converters::WirelessDeviceType, ignore_serialize: true, http: {location: :query, wire: "WirelessDeviceType"}

    define_shape_methods
  end

  class DeleteQueuedMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteServiceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteServiceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWirelessDeviceImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the import task to be deleted.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteWirelessDeviceImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWirelessDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteWirelessDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWirelessGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteWirelessGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWirelessGatewayTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteWirelessGatewayTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWirelessGatewayTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to delete.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DeleteWirelessGatewayTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterWirelessDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the wireless device to deregister from AWS IoT
    # Wireless.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # The type of wireless device to deregister from AWS IoT Wireless, which
    # can be `LoRaWAN` or `Sidewalk`.
    member wireless_device_type : (AWS::IoTWireless::WirelessDeviceType | ::String), "WirelessDeviceType", converter: AWS::IoTWireless::Converters::WirelessDeviceType, ignore_serialize: true, http: {location: :query, wire: "WirelessDeviceType"}

    define_shape_methods
  end

  class DeregisterWirelessDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes a destination.
  class Destinations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The name of the resource.
    member name : ::String, "Name"

    # The type of value in `Expression`.
    member expression_type : (AWS::IoTWireless::ExpressionType | ::String), "ExpressionType", converter: AWS::IoTWireless::Converters::ExpressionType

    # The rule name or topic rule to send messages to.
    member expression : ::String, "Expression"

    # The description of the resource.
    member description : ::String, "Description"

    # The ARN of the IAM Role that authorizes the destination.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Describes a device profile.
  class DeviceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The name of the resource.
    member name : ::String, "Name"

    # The ID of the device profile.
    member id : ::String, "Id"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::DeviceProfileType, DeviceProfileType,
    {Sidewalk, "Sidewalk", ""},
    {LoRawan, "LoRaWAN", ""},
  )

  # Device registration state event configuration object for enabling and
  # disabling relevant topics.
  class DeviceRegistrationStateEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Device registration state event configuration object for enabling or
    # disabling Sidewalk related event topics.
    member sidewalk : AWS::IoTWireless::SidewalkEventNotificationConfigurations, "Sidewalk"

    # Denotes whether the wireless device ID device registration state event
    # topic is enabled or disabled.
    member wireless_device_id_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "WirelessDeviceIdEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Device registration state resource type event configuration object for
  # enabling or disabling topic.
  class DeviceRegistrationStateResourceTypeEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Device registration resource type state event configuration object for
    # enabling or disabling Sidewalk related event topics.
    member sidewalk : AWS::IoTWireless::SidewalkResourceTypeEventConfiguration, "Sidewalk"

    define_shape_methods
  end

  # Device state defines the device status of sidewalk device.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::DeviceState, DeviceState,
    {Provisioned, "Provisioned", ""},
    {Registerednotseen, "RegisteredNotSeen", ""},
    {Registeredreachable, "RegisteredReachable", ""},
    {Registeredunreachable, "RegisteredUnreachable", ""},
  )

  # The required list of dimensions for the metric.
  class Dimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the dimension.
    member name : (AWS::IoTWireless::DimensionName | ::String), "name", converter: AWS::IoTWireless::Converters::DimensionName

    # The dimension's value.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::DimensionName, DimensionName,
    {DeviceId, "DeviceId", ""},
    {GatewayId, "GatewayId", ""},
  )

  class DisassociateAwsAccountFromPartnerAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The partner account ID to disassociate from the AWS account.
    member partner_account_id : ::String, "PartnerAccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "PartnerAccountId"}

    # **Required.**
    # The partner type.
    member partner_type : (AWS::IoTWireless::PartnerType | ::String), "PartnerType", converter: AWS::IoTWireless::Converters::PartnerType, ignore_serialize: true, required: true, http: {location: :query, wire: "partnerType"}

    define_shape_methods
  end

  class DisassociateAwsAccountFromPartnerAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateMulticastGroupFromFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    member multicast_group_id : ::String, "MulticastGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "MulticastGroupId"}

    define_shape_methods
  end

  class DisassociateMulticastGroupFromFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateWirelessDeviceFromFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    member wireless_device_id : ::String, "WirelessDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "WirelessDeviceId"}

    define_shape_methods
  end

  class DisassociateWirelessDeviceFromFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateWirelessDeviceFromMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    member wireless_device_id : ::String, "WirelessDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "WirelessDeviceId"}

    define_shape_methods
  end

  class DisassociateWirelessDeviceFromMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateWirelessDeviceFromThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DisassociateWirelessDeviceFromThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateWirelessGatewayFromCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DisassociateWirelessGatewayFromCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateWirelessGatewayFromThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class DisassociateWirelessGatewayFromThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # DlClass for LoRaWAM, valid values are ClassB and ClassC.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::DlClass, DlClass,
    {Classb, "ClassB", ""},
    {Classc, "ClassC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::DownlinkMode, DownlinkMode,
    {Sequential, "SEQUENTIAL", ""},
    {Concurrent, "CONCURRENT", ""},
    {UsingUplinkGateway, "USING_UPLINK_GATEWAY", ""},
  )

  # The message in the downlink queue.
  class DownlinkQueueMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message ID assigned by IoT Wireless to each downlink message,
    # which helps identify the message.
    member message_id : ::String, "MessageId"

    # The transmit mode to use for sending data to the wireless device. This
    # can be `0` for UM (unacknowledge mode) or `1` for AM (acknowledge
    # mode).
    member transmit_mode : ::Int32, "TransmitMode"

    # The time at which Iot Wireless received the downlink message.
    member received_at : ::String, "ReceivedAt"

    member lo_ra_wan : AWS::IoTWireless::LoRaWANSendDataToDevice, "LoRaWAN"

    define_shape_methods
  end

  # Sidewalk device status notification.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::Event, Event,
    {Discovered, "discovered", ""},
    {Lost, "lost", ""},
    {Ack, "ack", ""},
    {Nack, "nack", ""},
    {Passthrough, "passthrough", ""},
  )

  # Event configuration object for a single resource.
  class EventConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Resource identifier opted in for event messaging.
    member identifier : ::String, "Identifier"

    # Identifier type of the particular resource identifier for event
    # configuration.
    member identifier_type : (AWS::IoTWireless::IdentifierType | ::String), "IdentifierType", converter: AWS::IoTWireless::Converters::IdentifierType

    # Partner type of the resource if the identifier type is
    # PartnerAccountId.
    member partner_type : (AWS::IoTWireless::EventNotificationPartnerType | ::String), "PartnerType", converter: AWS::IoTWireless::Converters::EventNotificationPartnerType

    member events : AWS::IoTWireless::EventNotificationItemConfigurations, "Events"

    define_shape_methods
  end

  # Object of all event configurations and the status of the event topics.
  class EventNotificationItemConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Device registration state event configuration for an event
    # configuration item.
    member device_registration_state : AWS::IoTWireless::DeviceRegistrationStateEventConfiguration, "DeviceRegistrationState"

    # Proximity event configuration for an event configuration item.
    member proximity : AWS::IoTWireless::ProximityEventConfiguration, "Proximity"

    # Join event configuration for an event configuration item.
    member join : AWS::IoTWireless::JoinEventConfiguration, "Join"

    # Connection status event configuration for an event configuration item.
    member connection_status : AWS::IoTWireless::ConnectionStatusEventConfiguration, "ConnectionStatus"

    # Message delivery status event configuration for an event configuration
    # item.
    member message_delivery_status : AWS::IoTWireless::MessageDeliveryStatusEventConfiguration, "MessageDeliveryStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::EventNotificationPartnerType, EventNotificationPartnerType,
    {Sidewalk, "Sidewalk", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::EventNotificationResourceType, EventNotificationResourceType,
    {SidewalkAccount, "SidewalkAccount", ""},
    {WirelessDevice, "WirelessDevice", ""},
    {WirelessGateway, "WirelessGateway", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::EventNotificationTopicStatus, EventNotificationTopicStatus,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::ExpressionType, ExpressionType,
    {RuleName, "RuleName", ""},
    {MqttTopic, "MqttTopic", ""},
  )

  # List of FPort assigned for different LoRaWAN application packages to use
  class FPorts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member fuota : ::Int32, "Fuota"

    member multicast : ::Int32, "Multicast"

    member clock_sync : ::Int32, "ClockSync"

    # FPort values for the GNSS, stream, and ClockSync functions of the
    # positioning information.
    member positioning : AWS::IoTWireless::Positioning, "Positioning"

    # Optional LoRaWAN application information, which can be used for
    # geolocation.
    member applications : ::Array(AWS::IoTWireless::ApplicationConfig), "Applications"

    define_shape_methods
  end

  # The status of a wireless device in a FUOTA task.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::FuotaDeviceStatus, FuotaDeviceStatus,
    {Initial, "Initial", ""},
    {PackageNotSupported, "Package_Not_Supported", ""},
    {FragAlgoUnsupported, "FragAlgo_unsupported", ""},
    {NotEnoughMemory, "Not_enough_memory", ""},
    {FragIndexUnsupported, "FragIndex_unsupported", ""},
    {WrongDescriptor, "Wrong_descriptor", ""},
    {SessionCntReplay, "SessionCnt_replay", ""},
    {MissingFrag, "MissingFrag", ""},
    {MemoryError, "MemoryError", ""},
    {MicError, "MICError", ""},
    {Successful, "Successful", ""},
    {DeviceExistInConflictFuotaTask, "Device_exist_in_conflict_fuota_task", ""},
  )

  # A FUOTA task.
  class FuotaTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member id : ::String, "Id"

    member arn : ::String, "Arn"

    member name : ::String, "Name"

    define_shape_methods
  end

  # The event for a log message, if the log message is tied to a FUOTA task.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::FuotaTaskEvent, FuotaTaskEvent,
    {Fuota, "Fuota", ""},
  )

  # The log options for a FUOTA task event and can be used to set log levels
  # for a specific FUOTA task event.
  #
  # For a LoRaWAN FUOTA task, the only possible event for a log message is
  # `Fuota`.
  class FuotaTaskEventLogOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member event : (AWS::IoTWireless::FuotaTaskEvent | ::String), "Event", converter: AWS::IoTWireless::Converters::FuotaTaskEvent, required: true

    # **Required.**
    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel, required: true

    define_shape_methods
  end

  # The log options for FUOTA tasks and can be used to set log levels for a
  # specific type of FUOTA task.
  class FuotaTaskLogOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The FUOTA task type.
    member type_ : (AWS::IoTWireless::FuotaTaskType | ::String), "Type", converter: AWS::IoTWireless::Converters::FuotaTaskType, required: true

    # **Required.**
    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel, required: true

    member events : ::Array(AWS::IoTWireless::FuotaTaskEventLogOption), "Events"

    define_shape_methods
  end

  # The status of a FUOTA task.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::FuotaTaskStatus, FuotaTaskStatus,
    {Pending, "Pending", ""},
    {FuotaSessionWaiting, "FuotaSession_Waiting", ""},
    {InFuotaSession, "In_FuotaSession", ""},
    {FuotaDone, "FuotaDone", ""},
    {DeleteWaiting, "Delete_Waiting", ""},
  )

  # The FUOTA task type.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::FuotaTaskType, FuotaTaskType,
    {LoRawan, "LoRaWAN", ""},
  )

  # Gateway list item object that specifies the frequency and list of
  # gateways for which the downlink message should be sent.
  class GatewayListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the wireless gateways that you want to add to the list of
    # gateways when sending downlink messages.
    member gateway_id : ::String, "GatewayId", required: true

    # **Required.**
    # The frequency to use for the gateways when sending a downlink message
    # to the wireless device.
    member downlink_frequency : ::Int32, "DownlinkFrequency", required: true

    define_shape_methods
  end

  class GetDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the resource to get.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The name of the resource.
    member name : ::String, "Name"

    # The rule name or topic rule to send messages to.
    member expression : ::String, "Expression"

    # The type of value in `Expression`.
    member expression_type : (AWS::IoTWireless::ExpressionType | ::String), "ExpressionType", converter: AWS::IoTWireless::Converters::ExpressionType

    # The description of the resource.
    member description : ::String, "Description"

    # The ARN of the IAM Role that authorizes the destination.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class GetDeviceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to get.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetDeviceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The name of the resource.
    member name : ::String, "Name"

    # The ID of the device profile.
    member id : ::String, "Id"

    # Information about the device profile.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANDeviceProfile, "LoRaWAN"

    # Information about the Sidewalk parameters in the device profile.
    member sidewalk : AWS::IoTWireless::SidewalkGetDeviceProfile, "Sidewalk"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", lo_ra_wan="
      @lo_ra_wan.inspect(io)
      io << ", sidewalk="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEventConfigurationByResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetEventConfigurationByResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Resource type event configuration for the device registration state
    # event.
    member device_registration_state : AWS::IoTWireless::DeviceRegistrationStateResourceTypeEventConfiguration, "DeviceRegistrationState"

    # Resource type event configuration for the proximity event.
    member proximity : AWS::IoTWireless::ProximityResourceTypeEventConfiguration, "Proximity"

    # Resource type event configuration for the join event.
    member join : AWS::IoTWireless::JoinResourceTypeEventConfiguration, "Join"

    # Resource type event configuration for the connection status event.
    member connection_status : AWS::IoTWireless::ConnectionStatusResourceTypeEventConfiguration, "ConnectionStatus"

    # Resource type event configuration object for the message delivery
    # status event.
    member message_delivery_status : AWS::IoTWireless::MessageDeliveryStatusResourceTypeEventConfiguration, "MessageDeliveryStatus"

    define_shape_methods
  end

  class GetFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member arn : ::String, "Arn"

    member id : ::String, "Id"

    member status : (AWS::IoTWireless::FuotaTaskStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::FuotaTaskStatus

    member name : ::String, "Name"

    member description : ::String, "Description"

    member lo_ra_wan : AWS::IoTWireless::LoRaWANFuotaTaskGetInfo, "LoRaWAN"

    member firmware_update_image : ::String, "FirmwareUpdateImage"

    member firmware_update_role : ::String, "FirmwareUpdateRole"

    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    member redundancy_percent : ::Int32, "RedundancyPercent"

    member fragment_size_bytes : ::Int32, "FragmentSizeBytes"

    member fragment_interval_ms : ::Int32, "FragmentIntervalMS"

    member descriptor : ::String, "Descriptor"

    define_shape_methods
  end

  class GetLogLevelsByResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetLogLevelsByResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member default_log_level : (AWS::IoTWireless::LogLevel | ::String), "DefaultLogLevel", converter: AWS::IoTWireless::Converters::LogLevel

    member wireless_gateway_log_options : ::Array(AWS::IoTWireless::WirelessGatewayLogOption), "WirelessGatewayLogOptions"

    member wireless_device_log_options : ::Array(AWS::IoTWireless::WirelessDeviceLogOption), "WirelessDeviceLogOptions"

    member fuota_task_log_options : ::Array(AWS::IoTWireless::FuotaTaskLogOption), "FuotaTaskLogOptions"

    define_shape_methods
  end

  class GetMetricConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetMetricConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration status of the AWS account for summary metric
    # aggregation.
    member summary_metric : AWS::IoTWireless::SummaryMetricConfiguration, "SummaryMetric"

    define_shape_methods
  end

  class GetMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of queries to retrieve the summary metrics.
    member summary_metric_queries : ::Array(AWS::IoTWireless::SummaryMetricQuery), "SummaryMetricQueries"

    define_shape_methods
  end

  class GetMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of summary metrics that were retrieved.
    member summary_metric_query_results : ::Array(AWS::IoTWireless::SummaryMetricQueryResult), "SummaryMetricQueryResults"

    define_shape_methods
  end

  class GetMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member arn : ::String, "Arn"

    member id : ::String, "Id"

    member name : ::String, "Name"

    member description : ::String, "Description"

    member status : ::String, "Status"

    member lo_ra_wan : AWS::IoTWireless::LoRaWANMulticastGet, "LoRaWAN"

    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetMulticastGroupSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetMulticastGroupSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member lo_ra_wan : AWS::IoTWireless::LoRaWANMulticastSession, "LoRaWAN"

    define_shape_methods
  end

  class GetNetworkAnalyzerConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member configuration_name : ::String, "ConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationName"}

    define_shape_methods
  end

  class GetNetworkAnalyzerConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member trace_content : AWS::IoTWireless::TraceContent, "TraceContent"

    # List of wireless device resources that have been added to the network
    # analyzer configuration.
    member wireless_devices : ::Array(::String), "WirelessDevices"

    # List of wireless gateway resources that have been added to the network
    # analyzer configuration.
    member wireless_gateways : ::Array(::String), "WirelessGateways"

    member description : ::String, "Description"

    # The Amazon Resource Name of the new resource.
    member arn : ::String, "Arn"

    member name : ::String, "Name"

    # List of multicast group resources that have been added to the network
    # analyzer configuration.
    member multicast_groups : ::Array(::String), "MulticastGroups"

    define_shape_methods
  end

  class GetPartnerAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The partner account ID to disassociate from the AWS account.
    member partner_account_id : ::String, "PartnerAccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "PartnerAccountId"}

    # **Required.**
    # The partner type.
    member partner_type : (AWS::IoTWireless::PartnerType | ::String), "PartnerType", converter: AWS::IoTWireless::Converters::PartnerType, ignore_serialize: true, required: true, http: {location: :query, wire: "partnerType"}

    define_shape_methods
  end

  class GetPartnerAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Sidewalk account credentials.
    member sidewalk : AWS::IoTWireless::SidewalkAccountInfoWithFingerprint, "Sidewalk"

    # Whether the partner account is linked to the AWS account.
    member account_linked : ::Bool, "AccountLinked", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sidewalk="
      io << "[REDACTED]"
      io << ", account_linked="
      @account_linked.inspect(io)
      io << ">"
    end
  end

  # **Deprecated.** This operation is no longer supported.
  class GetPositionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resource identifier used in a position configuration.
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # Resource type of the resource for which position configuration is
    # retrieved.
    member resource_type : (AWS::IoTWireless::PositionResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::PositionResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    define_shape_methods
  end

  # **Deprecated.** This operation is no longer supported.
  class GetPositionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The wrapper for the solver configuration details object.
    member solvers : AWS::IoTWireless::PositionSolverDetails, "Solvers"

    # The position data destination that describes the AWS IoT rule that
    # processes the device's position data for use by AWS IoT Core for
    # LoRaWAN.
    member destination : ::String, "Destination"

    define_shape_methods
  end

  class GetPositionEstimateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Retrieves an estimated device position by resolving WLAN measurement
    # data. The position is resolved using HERE's Wi-Fi based solver.
    member wi_fi_access_points : ::Array(AWS::IoTWireless::WiFiAccessPoint), "WiFiAccessPoints"

    # Retrieves an estimated device position by resolving measurement data
    # from cellular radio towers. The position is resolved using HERE's
    # cellular-based solver.
    member cell_towers : AWS::IoTWireless::CellTowers, "CellTowers"

    # Retrieves an estimated device position by resolving the IP address
    # information from the device. The position is resolved using MaxMind's
    # IP-based solver.
    member ip : AWS::IoTWireless::Ip, "Ip"

    # Retrieves an estimated device position by resolving the global
    # navigation satellite system (GNSS) scan data. The position is resolved
    # using the GNSS solver powered by LoRa Cloud. This field is mutually
    # exclusive with the GnssMultiFrame field.
    member gnss : AWS::IoTWireless::Gnss, "Gnss"

    # Retrieves an estimated device position by resolving multiple global
    # navigation satellite system (GNSS) scan captures. The position is
    # resolved using the multi-frame GNSS solver powered by LoRa Cloud. This
    # field is mutually exclusive with the Gnss field.
    member gnss_multi_frame : AWS::IoTWireless::GnssMultiFrame, "GnssMultiFrame"

    # Optional information that specifies the time when the position
    # information will be resolved. It uses the Unix timestamp format. If
    # not specified, the time at which the request was received will be
    # used.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    # Optional configuration for customizing position measurement data.
    member advanced_configuration : AWS::IoTWireless::AdvancedConfiguration, "AdvancedConfiguration"

    define_shape_methods
  end

  class GetPositionEstimateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The position information of the resource, displayed as a JSON payload.
    # The payload is of type blob and uses the
    # [GeoJSON](https://geojson.org/) format, which a format that's used to
    # encode geographic data structures. A sample payload contains the
    # timestamp information, the WGS84 coordinates of the location, and the
    # accuracy and confidence level. For more information and examples, see
    # [Resolve device location
    # (console)](https://docs.aws.amazon.com/iot/latest/developerguide/location-resolve-console.html).
    member geo_json_payload : ::Bytes, "GeoJsonPayload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  # **Deprecated.** This operation is no longer supported.
  class GetPositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resource identifier used to retrieve the position information.
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # Resource type of the resource for which position information is
    # retrieved.
    member resource_type : (AWS::IoTWireless::PositionResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::PositionResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    define_shape_methods
  end

  # **Deprecated.** This operation is no longer supported.
  class GetPositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The position information of the resource.
    member position : ::Array(::Float32), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float32Converter)

    # The accuracy of the estimated position in meters. An empty value
    # indicates that no position data is available. A value of ‘0.0’
    # value indicates that position data is available. This data corresponds
    # to the position information that you specified instead of the position
    # computed by solver.
    member accuracy : AWS::IoTWireless::Accuracy, "Accuracy"

    # The type of solver used to identify the position of the resource.
    member solver_type : (AWS::IoTWireless::PositionSolverType | ::String), "SolverType", converter: AWS::IoTWireless::Converters::PositionSolverType

    # The vendor of the positioning solver.
    member solver_provider : (AWS::IoTWireless::PositionSolverProvider | ::String), "SolverProvider", converter: AWS::IoTWireless::Converters::PositionSolverProvider

    # The version of the positioning solver.
    member solver_version : ::String, "SolverVersion"

    # The timestamp at which the device's position was determined.
    member timestamp : ::String, "Timestamp"

    define_shape_methods
  end

  class GetResourceEventConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resource identifier to opt in for event messaging.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # Identifier type of the particular resource identifier for event
    # configuration.
    member identifier_type : (AWS::IoTWireless::IdentifierType | ::String), "IdentifierType", converter: AWS::IoTWireless::Converters::IdentifierType, ignore_serialize: true, required: true, http: {location: :query, wire: "identifierType"}

    # Partner type of the resource if the identifier type is
    # `PartnerAccountId`.
    member partner_type : (AWS::IoTWireless::EventNotificationPartnerType | ::String), "PartnerType", converter: AWS::IoTWireless::Converters::EventNotificationPartnerType, ignore_serialize: true, http: {location: :query, wire: "partnerType"}

    define_shape_methods
  end

  class GetResourceEventConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Event configuration for the device registration state event.
    member device_registration_state : AWS::IoTWireless::DeviceRegistrationStateEventConfiguration, "DeviceRegistrationState"

    # Event configuration for the proximity event.
    member proximity : AWS::IoTWireless::ProximityEventConfiguration, "Proximity"

    # Event configuration for the join event.
    member join : AWS::IoTWireless::JoinEventConfiguration, "Join"

    # Event configuration for the connection status event.
    member connection_status : AWS::IoTWireless::ConnectionStatusEventConfiguration, "ConnectionStatus"

    # Event configuration for the message delivery status event.
    member message_delivery_status : AWS::IoTWireless::MessageDeliveryStatusEventConfiguration, "MessageDeliveryStatus"

    define_shape_methods
  end

  class GetResourceLogLevelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # The type of resource, which can be `WirelessDevice`,
    # `WirelessGateway`, or `FuotaTask`.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    define_shape_methods
  end

  class GetResourceLogLevelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel

    define_shape_methods
  end

  class GetResourcePositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the resource for which position information is
    # retrieved. It can be the wireless device ID or the wireless gateway
    # ID, depending on the resource type.
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # The type of resource for which position information is retrieved,
    # which can be a wireless device or a wireless gateway.
    member resource_type : (AWS::IoTWireless::PositionResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::PositionResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    define_shape_methods
  end

  class GetResourcePositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The position information of the resource, displayed as a JSON payload.
    # The payload uses the GeoJSON format, which a format that's used to
    # encode geographic data structures. For more information, see
    # [GeoJSON](https://geojson.org/).
    member geo_json_payload : ::Bytes, "GeoJsonPayload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class GetServiceEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The service type for which to get endpoint information about. Can be
    # `CUPS` for the Configuration and Update Server endpoint, or `LNS` for
    # the LoRaWAN Network Server endpoint.
    member service_type : (AWS::IoTWireless::WirelessGatewayServiceType | ::String), "ServiceType", converter: AWS::IoTWireless::Converters::WirelessGatewayServiceType, ignore_serialize: true, http: {location: :query, wire: "serviceType"}

    define_shape_methods
  end

  class GetServiceEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint's service type.
    member service_type : (AWS::IoTWireless::WirelessGatewayServiceType | ::String), "ServiceType", converter: AWS::IoTWireless::Converters::WirelessGatewayServiceType

    # The service endpoint value.
    member service_endpoint : ::String, "ServiceEndpoint"

    # The Root CA of the server trust certificate.
    member server_trust : ::String, "ServerTrust"

    define_shape_methods
  end

  class GetServiceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to get.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetServiceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The name of the resource.
    member name : ::String, "Name"

    # The ID of the service profile.
    member id : ::String, "Id"

    # Information about the service profile.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANGetServiceProfileInfo, "LoRaWAN"

    define_shape_methods
  end

  class GetWirelessDeviceImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the import task for which information is requested.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetWirelessDeviceImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the import task for which information is retrieved.
    member id : ::String, "Id"

    # The ARN (Amazon Resource Name) of the import task.
    member arn : ::String, "Arn"

    # The name of the destination that's assigned to the wireless devices in
    # the import task.
    member destination_name : ::String, "DestinationName"

    # The integration status of the Device Location feature for LoRaWAN and
    # Sidewalk devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    # The Sidewalk-related information about an import task.
    member sidewalk : AWS::IoTWireless::SidewalkGetStartImportInfo, "Sidewalk"

    # The time at which the import task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    # The import task status.
    member status : (AWS::IoTWireless::ImportTaskStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::ImportTaskStatus

    # The reason for the provided status information, such as a validation
    # error that causes the import task to fail.
    member status_reason : ::String, "StatusReason"

    # The number of devices in the import task that are waiting for the
    # control log to start processing.
    member initialized_imported_device_count : ::Int64, "InitializedImportedDeviceCount"

    # The number of devices in the import task that are waiting in the
    # import task queue to be onboarded.
    member pending_imported_device_count : ::Int64, "PendingImportedDeviceCount"

    # The number of devices in the import task that have been onboarded to
    # the import task.
    member onboarded_imported_device_count : ::Int64, "OnboardedImportedDeviceCount"

    # The number of devices in the import task that failed to onboard to the
    # import task.
    member failed_imported_device_count : ::Int64, "FailedImportedDeviceCount"

    define_shape_methods
  end

  class GetWirelessDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the wireless device to get.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The type of identifier used in `identifier`.
    member identifier_type : (AWS::IoTWireless::WirelessDeviceIdType | ::String), "IdentifierType", converter: AWS::IoTWireless::Converters::WirelessDeviceIdType, ignore_serialize: true, required: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class GetWirelessDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The wireless device type.
    member type_ : (AWS::IoTWireless::WirelessDeviceType | ::String), "Type", converter: AWS::IoTWireless::Converters::WirelessDeviceType

    # The name of the resource.
    member name : ::String, "Name"

    # The description of the resource.
    member description : ::String, "Description"

    # The name of the destination to which the device is assigned.
    member destination_name : ::String, "DestinationName"

    # The ID of the wireless device.
    member id : ::String, "Id"

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The name of the thing associated with the wireless device. The value
    # is empty if a thing isn't associated with the device.
    member thing_name : ::String, "ThingName"

    # The ARN of the thing associated with the wireless device.
    member thing_arn : ::String, "ThingArn"

    # Information about the wireless device.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANDevice, "LoRaWAN"

    # Sidewalk device object.
    member sidewalk : AWS::IoTWireless::SidewalkDevice, "Sidewalk"

    # The integration status of the Device Location feature for LoRaWAN and
    # Sidewalk devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    define_shape_methods
  end

  class GetWirelessDeviceStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the wireless device for which to get the data.
    member wireless_device_id : ::String, "WirelessDeviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "WirelessDeviceId"}

    define_shape_methods
  end

  class GetWirelessDeviceStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the wireless device.
    member wireless_device_id : ::String, "WirelessDeviceId"

    # The date and time when the most recent uplink was received.
    #
    # **Note:**
    #
    # This value is only valid for 3 months.
    member last_uplink_received_at : ::String, "LastUplinkReceivedAt"

    # Information about the wireless device's operations.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANDeviceMetadata, "LoRaWAN"

    # MetaData for Sidewalk device.
    member sidewalk : AWS::IoTWireless::SidewalkDeviceMetadata, "Sidewalk"

    define_shape_methods
  end

  class GetWirelessGatewayCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to get.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetWirelessGatewayCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the certificate associated with the wireless gateway.
    member iot_certificate_id : ::String, "IotCertificateId"

    # The ID of the certificate that is associated with the wireless gateway
    # and used for the LoRaWANNetworkServer endpoint.
    member lo_ra_wan_network_server_certificate_id : ::String, "LoRaWANNetworkServerCertificateId"

    define_shape_methods
  end

  class GetWirelessGatewayFirmwareInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to get.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetWirelessGatewayFirmwareInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the wireless gateway's firmware.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANGatewayCurrentVersion, "LoRaWAN"

    define_shape_methods
  end

  class GetWirelessGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the wireless gateway to get.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # The type of identifier used in `identifier`.
    member identifier_type : (AWS::IoTWireless::WirelessGatewayIdType | ::String), "IdentifierType", converter: AWS::IoTWireless::Converters::WirelessGatewayIdType, ignore_serialize: true, required: true, http: {location: :query, wire: "identifierType"}

    define_shape_methods
  end

  class GetWirelessGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource.
    member name : ::String, "Name"

    # The ID of the wireless gateway.
    member id : ::String, "Id"

    # The description of the resource.
    member description : ::String, "Description"

    # Information about the wireless gateway.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANGateway, "LoRaWAN"

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The name of the thing associated with the wireless gateway. The value
    # is empty if a thing isn't associated with the gateway.
    member thing_name : ::String, "ThingName"

    # The ARN of the thing associated with the wireless gateway.
    member thing_arn : ::String, "ThingArn"

    define_shape_methods
  end

  class GetWirelessGatewayStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the wireless gateway for which to get the data.
    member wireless_gateway_id : ::String, "WirelessGatewayId", ignore_serialize: true, required: true, http: {location: :label, wire: "WirelessGatewayId"}

    define_shape_methods
  end

  class GetWirelessGatewayStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the wireless gateway.
    member wireless_gateway_id : ::String, "WirelessGatewayId"

    # The date and time when the most recent uplink was received.
    #
    # **Note:**
    #
    # This value is only valid for 3 months.
    member last_uplink_received_at : ::String, "LastUplinkReceivedAt"

    # The connection status of the wireless gateway.
    member connection_status : (AWS::IoTWireless::ConnectionStatus | ::String), "ConnectionStatus", converter: AWS::IoTWireless::Converters::ConnectionStatus

    define_shape_methods
  end

  class GetWirelessGatewayTaskDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to get.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetWirelessGatewayTaskDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether to automatically create tasks using this task definition for
    # all gateways with the specified current version. If `false`, the task
    # must me created by calling `CreateWirelessGatewayTask`.
    member auto_create_tasks : ::Bool, "AutoCreateTasks", default: false

    # The name of the resource.
    member name : ::String, "Name"

    # Information about the gateways to update.
    member update : AWS::IoTWireless::UpdateWirelessGatewayTaskCreate, "Update"

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class GetWirelessGatewayTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to get.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class GetWirelessGatewayTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the wireless gateway.
    member wireless_gateway_id : ::String, "WirelessGatewayId"

    # The ID of the WirelessGatewayTask.
    member wireless_gateway_task_definition_id : ::String, "WirelessGatewayTaskDefinitionId"

    # The date and time when the most recent uplink was received.
    #
    # **Note:**
    #
    # This value is only valid for 3 months.
    member last_uplink_received_at : ::String, "LastUplinkReceivedAt"

    # The date and time when the task was created.
    member task_created_at : ::String, "TaskCreatedAt"

    # The status of the request.
    member status : (AWS::IoTWireless::WirelessGatewayTaskStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::WirelessGatewayTaskStatus

    define_shape_methods
  end

  # Global identity information.
  class GlobalIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Location area code of the global identity.
    member lac : ::Int32, "Lac", required: true

    # **Required.**
    # GERAN (GSM EDGE Radio Access Network) cell global identifier.
    member geran_cid : ::Int32, "GeranCid", required: true

    define_shape_methods
  end

  # Global navigation satellite system (GNSS) object used for positioning.
  class Gnss
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Payload that contains the GNSS scan result, or NAV message, in
    # hexadecimal notation.
    member payload : ::String, "Payload", required: true

    # Optional parameter that gives an estimate of the time when the GNSS
    # scan information is taken, in seconds GPS time (GPST). If capture time
    # is not specified, the local server time is used.
    member capture_time : ::Float32, "CaptureTime", converter: AWS::JSON::Float32Converter

    # Optional value that gives the capture time estimate accuracy, in
    # seconds. If capture time accuracy is not specified, default value of
    # 300 is used.
    member capture_time_accuracy : ::Float32, "CaptureTimeAccuracy", converter: AWS::JSON::Float32Converter

    # Optional assistance position information, specified using latitude and
    # longitude values in degrees. The coordinates are inside the WGS84
    # reference frame.
    member assist_position : ::Array(::Float32), "AssistPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float32Converter)

    # Optional assistance altitude, which is the altitude of the device at
    # capture time, specified in meters above the WGS84 reference ellipsoid.
    member assist_altitude : ::Float32, "AssistAltitude", converter: AWS::JSON::Float32Converter

    # Optional parameter that forces 2D solve, which modifies the
    # positioning algorithm to a 2D solution problem. When this parameter is
    # specified, the assistance altitude should have an accuracy of at least
    # 10 meters.
    member use2_d_solver : ::Bool, "Use2DSolver", default: false

    define_shape_methods
  end

  # A single GNSS scan capture containing the scan payload and optional
  # capture time.
  class GnssCapture
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Payload that contains the GNSS scan result, or NAV message, in
    # hexadecimal notation.
    member payload : ::String, "Payload", required: true

    # Optional parameter that gives an estimate of the time when the GNSS
    # scan information is taken, in seconds GPS time (GPST). If capture time
    # is not specified, the local server time is used.
    member capture_time : ::Float32, "CaptureTime", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Global navigation satellite system (GNSS) multi-frame object used for
  # positioning. Contains multiple GNSS scan captures that are combined by
  # the solver.
  class GnssMultiFrame
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of GNSS scan captures. Each capture contains a payload from a
    # single GNSS scan. The number of captures must be 2, 4, 8, 16, or 32.
    member captures : ::Array(AWS::IoTWireless::GnssCapture), "Captures", required: true

    # Optional value that gives the capture time estimate accuracy, in
    # seconds. If capture time accuracy is not specified, default value of
    # 300 is used.
    member capture_time_accuracy : ::Float32, "CaptureTimeAccuracy", converter: AWS::JSON::Float32Converter

    # Optional assistance position information, specified using latitude and
    # longitude values in degrees. The coordinates are inside the WGS84
    # reference frame.
    member assist_position : ::Array(::Float32), "AssistPosition", converter: ::JSON::ArrayConverter(AWS::JSON::Float32Converter)

    # Optional assistance altitude, which is the altitude of the device at
    # capture time, specified in meters above the WGS84 reference ellipsoid.
    # This parameter is required when Use2DSolver is enabled.
    member assist_altitude : ::Float32, "AssistAltitude", converter: AWS::JSON::Float32Converter

    # Optional parameter that forces 2D solve, which modifies the
    # positioning algorithm to a 2D solution problem. When this parameter is
    # specified, the assistance altitude should have an accuracy of at least
    # 10 meters.
    member use2_d_solver : ::Bool, "Use2DSolver", default: false

    define_shape_methods
  end

  # GSM local ID information, which corresponds to the local identification
  # parameters of a GSM cell.
  class GsmLocalId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # GSM base station identity code (BSIC).
    member bsic : ::Int32, "Bsic", required: true

    # **Required.**
    # GSM broadcast control channel.
    member bcch : ::Int32, "Bcch", required: true

    define_shape_methods
  end

  # GSM object for network measurement reports.
  class GsmNmrObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # GSM base station identity code (BSIC).
    member bsic : ::Int32, "Bsic", required: true

    # **Required.**
    # GSM broadcast control channel.
    member bcch : ::Int32, "Bcch", required: true

    # Rx level, which is the received signal power, measured in dBm
    # (decibel-milliwatts).
    member rx_level : ::Int32, "RxLevel"

    # Global identity information of the GSM object.
    member global_identity : AWS::IoTWireless::GlobalIdentity, "GlobalIdentity"

    define_shape_methods
  end

  # GSM object.
  class GsmObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Mobile Country Code.
    member mcc : ::Int32, "Mcc", required: true

    # **Required.**
    # Mobile Network Code.
    member mnc : ::Int32, "Mnc", required: true

    # **Required.**
    # Location area code.
    member lac : ::Int32, "Lac", required: true

    # **Required.**
    # GERAN (GSM EDGE Radio Access Network) Cell Global Identifier.
    member geran_cid : ::Int32, "GeranCid", required: true

    # GSM local identification (local ID) information.
    member gsm_local_id : AWS::IoTWireless::GsmLocalId, "GsmLocalId"

    # Timing advance value, which corresponds to the length of time a signal
    # takes to reach the base station from a mobile phone.
    member gsm_timing_advance : ::Int32, "GsmTimingAdvance"

    # Rx level, which is the received signal power, measured in dBm
    # (decibel-milliwatts).
    member rx_level : ::Int32, "RxLevel"

    # GSM object for network measurement reports.
    member gsm_nmr : ::Array(AWS::IoTWireless::GsmNmrObj), "GsmNmr"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::IdentifierType, IdentifierType,
    {PartnerAccountId, "PartnerAccountId", ""},
    {DevEui, "DevEui", ""},
    {GatewayEui, "GatewayEui", ""},
    {WirelessDeviceId, "WirelessDeviceId", ""},
    {WirelessGatewayId, "WirelessGatewayId", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::ImportTaskStatus, ImportTaskStatus,
    {Initializing, "INITIALIZING", ""},
    {Initialized, "INITIALIZED", ""},
    {Pending, "PENDING", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
    {Deleting, "DELETING", ""},
  )

  # Information about a Sidewalk device that has been added to an import
  # task.
  class ImportedSidewalkDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Sidewalk manufacturing serial number (SMSN) of the Sidewalk
    # device.
    member sidewalk_manufacturing_sn : ::String, "SidewalkManufacturingSn"

    # The onboarding status of the Sidewalk device in the import task.
    member onboarding_status : (AWS::IoTWireless::OnboardStatus | ::String), "OnboardingStatus", converter: AWS::IoTWireless::Converters::OnboardStatus

    # The reason for the onboarding status information for the Sidewalk
    # device.
    member onboarding_status_reason : ::String, "OnboardingStatusReason"

    # The time at which the status information was last updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Information about a wireless device that has been added to an import
  # task.
  class ImportedWirelessDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Sidewalk-related information about a device that has been added to
    # an import task.
    member sidewalk : AWS::IoTWireless::ImportedSidewalkDevice, "Sidewalk"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An unexpected error occurred while processing a request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # IP address used for resolving device location.
  class Ip
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # IP address information.
    member ip_address : ::String, "IpAddress", required: true

    define_shape_methods
  end

  # Join event configuration object for enabling or disabling topic.
  class JoinEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Join event configuration object for enabling or disabling LoRaWAN
    # related event topics.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANJoinEventNotificationConfigurations, "LoRaWAN"

    # Denotes whether the wireless device ID join event topic is enabled or
    # disabled.
    member wireless_device_id_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "WirelessDeviceIdEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Join resource type event configuration object for enabling or disabling
  # topic.
  class JoinResourceTypeEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Join resource type event configuration object for enabling or
    # disabling LoRaWAN related event topics.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANJoinResourceTypeEventConfiguration, "LoRaWAN"

    define_shape_methods
  end

  class ListDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The list of destinations.
    member destination_list : ::Array(AWS::IoTWireless::Destinations), "DestinationList"

    define_shape_methods
  end

  class ListDeviceProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A filter to list only device profiles that use this type, which can be
    # `LoRaWAN` or `Sidewalk`.
    member device_profile_type : (AWS::IoTWireless::DeviceProfileType | ::String), "DeviceProfileType", converter: AWS::IoTWireless::Converters::DeviceProfileType, ignore_serialize: true, http: {location: :query, wire: "deviceProfileType"}

    define_shape_methods
  end

  class ListDeviceProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The list of device profiles.
    member device_profile_list : ::Array(AWS::IoTWireless::DeviceProfile), "DeviceProfileList"

    define_shape_methods
  end

  class ListDevicesForWirelessDeviceImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the import task for which wireless devices are
    # listed.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise `null` to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The status of the devices in the import task.
    member status : (AWS::IoTWireless::OnboardStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::OnboardStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListDevicesForWirelessDeviceImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or `null` if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The name of the Sidewalk destination that describes the IoT rule to
    # route messages received from devices in an import task that are
    # onboarded to AWS IoT Wireless.
    member destination_name : ::String, "DestinationName"

    # The integration status of the Device Location feature for Sidewalk
    # devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    # The Sidewalk object containing Sidewalk-related device information.
    member sidewalk : AWS::IoTWireless::SidewalkListDevicesForImportInfo, "Sidewalk"

    # List of wireless devices in an import task and their onboarding
    # status.
    member imported_wireless_device_list : ::Array(AWS::IoTWireless::ImportedWirelessDevice), "ImportedWirelessDeviceList"

    define_shape_methods
  end

  class ListEventConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resource type to filter event configurations.
    member resource_type : (AWS::IoTWireless::EventNotificationResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::EventNotificationResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEventConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken"

    # Event configurations of all events for a single resource.
    member event_configurations_list : ::Array(AWS::IoTWireless::EventConfigurationItem), "EventConfigurationsList"

    define_shape_methods
  end

  class ListFuotaTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListFuotaTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken"

    member fuota_task_list : ::Array(AWS::IoTWireless::FuotaTask), "FuotaTaskList"

    define_shape_methods
  end

  class ListMulticastGroupsByFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMulticastGroupsByFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken"

    member multicast_group_list : ::Array(AWS::IoTWireless::MulticastGroupByFuotaTask), "MulticastGroupList"

    define_shape_methods
  end

  class ListMulticastGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListMulticastGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken"

    member multicast_group_list : ::Array(AWS::IoTWireless::MulticastGroup), "MulticastGroupList"

    define_shape_methods
  end

  class ListNetworkAnalyzerConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNetworkAnalyzerConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The list of network analyzer configurations.
    member network_analyzer_configuration_list : ::Array(AWS::IoTWireless::NetworkAnalyzerConfigurations), "NetworkAnalyzerConfigurationList"

    define_shape_methods
  end

  class ListPartnerAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPartnerAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The Sidewalk account credentials.
    member sidewalk : ::Array(AWS::IoTWireless::SidewalkAccountInfoWithFingerprint), "Sidewalk"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", sidewalk="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # **Deprecated.** This operation is no longer supported.
  class ListPositionConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Resource type for which position configurations are listed.
    member resource_type : (AWS::IoTWireless::PositionResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::PositionResourceType, ignore_serialize: true, http: {location: :query, wire: "resourceType"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # **Deprecated.** This operation is no longer supported.
  class ListPositionConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of position configurations.
    member position_configuration_list : ::Array(AWS::IoTWireless::PositionConfigurationItem), "PositionConfigurationList"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListQueuedMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of a given wireless device which the downlink message packets
    # are being sent.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The wireless device type, whic can be either Sidewalk or LoRaWAN.
    member wireless_device_type : (AWS::IoTWireless::WirelessDeviceType | ::String), "WirelessDeviceType", converter: AWS::IoTWireless::Converters::WirelessDeviceType, ignore_serialize: true, http: {location: :query, wire: "WirelessDeviceType"}

    define_shape_methods
  end

  class ListQueuedMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken"

    # The messages in the downlink queue.
    member downlink_queue_messages_list : ::Array(AWS::IoTWireless::DownlinkQueueMessage), "DownlinkQueueMessagesList"

    define_shape_methods
  end

  class ListServiceProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListServiceProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The list of service profiles.
    member service_profile_list : ::Array(AWS::IoTWireless::ServiceProfile), "ServiceProfileList"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource for which you want to list tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags to attach to the specified resource. Tags are metadata that
    # you can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    define_shape_methods
  end

  class ListWirelessDeviceImportTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise `null` to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListWirelessDeviceImportTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or `null` if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # List of import tasks and summary information of onboarding status of
    # devices in each import task.
    member wireless_device_import_task_list : ::Array(AWS::IoTWireless::WirelessDeviceImportTask), "WirelessDeviceImportTaskList"

    define_shape_methods
  end

  class ListWirelessDevicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to list only the wireless devices that use as uplink
    # destination.
    member destination_name : ::String, "DestinationName", ignore_serialize: true, http: {location: :query, wire: "destinationName"}

    # A filter to list only the wireless devices that use this device
    # profile.
    member device_profile_id : ::String, "DeviceProfileId", ignore_serialize: true, http: {location: :query, wire: "deviceProfileId"}

    # A filter to list only the wireless devices that use this service
    # profile.
    member service_profile_id : ::String, "ServiceProfileId", ignore_serialize: true, http: {location: :query, wire: "serviceProfileId"}

    # A filter to list only the wireless devices that use this wireless
    # device type.
    member wireless_device_type : (AWS::IoTWireless::WirelessDeviceType | ::String), "WirelessDeviceType", converter: AWS::IoTWireless::Converters::WirelessDeviceType, ignore_serialize: true, http: {location: :query, wire: "wirelessDeviceType"}

    member fuota_task_id : ::String, "FuotaTaskId", ignore_serialize: true, http: {location: :query, wire: "fuotaTaskId"}

    member multicast_group_id : ::String, "MulticastGroupId", ignore_serialize: true, http: {location: :query, wire: "multicastGroupId"}

    define_shape_methods
  end

  class ListWirelessDevicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The ID of the wireless device.
    member wireless_device_list : ::Array(AWS::IoTWireless::WirelessDeviceStatistics), "WirelessDeviceList"

    define_shape_methods
  end

  class ListWirelessGatewayTaskDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter to list only the wireless gateway task definitions that use
    # this task definition type.
    member task_definition_type : (AWS::IoTWireless::WirelessGatewayTaskDefinitionType | ::String), "TaskDefinitionType", converter: AWS::IoTWireless::Converters::WirelessGatewayTaskDefinitionType, ignore_serialize: true, http: {location: :query, wire: "taskDefinitionType"}

    define_shape_methods
  end

  class ListWirelessGatewayTaskDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The list of task definitions.
    member task_definitions : ::Array(AWS::IoTWireless::UpdateWirelessGatewayTaskEntry), "TaskDefinitions"

    define_shape_methods
  end

  class ListWirelessGatewaysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWirelessGatewaysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "NextToken"

    # The ID of the wireless gateway.
    member wireless_gateway_list : ::Array(AWS::IoTWireless::WirelessGatewayStatistics), "WirelessGatewayList"

    define_shape_methods
  end

  # Object for LoRaWAN connection status resource type event configuration.
  class LoRaWANConnectionStatusEventNotificationConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Denotes whether the gateway EUI connection status event topic is
    # enabled or disabled.
    member gateway_eui_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "GatewayEuiEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Object for LoRaWAN connection status resource type event configuration.
  class LoRaWANConnectionStatusResourceTypeEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Denotes whether the wireless gateway connection status event topic is
    # enabled or disabled.
    member wireless_gateway_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "WirelessGatewayEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # LoRaWAN object for create functions.
  class LoRaWANDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The DevEUI value.
    member dev_eui : ::String, "DevEui"

    # The ID of the device profile for the new wireless device.
    member device_profile_id : ::String, "DeviceProfileId"

    # The ID of the service profile.
    member service_profile_id : ::String, "ServiceProfileId"

    # OTAA device object for v1.1 for create APIs
    member otaa_v1_1 : AWS::IoTWireless::OtaaV1_1, "OtaaV1_1"

    # OTAA device object for create APIs for v1.0.x
    member otaa_v1_0_x : AWS::IoTWireless::OtaaV1_0_x, "OtaaV1_0_x"

    # ABP device object for create APIs for v1.1
    member abp_v1_1 : AWS::IoTWireless::AbpV1_1, "AbpV1_1"

    # LoRaWAN object for create APIs
    member abp_v1_0_x : AWS::IoTWireless::AbpV1_0_x, "AbpV1_0_x"

    member f_ports : AWS::IoTWireless::FPorts, "FPorts"

    define_shape_methods
  end

  # LoRaWAN device metatdata.
  class LoRaWANDeviceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DevEUI value.
    member dev_eui : ::String, "DevEui"

    # The FPort value.
    member f_port : ::Int32, "FPort"

    # The DataRate value.
    member data_rate : ::Int32, "DataRate"

    # The device's channel frequency in Hz.
    member frequency : ::Int32, "Frequency"

    # The date and time of the metadata.
    member timestamp : ::String, "Timestamp"

    # Information about the gateways accessed by the device.
    member gateways : ::Array(AWS::IoTWireless::LoRaWANGatewayMetadata), "Gateways"

    # Information about the LoRaWAN public network accessed by the device.
    member public_gateways : ::Array(AWS::IoTWireless::LoRaWANPublicGatewayMetadata), "PublicGateways"

    define_shape_methods
  end

  # LoRaWANDeviceProfile object.
  class LoRaWANDeviceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SupportsClassB value.
    member supports_class_b : ::Bool, "SupportsClassB", default: false

    # The ClassBTimeout value.
    member class_b_timeout : ::Int32, "ClassBTimeout"

    # The PingSlotPeriod value.
    member ping_slot_period : ::Int32, "PingSlotPeriod"

    # The PingSlotDR value.
    member ping_slot_dr : ::Int32, "PingSlotDr"

    # The PingSlotFreq value.
    member ping_slot_freq : ::Int32, "PingSlotFreq"

    # The SupportsClassC value.
    member supports_class_c : ::Bool, "SupportsClassC", default: false

    # The ClassCTimeout value.
    member class_c_timeout : ::Int32, "ClassCTimeout"

    # The MAC version (such as OTAA 1.1 or OTAA 1.0.3) to use with this
    # device profile.
    member mac_version : ::String, "MacVersion"

    # The version of regional parameters.
    member reg_params_revision : ::String, "RegParamsRevision"

    # The RXDelay1 value.
    member rx_delay1 : ::Int32, "RxDelay1"

    # The RXDROffset1 value.
    member rx_dr_offset1 : ::Int32, "RxDrOffset1"

    # The RXDataRate2 value.
    member rx_data_rate2 : ::Int32, "RxDataRate2"

    # The RXFreq2 value.
    member rx_freq2 : ::Int32, "RxFreq2"

    # The list of values that make up the FactoryPresetFreqs value.
    member factory_preset_freqs_list : ::Array(::Int32), "FactoryPresetFreqsList"

    # The MaxEIRP value.
    member max_eirp : ::Int32, "MaxEirp"

    # The MaxDutyCycle value. It ranges from 0 to 15.
    member max_duty_cycle : ::Int32, "MaxDutyCycle"

    # The frequency band (RFRegion) value.
    member rf_region : ::String, "RfRegion"

    # The SupportsJoin value.
    member supports_join : ::Bool, "SupportsJoin"

    # The Supports32BitFCnt value.
    member supports32_bit_f_cnt : ::Bool, "Supports32BitFCnt", default: false

    define_shape_methods
  end

  # The LoRaWAN information used with a FUOTA task.
  class LoRaWANFuotaTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member rf_region : (AWS::IoTWireless::SupportedRfRegion | ::String), "RfRegion", converter: AWS::IoTWireless::Converters::SupportedRfRegion

    define_shape_methods
  end

  # The LoRaWAN information returned from getting a FUOTA task.
  class LoRaWANFuotaTaskGetInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member rf_region : ::String, "RfRegion"

    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # LoRaWANGateway object.
  class LoRaWANGateway
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The gateway's EUI value.
    member gateway_eui : ::String, "GatewayEui"

    # The frequency band (RFRegion) value.
    member rf_region : ::String, "RfRegion"

    member join_eui_filters : ::Array(::Array(::String)), "JoinEuiFilters"

    member net_id_filters : ::Array(::String), "NetIdFilters"

    member sub_bands : ::Array(::Int32), "SubBands"

    # Beaconing object information, which consists of the data rate and
    # frequency parameters.
    member beaconing : AWS::IoTWireless::Beaconing, "Beaconing"

    # The MaxEIRP value.
    member max_eirp : ::Float32, "MaxEirp", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # LoRaWANGatewayCurrentVersion object.
  class LoRaWANGatewayCurrentVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the gateways that should receive the update.
    member current_version : AWS::IoTWireless::LoRaWANGatewayVersion, "CurrentVersion"

    define_shape_methods
  end

  # LoRaWAN gateway metatdata.
  class LoRaWANGatewayMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The gateway's EUI value.
    member gateway_eui : ::String, "GatewayEui"

    # The SNR value.
    member snr : ::Float64, "Snr", converter: AWS::JSON::Float64Converter

    # The RSSI value.
    member rssi : ::Float64, "Rssi", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # LoRaWANGatewayVersion object.
  class LoRaWANGatewayVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The version of the wireless gateway firmware.
    member package_version : ::String, "PackageVersion"

    # The model number of the wireless gateway.
    member model : ::String, "Model"

    # The basic station version of the wireless gateway.
    member station : ::String, "Station"

    define_shape_methods
  end

  # LoRaWANGetServiceProfileInfo object.
  class LoRaWANGetServiceProfileInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ULRate value.
    member ul_rate : ::Int32, "UlRate"

    # The ULBucketSize value.
    member ul_bucket_size : ::Int32, "UlBucketSize"

    # The ULRatePolicy value.
    member ul_rate_policy : ::String, "UlRatePolicy"

    # The DLRate value.
    member dl_rate : ::Int32, "DlRate"

    # The DLBucketSize value.
    member dl_bucket_size : ::Int32, "DlBucketSize"

    # The DLRatePolicy value.
    member dl_rate_policy : ::String, "DlRatePolicy"

    # The AddGWMetaData value.
    member add_gw_metadata : ::Bool, "AddGwMetadata", default: false

    # The DevStatusReqFreq value.
    member dev_status_req_freq : ::Int32, "DevStatusReqFreq"

    # The ReportDevStatusBattery value.
    member report_dev_status_battery : ::Bool, "ReportDevStatusBattery", default: false

    # The ReportDevStatusMargin value.
    member report_dev_status_margin : ::Bool, "ReportDevStatusMargin", default: false

    # The DRMin value.
    member dr_min : ::Int32, "DrMin", default: 0

    # The DRMax value.
    member dr_max : ::Int32, "DrMax", default: 0

    # The ChannelMask value.
    member channel_mask : ::String, "ChannelMask"

    # The PRAllowed value that describes whether passive roaming is allowed.
    member pr_allowed : ::Bool, "PrAllowed", default: false

    # The HRAllowed value that describes whether handover roaming is
    # allowed.
    member hr_allowed : ::Bool, "HrAllowed", default: false

    # The RAAllowed value that describes whether roaming activation is
    # allowed.
    member ra_allowed : ::Bool, "RaAllowed", default: false

    # The NwkGeoLoc value.
    member nwk_geo_loc : ::Bool, "NwkGeoLoc", default: false

    # The TargetPER value.
    member target_per : ::Int32, "TargetPer", default: 0

    # The MinGwDiversity value.
    member min_gw_diversity : ::Int32, "MinGwDiversity"

    # The Transmit Power Index minimum value.
    #
    # Default: `0`
    member tx_power_index_min : ::Int32, "TxPowerIndexMin"

    # The Transmit Power Index maximum value.
    #
    # Default: `15`
    member tx_power_index_max : ::Int32, "TxPowerIndexMax"

    # The minimum number of transmissions.
    #
    # Default: `0`
    member nb_trans_min : ::Int32, "NbTransMin"

    # The maximum number of transmissions.
    #
    # Default: `3`
    member nb_trans_max : ::Int32, "NbTransMax"

    define_shape_methods
  end

  # Object for LoRaWAN join resource type event configuration.
  class LoRaWANJoinEventNotificationConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Denotes whether the Dev EUI join event topic is enabled or disabled.
    member dev_eui_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "DevEuiEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Object for LoRaWAN join resource type event configuration.
  class LoRaWANJoinResourceTypeEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Denotes whether the wireless device join event topic is enabled or
    # disabled.
    member wireless_device_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "WirelessDeviceEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # LoRaWAN object for list functions.
  class LoRaWANListDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DevEUI value.
    member dev_eui : ::String, "DevEui"

    define_shape_methods
  end

  # The LoRaWAN information that is to be used with the multicast group.
  class LoRaWANMulticast
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member rf_region : (AWS::IoTWireless::SupportedRfRegion | ::String), "RfRegion", converter: AWS::IoTWireless::Converters::SupportedRfRegion

    member dl_class : (AWS::IoTWireless::DlClass | ::String), "DlClass", converter: AWS::IoTWireless::Converters::DlClass

    member participating_gateways : AWS::IoTWireless::ParticipatingGatewaysMulticast, "ParticipatingGateways"

    # The default session parameters for the multicast group.
    member default_session_parameters : AWS::IoTWireless::DefaultSessionParametersMulticast, "DefaultSessionParameters"

    define_shape_methods
  end

  # The LoRaWAN information that is to be returned from getting multicast
  # group information.
  class LoRaWANMulticastGet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member rf_region : (AWS::IoTWireless::SupportedRfRegion | ::String), "RfRegion", converter: AWS::IoTWireless::Converters::SupportedRfRegion

    member dl_class : (AWS::IoTWireless::DlClass | ::String), "DlClass", converter: AWS::IoTWireless::Converters::DlClass

    member number_of_devices_requested : ::Int32, "NumberOfDevicesRequested"

    member number_of_devices_in_group : ::Int32, "NumberOfDevicesInGroup"

    member participating_gateways : AWS::IoTWireless::ParticipatingGatewaysMulticast, "ParticipatingGateways"

    # The default session parameters for the multicast group.
    member default_session_parameters : AWS::IoTWireless::DefaultSessionParametersMulticast, "DefaultSessionParameters"

    define_shape_methods
  end

  # The metadata information of the LoRaWAN multicast group.
  class LoRaWANMulticastMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member f_port : ::Int32, "FPort"

    define_shape_methods
  end

  # The LoRaWAN information used with the multicast session.
  class LoRaWANMulticastSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member dl_dr : ::Int32, "DlDr"

    member dl_freq : ::Int32, "DlFreq"

    member session_start_time : ::Time, "SessionStartTime", converter: AWS::JSON::DateTimeStringConverter

    member session_timeout : ::Int32, "SessionTimeout"

    # The PingSlotPeriod value.
    member ping_slot_period : ::Int32, "PingSlotPeriod"

    define_shape_methods
  end

  # LoRaWAN public gateway metadata.
  class LoRaWANPublicGatewayMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the LoRaWAN public network provider.
    member provider_net_id : ::String, "ProviderNetId"

    # The ID of the gateways that are operated by the network provider.
    member id : ::String, "Id"

    # The RSSI (received signal strength indicator) value.
    member rssi : ::Float64, "Rssi", converter: AWS::JSON::Float64Converter

    # The SNR (signal to noise ratio) value.
    member snr : ::Float64, "Snr", converter: AWS::JSON::Float64Converter

    member rf_region : ::String, "RfRegion"

    # Boolean that indicates whether downlink is allowed using the network.
    member dl_allowed : ::Bool, "DlAllowed"

    define_shape_methods
  end

  # LoRaWAN router info.
  class LoRaWANSendDataToDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member f_port : ::Int32, "FPort"

    # Choose the gateways that you want to use for the downlink data traffic
    # when the wireless device is running in class B or class C mode.
    member participating_gateways : AWS::IoTWireless::ParticipatingGateways, "ParticipatingGateways"

    define_shape_methods
  end

  # LoRaWANServiceProfile object.
  class LoRaWANServiceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AddGWMetaData value.
    member add_gw_metadata : ::Bool, "AddGwMetadata", default: false

    # The DrMin value.
    member dr_min : ::Int32, "DrMin"

    # The DrMax value.
    member dr_max : ::Int32, "DrMax"

    # The PRAllowed value that describes whether passive roaming is allowed.
    member pr_allowed : ::Bool, "PrAllowed", default: false

    # The RAAllowed value that describes whether roaming activation is
    # allowed.
    member ra_allowed : ::Bool, "RaAllowed", default: false

    # The Transmit Power Index minimum.
    #
    # Default: `0`
    member tx_power_index_min : ::Int32, "TxPowerIndexMin"

    # The Transmit Power Index maximum.
    #
    # Default: `15`
    member tx_power_index_max : ::Int32, "TxPowerIndexMax"

    # The minimum number of transmissions.
    #
    # Default: `0`
    member nb_trans_min : ::Int32, "NbTransMin"

    # The maximum number of transmissions.
    #
    # Default: `3`
    member nb_trans_max : ::Int32, "NbTransMax"

    define_shape_methods
  end

  # The LoRaWAN information used to start a FUOTA task.
  class LoRaWANStartFuotaTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # LoRaWAN object for update functions.
  class LoRaWANUpdateDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the device profile for the wireless device.
    member device_profile_id : ::String, "DeviceProfileId"

    # The ID of the service profile.
    member service_profile_id : ::String, "ServiceProfileId"

    # ABP device object for update APIs for v1.1
    member abp_v1_1 : AWS::IoTWireless::UpdateAbpV1_1, "AbpV1_1"

    # ABP device object for update APIs for v1.0.x
    member abp_v1_0_x : AWS::IoTWireless::UpdateAbpV1_0_x, "AbpV1_0_x"

    # FPorts object for the positioning information of the device.
    member f_ports : AWS::IoTWireless::UpdateFPorts, "FPorts"

    define_shape_methods
  end

  # LoRaWANUpdateGatewayTaskCreate object.
  class LoRaWANUpdateGatewayTaskCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The signature used to verify the update firmware.
    member update_signature : ::String, "UpdateSignature"

    # The CRC of the signature private key to check.
    member sig_key_crc : ::Int64, "SigKeyCrc"

    # The version of the gateways that should receive the update.
    member current_version : AWS::IoTWireless::LoRaWANGatewayVersion, "CurrentVersion"

    # The firmware version to update the gateway to.
    member update_version : AWS::IoTWireless::LoRaWANGatewayVersion, "UpdateVersion"

    define_shape_methods
  end

  # LoRaWANUpdateGatewayTaskEntry object.
  class LoRaWANUpdateGatewayTaskEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the gateways that should receive the update.
    member current_version : AWS::IoTWireless::LoRaWANGatewayVersion, "CurrentVersion"

    # The firmware version to update the gateway to.
    member update_version : AWS::IoTWireless::LoRaWANGatewayVersion, "UpdateVersion"

    define_shape_methods
  end

  # The log level for a log message. The log levels can be disabled, or set
  # to `ERROR` to display less verbose logs containing only error
  # information, or to `INFO` for more detailed logs.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::LogLevel, LogLevel,
    {Info, "INFO", ""},
    {Error, "ERROR", ""},
    {Disabled, "DISABLED", ""},
  )

  # LTE local identification (local ID) information.
  class LteLocalId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Physical cell ID.
    member pci : ::Int32, "Pci", required: true

    # **Required.**
    # Evolved universal terrestrial radio access (E-UTRA) absolute radio
    # frequency channel number (FCN).
    member earfcn : ::Int32, "Earfcn", required: true

    define_shape_methods
  end

  # LTE object for network measurement reports.
  class LteNmrObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Physical cell ID.
    member pci : ::Int32, "Pci", required: true

    # **Required.**
    # E-UTRA (Evolved universal terrestrial Radio Access) absolute radio
    # frequency channel Number (EARFCN).
    member earfcn : ::Int32, "Earfcn", required: true

    # E-UTRAN (Evolved Universal Terrestrial Radio Access Network) cell
    # global identifier (EUTRANCID).
    member eutran_cid : ::Int32, "EutranCid", default: 0

    # Signal power of the reference signal received, measured in dBm
    # (decibel-milliwatts).
    member rsrp : ::Int32, "Rsrp"

    # Signal quality of the reference Signal received, measured in decibels
    # (dB).
    member rsrq : ::Float32, "Rsrq", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # LTE object.
  class LteObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Mobile Country Code.
    member mcc : ::Int32, "Mcc", required: true

    # **Required.**
    # Mobile Network Code.
    member mnc : ::Int32, "Mnc", required: true

    # **Required.**
    # E-UTRAN (Evolved Universal Terrestrial Radio Access Network) Cell
    # Global Identifier.
    member eutran_cid : ::Int32, "EutranCid", required: true

    # LTE tracking area code.
    member tac : ::Int32, "Tac"

    # LTE local identification (local ID) information.
    member lte_local_id : AWS::IoTWireless::LteLocalId, "LteLocalId"

    # LTE timing advance.
    member lte_timing_advance : ::Int32, "LteTimingAdvance"

    # Signal power of the reference signal received, measured in dBm
    # (decibel-milliwatts).
    member rsrp : ::Int32, "Rsrp"

    # Signal quality of the reference Signal received, measured in decibels
    # (dB).
    member rsrq : ::Float32, "Rsrq", converter: AWS::JSON::Float32Converter

    # Parameter that determines whether the LTE object is capable of
    # supporting NR (new radio).
    member nr_capable : ::Bool, "NrCapable", default: false

    # LTE object for network measurement reports.
    member lte_nmr : ::Array(AWS::IoTWireless::LteNmrObj), "LteNmr"

    define_shape_methods
  end

  # Message delivery status event configuration object for enabling and
  # disabling relevant topics.
  class MessageDeliveryStatusEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member sidewalk : AWS::IoTWireless::SidewalkEventNotificationConfigurations, "Sidewalk"

    # Denotes whether the wireless device ID message delivery status event
    # topic is enabled or disabled.
    member wireless_device_id_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "WirelessDeviceIdEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Message delivery status resource type event configuration object for
  # enabling or disabling relevant topic.
  class MessageDeliveryStatusResourceTypeEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member sidewalk : AWS::IoTWireless::SidewalkResourceTypeEventConfiguration, "Sidewalk"

    define_shape_methods
  end

  # Sidewalk device message type. Default value is
  # `CUSTOM_COMMAND_ID_NOTIFY`.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::MessageType, MessageType,
    {CustomCommandIdNotify, "CUSTOM_COMMAND_ID_NOTIFY", ""},
    {CustomCommandIdGet, "CUSTOM_COMMAND_ID_GET", ""},
    {CustomCommandIdSet, "CUSTOM_COMMAND_ID_SET", ""},
    {CustomCommandIdResp, "CUSTOM_COMMAND_ID_RESP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::MetricName, MetricName,
    {Devicerssi, "DeviceRSSI", ""},
    {Devicesnr, "DeviceSNR", ""},
    {DeviceRoamingrssi, "DeviceRoamingRSSI", ""},
    {DeviceRoamingsnr, "DeviceRoamingSNR", ""},
    {DeviceUplinkCount, "DeviceUplinkCount", ""},
    {DeviceDownlinkCount, "DeviceDownlinkCount", ""},
    {DeviceUplinkLostCount, "DeviceUplinkLostCount", ""},
    {DeviceUplinkLostRate, "DeviceUplinkLostRate", ""},
    {DeviceJoinRequestCount, "DeviceJoinRequestCount", ""},
    {DeviceJoinAcceptCount, "DeviceJoinAcceptCount", ""},
    {DeviceRoamingUplinkCount, "DeviceRoamingUplinkCount", ""},
    {DeviceRoamingDownlinkCount, "DeviceRoamingDownlinkCount", ""},
    {GatewayUpTime, "GatewayUpTime", ""},
    {GatewayDownTime, "GatewayDownTime", ""},
    {Gatewayrssi, "GatewayRSSI", ""},
    {Gatewaysnr, "GatewaySNR", ""},
    {GatewayUplinkCount, "GatewayUplinkCount", ""},
    {GatewayDownlinkCount, "GatewayDownlinkCount", ""},
    {GatewayJoinRequestCount, "GatewayJoinRequestCount", ""},
    {GatewayJoinAcceptCount, "GatewayJoinAcceptCount", ""},
    {AwsAccountUplinkCount, "AwsAccountUplinkCount", ""},
    {AwsAccountDownlinkCount, "AwsAccountDownlinkCount", ""},
    {AwsAccountUplinkLostCount, "AwsAccountUplinkLostCount", ""},
    {AwsAccountUplinkLostRate, "AwsAccountUplinkLostRate", ""},
    {AwsAccountJoinRequestCount, "AwsAccountJoinRequestCount", ""},
    {AwsAccountJoinAcceptCount, "AwsAccountJoinAcceptCount", ""},
    {AwsAccountRoamingUplinkCount, "AwsAccountRoamingUplinkCount", ""},
    {AwsAccountRoamingDownlinkCount, "AwsAccountRoamingDownlinkCount", ""},
    {AwsAccountDeviceCount, "AwsAccountDeviceCount", ""},
    {AwsAccountGatewayCount, "AwsAccountGatewayCount", ""},
    {AwsAccountActiveDeviceCount, "AwsAccountActiveDeviceCount", ""},
    {AwsAccountActiveGatewayCount, "AwsAccountActiveGatewayCount", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::MetricQueryStatus, MetricQueryStatus,
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
  )

  # The aggregated values of the metric.
  class MetricQueryValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum of the values of all data points collected during the
    # aggregation period.
    member min : ::Float64, "Min", converter: AWS::JSON::Float64Converter

    # The maximum of the values of all the data points collected during the
    # aggregation period.
    member max : ::Float64, "Max", converter: AWS::JSON::Float64Converter

    # The sum of the values of all data points collected during the
    # aggregation period.
    member sum : ::Float64, "Sum", converter: AWS::JSON::Float64Converter

    # The average of the values of all data points collected during the
    # aggregation period.
    member avg : ::Float64, "Avg", converter: AWS::JSON::Float64Converter

    # The standard deviation of the values of all data points collected
    # during the aggregation period.
    member std : ::Float64, "Std", converter: AWS::JSON::Float64Converter

    # The 90th percentile of the values of all data points collected during
    # the aggregation period.
    member p90 : ::Float64, "P90", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # `FrameInfo` of your multicast group resources for the trace content. Use
  # FrameInfo to debug the multicast communication between your multicast
  # groups and the network server.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::MulticastFrameInfo, MulticastFrameInfo,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A multicast group.
  class MulticastGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member id : ::String, "Id"

    member arn : ::String, "Arn"

    member name : ::String, "Name"

    define_shape_methods
  end

  # A multicast group that is associated with a FUOTA task.
  class MulticastGroupByFuotaTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member id : ::String, "Id"

    define_shape_methods
  end

  # Wireless metadata that is to be sent to multicast group.
  class MulticastWirelessMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member lo_ra_wan : AWS::IoTWireless::LoRaWANMulticastMetadata, "LoRaWAN"

    define_shape_methods
  end

  # Network analyzer configurations.
  class NetworkAnalyzerConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the new resource.
    member arn : ::String, "Arn"

    member name : ::String, "Name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::OnboardStatus, OnboardStatus,
    {Initialized, "INITIALIZED", ""},
    {Pending, "PENDING", ""},
    {Onboarded, "ONBOARDED", ""},
    {Failed, "FAILED", ""},
  )

  # OTAA device object for v1.0.x
  class OtaaV1_0_x
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AppKey value.
    member app_key : ::String, "AppKey"

    # The AppEUI value. You specify this value when using LoRaWAN versions
    # v1.0.2 or v1.0.3.
    member app_eui : ::String, "AppEui"

    # The JoinEUI value. You specify this value instead of the AppEUI when
    # using LoRaWAN version v1.0.4.
    member join_eui : ::String, "JoinEui"

    # The GenAppKey value.
    member gen_app_key : ::String, "GenAppKey"

    define_shape_methods
  end

  # OTAA device object for v1.1
  class OtaaV1_1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AppKey value.
    member app_key : ::String, "AppKey"

    # The NwkKey value.
    member nwk_key : ::String, "NwkKey"

    # The JoinEUI value.
    member join_eui : ::String, "JoinEui"

    define_shape_methods
  end

  # Specify the list of gateways to which you want to send downlink data
  # traffic when the wireless device is running in class B or class C mode.
  class ParticipatingGateways
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether to send the downlink message in sequential mode or
    # concurrent mode, or to use only the chosen gateways from the previous
    # uplink message transmission.
    member downlink_mode : (AWS::IoTWireless::DownlinkMode | ::String), "DownlinkMode", converter: AWS::IoTWireless::Converters::DownlinkMode, required: true

    # **Required.**
    # The list of gateways that you want to use for sending the downlink
    # data traffic.
    member gateway_list : ::Array(AWS::IoTWireless::GatewayListItem), "GatewayList", required: true

    # **Required.**
    # The duration of time for which AWS IoT Core for LoRaWAN will wait
    # before transmitting the payload to the next gateway.
    member transmission_interval : ::Int32, "TransmissionInterval", required: true

    define_shape_methods
  end

  # Specify the list of gateways to which you want to send the multicast
  # downlink messages. The multicast message will be sent to each gateway in
  # the list, with the transmission interval as the time interval between
  # each message.
  class ParticipatingGatewaysMulticast
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of gateways that you want to use for sending the multicast
    # downlink message. Each downlink message will be sent to all the
    # gateways in the list in the order that you provided. If the gateway
    # list is empty, then AWS IoT Core for LoRaWAN chooses the gateways that
    # were most recently used by the devices to send an uplink message.
    member gateway_list : ::Array(::String), "GatewayList"

    # The duration of time in milliseconds for which AWS IoT Core for
    # LoRaWAN will wait before transmitting the multicast payload to the
    # next gateway in the list.
    member transmission_interval : ::Int32, "TransmissionInterval"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::PartnerType, PartnerType,
    {Sidewalk, "Sidewalk", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::PositionConfigurationFec, PositionConfigurationFec,
    {Rose, "ROSE", ""},
    {None, "NONE", ""},
  )

  # The wrapper for a position configuration.
  class PositionConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Resource identifier for the position configuration.
    member resource_identifier : ::String, "ResourceIdentifier"

    # Resource type of the resource for the position configuration.
    member resource_type : (AWS::IoTWireless::PositionResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::PositionResourceType

    # The details of the positioning solver object used to compute the
    # location.
    member solvers : AWS::IoTWireless::PositionSolverDetails, "Solvers"

    # The position data destination that describes the AWS IoT rule that
    # processes the device's position data for use by AWS IoT Core for
    # LoRaWAN.
    member destination : ::String, "Destination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::PositionConfigurationStatus, PositionConfigurationStatus,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::PositionResourceType, PositionResourceType,
    {WirelessDevice, "WirelessDevice", ""},
    {WirelessGateway, "WirelessGateway", ""},
  )

  # The wrapper for position solver configurations.
  class PositionSolverConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Semtech GNSS solver configuration object.
    member semtech_gnss : AWS::IoTWireless::SemtechGnssConfiguration, "SemtechGnss"

    define_shape_methods
  end

  # The wrapper for position solver details.
  class PositionSolverDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Semtech GNSS solver object details.
    member semtech_gnss : AWS::IoTWireless::SemtechGnssDetail, "SemtechGnss"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::PositionSolverProvider, PositionSolverProvider,
    {Semtech, "Semtech", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::PositionSolverType, PositionSolverType,
    {Gnss, "GNSS", ""},
  )

  # The FPorts for the position information.
  class Positioning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member clock_sync : ::Int32, "ClockSync"

    member stream : ::Int32, "Stream"

    member gnss : ::Int32, "Gnss"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::PositioningConfigStatus, PositioningConfigStatus,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  # Proximity event configuration object for enabling and disabling relevant
  # topics.
  class ProximityEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Proximity event configuration object for enabling or disabling
    # Sidewalk related event topics.
    member sidewalk : AWS::IoTWireless::SidewalkEventNotificationConfigurations, "Sidewalk"

    # Denotes whether the wireless device ID proximity event topic is
    # enabled or disabled.
    member wireless_device_id_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "WirelessDeviceIdEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Proximity resource type event configuration object for enabling or
  # disabling topic.
  class ProximityResourceTypeEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Proximity resource type event configuration object for enabling and
    # disabling wireless device topic.
    member sidewalk : AWS::IoTWireless::SidewalkResourceTypeEventConfiguration, "Sidewalk"

    define_shape_methods
  end

  # **Deprecated.** This operation is no longer supported.
  class PutPositionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resource identifier used to update the position configuration.
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # Resource type of the resource for which you want to update the
    # position configuration.
    member resource_type : (AWS::IoTWireless::PositionResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::PositionResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    # The positioning solvers used to update the position configuration of
    # the resource.
    member solvers : AWS::IoTWireless::PositionSolverConfigurations, "Solvers"

    # The position data destination that describes the AWS IoT rule that
    # processes the device's position data for use by AWS IoT Core for
    # LoRaWAN.
    member destination : ::String, "Destination"

    define_shape_methods
  end

  # **Deprecated.** This operation is no longer supported.
  class PutPositionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutResourceLogLevelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # The type of resource, which can be `WirelessDevice`,
    # `WirelessGateway`, or `FuotaTask`.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    # **Required.**
    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel, required: true

    define_shape_methods
  end

  class PutResourceLogLevelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ResetAllResourceLogLevelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class ResetAllResourceLogLevelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ResetResourceLogLevelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # The type of resource, which can be `WirelessDevice`,
    # `WirelessGateway`, or `FuotaTask`.
    member resource_type : ::String, "ResourceType", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    define_shape_methods
  end

  class ResetResourceLogLevelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Id of the not found resource.
    member resource_id : ::String, "ResourceId"

    # Type of the font found resource.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # Resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Information about the Semtech GNSS solver configuration.
  class SemtechGnssConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status indicating whether the solver is enabled.
    member status : (AWS::IoTWireless::PositionConfigurationStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::PositionConfigurationStatus, required: true

    # **Required.**
    # Whether forward error correction is enabled.
    member fec : (AWS::IoTWireless::PositionConfigurationFec | ::String), "Fec", converter: AWS::IoTWireless::Converters::PositionConfigurationFec, required: true

    define_shape_methods
  end

  # Details of the Semtech GNSS solver object.
  class SemtechGnssDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The vendor of the solver object.
    member provider : (AWS::IoTWireless::PositionSolverProvider | ::String), "Provider", converter: AWS::IoTWireless::Converters::PositionSolverProvider

    # The type of positioning solver used.
    member type_ : (AWS::IoTWireless::PositionSolverType | ::String), "Type", converter: AWS::IoTWireless::Converters::PositionSolverType

    # The status indicating whether the solver is enabled.
    member status : (AWS::IoTWireless::PositionConfigurationStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::PositionConfigurationStatus

    # Whether forward error correction is enabled.
    member fec : (AWS::IoTWireless::PositionConfigurationFec | ::String), "Fec", converter: AWS::IoTWireless::Converters::PositionConfigurationFec

    define_shape_methods
  end

  class SendDataToMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    member payload_data : ::String, "PayloadData", required: true

    # **Required.**
    member wireless_metadata : AWS::IoTWireless::MulticastWirelessMetadata, "WirelessMetadata", required: true

    define_shape_methods
  end

  class SendDataToMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  class SendDataToWirelessDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the wireless device to receive the data.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # The transmit mode to use to send data to the wireless device. Can be:
    # `0` for UM (unacknowledge mode) or `1` for AM (acknowledge mode).
    member transmit_mode : ::Int32, "TransmitMode", required: true

    # **Required.**
    member payload_data : ::String, "PayloadData", required: true

    # Metadata about the message request.
    member wireless_metadata : AWS::IoTWireless::WirelessMetadata, "WirelessMetadata"

    define_shape_methods
  end

  class SendDataToWirelessDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the message sent to the wireless device.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  # Information about a service profile.
  class ServiceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The name of the resource.
    member name : ::String, "Name"

    # The ID of the service profile.
    member id : ::String, "Id"

    define_shape_methods
  end

  # Session keys for ABP v1.1
  class SessionKeysAbpV1_0_x
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The NwkSKey value.
    member nwk_s_key : ::String, "NwkSKey"

    # The AppSKey value.
    member app_s_key : ::String, "AppSKey"

    define_shape_methods
  end

  # Session keys for ABP v1.1
  class SessionKeysAbpV1_1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The FNwkSIntKey value.
    member f_nwk_s_int_key : ::String, "FNwkSIntKey"

    # The SNwkSIntKey value.
    member s_nwk_s_int_key : ::String, "SNwkSIntKey"

    # The NwkSEncKey value.
    member nwk_s_enc_key : ::String, "NwkSEncKey"

    # The AppSKey value.
    member app_s_key : ::String, "AppSKey"

    define_shape_methods
  end

  # Information about a Sidewalk account.
  class SidewalkAccountInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Sidewalk Amazon ID.
    member amazon_id : ::String, "AmazonId"

    # The Sidewalk application server private key.
    member app_server_private_key : ::String, "AppServerPrivateKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " amazon_id="
      @amazon_id.inspect(io)
      io << ", app_server_private_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about a Sidewalk account.
  class SidewalkAccountInfoWithFingerprint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Sidewalk Amazon ID.
    member amazon_id : ::String, "AmazonId"

    # The fingerprint of the Sidewalk application server private key.
    member fingerprint : ::String, "Fingerprint"

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " amazon_id="
      @amazon_id.inspect(io)
      io << ", fingerprint="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ">"
    end
  end

  # Sidewalk object for creating a device profile.
  class SidewalkCreateDeviceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Sidewalk object for creating a wireless device.
  class SidewalkCreateWirelessDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the Sidewalk device profile.
    member device_profile_id : ::String, "DeviceProfileId"

    # The Positioning object of the Sidewalk device.
    member positioning : AWS::IoTWireless::SidewalkPositioning, "Positioning"

    # The Sidewalk manufacturing serial number.
    member sidewalk_manufacturing_sn : ::String, "SidewalkManufacturingSn"

    define_shape_methods
  end

  # Sidewalk device object.
  class SidewalkDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member amazon_id : ::String, "AmazonId"

    # The sidewalk device identification.
    member sidewalk_id : ::String, "SidewalkId"

    # The Sidewalk manufacturing series number.
    member sidewalk_manufacturing_sn : ::String, "SidewalkManufacturingSn"

    # The sidewalk device certificates for Ed25519 and P256r1.
    member device_certificates : ::Array(AWS::IoTWireless::CertificateList), "DeviceCertificates"

    # The Sidewalk device private keys that will be used for onboarding the
    # device.
    member private_keys : ::Array(AWS::IoTWireless::CertificateList), "PrivateKeys"

    # The ID of the Sidewalk device profile.
    member device_profile_id : ::String, "DeviceProfileId"

    # The ID of the Sidewalk device profile.
    member certificate_id : ::String, "CertificateId"

    # The Sidewalk device status, such as provisioned or registered.
    member status : (AWS::IoTWireless::WirelessDeviceSidewalkStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::WirelessDeviceSidewalkStatus

    # The Positioning object of the Sidewalk device.
    member positioning : AWS::IoTWireless::SidewalkPositioning, "Positioning"

    define_shape_methods
  end

  # MetaData for Sidewalk device.
  class SidewalkDeviceMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The RSSI value.
    member rssi : ::Int32, "Rssi"

    # Sidewalk device battery level.
    member battery_level : (AWS::IoTWireless::BatteryLevel | ::String), "BatteryLevel", converter: AWS::IoTWireless::Converters::BatteryLevel

    # Sidewalk device status notification.
    member event : (AWS::IoTWireless::Event | ::String), "Event", converter: AWS::IoTWireless::Converters::Event

    # Device state defines the device status of sidewalk device.
    member device_state : (AWS::IoTWireless::DeviceState | ::String), "DeviceState", converter: AWS::IoTWireless::Converters::DeviceState

    define_shape_methods
  end

  # `SidewalkEventNotificationConfigurations` object, which is the event
  # configuration object for Sidewalk-related event topics.
  class SidewalkEventNotificationConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Denotes whether the Amazon ID event topic is enabled or disabled.
    member amazon_id_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "AmazonIdEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Gets information about a Sidewalk device profile.
  class SidewalkGetDeviceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Sidewalk application server public key.
    member application_server_public_key : ::String, "ApplicationServerPublicKey"

    # Gets information about the certification status of a Sidewalk device
    # profile.
    member qualification_status : ::Bool, "QualificationStatus"

    # The DAK certificate information of the Sidewalk device profile.
    member dak_certificate_metadata : ::Array(AWS::IoTWireless::DakCertificateMetadata), "DakCertificateMetadata"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_server_public_key="
      io << "[REDACTED]"
      io << ", qualification_status="
      @qualification_status.inspect(io)
      io << ", dak_certificate_metadata="
      @dak_certificate_metadata.inspect(io)
      io << ">"
    end
  end

  # Sidewalk-related information for devices in an import task that are
  # being onboarded.
  class SidewalkGetStartImportInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of Sidewalk devices that are added to the import task.
    member device_creation_file_list : ::Array(::String), "DeviceCreationFileList"

    # The IAM role that allows AWS IoT Wireless to access the CSV file in
    # the S3 bucket.
    member role : ::String, "Role"

    # The Positioning object of the Sidewalk device.
    member positioning : AWS::IoTWireless::SidewalkPositioning, "Positioning"

    define_shape_methods
  end

  # Sidewalk object used by list functions.
  class SidewalkListDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Sidewalk Amazon ID.
    member amazon_id : ::String, "AmazonId"

    # The sidewalk device identification.
    member sidewalk_id : ::String, "SidewalkId"

    # The Sidewalk manufacturing series number.
    member sidewalk_manufacturing_sn : ::String, "SidewalkManufacturingSn"

    # The sidewalk device certificates for Ed25519 and P256r1.
    member device_certificates : ::Array(AWS::IoTWireless::CertificateList), "DeviceCertificates"

    # Sidewalk object used by list functions.
    member device_profile_id : ::String, "DeviceProfileId"

    # The status of the Sidewalk devices, such as provisioned or registered.
    member status : (AWS::IoTWireless::WirelessDeviceSidewalkStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::WirelessDeviceSidewalkStatus

    # The Positioning object of the Sidewalk device.
    member positioning : AWS::IoTWireless::SidewalkPositioning, "Positioning"

    define_shape_methods
  end

  # The Sidewalk-related object containing positioning information used to
  # configure Sidewalk devices during import.
  class SidewalkListDevicesForImportInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Positioning object of the Sidewalk device.
    member positioning : AWS::IoTWireless::SidewalkPositioning, "Positioning"

    define_shape_methods
  end

  # The Positioning object of the Sidewalk device.
  class SidewalkPositioning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The location destination name of the Sidewalk device.
    member destination_name : ::String, "DestinationName"

    define_shape_methods
  end

  # Sidewalk resource type event configuration object for enabling or
  # disabling topic.
  class SidewalkResourceTypeEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Denotes whether the wireless device join event topic is enabled or
    # disabled.
    member wireless_device_event_topic : (AWS::IoTWireless::EventNotificationTopicStatus | ::String), "WirelessDeviceEventTopic", converter: AWS::IoTWireless::Converters::EventNotificationTopicStatus

    define_shape_methods
  end

  # Information about a Sidewalk router.
  class SidewalkSendDataToDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The sequence number.
    member seq : ::Int32, "Seq"

    member message_type : (AWS::IoTWireless::MessageType | ::String), "MessageType", converter: AWS::IoTWireless::Converters::MessageType

    # The duration of time in seconds to retry sending the ACK.
    member ack_mode_retry_duration_secs : ::Int32, "AckModeRetryDurationSecs"

    define_shape_methods
  end

  # Information about an import task created for an individual Sidewalk
  # device.
  class SidewalkSingleStartImportInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Sidewalk manufacturing serial number (SMSN) of the device added to
    # the import task.
    member sidewalk_manufacturing_sn : ::String, "SidewalkManufacturingSn"

    # The Positioning object of the Sidewalk device.
    member positioning : AWS::IoTWireless::SidewalkPositioning, "Positioning"

    define_shape_methods
  end

  # Information about an import task created for bulk provisioning.
  class SidewalkStartImportInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CSV file contained in an S3 bucket that's used for adding devices
    # to an import task.
    member device_creation_file : ::String, "DeviceCreationFile"

    # The IAM role that allows AWS IoT Wireless to access the CSV file in
    # the S3 bucket.
    member role : ::String, "Role"

    # The Positioning object of the Sidewalk device.
    member positioning : AWS::IoTWireless::SidewalkPositioning, "Positioning"

    define_shape_methods
  end

  # Sidewalk update.
  class SidewalkUpdateAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The new Sidewalk application server private key.
    member app_server_private_key : ::String, "AppServerPrivateKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_server_private_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Sidewalk object information for updating an import task.
  class SidewalkUpdateImportInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The CSV file contained in an S3 bucket that's used for appending
    # devices to an existing import task.
    member device_creation_file : ::String, "DeviceCreationFile"

    define_shape_methods
  end

  # Sidewalk object for updating a wireless device.
  class SidewalkUpdateWirelessDevice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Positioning object of the Sidewalk device.
    member positioning : AWS::IoTWireless::SidewalkPositioning, "Positioning"

    define_shape_methods
  end

  # The certificate chain algorithm provided by sidewalk.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::SigningAlg, SigningAlg,
    {Ed25519, "Ed25519", ""},
    {P256r1, "P256r1", ""},
  )

  class StartBulkAssociateWirelessDeviceWithMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    member query_string : ::String, "QueryString"

    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    define_shape_methods
  end

  class StartBulkAssociateWirelessDeviceWithMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartBulkDisassociateWirelessDeviceFromMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    member query_string : ::String, "QueryString"

    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    define_shape_methods
  end

  class StartBulkDisassociateWirelessDeviceFromMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    member lo_ra_wan : AWS::IoTWireless::LoRaWANStartFuotaTask, "LoRaWAN"

    define_shape_methods
  end

  class StartFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartMulticastGroupSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    member lo_ra_wan : AWS::IoTWireless::LoRaWANMulticastSession, "LoRaWAN", required: true

    define_shape_methods
  end

  class StartMulticastGroupSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartSingleWirelessDeviceImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Sidewalk destination that describes the IoT rule to
    # route messages from the device in the import task that will be
    # onboarded to AWS IoT Wireless.
    member destination_name : ::String, "DestinationName", required: true

    member client_request_token : ::String, "ClientRequestToken"

    # The name of the wireless device for which an import task is being
    # started.
    member device_name : ::String, "DeviceName"

    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    # The integration status of the Device Location feature for Sidewalk
    # devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    # **Required.**
    # The Sidewalk-related parameters for importing a single wireless
    # device.
    member sidewalk : AWS::IoTWireless::SidewalkSingleStartImportInfo, "Sidewalk", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartSingleWirelessDeviceImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The import task ID.
    member id : ::String, "Id"

    # The ARN (Amazon Resource Name) of the import task.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class StartWirelessDeviceImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Sidewalk destination that describes the IoT rule to
    # route messages from the devices in the import task that are onboarded
    # to AWS IoT Wireless.
    member destination_name : ::String, "DestinationName", required: true

    member client_request_token : ::String, "ClientRequestToken"

    member tags : ::Array(AWS::IoTWireless::Tag), "Tags"

    # The integration status of the Device Location feature for Sidewalk
    # devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    # **Required.**
    # The Sidewalk-related parameters for importing wireless devices that
    # need to be provisioned in bulk.
    member sidewalk : AWS::IoTWireless::SidewalkStartImportInfo, "Sidewalk", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartWirelessDeviceImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The import task ID.
    member id : ::String, "Id"

    # The ARN (Amazon Resource Name) of the import task.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The configuration of summary metrics.
  class SummaryMetricConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the configuration of summary metrics.
    member status : (AWS::IoTWireless::SummaryMetricConfigurationStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::SummaryMetricConfigurationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::SummaryMetricConfigurationStatus, SummaryMetricConfigurationStatus,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  # The summary metric query object.
  class SummaryMetricQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The id of the summary metric query.
    member query_id : ::String, "QueryId"

    # The name of the metric.
    member metric_name : (AWS::IoTWireless::MetricName | ::String), "MetricName", converter: AWS::IoTWireless::Converters::MetricName

    # The dimensions of the summary metric.
    member dimensions : ::Array(AWS::IoTWireless::Dimension), "Dimensions"

    # The aggregation period of the summary metric.
    member aggregation_period : (AWS::IoTWireless::AggregationPeriod | ::String), "AggregationPeriod", converter: AWS::IoTWireless::Converters::AggregationPeriod

    # The start timestamp for the summary metric query.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The end timestamp for the summary metric query.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The result of the summary metrics aggregation operation.
  class SummaryMetricQueryResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the summary metric results query operation.
    member query_id : ::String, "QueryId"

    # The status of the summary metric query result.
    member query_status : (AWS::IoTWireless::MetricQueryStatus | ::String), "QueryStatus", converter: AWS::IoTWireless::Converters::MetricQueryStatus

    # The error message for the summary metric query result.
    member error : ::String, "Error"

    # The name of the summary metric query result.
    member metric_name : (AWS::IoTWireless::MetricName | ::String), "MetricName", converter: AWS::IoTWireless::Converters::MetricName

    # The dimensions of the metric.
    member dimensions : ::Array(AWS::IoTWireless::Dimension), "Dimensions"

    # The aggregation period of the metric.
    member aggregation_period : (AWS::IoTWireless::AggregationPeriod | ::String), "AggregationPeriod", converter: AWS::IoTWireless::Converters::AggregationPeriod

    # The start timestamp for the summary metric query.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The end timestamp for the summary metric query.
    member end_timestamp : ::Time, "EndTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of each aggregation result.
    member timestamps : ::Array(::Time), "Timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    # The list of aggregated summary metric query results.
    member values : ::Array(AWS::IoTWireless::MetricQueryValue), "Values"

    # The units of measurement to be used for interpreting the aggregation
    # result.
    member unit : ::String, "Unit"

    define_shape_methods
  end

  # Supported RfRegions
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::SupportedRfRegion, SupportedRfRegion,
    {Eu868, "EU868", ""},
    {Us915, "US915", ""},
    {Au915, "AU915", ""},
    {As9231, "AS923-1", ""},
    {As9232, "AS923-2", ""},
    {As9233, "AS923-3", ""},
    {As9234, "AS923-4", ""},
    {Eu433, "EU433", ""},
    {Cn470, "CN470", ""},
    {Cn779, "CN779", ""},
    {Ru864, "RU864", ""},
    {Kr920, "KR920", ""},
    {In865, "IN865", ""},
  )

  # A simple label consisting of a customer-defined key-value pair
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag's key value.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag's value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to add tags to.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # **Required.**
    # Adds to or modifies the tags of the given resource. Tags are metadata
    # that you can use to manage a resource.
    member tags : ::Array(AWS::IoTWireless::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # TD-SCDMA local identification (local Id) information.
  class TdscdmaLocalId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # TD-SCDMA UTRA (Universal Terrestrial Radio Access Network) absolute RF
    # channel number (UARFCN).
    member uarfcn : ::Int32, "Uarfcn", required: true

    # **Required.**
    # Cell parameters for TD-SCDMA.
    member cell_params : ::Int32, "CellParams", required: true

    define_shape_methods
  end

  # TD-SCDMA object for network measurement reports.
  class TdscdmaNmrObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # TD-SCDMA UTRA (Universal Terrestrial Radio Access Network) absolute RF
    # channel number.
    member uarfcn : ::Int32, "Uarfcn", required: true

    # **Required.**
    # Cell parameters for TD-SCDMA network measurement reports object.
    member cell_params : ::Int32, "CellParams", required: true

    # UTRAN (UMTS Terrestrial Radio Access Network) cell global identifier.
    member utran_cid : ::Int32, "UtranCid"

    # Code power of the received signal, measured in decibel-milliwatts
    # (dBm).
    member rscp : ::Int32, "Rscp"

    # Path loss, or path attenuation, is the reduction in power density of
    # an electromagnetic wave as it propagates through space.
    member path_loss : ::Int32, "PathLoss"

    define_shape_methods
  end

  # TD-SCDMA object.
  class TdscdmaObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Mobile Country Code.
    member mcc : ::Int32, "Mcc", required: true

    # **Required.**
    # Mobile Network Code.
    member mnc : ::Int32, "Mnc", required: true

    # **Required.**
    # UTRAN (UMTS Terrestrial Radio Access Network) Cell Global Identifier.
    member utran_cid : ::Int32, "UtranCid", required: true

    # Location Area Code.
    member lac : ::Int32, "Lac"

    # TD-SCDMA local identification (local ID) information.
    member tdscdma_local_id : AWS::IoTWireless::TdscdmaLocalId, "TdscdmaLocalId"

    # TD-SCDMA Timing advance.
    member tdscdma_timing_advance : ::Int32, "TdscdmaTimingAdvance"

    # Signal power of the received signal (Received Signal Code Power),
    # measured in decibel-milliwatts (dBm).
    member rscp : ::Int32, "Rscp"

    # Path loss, or path attenuation, is the reduction in power density of
    # an electromagnetic wave as it propagates through space.
    member path_loss : ::Int32, "PathLoss"

    # TD-SCDMA object for network measurement reports.
    member tdscdma_nmr : ::Array(AWS::IoTWireless::TdscdmaNmrObj), "TdscdmaNmr"

    define_shape_methods
  end

  class TestWirelessDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the wireless device to test.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    define_shape_methods
  end

  class TestWirelessDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result returned by the test.
    member result : ::String, "Result"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied because it exceeded the allowed API request rate.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Name of the resource that exceeds maximum number of tags allowed.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The request was denied because the resource can't have any more tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "Message"
  end

  # Trace content for your wireless devices, gateways, and multicast groups.
  class TraceContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member wireless_device_frame_info : (AWS::IoTWireless::WirelessDeviceFrameInfo | ::String), "WirelessDeviceFrameInfo", converter: AWS::IoTWireless::Converters::WirelessDeviceFrameInfo

    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel

    member multicast_frame_info : (AWS::IoTWireless::MulticastFrameInfo | ::String), "MulticastFrameInfo", converter: AWS::IoTWireless::Converters::MulticastFrameInfo

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to remove tags from.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # **Required.**
    # A list of the keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # ABP device object for LoRaWAN specification v1.0.x
  class UpdateAbpV1_0_x
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The FCnt init value.
    member f_cnt_start : ::Int32, "FCntStart"

    define_shape_methods
  end

  # ABP device object for LoRaWAN specification v1.1
  class UpdateAbpV1_1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The FCnt init value.
    member f_cnt_start : ::Int32, "FCntStart"

    define_shape_methods
  end

  class UpdateDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The new name of the resource.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The type of value in `Expression`.
    member expression_type : (AWS::IoTWireless::ExpressionType | ::String), "ExpressionType", converter: AWS::IoTWireless::Converters::ExpressionType

    # The new rule name or topic rule to send messages to.
    member expression : ::String, "Expression"

    # A new description of the resource.
    member description : ::String, "Description"

    # The ARN of the IAM Role that authorizes the destination.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class UpdateDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEventConfigurationByResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Device registration state resource type event configuration object for
    # enabling and disabling wireless gateway topic.
    member device_registration_state : AWS::IoTWireless::DeviceRegistrationStateResourceTypeEventConfiguration, "DeviceRegistrationState"

    # Proximity resource type event configuration object for enabling and
    # disabling wireless gateway topic.
    member proximity : AWS::IoTWireless::ProximityResourceTypeEventConfiguration, "Proximity"

    # Join resource type event configuration object for enabling and
    # disabling wireless device topic.
    member join : AWS::IoTWireless::JoinResourceTypeEventConfiguration, "Join"

    # Connection status resource type event configuration object for
    # enabling and disabling wireless gateway topic.
    member connection_status : AWS::IoTWireless::ConnectionStatusResourceTypeEventConfiguration, "ConnectionStatus"

    # Message delivery status resource type event configuration object for
    # enabling and disabling wireless device topic.
    member message_delivery_status : AWS::IoTWireless::MessageDeliveryStatusResourceTypeEventConfiguration, "MessageDeliveryStatus"

    define_shape_methods
  end

  class UpdateEventConfigurationByResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Object for updating the FPorts information.
  class UpdateFPorts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Positioning FPorts for the ClockSync, Stream, and GNSS functions.
    member positioning : AWS::IoTWireless::Positioning, "Positioning"

    # LoRaWAN application, which can be used for geolocation by activating
    # positioning.
    member applications : ::Array(AWS::IoTWireless::ApplicationConfig), "Applications"

    define_shape_methods
  end

  class UpdateFuotaTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    member name : ::String, "Name"

    member description : ::String, "Description"

    member lo_ra_wan : AWS::IoTWireless::LoRaWANFuotaTask, "LoRaWAN"

    member firmware_update_image : ::String, "FirmwareUpdateImage"

    member firmware_update_role : ::String, "FirmwareUpdateRole"

    member redundancy_percent : ::Int32, "RedundancyPercent"

    member fragment_size_bytes : ::Int32, "FragmentSizeBytes"

    member fragment_interval_ms : ::Int32, "FragmentIntervalMS"

    member descriptor : ::String, "Descriptor"

    define_shape_methods
  end

  class UpdateFuotaTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLogLevelsByResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member default_log_level : (AWS::IoTWireless::LogLevel | ::String), "DefaultLogLevel", converter: AWS::IoTWireless::Converters::LogLevel

    member fuota_task_log_options : ::Array(AWS::IoTWireless::FuotaTaskLogOption), "FuotaTaskLogOptions"

    member wireless_device_log_options : ::Array(AWS::IoTWireless::WirelessDeviceLogOption), "WirelessDeviceLogOptions"

    member wireless_gateway_log_options : ::Array(AWS::IoTWireless::WirelessGatewayLogOption), "WirelessGatewayLogOptions"

    define_shape_methods
  end

  class UpdateLogLevelsByResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMetricConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value to be used to set summary metric configuration.
    member summary_metric : AWS::IoTWireless::SummaryMetricConfiguration, "SummaryMetric"

    define_shape_methods
  end

  class UpdateMetricConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateMulticastGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    member name : ::String, "Name"

    member description : ::String, "Description"

    member lo_ra_wan : AWS::IoTWireless::LoRaWANMulticast, "LoRaWAN"

    define_shape_methods
  end

  class UpdateMulticastGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNetworkAnalyzerConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member configuration_name : ::String, "ConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "ConfigurationName"}

    member trace_content : AWS::IoTWireless::TraceContent, "TraceContent"

    # Wireless device resources to add to the network analyzer
    # configuration. Provide the `WirelessDeviceId` of the resource to add
    # in the input array.
    member wireless_devices_to_add : ::Array(::String), "WirelessDevicesToAdd"

    # Wireless device resources to remove from the network analyzer
    # configuration. Provide the `WirelessDeviceId` of the resources to
    # remove in the input array.
    member wireless_devices_to_remove : ::Array(::String), "WirelessDevicesToRemove"

    # Wireless gateway resources to add to the network analyzer
    # configuration. Provide the `WirelessGatewayId` of the resource to add
    # in the input array.
    member wireless_gateways_to_add : ::Array(::String), "WirelessGatewaysToAdd"

    # Wireless gateway resources to remove from the network analyzer
    # configuration. Provide the `WirelessGatewayId` of the resources to
    # remove in the input array.
    member wireless_gateways_to_remove : ::Array(::String), "WirelessGatewaysToRemove"

    member description : ::String, "Description"

    # Multicast group resources to add to the network analyzer
    # configuration. Provide the `MulticastGroupId` of the resource to add
    # in the input array.
    member multicast_groups_to_add : ::Array(::String), "MulticastGroupsToAdd"

    # Multicast group resources to remove from the network analyzer
    # configuration. Provide the `MulticastGroupId` of the resources to
    # remove in the input array.
    member multicast_groups_to_remove : ::Array(::String), "MulticastGroupsToRemove"

    define_shape_methods
  end

  class UpdateNetworkAnalyzerConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePartnerAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Sidewalk account credentials.
    member sidewalk : AWS::IoTWireless::SidewalkUpdateAccount, "Sidewalk", required: true

    # **Required.**
    # The ID of the partner account to update.
    member partner_account_id : ::String, "PartnerAccountId", ignore_serialize: true, required: true, http: {location: :label, wire: "PartnerAccountId"}

    # **Required.**
    # The partner type.
    member partner_type : (AWS::IoTWireless::PartnerType | ::String), "PartnerType", converter: AWS::IoTWireless::Converters::PartnerType, ignore_serialize: true, required: true, http: {location: :query, wire: "partnerType"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sidewalk="
      io << "[REDACTED]"
      io << ", partner_account_id="
      @partner_account_id.inspect(io)
      io << ", partner_type="
      @partner_type.inspect(io)
      io << ">"
    end
  end

  class UpdatePartnerAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Deprecated.** This operation is no longer supported.
  class UpdatePositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resource identifier of the resource for which position is updated.
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # Resource type of the resource for which position is updated.
    member resource_type : (AWS::IoTWireless::PositionResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::PositionResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    # **Required.**
    # The position information of the resource.
    member position : ::Array(::Float32), "Position", converter: ::JSON::ArrayConverter(AWS::JSON::Float32Converter), required: true

    define_shape_methods
  end

  # **Deprecated.** This operation is no longer supported.
  class UpdatePositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResourceEventConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Resource identifier to opt in for event messaging.
    member identifier : ::String, "Identifier", ignore_serialize: true, required: true, http: {location: :label, wire: "Identifier"}

    # **Required.**
    # Identifier type of the particular resource identifier for event
    # configuration.
    member identifier_type : (AWS::IoTWireless::IdentifierType | ::String), "IdentifierType", converter: AWS::IoTWireless::Converters::IdentifierType, ignore_serialize: true, required: true, http: {location: :query, wire: "identifierType"}

    # Partner type of the resource if the identifier type is
    # `PartnerAccountId`
    member partner_type : (AWS::IoTWireless::EventNotificationPartnerType | ::String), "PartnerType", converter: AWS::IoTWireless::Converters::EventNotificationPartnerType, ignore_serialize: true, http: {location: :query, wire: "partnerType"}

    # Event configuration for the device registration state event.
    member device_registration_state : AWS::IoTWireless::DeviceRegistrationStateEventConfiguration, "DeviceRegistrationState"

    # Event configuration for the proximity event.
    member proximity : AWS::IoTWireless::ProximityEventConfiguration, "Proximity"

    # Event configuration for the join event.
    member join : AWS::IoTWireless::JoinEventConfiguration, "Join"

    # Event configuration for the connection status event.
    member connection_status : AWS::IoTWireless::ConnectionStatusEventConfiguration, "ConnectionStatus"

    # Event configuration for the message delivery status event.
    member message_delivery_status : AWS::IoTWireless::MessageDeliveryStatusEventConfiguration, "MessageDeliveryStatus"

    define_shape_methods
  end

  class UpdateResourceEventConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateResourcePositionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the resource for which position information is
    # updated. It can be the wireless device ID or the wireless gateway ID,
    # depending on the resource type.
    member resource_identifier : ::String, "ResourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceIdentifier"}

    # **Required.**
    # The type of resource for which position information is updated, which
    # can be a wireless device or a wireless gateway.
    member resource_type : (AWS::IoTWireless::PositionResourceType | ::String), "ResourceType", converter: AWS::IoTWireless::Converters::PositionResourceType, ignore_serialize: true, required: true, http: {location: :query, wire: "resourceType"}

    # The position information of the resource, displayed as a JSON payload.
    # The payload uses the GeoJSON format, which a format that's used to
    # encode geographic data structures. For more information, see
    # [GeoJSON](https://geojson.org/).
    member geo_json_payload : ::Bytes, "GeoJsonPayload", converter: AWS::JSON::Base64Converter, ignore_serialize: true, http: {location: :payload, payload: :blob}

    define_shape_methods
  end

  class UpdateResourcePositionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWirelessDeviceImportTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the import task to be updated.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # **Required.**
    # The Sidewalk-related parameters of the import task to be updated.
    member sidewalk : AWS::IoTWireless::SidewalkUpdateImportInfo, "Sidewalk", required: true

    define_shape_methods
  end

  class UpdateWirelessDeviceImportTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWirelessDeviceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # The name of the new destination for the device.
    member destination_name : ::String, "DestinationName"

    # The new name of the resource.
    #
    # **Note:**
    #
    # The following special characters aren't accepted: `<>^#~$`
    member name : ::String, "Name"

    # A new description of the resource.
    member description : ::String, "Description"

    # The updated wireless device's configuration.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANUpdateDevice, "LoRaWAN"

    # The integration status of the Device Location feature for LoRaWAN and
    # Sidewalk devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    # The updated sidewalk properties.
    member sidewalk : AWS::IoTWireless::SidewalkUpdateWirelessDevice, "Sidewalk"

    define_shape_methods
  end

  class UpdateWirelessDeviceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWirelessGatewayRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the resource to update.
    member id : ::String, "Id", ignore_serialize: true, required: true, http: {location: :label, wire: "Id"}

    # The new name of the resource.
    #
    # **Note:**
    #
    # The following special characters aren't accepted: `<>^#~$`
    member name : ::String, "Name"

    # A new description of the resource.
    member description : ::String, "Description"

    member join_eui_filters : ::Array(::Array(::String)), "JoinEuiFilters"

    member net_id_filters : ::Array(::String), "NetIdFilters"

    # The MaxEIRP value.
    member max_eirp : ::Float32, "MaxEirp", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  class UpdateWirelessGatewayResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # UpdateWirelessGatewayTaskCreate object.
  class UpdateWirelessGatewayTaskCreate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The link to the S3 bucket.
    member update_data_source : ::String, "UpdateDataSource"

    # The IAM role used to read data from the S3 bucket.
    member update_data_role : ::String, "UpdateDataRole"

    # The properties that relate to the LoRaWAN wireless gateway.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANUpdateGatewayTaskCreate, "LoRaWAN"

    define_shape_methods
  end

  # UpdateWirelessGatewayTaskEntry object.
  class UpdateWirelessGatewayTaskEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the new wireless gateway task entry.
    member id : ::String, "Id"

    # The properties that relate to the LoRaWAN wireless gateway.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANUpdateGatewayTaskEntry, "LoRaWAN"

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input did not meet the specified constraints.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # WCDMA local identification (local ID) information.
  class WcdmaLocalId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # WCDMA UTRA Absolute RF Channel Number downlink.
    member uarfcndl : ::Int32, "Uarfcndl", required: true

    # **Required.**
    # Primary Scrambling Code.
    member psc : ::Int32, "Psc", required: true

    define_shape_methods
  end

  # Network Measurement Reports.
  class WcdmaNmrObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # WCDMA UTRA Absolute RF Channel Number downlink.
    member uarfcndl : ::Int32, "Uarfcndl", required: true

    # **Required.**
    # Primary Scrambling Code.
    member psc : ::Int32, "Psc", required: true

    # **Required.**
    # UTRAN (UMTS Terrestrial Radio Access Network) Cell Global Identifier.
    member utran_cid : ::Int32, "UtranCid", required: true

    # Received Signal Code Power (signal power) (dBm)
    member rscp : ::Int32, "Rscp"

    # Path loss, or path attenuation, is the reduction in power density of
    # an electromagnetic wave as it propagates through space.
    member path_loss : ::Int32, "PathLoss"

    define_shape_methods
  end

  # WCDMA.
  class WcdmaObj
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Mobile Country Code.
    member mcc : ::Int32, "Mcc", required: true

    # **Required.**
    # Mobile Network Code.
    member mnc : ::Int32, "Mnc", required: true

    # **Required.**
    # UTRAN (UMTS Terrestrial Radio Access Network) Cell Global Identifier.
    member utran_cid : ::Int32, "UtranCid", required: true

    # Location Area Code.
    member lac : ::Int32, "Lac"

    # WCDMA local ID information.
    member wcdma_local_id : AWS::IoTWireless::WcdmaLocalId, "WcdmaLocalId"

    # Received Signal Code Power (signal power) (dBm).
    member rscp : ::Int32, "Rscp"

    # Path loss, or path attenuation, is the reduction in power density of
    # an electromagnetic wave as it propagates through space.
    member path_loss : ::Int32, "PathLoss"

    # WCDMA object for network measurement reports.
    member wcdma_nmr : ::Array(AWS::IoTWireless::WcdmaNmrObj), "WcdmaNmr"

    define_shape_methods
  end

  # Wi-Fi access point.
  class WiFiAccessPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Wi-Fi MAC Address.
    member mac_address : ::String, "MacAddress", required: true

    # **Required.**
    # Received signal strength (dBm) of the WLAN measurement data.
    member rss : ::Int32, "Rss", required: true

    define_shape_methods
  end

  # Configuration for WiFi and cellular location payloads. Contains the
  # confidence level that determines the size of the uncertainty radius in
  # the position estimate.
  class WiFiCellular
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The confidence level for WiFi and cellular position estimates,
    # expressed as a percentage. This value determines the size of the
    # confidence area or uncertainty radius for the estimated position. A
    # higher confidence level produces a larger uncertainty radius, while a
    # lower confidence level produces a smaller, more precise radius.
    #
    # Valid range: 50 to 99 inclusive. If not specified, the default value
    # of 68 is used, which corresponds to approximately one standard
    # deviation of the normal distribution.
    member confidence_percent : ::Int32, "ConfidencePercent", default: 68

    define_shape_methods
  end

  # The event for a log message, if the log message is tied to a wireless
  # device.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessDeviceEvent, WirelessDeviceEvent,
    {Join, "Join", ""},
    {Rejoin, "Rejoin", ""},
    {UplinkData, "Uplink_Data", ""},
    {DownlinkData, "Downlink_Data", ""},
    {Registration, "Registration", ""},
  )

  # The log options for a wireless device event and can be used to set log
  # levels for a specific wireless device event.
  #
  # For a LoRaWAN device, possible events for a log messsage are: `Join`,
  # `Rejoin`, `Downlink_Data`, and `Uplink_Data`. For a Sidewalk device,
  # possible events for a log message are `Registration`, `Downlink_Data`,
  # and `Uplink_Data`.
  class WirelessDeviceEventLogOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member event : (AWS::IoTWireless::WirelessDeviceEvent | ::String), "Event", converter: AWS::IoTWireless::Converters::WirelessDeviceEvent, required: true

    # **Required.**
    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel, required: true

    define_shape_methods
  end

  # `FrameInfo` of your wireless device resources for the trace content. Use
  # FrameInfo to debug the communication between your LoRaWAN end devices
  # and the network server.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessDeviceFrameInfo, WirelessDeviceFrameInfo,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessDeviceIdType, WirelessDeviceIdType,
    {WirelessDeviceId, "WirelessDeviceId", ""},
    {DevEui, "DevEui", ""},
    {ThingName, "ThingName", ""},
    {SidewalkManufacturingSn, "SidewalkManufacturingSn", ""},
  )

  # Information about an import task for wireless devices.
  class WirelessDeviceImportTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the wireless device import task.
    member id : ::String, "Id"

    # The ARN (Amazon Resource Name) of the wireless device import task.
    member arn : ::String, "Arn"

    # The name of the Sidewalk destination that that describes the IoT rule
    # to route messages from the device in the import task that will be
    # onboarded to AWS IoT Wireless
    member destination_name : ::String, "DestinationName"

    # The integration status of the Device Location feature for Sidewalk
    # devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    # The Sidewalk-related information of the wireless device import task.
    member sidewalk : AWS::IoTWireless::SidewalkGetStartImportInfo, "Sidewalk"

    # The time at which the import task was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::DateTimeStringConverter

    # The status information of the wireless device import task.
    member status : (AWS::IoTWireless::ImportTaskStatus | ::String), "Status", converter: AWS::IoTWireless::Converters::ImportTaskStatus

    # The reason that provides additional information about the import task
    # status.
    member status_reason : ::String, "StatusReason"

    # The summary information of count of wireless devices that are waiting
    # for the control log to be added to an import task.
    member initialized_imported_device_count : ::Int64, "InitializedImportedDeviceCount"

    # The summary information of count of wireless devices in an import task
    # that are waiting in the queue to be onboarded.
    member pending_imported_device_count : ::Int64, "PendingImportedDeviceCount"

    # The summary information of count of wireless devices in an import task
    # that have been onboarded to the import task.
    member onboarded_imported_device_count : ::Int64, "OnboardedImportedDeviceCount"

    # The summary information of count of wireless devices in an import task
    # that failed to onboarded to the import task.
    member failed_imported_device_count : ::Int64, "FailedImportedDeviceCount"

    define_shape_methods
  end

  # The log options for wireless devices and can be used to set log levels
  # for a specific type of wireless device.
  class WirelessDeviceLogOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The wireless device type.
    member type_ : (AWS::IoTWireless::WirelessDeviceType | ::String), "Type", converter: AWS::IoTWireless::Converters::WirelessDeviceType, required: true

    # **Required.**
    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel, required: true

    member events : ::Array(AWS::IoTWireless::WirelessDeviceEventLogOption), "Events"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessDeviceSidewalkStatus, WirelessDeviceSidewalkStatus,
    {Provisioned, "PROVISIONED", ""},
    {Registered, "REGISTERED", ""},
    {Activated, "ACTIVATED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Information about a wireless device's operation.
  class WirelessDeviceStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The ID of the wireless device reporting the data.
    member id : ::String, "Id"

    # The wireless device type.
    member type_ : (AWS::IoTWireless::WirelessDeviceType | ::String), "Type", converter: AWS::IoTWireless::Converters::WirelessDeviceType

    # The name of the resource.
    member name : ::String, "Name"

    # The name of the destination to which the device is assigned.
    member destination_name : ::String, "DestinationName"

    # The date and time when the most recent uplink was received.
    #
    # **Note:**
    #
    # Theis value is only valid for 3 months.
    member last_uplink_received_at : ::String, "LastUplinkReceivedAt"

    # LoRaWAN device info.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANListDevice, "LoRaWAN"

    # The Sidewalk account credentials.
    member sidewalk : AWS::IoTWireless::SidewalkListDevice, "Sidewalk"

    member fuota_device_status : (AWS::IoTWireless::FuotaDeviceStatus | ::String), "FuotaDeviceStatus", converter: AWS::IoTWireless::Converters::FuotaDeviceStatus

    # The status of the wireless device in the multicast group.
    member multicast_device_status : ::String, "MulticastDeviceStatus"

    member mc_group_id : ::Int32, "McGroupId"

    # The integration status of the Device Location feature for LoRaWAN and
    # Amazon Sidewalk enabled devices.
    member positioning : (AWS::IoTWireless::PositioningConfigStatus | ::String), "Positioning", converter: AWS::IoTWireless::Converters::PositioningConfigStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessDeviceType, WirelessDeviceType,
    {Sidewalk, "Sidewalk", ""},
    {LoRawan, "LoRaWAN", ""},
  )

  # The event for a log message, if the log message is tied to a wireless
  # gateway.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessGatewayEvent, WirelessGatewayEvent,
    {CupsRequest, "CUPS_Request", ""},
    {Certificate, "Certificate", ""},
  )

  # The log options for a wireless gateway event and can be used to set log
  # levels for a specific wireless gateway event.
  #
  # For a LoRaWAN gateway, possible events for a log message are
  # `CUPS_Request` and `Certificate`.
  class WirelessGatewayEventLogOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member event : (AWS::IoTWireless::WirelessGatewayEvent | ::String), "Event", converter: AWS::IoTWireless::Converters::WirelessGatewayEvent, required: true

    # **Required.**
    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessGatewayIdType, WirelessGatewayIdType,
    {GatewayEui, "GatewayEui", ""},
    {WirelessGatewayId, "WirelessGatewayId", ""},
    {ThingName, "ThingName", ""},
  )

  # The log options for wireless gateways and can be used to set log levels
  # for a specific type of wireless gateway.
  class WirelessGatewayLogOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member type_ : (AWS::IoTWireless::WirelessGatewayType | ::String), "Type", converter: AWS::IoTWireless::Converters::WirelessGatewayType, required: true

    # **Required.**
    member log_level : (AWS::IoTWireless::LogLevel | ::String), "LogLevel", converter: AWS::IoTWireless::Converters::LogLevel, required: true

    member events : ::Array(AWS::IoTWireless::WirelessGatewayEventLogOption), "Events"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessGatewayServiceType, WirelessGatewayServiceType,
    {Cups, "CUPS", ""},
    {Lns, "LNS", ""},
  )

  # Information about a wireless gateway's operation.
  class WirelessGatewayStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name of the resource.
    member arn : ::String, "Arn"

    # The ID of the wireless gateway reporting the data.
    member id : ::String, "Id"

    # The name of the resource.
    member name : ::String, "Name"

    # The description of the resource.
    member description : ::String, "Description"

    # LoRaWAN gateway info.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANGateway, "LoRaWAN"

    # The date and time when the most recent uplink was received.
    #
    # **Note:**
    #
    # This value is only valid for 3 months.
    member last_uplink_received_at : ::String, "LastUplinkReceivedAt"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessGatewayTaskDefinitionType, WirelessGatewayTaskDefinitionType,
    {Update, "UPDATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessGatewayTaskStatus, WirelessGatewayTaskStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {FirstRetry, "FIRST_RETRY", ""},
    {SecondRetry, "SECOND_RETRY", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The wireless gateway type.
  ::AWS::Core.define_aws_enum(::AWS::IoTWireless::WirelessGatewayType, WirelessGatewayType,
    {LoRawan, "LoRaWAN", ""},
  )

  # WirelessMetadata object.
  class WirelessMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # LoRaWAN device info.
    member lo_ra_wan : AWS::IoTWireless::LoRaWANSendDataToDevice, "LoRaWAN"

    # The Sidewalk account credentials.
    member sidewalk : AWS::IoTWireless::SidewalkSendDataToDevice, "Sidewalk"

    define_shape_methods
  end
end
