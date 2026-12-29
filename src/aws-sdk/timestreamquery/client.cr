require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"
require "../core/middleware/endpoint_discovery"

module AWS::TimestreamQuery
  class Client
    include JSONClient

    # Per-Client endpoint-discovery cache; set before `super` in `initialize`.
    @endpoint_discovery_cache : ::AWS::EndpointDiscovery::Cache

    # Exposed for specs.
    def endpoint_discovery_cache : ::AWS::EndpointDiscovery::Cache
      @endpoint_discovery_cache
    end

    # The fetcher calls `describe_endpoints` on this Client, through the same pipeline.
    private def build_endpoint_discovery_middleware(config : ::AWS::Config) : ::AWS::EndpointDiscoveryMiddleware
      ::AWS::EndpointDiscoveryMiddleware.new(
        @endpoint_discovery_cache,
        -> {
          response = describe_endpoints(DescribeEndpointsRequest.new)
          endpoints = response.endpoints || ::Array(::AWS::TimestreamQuery::Endpoint).new
          endpoints.map do |e|
            ::AWS::EndpointDiscovery::DiscoveredEndpoint.new(
              e.address.not_nil!,
              (e.cache_period_in_minutes.try(&.to_i).try { |v| v > 0 ? v : nil } || 60).minutes,
            )
          end
        },
        discovery_operation: "DescribeEndpoints",
      )
    end

    def initialize(config = Config.default)
      @endpoint_discovery_cache = ::AWS::EndpointDiscovery::Cache.new
      super("Timestream_20181101", "query.timestream", "1.0", config, signing_name: "timestream", service_middlewares: [build_endpoint_discovery_middleware(config)] of AWS::Middleware::Base, sdk_id: "Timestream Query")
    end

    # Cancels a query that has been issued. Cancellation is provided only if
    # the query has not completed running before the cancellation request
    # was issued. Because cancellation is an idempotent operation,
    # subsequent cancellation requests will return a `CancellationMessage`,
    # indicating that the query has already been canceled. See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.cancel-query.html)
    # for details.
    json_operation cancel_query, "CancelQuery", ::AWS::TimestreamQuery::CancelQueryRequest, ::AWS::TimestreamQuery::CancelQueryResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Create a scheduled query that will be run on your behalf at the
    # configured schedule. Timestream assumes the execution role provided as
    # part of the `ScheduledQueryExecutionRoleArn` parameter to run the
    # query. You can use the `NotificationConfiguration` parameter to
    # configure notification for your scheduled query operations.
    json_operation create_scheduled_query, "CreateScheduledQuery", ::AWS::TimestreamQuery::CreateScheduledQueryRequest, ::AWS::TimestreamQuery::CreateScheduledQueryResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidEndpointException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true},
      idempotency_token: true

    # Deletes a given scheduled query. This is an irreversible operation.
    json_operation delete_scheduled_query, "DeleteScheduledQuery", ::AWS::TimestreamQuery::DeleteScheduledQueryRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Describes the settings for your account that include the query pricing
    # model and the configured maximum TCUs the service can use for your
    # query workload.
    #
    # You're charged only for the duration of compute units used for your
    # workloads.
    json_operation describe_account_settings, "DescribeAccountSettings", ::AWS::TimestreamQuery::DescribeAccountSettingsRequest, ::AWS::TimestreamQuery::DescribeAccountSettingsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ThrottlingException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # DescribeEndpoints returns a list of available endpoints to make
    # Timestream API calls against. This API is available through both Write
    # and Query.
    #
    # Because the Timestream SDKs are designed to transparently work with
    # the service’s architecture, including the management and mapping of
    # the service endpoints, *it is not recommended that you use this API
    # unless*:
    #
    # - You are using [VPC endpoints (Amazon Web Services PrivateLink) with
    #   Timestream](https://docs.aws.amazon.com/timestream/latest/developerguide/VPCEndpoints)
    # - Your application uses a programming language that does not yet have
    #   SDK support
    # - You require better control over the client-side implementation
    #
    # For detailed information on how and when to use and implement
    # DescribeEndpoints, see [The Endpoint Discovery
    # Pattern](https://docs.aws.amazon.com/timestream/latest/developerguide/Using.API.html#Using-API.endpoint-discovery).
    json_operation describe_endpoints, "DescribeEndpoints", ::AWS::TimestreamQuery::DescribeEndpointsRequest, ::AWS::TimestreamQuery::DescribeEndpointsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Provides detailed information about a scheduled query.
    json_operation describe_scheduled_query, "DescribeScheduledQuery", ::AWS::TimestreamQuery::DescribeScheduledQueryRequest, ::AWS::TimestreamQuery::DescribeScheduledQueryResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true, response_contains_sensitive: true}

    # You can use this API to run a scheduled query manually.
    #
    # If you enabled `QueryInsights`, this API also returns insights and
    # metrics related to the query that you executed as part of an Amazon
    # SNS notification. `QueryInsights` helps with performance tuning of
    # your query. For more information about `QueryInsights`, see [Using
    # query insights to optimize queries in Amazon
    # Timestream](https://docs.aws.amazon.com/timestream/latest/developerguide/using-query-insights.html).
    json_operation execute_scheduled_query, "ExecuteScheduledQuery", ::AWS::TimestreamQuery::ExecuteScheduledQueryRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true},
      idempotency_token: true

    # Gets a list of all scheduled queries in the caller's Amazon account
    # and Region. `ListScheduledQueries` is eventually consistent.
    json_operation list_scheduled_queries, "ListScheduledQueries", ::AWS::TimestreamQuery::ListScheduledQueriesRequest, ::AWS::TimestreamQuery::ListScheduledQueriesResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # List all tags on a Timestream query resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::TimestreamQuery::ListTagsForResourceRequest, ::AWS::TimestreamQuery::ListTagsForResourceResponse,
      errors: [InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # A synchronous operation that allows you to submit a query with
    # parameters to be stored by Timestream for later running. Timestream
    # only supports using this operation with `ValidateOnly` set to `true`.
    json_operation prepare_query, "PrepareQuery", ::AWS::TimestreamQuery::PrepareQueryRequest, ::AWS::TimestreamQuery::PrepareQueryResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true, response_contains_sensitive: true}

    # `Query` is a synchronous operation that enables you to run a query
    # against your Amazon Timestream data.
    #
    # If you enabled `QueryInsights`, this API also returns insights and
    # metrics related to the query that you executed. `QueryInsights` helps
    # with performance tuning of your query. For more information about
    # `QueryInsights`, see [Using query insights to optimize queries in
    # Amazon
    # Timestream](https://docs.aws.amazon.com/timestream/latest/developerguide/using-query-insights.html).
    #
    # **Note:**
    #
    # The maximum number of `Query` API requests you're allowed to make with
    # `QueryInsights` enabled is 1 query per second (QPS). If you exceed
    # this query rate, it might result in throttling.
    #
    # `Query` will time out after 60 seconds. You must update the default
    # timeout in the SDK to support a timeout of 60 seconds. See the [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.run-query.html)
    # for details.
    #
    # Your query request will fail in the following cases:
    #
    # - If you submit a `Query` request with the same client token outside
    #   of the 5-minute idempotency window.
    # - If you submit a `Query` request with the same client token, but
    #   change other parameters, within the 5-minute idempotency window.
    # - If the size of the row (including the query metadata) exceeds 1 MB,
    #   then the query will fail with the following error message: `Query
    #   aborted as max page response size has been exceeded by the output
    #   result row`
    # - If the IAM principal of the query initiator and the result reader
    #   are not the same and/or the query initiator and the result reader do
    #   not have the same query string in the query requests, the query will
    #   fail with an `Invalid pagination token` error.
    json_operation query, "Query", ::AWS::TimestreamQuery::QueryRequest, ::AWS::TimestreamQuery::QueryResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidEndpointException, QueryExecutionException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true},
      idempotency_token: true

    # Associate a set of tags with a Timestream resource. You can then
    # activate these user-defined tags so that they appear on the Billing
    # and Cost Management console for cost allocation tracking.
    json_operation tag_resource, "TagResource", ::AWS::TimestreamQuery::TagResourceRequest, ::AWS::TimestreamQuery::TagResourceResponse,
      errors: [InvalidEndpointException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Removes the association of tags from a Timestream query resource.
    json_operation untag_resource, "UntagResource", ::AWS::TimestreamQuery::UntagResourceRequest, ::AWS::TimestreamQuery::UntagResourceResponse,
      errors: [InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Transitions your account to use TCUs for query pricing and modifies
    # the maximum query compute units that you've configured. If you reduce
    # the value of `MaxQueryTCU` to a desired configuration, the new value
    # can take up to 24 hours to be effective.
    #
    # **Note:**
    #
    # After you've transitioned your account to use TCUs for query pricing,
    # you can't transition to using bytes scanned for query pricing.
    json_operation update_account_settings, "UpdateAccountSettings", ::AWS::TimestreamQuery::UpdateAccountSettingsRequest, ::AWS::TimestreamQuery::UpdateAccountSettingsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Update a scheduled query.
    json_operation update_scheduled_query, "UpdateScheduledQuery", ::AWS::TimestreamQuery::UpdateScheduledQueryRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    def list_scheduled_queries_pages(input : ListScheduledQueriesRequest) : ::Iterator(ListScheduledQueriesResponse)
      Paginators::ListScheduledQueries.new(self, input)
    end

    define_kwargs_overload(:list_scheduled_queries_pages, ListScheduledQueriesRequest, ::Iterator(ListScheduledQueriesResponse))

    def list_scheduled_queries_each_item(input : ListScheduledQueriesRequest) : ::Iterator(ScheduledQuery)
      list_scheduled_queries_pages(input).flat_map do |page|
        page.scheduled_queries || ::Array(ScheduledQuery?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scheduled_queries_each_item, ListScheduledQueriesRequest, ::Iterator(ScheduledQuery))

    def list_tags_for_resource_pages(input : ListTagsForResourceRequest) : ::Iterator(ListTagsForResourceResponse)
      Paginators::ListTagsForResource.new(self, input)
    end

    define_kwargs_overload(:list_tags_for_resource_pages, ListTagsForResourceRequest, ::Iterator(ListTagsForResourceResponse))

    def list_tags_for_resource_each_item(input : ListTagsForResourceRequest) : ::Iterator(Tag)
      list_tags_for_resource_pages(input).flat_map do |page|
        page.tags || ::Array(Tag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tags_for_resource_each_item, ListTagsForResourceRequest, ::Iterator(Tag))

    def query_pages(input : QueryRequest) : ::Iterator(QueryResponse)
      Paginators::Query.new(self, input)
    end

    define_kwargs_overload(:query_pages, QueryRequest, ::Iterator(QueryResponse))

    def query_each_item(input : QueryRequest) : ::Iterator(Row)
      query_pages(input).flat_map do |page|
        page.rows || ::Array(Row?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:query_each_item, QueryRequest, ::Iterator(Row))
    OPERATIONS = {
      {name: :cancel_query, input: CancelQueryRequest, output: CancelQueryResponse, kind: :request},
      {name: :create_scheduled_query, input: CreateScheduledQueryRequest, output: CreateScheduledQueryResponse, kind: :request},
      {name: :delete_scheduled_query, input: DeleteScheduledQueryRequest, output: Nil, kind: :request},
      {name: :describe_account_settings, input: DescribeAccountSettingsRequest, output: DescribeAccountSettingsResponse, kind: :request},
      {name: :describe_endpoints, input: DescribeEndpointsRequest, output: DescribeEndpointsResponse, kind: :request},
      {name: :describe_scheduled_query, input: DescribeScheduledQueryRequest, output: DescribeScheduledQueryResponse, kind: :request},
      {name: :execute_scheduled_query, input: ExecuteScheduledQueryRequest, output: Nil, kind: :request},
      {name: :list_scheduled_queries, input: ListScheduledQueriesRequest, output: ListScheduledQueriesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :prepare_query, input: PrepareQueryRequest, output: PrepareQueryResponse, kind: :request},
      {name: :query, input: QueryRequest, output: QueryResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_account_settings, input: UpdateAccountSettingsRequest, output: UpdateAccountSettingsResponse, kind: :request},
      {name: :update_scheduled_query, input: UpdateScheduledQueryRequest, output: Nil, kind: :request},
    }
  end
end
