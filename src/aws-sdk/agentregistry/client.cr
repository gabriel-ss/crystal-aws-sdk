require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AgentRegistry
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("agent-registry", config, sdk_id: "Agent Registry", bearer_auth_env_key: "agent-registry")
    end

    # Retrieves multiple discoverable registry records by ID from a single
    # registry. Records that cannot be retrieved are reported individually
    # in the `errors` list rather than failing the entire request. For each
    # skill record that has a skill package, the operation also returns
    # `artifact`. It contains a short-lived download URL and a SHA-256
    # checksum for the package of the record's latest approved revision. If
    # the registry can't create a download URL for a package, the whole
    # request fails.
    rest_operation batch_get_discoverable_registry_record, "BatchGetDiscoverableRegistryRecord", ::AWS::AgentRegistry::BatchGetDiscoverableRegistryRecordRequest, ::AWS::AgentRegistry::BatchGetDiscoverableRegistryRecordResponse, "POST", "/discoverable-records-batch",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the discoverable registry records in a registry. You can
    # optionally filter and paginate the results.
    rest_operation list_discoverable_registry_records, "ListDiscoverableRegistryRecords", ::AWS::AgentRegistry::ListDiscoverableRegistryRecordsRequest, ::AWS::AgentRegistry::ListDiscoverableRegistryRecordsResponse, "POST", "/registries/{registryId}/discoverable-records-list", path_shape: "ListDiscoverableRegistryRecordsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Searches the discoverable registry records in a registry using a
    # natural language query. Returns metadata for the matching records
    # ordered by relevance.
    #
    # Returns at most 1000 results across all pages when `searchType` is
    # `KEYWORD`, and at most 20 results when it is `HYBRID` or `SEMANTIC`.
    # To retrieve more records, refine the query or filters, or use
    # `ListDiscoverableRegistryRecords` to list every record.
    rest_operation search_discoverable_registry_records, "SearchDiscoverableRegistryRecords", ::AWS::AgentRegistry::SearchDiscoverableRegistryRecordsRequest, ::AWS::AgentRegistry::SearchDiscoverableRegistryRecordsResponse, "POST", "/discoverable-records-search",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, UnauthorizedException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_discoverable_registry_records_pages(input : ListDiscoverableRegistryRecordsRequest) : ::Iterator(ListDiscoverableRegistryRecordsResponse)
      Paginators::ListDiscoverableRegistryRecords.new(self, input)
    end

    define_kwargs_overload(:list_discoverable_registry_records_pages, ListDiscoverableRegistryRecordsRequest, ::Iterator(ListDiscoverableRegistryRecordsResponse))

    def list_discoverable_registry_records_each_item(input : ListDiscoverableRegistryRecordsRequest) : ::Iterator(DiscoverableRegistryRecordSummary)
      list_discoverable_registry_records_pages(input).flat_map do |page|
        page.registry_records || ::Array(DiscoverableRegistryRecordSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_discoverable_registry_records_each_item, ListDiscoverableRegistryRecordsRequest, ::Iterator(DiscoverableRegistryRecordSummary))

    def search_discoverable_registry_records_pages(input : SearchDiscoverableRegistryRecordsRequest) : ::Iterator(SearchDiscoverableRegistryRecordsResponse)
      Paginators::SearchDiscoverableRegistryRecords.new(self, input)
    end

    define_kwargs_overload(:search_discoverable_registry_records_pages, SearchDiscoverableRegistryRecordsRequest, ::Iterator(SearchDiscoverableRegistryRecordsResponse))

    def search_discoverable_registry_records_each_item(input : SearchDiscoverableRegistryRecordsRequest) : ::Iterator(RegistryRecordSummary)
      search_discoverable_registry_records_pages(input).flat_map do |page|
        page.registry_records || ::Array(RegistryRecordSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_discoverable_registry_records_each_item, SearchDiscoverableRegistryRecordsRequest, ::Iterator(RegistryRecordSummary))
    OPERATIONS = {
      {name: :batch_get_discoverable_registry_record, input: BatchGetDiscoverableRegistryRecordRequest, output: BatchGetDiscoverableRegistryRecordResponse, kind: :request},
      {name: :list_discoverable_registry_records, input: ListDiscoverableRegistryRecordsRequest, output: ListDiscoverableRegistryRecordsResponse, kind: :request},
      {name: :search_discoverable_registry_records, input: SearchDiscoverableRegistryRecordsRequest, output: SearchDiscoverableRegistryRecordsResponse, kind: :request},
    }
  end
end
