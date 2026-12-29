require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AgentDiscovery
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "agent-discovery", sdk_id: "Agent Discovery")
    end

    private RETRYABLE_ERRORS_SEARCHPUBLICRECORDS  = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHPUBLICRECORDS = ::Set(::String){"ThrottlingException"}
    # Search public agent records across the authoritative + crawler
    # indexes. Hybrid keyword + neural ranking, merged and fused (weighted
    # RRF), with filters, org governance policy, and descriptor-visibility
    # enforcement applied server-side. Public, authenticated (D-1).
    rest_operation search_public_records, "SearchPublicRecords", ::AWS::AgentDiscovery::SearchPublicRecordsRequest, ::AWS::AgentDiscovery::SearchPublicRecordsResponse, "POST", "/records/search",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHPUBLICRECORDS, throttling_error_codes: THROTTLING_ERRORS_SEARCHPUBLICRECORDS}

    def search_public_records_pages(input : SearchPublicRecordsRequest) : ::Iterator(SearchPublicRecordsResponse)
      Paginators::SearchPublicRecords.new(self, input)
    end

    define_kwargs_overload(:search_public_records_pages, SearchPublicRecordsRequest, ::Iterator(SearchPublicRecordsResponse))

    def search_public_records_each_item(input : SearchPublicRecordsRequest) : ::Iterator(PublicRecord)
      search_public_records_pages(input).flat_map do |page|
        page.records || ::Array(PublicRecord?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_public_records_each_item, SearchPublicRecordsRequest, ::Iterator(PublicRecord))
    OPERATIONS = {
      {name: :search_public_records, input: SearchPublicRecordsRequest, output: SearchPublicRecordsResponse, kind: :request},
    }
  end
end
