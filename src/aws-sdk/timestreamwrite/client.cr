require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"
require "../core/middleware/endpoint_discovery"

module AWS::TimestreamWrite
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
          endpoints = response.endpoints || ::Array(::AWS::TimestreamWrite::Endpoint).new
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
      super("Timestream_20181101", "ingest.timestream", "1.0", config, signing_name: "timestream", service_middlewares: [build_endpoint_discovery_middleware(config)] of AWS::Middleware::Base, sdk_id: "Timestream Write")
    end

    # Creates a new Timestream batch load task. A batch load task processes
    # data from a CSV source in an S3 location and writes to a Timestream
    # table. A mapping from source to target is defined in a batch load
    # task. Errors and events are written to a report at an S3 location. For
    # the report, if the KMS key is not specified, the report will be
    # encrypted with an S3 managed key when `SSE_S3` is the option.
    # Otherwise an error is thrown. For more information, see [Amazon Web
    # Services managed
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-cmk).
    # [Service quotas
    # apply](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html).
    # For details, see [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.create-batch-load.html).
    json_operation create_batch_load_task, "CreateBatchLoadTask", ::AWS::TimestreamWrite::CreateBatchLoadTaskRequest, ::AWS::TimestreamWrite::CreateBatchLoadTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true},
      idempotency_token: true

    # Creates a new Timestream database. If the KMS key is not specified,
    # the database will be encrypted with a Timestream managed KMS key
    # located in your account. For more information, see [Amazon Web
    # Services managed
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-cmk).
    # [Service quotas
    # apply](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html).
    # For details, see [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.create-db.html).
    json_operation create_database, "CreateDatabase", ::AWS::TimestreamWrite::CreateDatabaseRequest, ::AWS::TimestreamWrite::CreateDatabaseResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidEndpointException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Adds a new table to an existing database in your account. In an Amazon
    # Web Services account, table names must be at least unique within each
    # Region if they are in the same database. You might have identical
    # table names in the same Region if the tables are in separate
    # databases. While creating the table, you must specify the table name,
    # database name, and the retention properties. [Service quotas
    # apply](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html).
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.create-table.html)
    # for details.
    json_operation create_table, "CreateTable", ::AWS::TimestreamWrite::CreateTableRequest, ::AWS::TimestreamWrite::CreateTableResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Deletes a given Timestream database. *This is an irreversible
    # operation. After a database is deleted, the time-series data from its
    # tables cannot be recovered.*
    #
    # **Note:**
    #
    # All tables in the database must be deleted first, or a
    # ValidationException error will be thrown.
    #
    # Due to the nature of distributed retries, the operation can return
    # either success or a ResourceNotFoundException. Clients should consider
    # them equivalent.
    #
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.delete-db.html)
    # for details.
    json_operation delete_database, "DeleteDatabase", ::AWS::TimestreamWrite::DeleteDatabaseRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Deletes a given Timestream table. This is an irreversible operation.
    # After a Timestream database table is deleted, the time-series data
    # stored in the table cannot be recovered.
    #
    # **Note:**
    #
    # Due to the nature of distributed retries, the operation can return
    # either success or a ResourceNotFoundException. Clients should consider
    # them equivalent.
    #
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.delete-table.html)
    # for details.
    json_operation delete_table, "DeleteTable", ::AWS::TimestreamWrite::DeleteTableRequest, nil, return_type: Nil,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Returns information about the batch load task, including
    # configurations, mappings, progress, and other details. [Service quotas
    # apply](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html).
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.describe-batch-load.html)
    # for details.
    json_operation describe_batch_load_task, "DescribeBatchLoadTask", ::AWS::TimestreamWrite::DescribeBatchLoadTaskRequest, ::AWS::TimestreamWrite::DescribeBatchLoadTaskResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Returns information about the database, including the database name,
    # time that the database was created, and the total number of tables
    # found within the database. [Service quotas
    # apply](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html).
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.describe-db.html)
    # for details.
    json_operation describe_database, "DescribeDatabase", ::AWS::TimestreamWrite::DescribeDatabaseRequest, ::AWS::TimestreamWrite::DescribeDatabaseResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Returns a list of available endpoints to make Timestream API calls
    # against. This API operation is available through both the Write and
    # Query APIs.
    #
    # Because the Timestream SDKs are designed to transparently work with
    # the service’s architecture, including the management and mapping of
    # the service endpoints, *we don't recommend that you use this API
    # operation unless*:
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
    json_operation describe_endpoints, "DescribeEndpoints", ::AWS::TimestreamWrite::DescribeEndpointsRequest, ::AWS::TimestreamWrite::DescribeEndpointsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Returns information about the table, including the table name,
    # database name, retention duration of the memory store and the magnetic
    # store. [Service quotas
    # apply](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html).
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.describe-table.html)
    # for details.
    json_operation describe_table, "DescribeTable", ::AWS::TimestreamWrite::DescribeTableRequest, ::AWS::TimestreamWrite::DescribeTableResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Provides a list of batch load tasks, along with the name, status, when
    # the task is resumable until, and other details. See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.list-batch-load-tasks.html)
    # for details.
    json_operation list_batch_load_tasks, "ListBatchLoadTasks", ::AWS::TimestreamWrite::ListBatchLoadTasksRequest, ::AWS::TimestreamWrite::ListBatchLoadTasksResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Returns a list of your Timestream databases. [Service quotas
    # apply](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html).
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.list-db.html)
    # for details.
    json_operation list_databases, "ListDatabases", ::AWS::TimestreamWrite::ListDatabasesRequest, ::AWS::TimestreamWrite::ListDatabasesResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Provides a list of tables, along with the name, status, and retention
    # properties of each table. See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.list-table.html)
    # for details.
    json_operation list_tables, "ListTables", ::AWS::TimestreamWrite::ListTablesRequest, ::AWS::TimestreamWrite::ListTablesResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Lists all tags on a Timestream resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::TimestreamWrite::ListTagsForResourceRequest, ::AWS::TimestreamWrite::ListTagsForResourceResponse,
      errors: [InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    json_operation resume_batch_load_task, "ResumeBatchLoadTask", ::AWS::TimestreamWrite::ResumeBatchLoadTaskRequest, ::AWS::TimestreamWrite::ResumeBatchLoadTaskResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Associates a set of tags with a Timestream resource. You can then
    # activate these user-defined tags so that they appear on the Billing
    # and Cost Management console for cost allocation tracking.
    json_operation tag_resource, "TagResource", ::AWS::TimestreamWrite::TagResourceRequest, ::AWS::TimestreamWrite::TagResourceResponse,
      errors: [InvalidEndpointException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Removes the association of tags from a Timestream resource.
    json_operation untag_resource, "UntagResource", ::AWS::TimestreamWrite::UntagResourceRequest, ::AWS::TimestreamWrite::UntagResourceResponse,
      errors: [InvalidEndpointException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Modifies the KMS key for an existing database. While updating the
    # database, you must specify the database name and the identifier of the
    # new KMS key to be used (`KmsKeyId`). If there are any concurrent
    # `UpdateDatabase` requests, first writer wins.
    #
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.update-db.html)
    # for details.
    json_operation update_database, "UpdateDatabase", ::AWS::TimestreamWrite::UpdateDatabaseRequest, ::AWS::TimestreamWrite::UpdateDatabaseResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Modifies the retention duration of the memory store and magnetic store
    # for your Timestream table. Note that the change in retention duration
    # takes effect immediately. For example, if the retention period of the
    # memory store was initially set to 2 hours and then changed to 24
    # hours, the memory store will be capable of holding 24 hours of data,
    # but will be populated with 24 hours of data 22 hours after this change
    # was made. Timestream does not retrieve data from the magnetic store to
    # populate the memory store.
    #
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.update-table.html)
    # for details.
    json_operation update_table, "UpdateTable", ::AWS::TimestreamWrite::UpdateTableRequest, ::AWS::TimestreamWrite::UpdateTableResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    # Enables you to write your time-series data into Timestream. You can
    # specify a single data point or a batch of data points to be inserted
    # into the system. Timestream offers you a flexible schema that auto
    # detects the column names and data types for your Timestream tables
    # based on the dimension names and data types of the data points you
    # specify when invoking writes into the database.
    #
    # Timestream supports eventual consistency read semantics. This means
    # that when you query data immediately after writing a batch of data
    # into Timestream, the query results might not reflect the results of a
    # recently completed write operation. The results may also include some
    # stale data. If you repeat the query request after a short time, the
    # results should return the latest data. [Service quotas
    # apply](https://docs.aws.amazon.com/timestream/latest/developerguide/ts-limits.html).
    #
    # See [code
    # sample](https://docs.aws.amazon.com/timestream/latest/developerguide/code-samples.write.html)
    # for details.
    #
    # **Upserts**
    #
    # You can use the `Version` parameter in a `WriteRecords` request to
    # update data points. Timestream tracks a version number with each
    # record. `Version` defaults to `1` when it's not specified for the
    # record in the request. Timestream updates an existing record’s
    # measure value along with its `Version` when it receives a write
    # request with a higher `Version` number for that record. When it
    # receives an update request where the measure value is the same as that
    # of the existing record, Timestream still updates `Version`, if it is
    # greater than the existing value of `Version`. You can update a data
    # point as many times as desired, as long as the value of `Version`
    # continuously increases.
    #
    # For example, suppose you write a new record without indicating
    # `Version` in the request. Timestream stores this record, and set
    # `Version` to `1`. Now, suppose you try to update this record with a
    # `WriteRecords` request of the same record with a different measure
    # value but, like before, do not provide `Version`. In this case,
    # Timestream will reject this update with a `RejectedRecordsException`
    # since the updated record’s version is not greater than the existing
    # value of Version.
    #
    # However, if you were to resend the update request with `Version` set
    # to `2`, Timestream would then succeed in updating the record’s
    # value, and the `Version` would be set to `2`. Next, suppose you sent a
    # `WriteRecords` request with this same record and an identical measure
    # value, but with `Version` set to `3`. In this case, Timestream would
    # only update `Version` to `3`. Any further updates would need to send a
    # version number greater than `3`, or the update requests would receive
    # a `RejectedRecordsException`.
    json_operation write_records, "WriteRecords", ::AWS::TimestreamWrite::WriteRecordsRequest, ::AWS::TimestreamWrite::WriteRecordsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidEndpointException, RejectedRecordsException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {endpoint_discovery_modeled: true, endpoint_discovery_required: true}

    def list_batch_load_tasks_pages(input : ListBatchLoadTasksRequest) : ::Iterator(ListBatchLoadTasksResponse)
      Paginators::ListBatchLoadTasks.new(self, input)
    end

    define_kwargs_overload(:list_batch_load_tasks_pages, ListBatchLoadTasksRequest, ::Iterator(ListBatchLoadTasksResponse))

    def list_batch_load_tasks_each_item(input : ListBatchLoadTasksRequest) : ::Iterator(BatchLoadTask)
      list_batch_load_tasks_pages(input).flat_map do |page|
        page.batch_load_tasks || ::Array(BatchLoadTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_batch_load_tasks_each_item, ListBatchLoadTasksRequest, ::Iterator(BatchLoadTask))

    def list_databases_pages(input : ListDatabasesRequest) : ::Iterator(ListDatabasesResponse)
      Paginators::ListDatabases.new(self, input)
    end

    define_kwargs_overload(:list_databases_pages, ListDatabasesRequest, ::Iterator(ListDatabasesResponse))

    def list_databases_each_item(input : ListDatabasesRequest) : ::Iterator(Database)
      list_databases_pages(input).flat_map do |page|
        page.databases || ::Array(Database?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_databases_each_item, ListDatabasesRequest, ::Iterator(Database))

    def list_tables_pages(input : ListTablesRequest) : ::Iterator(ListTablesResponse)
      Paginators::ListTables.new(self, input)
    end

    define_kwargs_overload(:list_tables_pages, ListTablesRequest, ::Iterator(ListTablesResponse))

    def list_tables_each_item(input : ListTablesRequest) : ::Iterator(Table)
      list_tables_pages(input).flat_map do |page|
        page.tables || ::Array(Table?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tables_each_item, ListTablesRequest, ::Iterator(Table))
    OPERATIONS = {
      {name: :create_batch_load_task, input: CreateBatchLoadTaskRequest, output: CreateBatchLoadTaskResponse, kind: :request},
      {name: :create_database, input: CreateDatabaseRequest, output: CreateDatabaseResponse, kind: :request},
      {name: :create_table, input: CreateTableRequest, output: CreateTableResponse, kind: :request},
      {name: :delete_database, input: DeleteDatabaseRequest, output: Nil, kind: :request},
      {name: :delete_table, input: DeleteTableRequest, output: Nil, kind: :request},
      {name: :describe_batch_load_task, input: DescribeBatchLoadTaskRequest, output: DescribeBatchLoadTaskResponse, kind: :request},
      {name: :describe_database, input: DescribeDatabaseRequest, output: DescribeDatabaseResponse, kind: :request},
      {name: :describe_endpoints, input: DescribeEndpointsRequest, output: DescribeEndpointsResponse, kind: :request},
      {name: :describe_table, input: DescribeTableRequest, output: DescribeTableResponse, kind: :request},
      {name: :list_batch_load_tasks, input: ListBatchLoadTasksRequest, output: ListBatchLoadTasksResponse, kind: :request},
      {name: :list_databases, input: ListDatabasesRequest, output: ListDatabasesResponse, kind: :request},
      {name: :list_tables, input: ListTablesRequest, output: ListTablesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :resume_batch_load_task, input: ResumeBatchLoadTaskRequest, output: ResumeBatchLoadTaskResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_database, input: UpdateDatabaseRequest, output: UpdateDatabaseResponse, kind: :request},
      {name: :update_table, input: UpdateTableRequest, output: UpdateTableResponse, kind: :request},
      {name: :write_records, input: WriteRecordsRequest, output: WriteRecordsResponse, kind: :request},
    }
  end
end
