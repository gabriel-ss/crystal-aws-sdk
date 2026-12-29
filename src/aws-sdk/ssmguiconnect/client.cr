require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SSMGuiConnect
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "ssm-guiconnect", sdk_id: "SSM GuiConnect")
    end

    # Returns the preferences specified for recording RDP connections in the
    # requesting Amazon Web Services account and Amazon Web Services Region.
    rest_operation get_connection_recording_preferences, "GetConnectionRecordingPreferences", nil, ::AWS::SSMGuiConnect::GetConnectionRecordingPreferencesResponse, "POST", "/GetConnectionRecordingPreferences",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes the preferences for recording RDP connections.
    rest_operation delete_connection_recording_preferences, "DeleteConnectionRecordingPreferences", ::AWS::SSMGuiConnect::DeleteConnectionRecordingPreferencesRequest, ::AWS::SSMGuiConnect::DeleteConnectionRecordingPreferencesResponse, "POST", "/DeleteConnectionRecordingPreferences",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates the preferences for recording RDP connections.
    rest_operation update_connection_recording_preferences, "UpdateConnectionRecordingPreferences", ::AWS::SSMGuiConnect::UpdateConnectionRecordingPreferencesRequest, ::AWS::SSMGuiConnect::UpdateConnectionRecordingPreferencesResponse, "POST", "/UpdateConnectionRecordingPreferences",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    OPERATIONS = {
      {name: :get_connection_recording_preferences, input: ::Nil, output: GetConnectionRecordingPreferencesResponse, kind: :unit_input},
      {name: :delete_connection_recording_preferences, input: DeleteConnectionRecordingPreferencesRequest, output: DeleteConnectionRecordingPreferencesResponse, kind: :request},
      {name: :update_connection_recording_preferences, input: UpdateConnectionRecordingPreferencesRequest, output: UpdateConnectionRecordingPreferencesResponse, kind: :request},
    }
  end
end
