require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Schemas
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("schemas", config, sdk_id: "schemas")
    end

    # Creates a discoverer.
    rest_operation create_discoverer, "CreateDiscoverer", ::AWS::Schemas::CreateDiscovererRequest, ::AWS::Schemas::CreateDiscovererResponse, "POST", "/v1/discoverers",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Creates a registry.
    rest_operation create_registry, "CreateRegistry", ::AWS::Schemas::CreateRegistryRequest, ::AWS::Schemas::CreateRegistryResponse, "POST", "/v1/registries/name/{RegistryName}", path_shape: "CreateRegistryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Creates a schema definition.
    #
    # **Note:**
    #
    # Inactive schemas will be deleted after two years.
    rest_operation create_schema, "CreateSchema", ::AWS::Schemas::CreateSchemaRequest, ::AWS::Schemas::CreateSchemaResponse, "POST", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}", path_shape: "CreateSchemaRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException]

    # Deletes a discoverer.
    rest_operation delete_discoverer, "DeleteDiscoverer", ::AWS::Schemas::DeleteDiscovererRequest, nil, "DELETE", "/v1/discoverers/id/{DiscovererId}", return_type: Nil, path_shape: "DeleteDiscovererRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Deletes a Registry.
    rest_operation delete_registry, "DeleteRegistry", ::AWS::Schemas::DeleteRegistryRequest, nil, "DELETE", "/v1/registries/name/{RegistryName}", return_type: Nil, path_shape: "DeleteRegistryRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Delete the resource-based policy attached to the specified registry.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::Schemas::DeleteResourcePolicyRequest, nil, "DELETE", "/v1/policy", return_type: Nil,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Delete a schema definition.
    rest_operation delete_schema, "DeleteSchema", ::AWS::Schemas::DeleteSchemaRequest, nil, "DELETE", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}", return_type: Nil, path_shape: "DeleteSchemaRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Delete the schema version definition
    rest_operation delete_schema_version, "DeleteSchemaVersion", ::AWS::Schemas::DeleteSchemaVersionRequest, nil, "DELETE", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}/version/{SchemaVersion}", return_type: Nil, path_shape: "DeleteSchemaVersionRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Describe the code binding URI.
    rest_operation describe_code_binding, "DescribeCodeBinding", ::AWS::Schemas::DescribeCodeBindingRequest, ::AWS::Schemas::DescribeCodeBindingResponse, "GET", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}/language/{Language}", path_shape: "DescribeCodeBindingRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Describes the discoverer.
    rest_operation describe_discoverer, "DescribeDiscoverer", ::AWS::Schemas::DescribeDiscovererRequest, ::AWS::Schemas::DescribeDiscovererResponse, "GET", "/v1/discoverers/id/{DiscovererId}", path_shape: "DescribeDiscovererRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Describes the registry.
    rest_operation describe_registry, "DescribeRegistry", ::AWS::Schemas::DescribeRegistryRequest, ::AWS::Schemas::DescribeRegistryResponse, "GET", "/v1/registries/name/{RegistryName}", path_shape: "DescribeRegistryRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Retrieve the schema definition.
    rest_operation describe_schema, "DescribeSchema", ::AWS::Schemas::DescribeSchemaRequest, ::AWS::Schemas::DescribeSchemaResponse, "GET", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}", path_shape: "DescribeSchemaRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    rest_operation export_schema, "ExportSchema", ::AWS::Schemas::ExportSchemaRequest, ::AWS::Schemas::ExportSchemaResponse, "GET", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}/export", path_shape: "ExportSchemaRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, TooManyRequestsException, UnauthorizedException]

    # Get the code binding source URI.
    rest_operation get_code_binding_source, "GetCodeBindingSource", ::AWS::Schemas::GetCodeBindingSourceRequest, ::AWS::Schemas::GetCodeBindingSourceResponse, "GET", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}/language/{Language}/source", path_shape: "GetCodeBindingSourceRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Get the discovered schema that was generated based on sampled events.
    rest_operation get_discovered_schema, "GetDiscoveredSchema", ::AWS::Schemas::GetDiscoveredSchemaRequest, ::AWS::Schemas::GetDiscoveredSchemaResponse, "POST", "/v1/discover",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Retrieves the resource-based policy attached to a given registry.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::Schemas::GetResourcePolicyRequest, ::AWS::Schemas::GetResourcePolicyResponse, "GET", "/v1/policy",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # List the discoverers.
    rest_operation list_discoverers, "ListDiscoverers", ::AWS::Schemas::ListDiscoverersRequest, ::AWS::Schemas::ListDiscoverersResponse, "GET", "/v1/discoverers",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # List the registries.
    rest_operation list_registries, "ListRegistries", ::AWS::Schemas::ListRegistriesRequest, ::AWS::Schemas::ListRegistriesResponse, "GET", "/v1/registries",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # List the schemas.
    rest_operation list_schemas, "ListSchemas", ::AWS::Schemas::ListSchemasRequest, ::AWS::Schemas::ListSchemasResponse, "GET", "/v1/registries/name/{RegistryName}/schemas", path_shape: "ListSchemasRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Provides a list of the schema versions and related information.
    rest_operation list_schema_versions, "ListSchemaVersions", ::AWS::Schemas::ListSchemaVersionsRequest, ::AWS::Schemas::ListSchemaVersionsResponse, "GET", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}/versions", path_shape: "ListSchemaVersionsRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Get tags for resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Schemas::ListTagsForResourceRequest, ::AWS::Schemas::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Put code binding URI
    rest_operation put_code_binding, "PutCodeBinding", ::AWS::Schemas::PutCodeBindingRequest, ::AWS::Schemas::PutCodeBindingResponse, "POST", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}/language/{Language}", path_shape: "PutCodeBindingRequest",
      errors: [BadRequestException, ForbiddenException, GoneException, InternalServerErrorException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # The name of the policy.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::Schemas::PutResourcePolicyRequest, ::AWS::Schemas::PutResourcePolicyResponse, "PUT", "/v1/policy",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, PreconditionFailedException, ServiceUnavailableException, UnauthorizedException]

    # Search the schemas
    rest_operation search_schemas, "SearchSchemas", ::AWS::Schemas::SearchSchemasRequest, ::AWS::Schemas::SearchSchemasResponse, "GET", "/v1/registries/name/{RegistryName}/schemas/search", path_shape: "SearchSchemasRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableException, UnauthorizedException]

    # Starts the discoverer
    rest_operation start_discoverer, "StartDiscoverer", ::AWS::Schemas::StartDiscovererRequest, ::AWS::Schemas::StartDiscovererResponse, "POST", "/v1/discoverers/id/{DiscovererId}/start", path_shape: "StartDiscovererRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Stops the discoverer
    rest_operation stop_discoverer, "StopDiscoverer", ::AWS::Schemas::StopDiscovererRequest, ::AWS::Schemas::StopDiscovererResponse, "POST", "/v1/discoverers/id/{DiscovererId}/stop", path_shape: "StopDiscovererRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Add tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Schemas::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Schemas::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException]

    # Updates the discoverer
    rest_operation update_discoverer, "UpdateDiscoverer", ::AWS::Schemas::UpdateDiscovererRequest, ::AWS::Schemas::UpdateDiscovererResponse, "PUT", "/v1/discoverers/id/{DiscovererId}", path_shape: "UpdateDiscovererRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Updates a registry.
    rest_operation update_registry, "UpdateRegistry", ::AWS::Schemas::UpdateRegistryRequest, ::AWS::Schemas::UpdateRegistryResponse, "PUT", "/v1/registries/name/{RegistryName}", path_shape: "UpdateRegistryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException, UnauthorizedException]

    # Updates the schema definition
    #
    # **Note:**
    #
    # Inactive schemas will be deleted after two years.
    rest_operation update_schema, "UpdateSchema", ::AWS::Schemas::UpdateSchemaRequest, ::AWS::Schemas::UpdateSchemaResponse, "PUT", "/v1/registries/name/{RegistryName}/schemas/name/{SchemaName}", path_shape: "UpdateSchemaRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, NotFoundException, ServiceUnavailableException],
      idempotency_token: true

    def list_discoverers_pages(input : ListDiscoverersRequest) : ::Iterator(ListDiscoverersResponse)
      Paginators::ListDiscoverers.new(self, input)
    end

    define_kwargs_overload(:list_discoverers_pages, ListDiscoverersRequest, ::Iterator(ListDiscoverersResponse))

    def list_discoverers_each_item(input : ListDiscoverersRequest) : ::Iterator(DiscovererSummary)
      list_discoverers_pages(input).flat_map do |page|
        page.discoverers || ::Array(DiscovererSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_discoverers_each_item, ListDiscoverersRequest, ::Iterator(DiscovererSummary))

    def list_registries_pages(input : ListRegistriesRequest) : ::Iterator(ListRegistriesResponse)
      Paginators::ListRegistries.new(self, input)
    end

    define_kwargs_overload(:list_registries_pages, ListRegistriesRequest, ::Iterator(ListRegistriesResponse))

    def list_registries_each_item(input : ListRegistriesRequest) : ::Iterator(RegistrySummary)
      list_registries_pages(input).flat_map do |page|
        page.registries || ::Array(RegistrySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_registries_each_item, ListRegistriesRequest, ::Iterator(RegistrySummary))

    def list_schemas_pages(input : ListSchemasRequest) : ::Iterator(ListSchemasResponse)
      Paginators::ListSchemas.new(self, input)
    end

    define_kwargs_overload(:list_schemas_pages, ListSchemasRequest, ::Iterator(ListSchemasResponse))

    def list_schemas_each_item(input : ListSchemasRequest) : ::Iterator(SchemaSummary)
      list_schemas_pages(input).flat_map do |page|
        page.schemas || ::Array(SchemaSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schemas_each_item, ListSchemasRequest, ::Iterator(SchemaSummary))

    def list_schema_versions_pages(input : ListSchemaVersionsRequest) : ::Iterator(ListSchemaVersionsResponse)
      Paginators::ListSchemaVersions.new(self, input)
    end

    define_kwargs_overload(:list_schema_versions_pages, ListSchemaVersionsRequest, ::Iterator(ListSchemaVersionsResponse))

    def list_schema_versions_each_item(input : ListSchemaVersionsRequest) : ::Iterator(SchemaVersionSummary)
      list_schema_versions_pages(input).flat_map do |page|
        page.schema_versions || ::Array(SchemaVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schema_versions_each_item, ListSchemaVersionsRequest, ::Iterator(SchemaVersionSummary))

    def search_schemas_pages(input : SearchSchemasRequest) : ::Iterator(SearchSchemasResponse)
      Paginators::SearchSchemas.new(self, input)
    end

    define_kwargs_overload(:search_schemas_pages, SearchSchemasRequest, ::Iterator(SearchSchemasResponse))

    def search_schemas_each_item(input : SearchSchemasRequest) : ::Iterator(SearchSchemaSummary)
      search_schemas_pages(input).flat_map do |page|
        page.schemas || ::Array(SearchSchemaSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_schemas_each_item, SearchSchemasRequest, ::Iterator(SearchSchemaSummary))

    # Wait until code binding is generated
    def wait_until_code_binding_exists(input : DescribeCodeBindingRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeCodeBindingResponse
      AWS::Waiters.poll(
        waiter_name: "CodeBindingExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeCodeBindingResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_code_binding(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_IN_PROGRESS" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "NotFoundException"))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeCodeBindingResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_code_binding_exists, DescribeCodeBindingRequest, DescribeCodeBindingResponse)
    OPERATIONS = {
      {name: :create_discoverer, input: CreateDiscovererRequest, output: CreateDiscovererResponse, kind: :request},
      {name: :create_registry, input: CreateRegistryRequest, output: CreateRegistryResponse, kind: :request},
      {name: :create_schema, input: CreateSchemaRequest, output: CreateSchemaResponse, kind: :request},
      {name: :delete_discoverer, input: DeleteDiscovererRequest, output: Nil, kind: :request},
      {name: :delete_registry, input: DeleteRegistryRequest, output: Nil, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: Nil, kind: :request},
      {name: :delete_schema, input: DeleteSchemaRequest, output: Nil, kind: :request},
      {name: :delete_schema_version, input: DeleteSchemaVersionRequest, output: Nil, kind: :request},
      {name: :describe_code_binding, input: DescribeCodeBindingRequest, output: DescribeCodeBindingResponse, kind: :request},
      {name: :describe_discoverer, input: DescribeDiscovererRequest, output: DescribeDiscovererResponse, kind: :request},
      {name: :describe_registry, input: DescribeRegistryRequest, output: DescribeRegistryResponse, kind: :request},
      {name: :describe_schema, input: DescribeSchemaRequest, output: DescribeSchemaResponse, kind: :request},
      {name: :export_schema, input: ExportSchemaRequest, output: ExportSchemaResponse, kind: :request},
      {name: :get_code_binding_source, input: GetCodeBindingSourceRequest, output: GetCodeBindingSourceResponse, kind: :request},
      {name: :get_discovered_schema, input: GetDiscoveredSchemaRequest, output: GetDiscoveredSchemaResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_discoverers, input: ListDiscoverersRequest, output: ListDiscoverersResponse, kind: :request},
      {name: :list_registries, input: ListRegistriesRequest, output: ListRegistriesResponse, kind: :request},
      {name: :list_schemas, input: ListSchemasRequest, output: ListSchemasResponse, kind: :request},
      {name: :list_schema_versions, input: ListSchemaVersionsRequest, output: ListSchemaVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_code_binding, input: PutCodeBindingRequest, output: PutCodeBindingResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :search_schemas, input: SearchSchemasRequest, output: SearchSchemasResponse, kind: :request},
      {name: :start_discoverer, input: StartDiscovererRequest, output: StartDiscovererResponse, kind: :request},
      {name: :stop_discoverer, input: StopDiscovererRequest, output: StopDiscovererResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_discoverer, input: UpdateDiscovererRequest, output: UpdateDiscovererResponse, kind: :request},
      {name: :update_registry, input: UpdateRegistryRequest, output: UpdateRegistryResponse, kind: :request},
      {name: :update_schema, input: UpdateSchemaRequest, output: UpdateSchemaResponse, kind: :request},
    }
  end
end
