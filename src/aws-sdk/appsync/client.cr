require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppSync
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("appsync", config, sdk_id: "AppSync")
    end

    # Maps an endpoint to your custom domain.
    rest_operation associate_api, "AssociateApi", ::AWS::AppSync::AssociateApiRequest, ::AWS::AppSync::AssociateApiResponse, "POST", "/v1/domainnames/{domainName}/apiassociation", path_shape: "AssociateApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, NotFoundException]

    # Creates an association between a Merged API and source API using the
    # source API's identifier.
    rest_operation associate_merged_graphql_api, "AssociateMergedGraphqlApi", ::AWS::AppSync::AssociateMergedGraphqlApiRequest, ::AWS::AppSync::AssociateMergedGraphqlApiResponse, "POST", "/v1/sourceApis/{sourceApiIdentifier}/mergedApiAssociations", path_shape: "AssociateMergedGraphqlApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Creates an association between a Merged API and source API using the
    # Merged API's identifier.
    rest_operation associate_source_graphql_api, "AssociateSourceGraphqlApi", ::AWS::AppSync::AssociateSourceGraphqlApiRequest, ::AWS::AppSync::AssociateSourceGraphqlApiResponse, "POST", "/v1/mergedApis/{mergedApiIdentifier}/sourceApiAssociations", path_shape: "AssociateSourceGraphqlApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Creates an `Api` object. Use this operation to create an AppSync API
    # with your preferred configuration, such as an Event API that provides
    # real-time message publishing and message subscriptions over
    # WebSockets.
    rest_operation create_api, "CreateApi", ::AWS::AppSync::CreateApiRequest, ::AWS::AppSync::CreateApiResponse, "POST", "/v2/apis",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, ServiceQuotaExceededException, UnauthorizedException]

    # Creates a cache for the GraphQL API.
    rest_operation create_api_cache, "CreateApiCache", ::AWS::AppSync::CreateApiCacheRequest, ::AWS::AppSync::CreateApiCacheResponse, "POST", "/v1/apis/{apiId}/ApiCaches", path_shape: "CreateApiCacheRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Creates a unique key that you can distribute to clients who invoke
    # your API.
    rest_operation create_api_key, "CreateApiKey", ::AWS::AppSync::CreateApiKeyRequest, ::AWS::AppSync::CreateApiKeyResponse, "POST", "/v1/apis/{apiId}/apikeys", path_shape: "CreateApiKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ApiKeyLimitExceededException, ApiKeyValidityOutOfBoundsException, BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Creates a `ChannelNamespace` for an `Api`.
    rest_operation create_channel_namespace, "CreateChannelNamespace", ::AWS::AppSync::CreateChannelNamespaceRequest, ::AWS::AppSync::CreateChannelNamespaceResponse, "POST", "/v2/apis/{apiId}/channelNamespaces", path_shape: "CreateChannelNamespaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, ConflictException, InternalFailureException, NotFoundException, ServiceQuotaExceededException, UnauthorizedException]

    # Creates a `DataSource` object.
    rest_operation create_data_source, "CreateDataSource", ::AWS::AppSync::CreateDataSourceRequest, ::AWS::AppSync::CreateDataSourceResponse, "POST", "/v1/apis/{apiId}/datasources", path_shape: "CreateDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Creates a custom `DomainName` object.
    rest_operation create_domain_name, "CreateDomainName", ::AWS::AppSync::CreateDomainNameRequest, ::AWS::AppSync::CreateDomainNameResponse, "POST", "/v1/domainnames",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException]

    # Creates a `Function` object.
    #
    # A function is a reusable entity. You can use multiple functions to
    # compose the resolver logic.
    rest_operation create_function, "CreateFunction", ::AWS::AppSync::CreateFunctionRequest, ::AWS::AppSync::CreateFunctionResponse, "POST", "/v1/apis/{apiId}/functions", path_shape: "CreateFunctionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Creates a `GraphqlApi` object.
    rest_operation create_graphql_api, "CreateGraphqlApi", ::AWS::AppSync::CreateGraphqlApiRequest, ::AWS::AppSync::CreateGraphqlApiResponse, "POST", "/v1/apis",
      body: input.to_json, content_type: "application/json",
      errors: [ApiLimitExceededException, BadRequestException, ConcurrentModificationException, InternalFailureException, LimitExceededException, UnauthorizedException]

    # Creates a `Resolver` object.
    #
    # A resolver converts incoming requests into a format that a data source
    # can understand, and converts the data source's responses into GraphQL.
    rest_operation create_resolver, "CreateResolver", ::AWS::AppSync::CreateResolverRequest, ::AWS::AppSync::CreateResolverResponse, "POST", "/v1/apis/{apiId}/types/{typeName}/resolvers", path_shape: "CreateResolverRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Creates a `Type` object.
    rest_operation create_type, "CreateType", ::AWS::AppSync::CreateTypeRequest, ::AWS::AppSync::CreateTypeResponse, "POST", "/v1/apis/{apiId}/types", path_shape: "CreateTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes an `Api` object
    rest_operation delete_api, "DeleteApi", ::AWS::AppSync::DeleteApiRequest, ::AWS::AppSync::DeleteApiResponse, "DELETE", "/v2/apis/{apiId}", path_shape: "DeleteApiRequest",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes an `ApiCache` object.
    rest_operation delete_api_cache, "DeleteApiCache", ::AWS::AppSync::DeleteApiCacheRequest, ::AWS::AppSync::DeleteApiCacheResponse, "DELETE", "/v1/apis/{apiId}/ApiCaches", path_shape: "DeleteApiCacheRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes an API key.
    rest_operation delete_api_key, "DeleteApiKey", ::AWS::AppSync::DeleteApiKeyRequest, ::AWS::AppSync::DeleteApiKeyResponse, "DELETE", "/v1/apis/{apiId}/apikeys/{id}", path_shape: "DeleteApiKeyRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes a `ChannelNamespace`.
    rest_operation delete_channel_namespace, "DeleteChannelNamespace", ::AWS::AppSync::DeleteChannelNamespaceRequest, ::AWS::AppSync::DeleteChannelNamespaceResponse, "DELETE", "/v2/apis/{apiId}/channelNamespaces/{name}", path_shape: "DeleteChannelNamespaceRequest",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes a `DataSource` object.
    rest_operation delete_data_source, "DeleteDataSource", ::AWS::AppSync::DeleteDataSourceRequest, ::AWS::AppSync::DeleteDataSourceResponse, "DELETE", "/v1/apis/{apiId}/datasources/{name}", path_shape: "DeleteDataSourceRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes a custom `DomainName` object.
    rest_operation delete_domain_name, "DeleteDomainName", ::AWS::AppSync::DeleteDomainNameRequest, ::AWS::AppSync::DeleteDomainNameResponse, "DELETE", "/v1/domainnames/{domainName}", path_shape: "DeleteDomainNameRequest",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException]

    # Deletes a `Function`.
    rest_operation delete_function, "DeleteFunction", ::AWS::AppSync::DeleteFunctionRequest, ::AWS::AppSync::DeleteFunctionResponse, "DELETE", "/v1/apis/{apiId}/functions/{functionId}", path_shape: "DeleteFunctionRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes a `GraphqlApi` object.
    rest_operation delete_graphql_api, "DeleteGraphqlApi", ::AWS::AppSync::DeleteGraphqlApiRequest, ::AWS::AppSync::DeleteGraphqlApiResponse, "DELETE", "/v1/apis/{apiId}", path_shape: "DeleteGraphqlApiRequest",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes a `Resolver` object.
    rest_operation delete_resolver, "DeleteResolver", ::AWS::AppSync::DeleteResolverRequest, ::AWS::AppSync::DeleteResolverResponse, "DELETE", "/v1/apis/{apiId}/types/{typeName}/resolvers/{fieldName}", path_shape: "DeleteResolverRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes a `Type` object.
    rest_operation delete_type, "DeleteType", ::AWS::AppSync::DeleteTypeRequest, ::AWS::AppSync::DeleteTypeResponse, "DELETE", "/v1/apis/{apiId}/types/{typeName}", path_shape: "DeleteTypeRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Removes an `ApiAssociation` object from a custom domain.
    rest_operation disassociate_api, "DisassociateApi", ::AWS::AppSync::DisassociateApiRequest, ::AWS::AppSync::DisassociateApiResponse, "DELETE", "/v1/domainnames/{domainName}/apiassociation", path_shape: "DisassociateApiRequest",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException]

    # Deletes an association between a Merged API and source API using the
    # source API's identifier and the association ID.
    rest_operation disassociate_merged_graphql_api, "DisassociateMergedGraphqlApi", ::AWS::AppSync::DisassociateMergedGraphqlApiRequest, ::AWS::AppSync::DisassociateMergedGraphqlApiResponse, "DELETE", "/v1/sourceApis/{sourceApiIdentifier}/mergedApiAssociations/{associationId}", path_shape: "DisassociateMergedGraphqlApiRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Deletes an association between a Merged API and source API using the
    # Merged API's identifier and the association ID.
    rest_operation disassociate_source_graphql_api, "DisassociateSourceGraphqlApi", ::AWS::AppSync::DisassociateSourceGraphqlApiRequest, ::AWS::AppSync::DisassociateSourceGraphqlApiResponse, "DELETE", "/v1/mergedApis/{mergedApiIdentifier}/sourceApiAssociations/{associationId}", path_shape: "DisassociateSourceGraphqlApiRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Evaluates the given code and returns the response. The code definition
    # requirements depend on the specified runtime. For `APPSYNC_JS`
    # runtimes, the code defines the request and response functions. The
    # request function takes the incoming request after a GraphQL operation
    # is parsed and converts it into a request configuration for the
    # selected data source operation. The response function interprets
    # responses from the data source and maps it to the shape of the GraphQL
    # field output type.
    rest_operation evaluate_code, "EvaluateCode", ::AWS::AppSync::EvaluateCodeRequest, ::AWS::AppSync::EvaluateCodeResponse, "POST", "/v1/dataplane-evaluatecode",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException]

    # Evaluates a given template and returns the response. The mapping
    # template can be a request or response template.
    #
    # Request templates take the incoming request after a GraphQL operation
    # is parsed and convert it into a request configuration for the selected
    # data source operation. Response templates interpret responses from the
    # data source and map it to the shape of the GraphQL field output type.
    #
    # Mapping templates are written in the Apache Velocity Template Language
    # (VTL).
    rest_operation evaluate_mapping_template, "EvaluateMappingTemplate", ::AWS::AppSync::EvaluateMappingTemplateRequest, ::AWS::AppSync::EvaluateMappingTemplateResponse, "POST", "/v1/dataplane-evaluatetemplate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException]

    # Flushes an `ApiCache` object.
    rest_operation flush_api_cache, "FlushApiCache", ::AWS::AppSync::FlushApiCacheRequest, ::AWS::AppSync::FlushApiCacheResponse, "DELETE", "/v1/apis/{apiId}/FlushCache", path_shape: "FlushApiCacheRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves an `Api` object.
    rest_operation get_api, "GetApi", ::AWS::AppSync::GetApiRequest, ::AWS::AppSync::GetApiResponse, "GET", "/v2/apis/{apiId}", path_shape: "GetApiRequest",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves an `ApiAssociation` object.
    rest_operation get_api_association, "GetApiAssociation", ::AWS::AppSync::GetApiAssociationRequest, ::AWS::AppSync::GetApiAssociationResponse, "GET", "/v1/domainnames/{domainName}/apiassociation", path_shape: "GetApiAssociationRequest",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, NotFoundException]

    # Retrieves an `ApiCache` object.
    rest_operation get_api_cache, "GetApiCache", ::AWS::AppSync::GetApiCacheRequest, ::AWS::AppSync::GetApiCacheResponse, "GET", "/v1/apis/{apiId}/ApiCaches", path_shape: "GetApiCacheRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves the channel namespace for a specified `Api`.
    rest_operation get_channel_namespace, "GetChannelNamespace", ::AWS::AppSync::GetChannelNamespaceRequest, ::AWS::AppSync::GetChannelNamespaceResponse, "GET", "/v2/apis/{apiId}/channelNamespaces/{name}", path_shape: "GetChannelNamespaceRequest",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves a `DataSource` object.
    rest_operation get_data_source, "GetDataSource", ::AWS::AppSync::GetDataSourceRequest, ::AWS::AppSync::GetDataSourceResponse, "GET", "/v1/apis/{apiId}/datasources/{name}", path_shape: "GetDataSourceRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves the record of an existing introspection. If the retrieval is
    # successful, the result of the instrospection will also be returned. If
    # the retrieval fails the operation, an error message will be returned
    # instead.
    rest_operation get_data_source_introspection, "GetDataSourceIntrospection", ::AWS::AppSync::GetDataSourceIntrospectionRequest, ::AWS::AppSync::GetDataSourceIntrospectionResponse, "GET", "/v1/datasources/introspections/{introspectionId}", path_shape: "GetDataSourceIntrospectionRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException]

    # Retrieves a custom `DomainName` object.
    rest_operation get_domain_name, "GetDomainName", ::AWS::AppSync::GetDomainNameRequest, ::AWS::AppSync::GetDomainNameResponse, "GET", "/v1/domainnames/{domainName}", path_shape: "GetDomainNameRequest",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, NotFoundException]

    # Get a `Function`.
    rest_operation get_function, "GetFunction", ::AWS::AppSync::GetFunctionRequest, ::AWS::AppSync::GetFunctionResponse, "GET", "/v1/apis/{apiId}/functions/{functionId}", path_shape: "GetFunctionRequest",
      errors: [ConcurrentModificationException, NotFoundException, UnauthorizedException]

    # Retrieves a `GraphqlApi` object.
    rest_operation get_graphql_api, "GetGraphqlApi", ::AWS::AppSync::GetGraphqlApiRequest, ::AWS::AppSync::GetGraphqlApiResponse, "GET", "/v1/apis/{apiId}", path_shape: "GetGraphqlApiRequest",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves the list of environmental variable key-value pairs
    # associated with an API by its ID value.
    rest_operation get_graphql_api_environment_variables, "GetGraphqlApiEnvironmentVariables", ::AWS::AppSync::GetGraphqlApiEnvironmentVariablesRequest, ::AWS::AppSync::GetGraphqlApiEnvironmentVariablesResponse, "GET", "/v1/apis/{apiId}/environmentVariables", path_shape: "GetGraphqlApiEnvironmentVariablesRequest",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves the introspection schema for a GraphQL API.
    rest_operation get_introspection_schema, "GetIntrospectionSchema", ::AWS::AppSync::GetIntrospectionSchemaRequest, ::AWS::AppSync::GetIntrospectionSchemaResponse, "GET", "/v1/apis/{apiId}/schema", path_shape: "GetIntrospectionSchemaRequest", decode: :response,
      errors: [GraphQLSchemaException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves a `Resolver` object.
    rest_operation get_resolver, "GetResolver", ::AWS::AppSync::GetResolverRequest, ::AWS::AppSync::GetResolverResponse, "GET", "/v1/apis/{apiId}/types/{typeName}/resolvers/{fieldName}", path_shape: "GetResolverRequest",
      errors: [ConcurrentModificationException, NotFoundException, UnauthorizedException]

    # Retrieves the current status of a schema creation operation.
    rest_operation get_schema_creation_status, "GetSchemaCreationStatus", ::AWS::AppSync::GetSchemaCreationStatusRequest, ::AWS::AppSync::GetSchemaCreationStatusResponse, "GET", "/v1/apis/{apiId}/schemacreation", path_shape: "GetSchemaCreationStatusRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves a `SourceApiAssociation` object.
    rest_operation get_source_api_association, "GetSourceApiAssociation", ::AWS::AppSync::GetSourceApiAssociationRequest, ::AWS::AppSync::GetSourceApiAssociationResponse, "GET", "/v1/mergedApis/{mergedApiIdentifier}/sourceApiAssociations/{associationId}", path_shape: "GetSourceApiAssociationRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Retrieves a `Type` object.
    rest_operation get_type, "GetType", ::AWS::AppSync::GetTypeRequest, ::AWS::AppSync::GetTypeResponse, "GET", "/v1/apis/{apiId}/types/{typeName}", path_shape: "GetTypeRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Lists the API keys for a given API.
    #
    # **Note:**
    #
    # API keys are deleted automatically 60 days after they expire. However,
    # they may still be included in the response until they have actually
    # been deleted. You can safely call `DeleteApiKey` to manually delete a
    # key before it's automatically deleted.
    rest_operation list_api_keys, "ListApiKeys", ::AWS::AppSync::ListApiKeysRequest, ::AWS::AppSync::ListApiKeysResponse, "GET", "/v1/apis/{apiId}/apikeys", path_shape: "ListApiKeysRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Lists the APIs in your AppSync account.
    #
    # `ListApis` returns only the high level API details. For more detailed
    # information about an API, use `GetApi`.
    rest_operation list_apis, "ListApis", ::AWS::AppSync::ListApisRequest, ::AWS::AppSync::ListApisResponse, "GET", "/v2/apis",
      errors: [BadRequestException, InternalFailureException, UnauthorizedException]

    # Lists the channel namespaces for a specified `Api`.
    #
    # `ListChannelNamespaces` returns only high level details for the
    # channel namespace. To retrieve code handlers, use
    # `GetChannelNamespace`.
    rest_operation list_channel_namespaces, "ListChannelNamespaces", ::AWS::AppSync::ListChannelNamespacesRequest, ::AWS::AppSync::ListChannelNamespacesResponse, "GET", "/v2/apis/{apiId}/channelNamespaces", path_shape: "ListChannelNamespacesRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Lists the data sources for a given API.
    rest_operation list_data_sources, "ListDataSources", ::AWS::AppSync::ListDataSourcesRequest, ::AWS::AppSync::ListDataSourcesResponse, "GET", "/v1/apis/{apiId}/datasources", path_shape: "ListDataSourcesRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Lists multiple custom domain names.
    rest_operation list_domain_names, "ListDomainNames", ::AWS::AppSync::ListDomainNamesRequest, ::AWS::AppSync::ListDomainNamesResponse, "GET", "/v1/domainnames",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException]

    # List multiple functions.
    rest_operation list_functions, "ListFunctions", ::AWS::AppSync::ListFunctionsRequest, ::AWS::AppSync::ListFunctionsResponse, "GET", "/v1/apis/{apiId}/functions", path_shape: "ListFunctionsRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Lists your GraphQL APIs.
    rest_operation list_graphql_apis, "ListGraphqlApis", ::AWS::AppSync::ListGraphqlApisRequest, ::AWS::AppSync::ListGraphqlApisResponse, "GET", "/v1/apis",
      errors: [BadRequestException, InternalFailureException, UnauthorizedException]

    # Lists the resolvers for a given API and type.
    rest_operation list_resolvers, "ListResolvers", ::AWS::AppSync::ListResolversRequest, ::AWS::AppSync::ListResolversResponse, "GET", "/v1/apis/{apiId}/types/{typeName}/resolvers", path_shape: "ListResolversRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # List the resolvers that are associated with a specific function.
    rest_operation list_resolvers_by_function, "ListResolversByFunction", ::AWS::AppSync::ListResolversByFunctionRequest, ::AWS::AppSync::ListResolversByFunctionResponse, "GET", "/v1/apis/{apiId}/functions/{functionId}/resolvers", path_shape: "ListResolversByFunctionRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Lists the `SourceApiAssociationSummary` data.
    rest_operation list_source_api_associations, "ListSourceApiAssociations", ::AWS::AppSync::ListSourceApiAssociationsRequest, ::AWS::AppSync::ListSourceApiAssociationsResponse, "GET", "/v1/apis/{apiId}/sourceApiAssociations", path_shape: "ListSourceApiAssociationsRequest",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Lists the tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AppSync::ListTagsForResourceRequest, ::AWS::AppSync::ListTagsForResourceResponse, "GET", "/v1/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Lists the types for a given API.
    rest_operation list_types, "ListTypes", ::AWS::AppSync::ListTypesRequest, ::AWS::AppSync::ListTypesResponse, "GET", "/v1/apis/{apiId}/types", path_shape: "ListTypesRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Lists `Type` objects by the source API association ID.
    rest_operation list_types_by_association, "ListTypesByAssociation", ::AWS::AppSync::ListTypesByAssociationRequest, ::AWS::AppSync::ListTypesByAssociationResponse, "GET", "/v1/mergedApis/{mergedApiIdentifier}/sourceApiAssociations/{associationId}/types", path_shape: "ListTypesByAssociationRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Creates a list of environmental variables in an API by its ID value.
    #
    # When creating an environmental variable, it must follow the
    # constraints below:
    #
    # - Both JavaScript and VTL templates support environmental variables.
    # - Environmental variables are not evaluated before function
    #   invocation.
    # - Environmental variables only support string values.
    # - Any defined value in an environmental variable is considered a
    #   string literal and not expanded.
    # - Variable evaluations should ideally be performed in the function
    #   code.
    #
    # When creating an environmental variable key-value pair, it must follow
    # the additional constraints below:
    #
    # - Keys must begin with a letter.
    # - Keys must be at least two characters long.
    # - Keys can only contain letters, numbers, and the underscore character
    #   (_).
    # - Values can be up to 512 characters long.
    # - You can configure up to 50 key-value pairs in a GraphQL API.
    #
    # You can create a list of environmental variables by adding it to the
    # `environmentVariables` payload as a list in the format
    # `{"key1":"value1","key2":"value2", …}`. Note that each call of the
    # `PutGraphqlApiEnvironmentVariables` action will result in the
    # overwriting of the existing environmental variable list of that API.
    # This means the existing environmental variables will be lost. To avoid
    # this, you must include all existing and new environmental variables in
    # the list each time you call this action.
    rest_operation put_graphql_api_environment_variables, "PutGraphqlApiEnvironmentVariables", ::AWS::AppSync::PutGraphqlApiEnvironmentVariablesRequest, ::AWS::AppSync::PutGraphqlApiEnvironmentVariablesResponse, "PUT", "/v1/apis/{apiId}/environmentVariables", path_shape: "PutGraphqlApiEnvironmentVariablesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Creates a new introspection. Returns the `introspectionId` of the new
    # introspection after its creation.
    rest_operation start_data_source_introspection, "StartDataSourceIntrospection", ::AWS::AppSync::StartDataSourceIntrospectionRequest, ::AWS::AppSync::StartDataSourceIntrospectionResponse, "POST", "/v1/datasources/introspections",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Adds a new schema to your GraphQL API.
    #
    # This operation is asynchronous. Use to determine when it has
    # completed.
    rest_operation start_schema_creation, "StartSchemaCreation", ::AWS::AppSync::StartSchemaCreationRequest, ::AWS::AppSync::StartSchemaCreationResponse, "POST", "/v1/apis/{apiId}/schemacreation", path_shape: "StartSchemaCreationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Initiates a merge operation. Returns a status that shows the result of
    # the merge operation.
    rest_operation start_schema_merge, "StartSchemaMerge", ::AWS::AppSync::StartSchemaMergeRequest, ::AWS::AppSync::StartSchemaMergeResponse, "POST", "/v1/mergedApis/{mergedApiIdentifier}/sourceApiAssociations/{associationId}/merge", path_shape: "StartSchemaMergeRequest",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Tags a resource with user-supplied tags.
    rest_operation tag_resource, "TagResource", ::AWS::AppSync::TagResourceRequest, ::AWS::AppSync::TagResourceResponse, "POST", "/v1/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Untags a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AppSync::UntagResourceRequest, ::AWS::AppSync::UntagResourceResponse, "DELETE", "/v1/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Updates an `Api`.
    rest_operation update_api, "UpdateApi", ::AWS::AppSync::UpdateApiRequest, ::AWS::AppSync::UpdateApiResponse, "POST", "/v2/apis/{apiId}", path_shape: "UpdateApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates the cache for the GraphQL API.
    rest_operation update_api_cache, "UpdateApiCache", ::AWS::AppSync::UpdateApiCacheRequest, ::AWS::AppSync::UpdateApiCacheResponse, "POST", "/v1/apis/{apiId}/ApiCaches/update", path_shape: "UpdateApiCacheRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates an API key. You can update the key as long as it's not
    # deleted.
    rest_operation update_api_key, "UpdateApiKey", ::AWS::AppSync::UpdateApiKeyRequest, ::AWS::AppSync::UpdateApiKeyResponse, "POST", "/v1/apis/{apiId}/apikeys/{id}", path_shape: "UpdateApiKeyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ApiKeyValidityOutOfBoundsException, BadRequestException, InternalFailureException, LimitExceededException, NotFoundException, UnauthorizedException]

    # Updates a `ChannelNamespace` associated with an `Api`.
    rest_operation update_channel_namespace, "UpdateChannelNamespace", ::AWS::AppSync::UpdateChannelNamespaceRequest, ::AWS::AppSync::UpdateChannelNamespaceResponse, "POST", "/v2/apis/{apiId}/channelNamespaces/{name}", path_shape: "UpdateChannelNamespaceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates a `DataSource` object.
    rest_operation update_data_source, "UpdateDataSource", ::AWS::AppSync::UpdateDataSourceRequest, ::AWS::AppSync::UpdateDataSourceResponse, "POST", "/v1/apis/{apiId}/datasources/{name}", path_shape: "UpdateDataSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates a custom `DomainName` object.
    rest_operation update_domain_name, "UpdateDomainName", ::AWS::AppSync::UpdateDomainNameRequest, ::AWS::AppSync::UpdateDomainNameResponse, "POST", "/v1/domainnames/{domainName}", path_shape: "UpdateDomainNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException]

    # Updates a `Function` object.
    rest_operation update_function, "UpdateFunction", ::AWS::AppSync::UpdateFunctionRequest, ::AWS::AppSync::UpdateFunctionResponse, "POST", "/v1/apis/{apiId}/functions/{functionId}", path_shape: "UpdateFunctionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates a `GraphqlApi` object.
    rest_operation update_graphql_api, "UpdateGraphqlApi", ::AWS::AppSync::UpdateGraphqlApiRequest, ::AWS::AppSync::UpdateGraphqlApiResponse, "POST", "/v1/apis/{apiId}", path_shape: "UpdateGraphqlApiRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates a `Resolver` object.
    rest_operation update_resolver, "UpdateResolver", ::AWS::AppSync::UpdateResolverRequest, ::AWS::AppSync::UpdateResolverResponse, "POST", "/v1/apis/{apiId}/types/{typeName}/resolvers/{fieldName}", path_shape: "UpdateResolverRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates some of the configuration choices of a particular source API
    # association.
    rest_operation update_source_api_association, "UpdateSourceApiAssociation", ::AWS::AppSync::UpdateSourceApiAssociationRequest, ::AWS::AppSync::UpdateSourceApiAssociationResponse, "POST", "/v1/mergedApis/{mergedApiIdentifier}/sourceApiAssociations/{associationId}", path_shape: "UpdateSourceApiAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    # Updates a `Type` object.
    rest_operation update_type, "UpdateType", ::AWS::AppSync::UpdateTypeRequest, ::AWS::AppSync::UpdateTypeResponse, "POST", "/v1/apis/{apiId}/types/{typeName}", path_shape: "UpdateTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConcurrentModificationException, InternalFailureException, NotFoundException, UnauthorizedException]

    def list_api_keys_pages(input : ListApiKeysRequest) : ::Iterator(ListApiKeysResponse)
      Paginators::ListApiKeys.new(self, input)
    end

    define_kwargs_overload(:list_api_keys_pages, ListApiKeysRequest, ::Iterator(ListApiKeysResponse))

    def list_api_keys_each_item(input : ListApiKeysRequest) : ::Iterator(ApiKey)
      list_api_keys_pages(input).flat_map do |page|
        page.api_keys || ::Array(ApiKey?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_api_keys_each_item, ListApiKeysRequest, ::Iterator(ApiKey))

    def list_apis_pages(input : ListApisRequest) : ::Iterator(ListApisResponse)
      Paginators::ListApis.new(self, input)
    end

    define_kwargs_overload(:list_apis_pages, ListApisRequest, ::Iterator(ListApisResponse))

    def list_apis_each_item(input : ListApisRequest) : ::Iterator(Api)
      list_apis_pages(input).flat_map do |page|
        page.apis || ::Array(Api?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_apis_each_item, ListApisRequest, ::Iterator(Api))

    def list_channel_namespaces_pages(input : ListChannelNamespacesRequest) : ::Iterator(ListChannelNamespacesResponse)
      Paginators::ListChannelNamespaces.new(self, input)
    end

    define_kwargs_overload(:list_channel_namespaces_pages, ListChannelNamespacesRequest, ::Iterator(ListChannelNamespacesResponse))

    def list_channel_namespaces_each_item(input : ListChannelNamespacesRequest) : ::Iterator(ChannelNamespace)
      list_channel_namespaces_pages(input).flat_map do |page|
        page.channel_namespaces || ::Array(ChannelNamespace?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_namespaces_each_item, ListChannelNamespacesRequest, ::Iterator(ChannelNamespace))

    def list_data_sources_pages(input : ListDataSourcesRequest) : ::Iterator(ListDataSourcesResponse)
      Paginators::ListDataSources.new(self, input)
    end

    define_kwargs_overload(:list_data_sources_pages, ListDataSourcesRequest, ::Iterator(ListDataSourcesResponse))

    def list_data_sources_each_item(input : ListDataSourcesRequest) : ::Iterator(DataSource)
      list_data_sources_pages(input).flat_map do |page|
        page.data_sources || ::Array(DataSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_sources_each_item, ListDataSourcesRequest, ::Iterator(DataSource))

    def list_domain_names_pages(input : ListDomainNamesRequest) : ::Iterator(ListDomainNamesResponse)
      Paginators::ListDomainNames.new(self, input)
    end

    define_kwargs_overload(:list_domain_names_pages, ListDomainNamesRequest, ::Iterator(ListDomainNamesResponse))

    def list_domain_names_each_item(input : ListDomainNamesRequest) : ::Iterator(DomainNameConfig)
      list_domain_names_pages(input).flat_map do |page|
        page.domain_name_configs || ::Array(DomainNameConfig?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domain_names_each_item, ListDomainNamesRequest, ::Iterator(DomainNameConfig))

    def list_functions_pages(input : ListFunctionsRequest) : ::Iterator(ListFunctionsResponse)
      Paginators::ListFunctions.new(self, input)
    end

    define_kwargs_overload(:list_functions_pages, ListFunctionsRequest, ::Iterator(ListFunctionsResponse))

    def list_functions_each_item(input : ListFunctionsRequest) : ::Iterator(FunctionConfiguration)
      list_functions_pages(input).flat_map do |page|
        page.functions || ::Array(FunctionConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_functions_each_item, ListFunctionsRequest, ::Iterator(FunctionConfiguration))

    def list_graphql_apis_pages(input : ListGraphqlApisRequest) : ::Iterator(ListGraphqlApisResponse)
      Paginators::ListGraphqlApis.new(self, input)
    end

    define_kwargs_overload(:list_graphql_apis_pages, ListGraphqlApisRequest, ::Iterator(ListGraphqlApisResponse))

    def list_graphql_apis_each_item(input : ListGraphqlApisRequest) : ::Iterator(GraphqlApi)
      list_graphql_apis_pages(input).flat_map do |page|
        page.graphql_apis || ::Array(GraphqlApi?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_graphql_apis_each_item, ListGraphqlApisRequest, ::Iterator(GraphqlApi))

    def list_resolvers_pages(input : ListResolversRequest) : ::Iterator(ListResolversResponse)
      Paginators::ListResolvers.new(self, input)
    end

    define_kwargs_overload(:list_resolvers_pages, ListResolversRequest, ::Iterator(ListResolversResponse))

    def list_resolvers_each_item(input : ListResolversRequest) : ::Iterator(Resolver)
      list_resolvers_pages(input).flat_map do |page|
        page.resolvers || ::Array(Resolver?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolvers_each_item, ListResolversRequest, ::Iterator(Resolver))

    def list_resolvers_by_function_pages(input : ListResolversByFunctionRequest) : ::Iterator(ListResolversByFunctionResponse)
      Paginators::ListResolversByFunction.new(self, input)
    end

    define_kwargs_overload(:list_resolvers_by_function_pages, ListResolversByFunctionRequest, ::Iterator(ListResolversByFunctionResponse))

    def list_resolvers_by_function_each_item(input : ListResolversByFunctionRequest) : ::Iterator(Resolver)
      list_resolvers_by_function_pages(input).flat_map do |page|
        page.resolvers || ::Array(Resolver?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resolvers_by_function_each_item, ListResolversByFunctionRequest, ::Iterator(Resolver))

    def list_source_api_associations_pages(input : ListSourceApiAssociationsRequest) : ::Iterator(ListSourceApiAssociationsResponse)
      Paginators::ListSourceApiAssociations.new(self, input)
    end

    define_kwargs_overload(:list_source_api_associations_pages, ListSourceApiAssociationsRequest, ::Iterator(ListSourceApiAssociationsResponse))

    def list_source_api_associations_each_item(input : ListSourceApiAssociationsRequest) : ::Iterator(SourceApiAssociationSummary)
      list_source_api_associations_pages(input).flat_map do |page|
        page.source_api_association_summaries || ::Array(SourceApiAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_api_associations_each_item, ListSourceApiAssociationsRequest, ::Iterator(SourceApiAssociationSummary))

    def list_types_pages(input : ListTypesRequest) : ::Iterator(ListTypesResponse)
      Paginators::ListTypes.new(self, input)
    end

    define_kwargs_overload(:list_types_pages, ListTypesRequest, ::Iterator(ListTypesResponse))

    def list_types_each_item(input : ListTypesRequest) : ::Iterator(Type)
      list_types_pages(input).flat_map do |page|
        page.types || ::Array(Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_types_each_item, ListTypesRequest, ::Iterator(Type))

    def list_types_by_association_pages(input : ListTypesByAssociationRequest) : ::Iterator(ListTypesByAssociationResponse)
      Paginators::ListTypesByAssociation.new(self, input)
    end

    define_kwargs_overload(:list_types_by_association_pages, ListTypesByAssociationRequest, ::Iterator(ListTypesByAssociationResponse))

    def list_types_by_association_each_item(input : ListTypesByAssociationRequest) : ::Iterator(Type)
      list_types_by_association_pages(input).flat_map do |page|
        page.types || ::Array(Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_types_by_association_each_item, ListTypesByAssociationRequest, ::Iterator(Type))
    OPERATIONS = {
      {name: :associate_api, input: AssociateApiRequest, output: AssociateApiResponse, kind: :request},
      {name: :associate_merged_graphql_api, input: AssociateMergedGraphqlApiRequest, output: AssociateMergedGraphqlApiResponse, kind: :request},
      {name: :associate_source_graphql_api, input: AssociateSourceGraphqlApiRequest, output: AssociateSourceGraphqlApiResponse, kind: :request},
      {name: :create_api, input: CreateApiRequest, output: CreateApiResponse, kind: :request},
      {name: :create_api_cache, input: CreateApiCacheRequest, output: CreateApiCacheResponse, kind: :request},
      {name: :create_api_key, input: CreateApiKeyRequest, output: CreateApiKeyResponse, kind: :request},
      {name: :create_channel_namespace, input: CreateChannelNamespaceRequest, output: CreateChannelNamespaceResponse, kind: :request},
      {name: :create_data_source, input: CreateDataSourceRequest, output: CreateDataSourceResponse, kind: :request},
      {name: :create_domain_name, input: CreateDomainNameRequest, output: CreateDomainNameResponse, kind: :request},
      {name: :create_function, input: CreateFunctionRequest, output: CreateFunctionResponse, kind: :request},
      {name: :create_graphql_api, input: CreateGraphqlApiRequest, output: CreateGraphqlApiResponse, kind: :request},
      {name: :create_resolver, input: CreateResolverRequest, output: CreateResolverResponse, kind: :request},
      {name: :create_type, input: CreateTypeRequest, output: CreateTypeResponse, kind: :request},
      {name: :delete_api, input: DeleteApiRequest, output: DeleteApiResponse, kind: :request},
      {name: :delete_api_cache, input: DeleteApiCacheRequest, output: DeleteApiCacheResponse, kind: :request},
      {name: :delete_api_key, input: DeleteApiKeyRequest, output: DeleteApiKeyResponse, kind: :request},
      {name: :delete_channel_namespace, input: DeleteChannelNamespaceRequest, output: DeleteChannelNamespaceResponse, kind: :request},
      {name: :delete_data_source, input: DeleteDataSourceRequest, output: DeleteDataSourceResponse, kind: :request},
      {name: :delete_domain_name, input: DeleteDomainNameRequest, output: DeleteDomainNameResponse, kind: :request},
      {name: :delete_function, input: DeleteFunctionRequest, output: DeleteFunctionResponse, kind: :request},
      {name: :delete_graphql_api, input: DeleteGraphqlApiRequest, output: DeleteGraphqlApiResponse, kind: :request},
      {name: :delete_resolver, input: DeleteResolverRequest, output: DeleteResolverResponse, kind: :request},
      {name: :delete_type, input: DeleteTypeRequest, output: DeleteTypeResponse, kind: :request},
      {name: :disassociate_api, input: DisassociateApiRequest, output: DisassociateApiResponse, kind: :request},
      {name: :disassociate_merged_graphql_api, input: DisassociateMergedGraphqlApiRequest, output: DisassociateMergedGraphqlApiResponse, kind: :request},
      {name: :disassociate_source_graphql_api, input: DisassociateSourceGraphqlApiRequest, output: DisassociateSourceGraphqlApiResponse, kind: :request},
      {name: :evaluate_code, input: EvaluateCodeRequest, output: EvaluateCodeResponse, kind: :request},
      {name: :evaluate_mapping_template, input: EvaluateMappingTemplateRequest, output: EvaluateMappingTemplateResponse, kind: :request},
      {name: :flush_api_cache, input: FlushApiCacheRequest, output: FlushApiCacheResponse, kind: :request},
      {name: :get_api, input: GetApiRequest, output: GetApiResponse, kind: :request},
      {name: :get_api_association, input: GetApiAssociationRequest, output: GetApiAssociationResponse, kind: :request},
      {name: :get_api_cache, input: GetApiCacheRequest, output: GetApiCacheResponse, kind: :request},
      {name: :get_channel_namespace, input: GetChannelNamespaceRequest, output: GetChannelNamespaceResponse, kind: :request},
      {name: :get_data_source, input: GetDataSourceRequest, output: GetDataSourceResponse, kind: :request},
      {name: :get_data_source_introspection, input: GetDataSourceIntrospectionRequest, output: GetDataSourceIntrospectionResponse, kind: :request},
      {name: :get_domain_name, input: GetDomainNameRequest, output: GetDomainNameResponse, kind: :request},
      {name: :get_function, input: GetFunctionRequest, output: GetFunctionResponse, kind: :request},
      {name: :get_graphql_api, input: GetGraphqlApiRequest, output: GetGraphqlApiResponse, kind: :request},
      {name: :get_graphql_api_environment_variables, input: GetGraphqlApiEnvironmentVariablesRequest, output: GetGraphqlApiEnvironmentVariablesResponse, kind: :request},
      {name: :get_introspection_schema, input: GetIntrospectionSchemaRequest, output: GetIntrospectionSchemaResponse, kind: :request},
      {name: :get_resolver, input: GetResolverRequest, output: GetResolverResponse, kind: :request},
      {name: :get_schema_creation_status, input: GetSchemaCreationStatusRequest, output: GetSchemaCreationStatusResponse, kind: :request},
      {name: :get_source_api_association, input: GetSourceApiAssociationRequest, output: GetSourceApiAssociationResponse, kind: :request},
      {name: :get_type, input: GetTypeRequest, output: GetTypeResponse, kind: :request},
      {name: :list_api_keys, input: ListApiKeysRequest, output: ListApiKeysResponse, kind: :request},
      {name: :list_apis, input: ListApisRequest, output: ListApisResponse, kind: :request},
      {name: :list_channel_namespaces, input: ListChannelNamespacesRequest, output: ListChannelNamespacesResponse, kind: :request},
      {name: :list_data_sources, input: ListDataSourcesRequest, output: ListDataSourcesResponse, kind: :request},
      {name: :list_domain_names, input: ListDomainNamesRequest, output: ListDomainNamesResponse, kind: :request},
      {name: :list_functions, input: ListFunctionsRequest, output: ListFunctionsResponse, kind: :request},
      {name: :list_graphql_apis, input: ListGraphqlApisRequest, output: ListGraphqlApisResponse, kind: :request},
      {name: :list_resolvers, input: ListResolversRequest, output: ListResolversResponse, kind: :request},
      {name: :list_resolvers_by_function, input: ListResolversByFunctionRequest, output: ListResolversByFunctionResponse, kind: :request},
      {name: :list_source_api_associations, input: ListSourceApiAssociationsRequest, output: ListSourceApiAssociationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_types, input: ListTypesRequest, output: ListTypesResponse, kind: :request},
      {name: :list_types_by_association, input: ListTypesByAssociationRequest, output: ListTypesByAssociationResponse, kind: :request},
      {name: :put_graphql_api_environment_variables, input: PutGraphqlApiEnvironmentVariablesRequest, output: PutGraphqlApiEnvironmentVariablesResponse, kind: :request},
      {name: :start_data_source_introspection, input: StartDataSourceIntrospectionRequest, output: StartDataSourceIntrospectionResponse, kind: :request},
      {name: :start_schema_creation, input: StartSchemaCreationRequest, output: StartSchemaCreationResponse, kind: :request},
      {name: :start_schema_merge, input: StartSchemaMergeRequest, output: StartSchemaMergeResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_api, input: UpdateApiRequest, output: UpdateApiResponse, kind: :request},
      {name: :update_api_cache, input: UpdateApiCacheRequest, output: UpdateApiCacheResponse, kind: :request},
      {name: :update_api_key, input: UpdateApiKeyRequest, output: UpdateApiKeyResponse, kind: :request},
      {name: :update_channel_namespace, input: UpdateChannelNamespaceRequest, output: UpdateChannelNamespaceResponse, kind: :request},
      {name: :update_data_source, input: UpdateDataSourceRequest, output: UpdateDataSourceResponse, kind: :request},
      {name: :update_domain_name, input: UpdateDomainNameRequest, output: UpdateDomainNameResponse, kind: :request},
      {name: :update_function, input: UpdateFunctionRequest, output: UpdateFunctionResponse, kind: :request},
      {name: :update_graphql_api, input: UpdateGraphqlApiRequest, output: UpdateGraphqlApiResponse, kind: :request},
      {name: :update_resolver, input: UpdateResolverRequest, output: UpdateResolverResponse, kind: :request},
      {name: :update_source_api_association, input: UpdateSourceApiAssociationRequest, output: UpdateSourceApiAssociationResponse, kind: :request},
      {name: :update_type, input: UpdateTypeRequest, output: UpdateTypeResponse, kind: :request},
    }
  end
end
