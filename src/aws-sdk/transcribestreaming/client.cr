require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::TranscribeStreaming
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("transcribestreaming", config, signing_name: "transcribe", sdk_id: "Transcribe Streaming")
    end

    # Provides details about the specified Amazon Web Services HealthScribe
    # streaming session. To view the status of the streaming session, check
    # the `StreamStatus` field in the response. To get the details of
    # post-stream analytics, including its status, check the
    # `PostStreamAnalyticsResult` field in the response.
    rest_operation get_medical_scribe_stream, "GetMedicalScribeStream", ::AWS::TranscribeStreaming::GetMedicalScribeStreamRequest, ::AWS::TranscribeStreaming::GetMedicalScribeStreamResponse, "GET", "/medical-scribe-stream/{SessionId}", path_shape: "GetMedicalScribeStreamRequest",
      errors: [BadRequestException, InternalFailureException, LimitExceededException, ResourceNotFoundException]

    OPERATIONS = {
      {name: :get_medical_scribe_stream, input: GetMedicalScribeStreamRequest, output: GetMedicalScribeStreamResponse, kind: :request},
    }
  end
end
