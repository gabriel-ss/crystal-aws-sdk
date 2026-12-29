require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PinpointSMSVoice
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("sms-voice.pinpoint", config, signing_name: "sms-voice", sdk_id: "Pinpoint SMS Voice")
    end

    # Create a new configuration set. After you create the configuration
    # set, you can add one or more event destinations to it.
    rest_operation create_configuration_set, "CreateConfigurationSet", ::AWS::PinpointSMSVoice::CreateConfigurationSetRequest, ::AWS::PinpointSMSVoice::CreateConfigurationSetResponse, "POST", "/v1/sms-voice/configuration-sets",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, InternalServiceErrorException, LimitExceededException, TooManyRequestsException]

    # Create a new event destination in a configuration set.
    rest_operation create_configuration_set_event_destination, "CreateConfigurationSetEventDestination", ::AWS::PinpointSMSVoice::CreateConfigurationSetEventDestinationRequest, ::AWS::PinpointSMSVoice::CreateConfigurationSetEventDestinationResponse, "POST", "/v1/sms-voice/configuration-sets/{ConfigurationSetName}/event-destinations", path_shape: "CreateConfigurationSetEventDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AlreadyExistsException, BadRequestException, InternalServiceErrorException, LimitExceededException, NotFoundException, TooManyRequestsException]

    # Deletes an existing configuration set.
    rest_operation delete_configuration_set, "DeleteConfigurationSet", ::AWS::PinpointSMSVoice::DeleteConfigurationSetRequest, ::AWS::PinpointSMSVoice::DeleteConfigurationSetResponse, "DELETE", "/v1/sms-voice/configuration-sets/{ConfigurationSetName}", path_shape: "DeleteConfigurationSetRequest",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # Deletes an event destination in a configuration set.
    rest_operation delete_configuration_set_event_destination, "DeleteConfigurationSetEventDestination", ::AWS::PinpointSMSVoice::DeleteConfigurationSetEventDestinationRequest, ::AWS::PinpointSMSVoice::DeleteConfigurationSetEventDestinationResponse, "DELETE", "/v1/sms-voice/configuration-sets/{ConfigurationSetName}/event-destinations/{EventDestinationName}", path_shape: "DeleteConfigurationSetEventDestinationRequest",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # Obtain information about an event destination, including the types of
    # events it reports, the Amazon Resource Name (ARN) of the destination,
    # and the name of the event destination.
    rest_operation get_configuration_set_event_destinations, "GetConfigurationSetEventDestinations", ::AWS::PinpointSMSVoice::GetConfigurationSetEventDestinationsRequest, ::AWS::PinpointSMSVoice::GetConfigurationSetEventDestinationsResponse, "GET", "/v1/sms-voice/configuration-sets/{ConfigurationSetName}/event-destinations", path_shape: "GetConfigurationSetEventDestinationsRequest",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    # List all of the configuration sets associated with your Amazon
    # Pinpoint account in the current region.
    rest_operation list_configuration_sets, "ListConfigurationSets", ::AWS::PinpointSMSVoice::ListConfigurationSetsRequest, ::AWS::PinpointSMSVoice::ListConfigurationSetsResponse, "GET", "/v1/sms-voice/configuration-sets",
      errors: [BadRequestException, InternalServiceErrorException, TooManyRequestsException]

    # Create a new voice message and send it to a recipient's phone number.
    rest_operation send_voice_message, "SendVoiceMessage", ::AWS::PinpointSMSVoice::SendVoiceMessageRequest, ::AWS::PinpointSMSVoice::SendVoiceMessageResponse, "POST", "/v1/sms-voice/voice/message",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServiceErrorException, TooManyRequestsException]

    # Update an event destination in a configuration set. An event
    # destination is a location that you publish information about your
    # voice calls to. For example, you can log an event to an Amazon
    # CloudWatch destination when a call fails.
    rest_operation update_configuration_set_event_destination, "UpdateConfigurationSetEventDestination", ::AWS::PinpointSMSVoice::UpdateConfigurationSetEventDestinationRequest, ::AWS::PinpointSMSVoice::UpdateConfigurationSetEventDestinationResponse, "PUT", "/v1/sms-voice/configuration-sets/{ConfigurationSetName}/event-destinations/{EventDestinationName}", path_shape: "UpdateConfigurationSetEventDestinationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServiceErrorException, NotFoundException, TooManyRequestsException]

    OPERATIONS = {
      {name: :create_configuration_set, input: CreateConfigurationSetRequest, output: CreateConfigurationSetResponse, kind: :request},
      {name: :create_configuration_set_event_destination, input: CreateConfigurationSetEventDestinationRequest, output: CreateConfigurationSetEventDestinationResponse, kind: :request},
      {name: :delete_configuration_set, input: DeleteConfigurationSetRequest, output: DeleteConfigurationSetResponse, kind: :request},
      {name: :delete_configuration_set_event_destination, input: DeleteConfigurationSetEventDestinationRequest, output: DeleteConfigurationSetEventDestinationResponse, kind: :request},
      {name: :get_configuration_set_event_destinations, input: GetConfigurationSetEventDestinationsRequest, output: GetConfigurationSetEventDestinationsResponse, kind: :request},
      {name: :list_configuration_sets, input: ListConfigurationSetsRequest, output: ListConfigurationSetsResponse, kind: :request},
      {name: :send_voice_message, input: SendVoiceMessageRequest, output: SendVoiceMessageResponse, kind: :request},
      {name: :update_configuration_set_event_destination, input: UpdateConfigurationSetEventDestinationRequest, output: UpdateConfigurationSetEventDestinationResponse, kind: :request},
    }
  end
end
