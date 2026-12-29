require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ConnectContactLens
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("contact-lens", config, signing_name: "connect", sdk_id: "Connect Contact Lens")
    end

    # Provides a list of analysis segments for a real-time analysis session
    # for voice.
    #
    # **Note:**
    #
    # Voice data is retained for 24 hours. You must invoke this API during
    # that time.
    rest_operation list_realtime_contact_analysis_segments, "ListRealtimeContactAnalysisSegments", ::AWS::ConnectContactLens::ListRealtimeContactAnalysisSegmentsRequest, ::AWS::ConnectContactLens::ListRealtimeContactAnalysisSegmentsResponse, "POST", "/realtime-contact-analysis/analysis-segments",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServiceException, InvalidRequestException, ResourceNotFoundException, ThrottlingException]

    def list_realtime_contact_analysis_segments_pages(input : ListRealtimeContactAnalysisSegmentsRequest) : ::Iterator(ListRealtimeContactAnalysisSegmentsResponse)
      Paginators::ListRealtimeContactAnalysisSegments.new(self, input)
    end

    define_kwargs_overload(:list_realtime_contact_analysis_segments_pages, ListRealtimeContactAnalysisSegmentsRequest, ::Iterator(ListRealtimeContactAnalysisSegmentsResponse))

    def list_realtime_contact_analysis_segments_each_item(input : ListRealtimeContactAnalysisSegmentsRequest) : ::Iterator(RealtimeContactAnalysisSegment)
      list_realtime_contact_analysis_segments_pages(input).flat_map do |page|
        page.segments || ::Array(RealtimeContactAnalysisSegment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_realtime_contact_analysis_segments_each_item, ListRealtimeContactAnalysisSegmentsRequest, ::Iterator(RealtimeContactAnalysisSegment))
    OPERATIONS = {
      {name: :list_realtime_contact_analysis_segments, input: ListRealtimeContactAnalysisSegmentsRequest, output: ListRealtimeContactAnalysisSegmentsResponse, kind: :request},
    }
  end
end
