require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"
require "../core/middleware/endpoint_discovery"
require "../core/middleware/dynamodb_response_crc32"

module AWS::DynamoDB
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
          endpoints = response.endpoints || ::Array(::AWS::DynamoDB::Endpoint).new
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
      super("DynamoDB_20120810", "dynamodb", "1.0", config, service_middlewares: [build_endpoint_discovery_middleware(config)] of AWS::Middleware::Base, sdk_id: "DynamoDB", retried_service_middlewares: [AWS::DynamoDbResponseCrc32Middleware.new] of AWS::Middleware::Base)
    end

    private RETRYABLE_ERRORS_BATCHWRITEITEM = ::Set(::String){"ReplicatedWriteConflictException"}
    private RETRYABLE_ERRORS_DELETEITEM     = ::Set(::String){"ReplicatedWriteConflictException"}
    private RETRYABLE_ERRORS_PUTITEM        = ::Set(::String){"ReplicatedWriteConflictException"}
    private RETRYABLE_ERRORS_UPDATEITEM     = ::Set(::String){"ReplicatedWriteConflictException"}
    # This operation allows you to perform batch reads or writes on data
    # stored in DynamoDB, using PartiQL. Each read statement in a
    # `BatchExecuteStatement` must specify an equality condition on all key
    # attributes. This enforces that each `SELECT` statement in a batch
    # returns at most a single item. For more information, see [Running
    # batch operations with PartiQL for
    # DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/ql-reference.multiplestatements.batching.html).
    #
    # **Note:**
    #
    # The entire batch must consist of either read statements or write
    # statements, you cannot mix both in one batch.
    #
    # **Important:**
    #
    # A HTTP 200 response does not mean that all statements in the
    # BatchExecuteStatement succeeded. Error details for individual
    # statements can be found under the
    # [Error](https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_BatchStatementResponse.html#DDB-Type-BatchStatementResponse-Error)
    # field of the `BatchStatementResponse` for each statement.
    json_operation batch_execute_statement, "BatchExecuteStatement", ::AWS::DynamoDB::BatchExecuteStatementRequest, ::AWS::DynamoDB::BatchExecuteStatementResponse,
      errors: [InternalServerError, RequestLimitExceeded, ThrottlingException]

    # The `BatchGetItem` operation returns the attributes of one or more
    # items from one or more tables. You identify requested items by primary
    # key.
    #
    # A single operation can retrieve up to 16 MB of data, which can contain
    # as many as 100 items. `BatchGetItem` returns a partial result if the
    # response size limit is exceeded, the table's provisioned throughput is
    # exceeded, more than 1MB per partition is requested, or an internal
    # processing failure occurs. If a partial result is returned, the
    # operation returns a value for `UnprocessedKeys`. You can use this
    # value to retry the operation starting with the next item to get.
    #
    # **Important:**
    #
    # If you request more than 100 items, `BatchGetItem` returns a
    # `ValidationException` with the message "Too many items requested for
    # the BatchGetItem call."
    #
    # For example, if you ask to retrieve 100 items, but each individual
    # item is 300 KB in size, the system returns 52 items (so as not to
    # exceed the 16 MB limit). It also returns an appropriate
    # `UnprocessedKeys` value so you can get the next page of results. If
    # desired, your application can include its own logic to assemble the
    # pages of results into one dataset.
    #
    # If *none* of the items can be processed due to insufficient
    # provisioned throughput on all of the tables in the request, then
    # `BatchGetItem` returns a `ProvisionedThroughputExceededException`. If
    # *at least one* of the items is successfully processed, then
    # `BatchGetItem` completes successfully, while returning the keys of the
    # unread items in `UnprocessedKeys`.
    #
    # **Important:**
    #
    # If DynamoDB returns any unprocessed items, you should retry the batch
    # operation on those items. However, *we strongly recommend that you use
    # an exponential backoff algorithm*. If you retry the batch operation
    # immediately, the underlying read or write requests can still fail due
    # to throttling on the individual tables. If you delay the batch
    # operation using exponential backoff, the individual requests in the
    # batch are much more likely to succeed.
    #
    # For more information, see [Batch Operations and Error
    # Handling](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/ErrorHandling.html#BatchOperations)
    # in the *Amazon DynamoDB Developer Guide*.
    #
    # By default, `BatchGetItem` performs eventually consistent reads on
    # every table in the request. If you want strongly consistent reads
    # instead, you can set `ConsistentRead` to `true` for any or all tables.
    #
    # In order to minimize response latency, `BatchGetItem` may retrieve
    # items in parallel.
    #
    # When designing your application, keep in mind that DynamoDB does not
    # return items in any particular order. To help parse the response by
    # item, include the primary key values for the items in your request in
    # the `ProjectionExpression` parameter.
    #
    # If a requested item does not exist, it is not returned in the result.
    # Requests for nonexistent items consume the minimum read capacity units
    # according to the type of read. For more information, see [Working with
    # Tables](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/WorkingWithTables.html#CapacityUnitCalculations)
    # in the *Amazon DynamoDB Developer Guide*.
    #
    # **Note:**
    #
    # `BatchGetItem` will result in a `ValidationException` if the same key
    # is specified multiple times.
    json_operation batch_get_item, "BatchGetItem", ::AWS::DynamoDB::BatchGetItemRequest, ::AWS::DynamoDB::BatchGetItemResponse,
      errors: [InternalServerError, InvalidEndpointException, ProvisionedThroughputExceededException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: (__ep = ::AWS::DynamoDB::Client::EndpointParams.new; __ep.copy_with(resource_arn_list: __ep.resource_arn_list || input.try(&.request_items).try(&.keys)))

    # The `BatchWriteItem` operation puts or deletes multiple items in one
    # or more tables. A single call to `BatchWriteItem` can transmit up to
    # 16MB of data over the network, consisting of up to 25 item put or
    # delete operations. While individual items can be up to 400 KB once
    # stored, it's important to note that an item's representation might be
    # greater than 400KB while being sent in DynamoDB's JSON format for the
    # API call. For more details on this distinction, see [Naming Rules and
    # Data
    # Types](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.NamingRulesDataTypes.html).
    #
    # **Note:**
    #
    # `BatchWriteItem` cannot update items. If you perform a
    # `BatchWriteItem` operation on an existing item, that item's values
    # will be overwritten by the operation and it will appear like it was
    # updated. To update items, we recommend you use the `UpdateItem`
    # action.
    #
    # The individual `PutItem` and `DeleteItem` operations specified in
    # `BatchWriteItem` are atomic; however `BatchWriteItem` as a whole is
    # not. If any requested operations fail because the table's provisioned
    # throughput is exceeded or an internal processing failure occurs, the
    # failed operations are returned in the `UnprocessedItems` response
    # parameter. You can investigate and optionally resend the requests.
    # Typically, you would call `BatchWriteItem` in a loop. Each iteration
    # would check for unprocessed items and submit a new `BatchWriteItem`
    # request with those unprocessed items until all items have been
    # processed.
    #
    # If `BatchWriteItem` cannot process any items due to throttling (for
    # example, insufficient provisioned throughput on the tables in the
    # request, or partition-level or account-level limits), it returns a
    # `ProvisionedThroughputExceededException` or a `ThrottlingException`.
    # Both indicate that the request was throttled; check the
    # `ThrottlingReason` field in the returned exception for details.
    #
    # **Important:**
    #
    # If DynamoDB returns any unprocessed items, you should retry the batch
    # operation on those items. However, *we strongly recommend that you use
    # an exponential backoff algorithm*. If you retry the batch operation
    # immediately, the underlying read or write requests can still fail due
    # to throttling on the individual tables. If you delay the batch
    # operation using exponential backoff, the individual requests in the
    # batch are much more likely to succeed.
    #
    # For more information, see [Batch Operations and Error
    # Handling](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/ErrorHandling.html#Programming.Errors.BatchOperations)
    # in the *Amazon DynamoDB Developer Guide*.
    #
    # With `BatchWriteItem`, you can efficiently write or delete large
    # amounts of data, such as from Amazon EMR, or copy data from another
    # database into DynamoDB. In order to improve performance with these
    # large-scale operations, `BatchWriteItem` does not behave in the same
    # way as individual `PutItem` and `DeleteItem` calls would. For example,
    # you cannot specify conditions on individual put and delete requests,
    # and `BatchWriteItem` does not return deleted items in the response.
    #
    # If you use a programming language that supports concurrency, you can
    # use threads to write items in parallel. Your application must include
    # the necessary logic to manage the threads. With languages that don't
    # support threading, you must update or delete the specified items one
    # at a time. In both situations, `BatchWriteItem` performs the specified
    # put and delete operations in parallel, giving you the power of the
    # thread pool approach without having to introduce complexity into your
    # application.
    #
    # Parallel processing reduces latency, but each specified put and delete
    # request consumes the same number of write capacity units whether it is
    # processed in parallel or not. Delete operations on nonexistent items
    # consume one write capacity unit.
    #
    # If one or more of the following is true, DynamoDB rejects the entire
    # batch write operation:
    #
    # - One or more tables specified in the `BatchWriteItem` request does
    #   not exist.
    # - Primary key attributes specified on an item in the request do not
    #   match those in the corresponding table's primary key schema.
    # - You try to perform multiple operations on the same item in the same
    #   `BatchWriteItem` request. For example, you cannot put and delete the
    #   same item in the same `BatchWriteItem` request.
    # - Your request contains at least two items with identical hash and
    #   range keys (which essentially is two put operations).
    # - There are more than 25 requests in the batch.
    # - Any individual item in a batch exceeds 400 KB.
    # - The total request size exceeds 16 MB.
    # - Any individual items with keys exceeding the key length limits. For
    #   a partition key, the limit is 2048 bytes and for a sort key, the
    #   limit is 1024 bytes.
    json_operation batch_write_item, "BatchWriteItem", ::AWS::DynamoDB::BatchWriteItemRequest, ::AWS::DynamoDB::BatchWriteItemResponse,
      errors: [InternalServerError, InvalidEndpointException, ItemCollectionSizeLimitExceededException, ProvisionedThroughputExceededException, ReplicatedWriteConflictException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException],
      traits: {endpoint_discovery_modeled: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHWRITEITEM},
      endpoint_params: (__ep = ::AWS::DynamoDB::Client::EndpointParams.new; __ep.copy_with(resource_arn_list: __ep.resource_arn_list || input.try(&.request_items).try(&.keys)))

    # Cancels an in-progress bulk operation asynchronously. Cancellation
    # doesn't remove items that the operation has already written. Use
    # `DescribeBulkOperation` to monitor the operation until it reaches a
    # terminal status.
    json_operation cancel_bulk_operation, "CancelBulkOperation", ::AWS::DynamoDB::CancelBulkOperationRequest, ::AWS::DynamoDB::CancelBulkOperationResponse,
      errors: [InvalidEndpointException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Creates a backup for an existing table.
    #
    # Each time you create an on-demand backup, the entire table data is
    # backed up. There is no limit to the number of on-demand backups that
    # can be taken.
    #
    # When you create an on-demand backup, a time marker of the request is
    # cataloged, and the backup is created asynchronously, by applying all
    # changes until the time of the request to the last full table snapshot.
    # Backup requests are processed instantaneously and become available for
    # restore within minutes.
    #
    # You can call `CreateBackup` at a maximum rate of 50 times per second.
    #
    # All backups in DynamoDB work without consuming any provisioned
    # throughput on the table.
    #
    # If you submit a backup request on 2018-12-14 at 14:25:00, the backup
    # is guaranteed to contain all data committed to the table up to
    # 14:24:00, and data committed after 14:26:00 will not be. The backup
    # might contain data modifications made between 14:24:00 and 14:26:00.
    # On-demand backup does not support causal consistency.
    #
    # Along with data, the following are also included on the backups:
    #
    # - Global secondary indexes (GSIs)
    # - Local secondary indexes (LSIs)
    # - Streams
    # - Provisioned read and write capacity
    json_operation create_backup, "CreateBackup", ::AWS::DynamoDB::CreateBackupRequest, ::AWS::DynamoDB::CreateBackupResponse,
      errors: [BackupInUseException, ContinuousBackupsUnavailableException, InternalServerError, InvalidEndpointException, LimitExceededException, TableInUseException, TableNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Creates a global table from an existing table. A global table creates
    # a replication relationship between two or more DynamoDB tables with
    # the same table name in the provided Regions.
    #
    # **Important:**
    #
    # This documentation is for version 2017.11.29 (Legacy) of global
    # tables, which should be avoided for new global tables. Customers
    # should use [Global Tables version 2019.11.21
    # (Current)](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html)
    # when possible, because it provides greater flexibility, higher
    # efficiency, and consumes less write capacity than 2017.11.29 (Legacy).
    #
    # To determine which version you're using, see [Determining the global
    # table version you are
    # using](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html).
    # To update existing global tables from version 2017.11.29 (Legacy) to
    # version 2019.11.21 (Current), see [Upgrading global
    # tables](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html).
    #
    # If you want to add a new replica table to a global table, each of the
    # following conditions must be true:
    #
    # - The table must have the same primary key as all of the other
    #   replicas.
    # - The table must have the same name as all of the other replicas.
    # - The table must have DynamoDB Streams enabled, with the stream
    #   containing both the new and the old images of the item.
    # - None of the replica tables in the global table can contain any data.
    #
    # If global secondary indexes are specified, then the following
    # conditions must also be met:
    #
    # - The global secondary indexes must have the same name.
    # - The global secondary indexes must have the same hash key and sort
    #   key (if present).
    #
    # If local secondary indexes are specified, then the following
    # conditions must also be met:
    #
    # - The local secondary indexes must have the same name.
    # - The local secondary indexes must have the same hash key and sort key
    #   (if present).
    #
    # **Important:**
    #
    # Write capacity settings should be set consistently across your replica
    # tables and secondary indexes. DynamoDB strongly recommends enabling
    # auto scaling to manage the write capacity settings for all of your
    # global tables replicas and indexes.
    #
    # If you prefer to manage write capacity settings manually, you should
    # provision equal replicated write capacity units to your replica
    # tables. You should also provision equal replicated write capacity
    # units to matching secondary indexes across your global table.
    json_operation create_global_table, "CreateGlobalTable", ::AWS::DynamoDB::CreateGlobalTableRequest, ::AWS::DynamoDB::CreateGlobalTableResponse,
      errors: [GlobalTableAlreadyExistsException, InternalServerError, InvalidEndpointException, LimitExceededException, TableNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # The `CreateTable` operation adds a new table to your account. In an
    # Amazon Web Services account, table names must be unique within each
    # Region. That is, you can have two tables with same name if you create
    # the tables in different Regions.
    #
    # `CreateTable` is an asynchronous operation. Upon receiving a
    # `CreateTable` request, DynamoDB immediately returns a response with a
    # `TableStatus` of `CREATING`. After the table is created, DynamoDB sets
    # the `TableStatus` to `ACTIVE`. You can perform read and write
    # operations only on an `ACTIVE` table.
    #
    # You can optionally define secondary indexes on the new table, as part
    # of the `CreateTable` operation. If you want to create multiple tables
    # with secondary indexes on them, you must create the tables
    # sequentially. Only one table with secondary indexes can be in the
    # `CREATING` state at any given time.
    #
    # You can use the `DescribeTable` action to check the table status.
    json_operation create_table, "CreateTable", ::AWS::DynamoDB::CreateTableRequest, ::AWS::DynamoDB::CreateTableResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Deletes an existing backup of a table.
    #
    # You can call `DeleteBackup` at a maximum rate of 10 times per second.
    json_operation delete_backup, "DeleteBackup", ::AWS::DynamoDB::DeleteBackupRequest, ::AWS::DynamoDB::DeleteBackupResponse,
      errors: [BackupInUseException, BackupNotFoundException, InternalServerError, InvalidEndpointException, LimitExceededException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Deletes a single item in a table by primary key. You can perform a
    # conditional delete operation that deletes the item if it exists, or if
    # it has an expected attribute value.
    #
    # In addition to deleting an item, you can also return the item's
    # attribute values in the same operation, using the `ReturnValues`
    # parameter.
    #
    # Unless you specify conditions, the `DeleteItem` is an idempotent
    # operation; running it multiple times on the same item or attribute
    # does *not* result in an error response.
    #
    # Conditional deletes are useful for deleting items only if specific
    # conditions are met. If those conditions are met, DynamoDB performs the
    # delete. Otherwise, the item is not deleted.
    json_operation delete_item, "DeleteItem", ::AWS::DynamoDB::DeleteItemRequest, ::AWS::DynamoDB::DeleteItemResponse,
      errors: [ConditionalCheckFailedException, InternalServerError, InvalidEndpointException, ItemCollectionSizeLimitExceededException, ProvisionedThroughputExceededException, ReplicatedWriteConflictException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException, TransactionConflictException],
      traits: {endpoint_discovery_modeled: true, retryable_error_codes: RETRYABLE_ERRORS_DELETEITEM},
      endpoint_params: input.context_params

    # Deletes the resource-based policy attached to the resource, which can
    # be a table or stream.
    #
    # `DeleteResourcePolicy` is an idempotent operation; running it multiple
    # times on the same resource *doesn't* result in an error response,
    # unless you specify an `ExpectedRevisionId`, which will then return a
    # `PolicyNotFoundException`.
    #
    # **Important:**
    #
    # To make sure that you don't inadvertently lock yourself out of your
    # own resources, the root principal in your Amazon Web Services account
    # can perform `DeleteResourcePolicy` requests, even if your
    # resource-based policy explicitly denies the root principal's access.
    #
    # **Note:**
    #
    # `DeleteResourcePolicy` is an asynchronous operation. If you issue a
    # `GetResourcePolicy` request immediately after running the
    # `DeleteResourcePolicy` request, DynamoDB might still return the
    # deleted policy. This is because the policy for your resource might not
    # have been deleted yet. Wait for a few seconds, and then try the
    # `GetResourcePolicy` request again.
    json_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::DynamoDB::DeleteResourcePolicyRequest, ::AWS::DynamoDB::DeleteResourcePolicyResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, PolicyNotFoundException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # The `DeleteTable` operation deletes a table and all of its items.
    # After a `DeleteTable` request, the specified table is in the
    # `DELETING` state until DynamoDB completes the deletion. If the table
    # is in the `ACTIVE` state, you can delete it. If a table is in
    # `CREATING` or `UPDATING` states, then DynamoDB returns a
    # `ResourceInUseException`. If the specified table does not exist,
    # DynamoDB returns a `ResourceNotFoundException`. If table is already in
    # the `DELETING` state, no error is returned.
    #
    # **Note:**
    #
    # DynamoDB might continue to accept data read and write operations, such
    # as `GetItem` and `PutItem`, on a table in the `DELETING` state until
    # the table deletion is complete. For the full list of table states, see
    # [TableStatus](https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_TableDescription.html#DDB-Type-TableDescription-TableStatus).
    #
    # When you delete a table, any indexes on that table are also deleted.
    #
    # If you have DynamoDB Streams enabled on the table, then the
    # corresponding stream on that table goes into the `DISABLED` state, and
    # the stream is automatically deleted after 24 hours.
    #
    # Use the `DescribeTable` action to check the status of the table.
    json_operation delete_table, "DeleteTable", ::AWS::DynamoDB::DeleteTableRequest, ::AWS::DynamoDB::DeleteTableResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Describes an existing backup of a table.
    #
    # You can call `DescribeBackup` at a maximum rate of 10 times per
    # second.
    json_operation describe_backup, "DescribeBackup", ::AWS::DynamoDB::DescribeBackupRequest, ::AWS::DynamoDB::DescribeBackupResponse,
      errors: [BackupNotFoundException, InternalServerError, InvalidEndpointException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Describes the specified bulk operation.
    json_operation describe_bulk_operation, "DescribeBulkOperation", ::AWS::DynamoDB::DescribeBulkOperationRequest, ::AWS::DynamoDB::DescribeBulkOperationResponse,
      errors: [InvalidEndpointException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Checks the status of continuous backups and point in time recovery on
    # the specified table. Continuous backups are `ENABLED` on all tables at
    # table creation. If point in time recovery is enabled,
    # `PointInTimeRecoveryStatus` will be set to ENABLED.
    #
    # After continuous backups and point in time recovery are enabled, you
    # can restore to any point in time within `EarliestRestorableDateTime`
    # and `LatestRestorableDateTime`.
    #
    # `LatestRestorableDateTime` is typically 5 minutes before the current
    # time. You can restore your table to any point in time in the last 35
    # days. You can set the recovery period to any value between 1 and 35
    # days.
    #
    # You can call `DescribeContinuousBackups` at a maximum rate of 10 times
    # per second.
    json_operation describe_continuous_backups, "DescribeContinuousBackups", ::AWS::DynamoDB::DescribeContinuousBackupsRequest, ::AWS::DynamoDB::DescribeContinuousBackupsResponse,
      errors: [InternalServerError, InvalidEndpointException, TableNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Returns information about contributor insights for a given table or
    # global secondary index.
    json_operation describe_contributor_insights, "DescribeContributorInsights", ::AWS::DynamoDB::DescribeContributorInsightsRequest, ::AWS::DynamoDB::DescribeContributorInsightsResponse,
      errors: [InternalServerError, ResourceNotFoundException],
      endpoint_params: input.context_params

    # Returns the regional endpoint information. For more information on
    # policy permissions, please see [Internetwork traffic
    # privacy](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/inter-network-traffic-privacy.html#inter-network-traffic-DescribeEndpoints).
    json_operation describe_endpoints, "DescribeEndpoints", ::AWS::DynamoDB::DescribeEndpointsRequest, ::AWS::DynamoDB::DescribeEndpointsResponse

    # Describes an existing table export.
    json_operation describe_export, "DescribeExport", ::AWS::DynamoDB::DescribeExportRequest, ::AWS::DynamoDB::DescribeExportResponse,
      errors: [ExportNotFoundException, InternalServerError, LimitExceededException],
      endpoint_params: input.context_params

    # Returns information about the specified global table.
    #
    # **Important:**
    #
    # This documentation is for version 2017.11.29 (Legacy) of global
    # tables, which should be avoided for new global tables. Customers
    # should use [Global Tables version 2019.11.21
    # (Current)](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html)
    # when possible, because it provides greater flexibility, higher
    # efficiency, and consumes less write capacity than 2017.11.29 (Legacy).
    #
    # To determine which version you're using, see [Determining the global
    # table version you are
    # using](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html).
    # To update existing global tables from version 2017.11.29 (Legacy) to
    # version 2019.11.21 (Current), see [Upgrading global
    # tables](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html).
    json_operation describe_global_table, "DescribeGlobalTable", ::AWS::DynamoDB::DescribeGlobalTableRequest, ::AWS::DynamoDB::DescribeGlobalTableResponse,
      errors: [GlobalTableNotFoundException, InternalServerError, InvalidEndpointException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Describes Region-specific settings for a global table.
    #
    # **Important:**
    #
    # This documentation is for version 2017.11.29 (Legacy) of global
    # tables, which should be avoided for new global tables. Customers
    # should use [Global Tables version 2019.11.21
    # (Current)](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html)
    # when possible, because it provides greater flexibility, higher
    # efficiency, and consumes less write capacity than 2017.11.29 (Legacy).
    #
    # To determine which version you're using, see [Determining the global
    # table version you are
    # using](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html).
    # To update existing global tables from version 2017.11.29 (Legacy) to
    # version 2019.11.21 (Current), see [Upgrading global
    # tables](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html).
    json_operation describe_global_table_settings, "DescribeGlobalTableSettings", ::AWS::DynamoDB::DescribeGlobalTableSettingsRequest, ::AWS::DynamoDB::DescribeGlobalTableSettingsResponse,
      errors: [GlobalTableNotFoundException, InternalServerError, InvalidEndpointException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Represents the properties of the import.
    json_operation describe_import, "DescribeImport", ::AWS::DynamoDB::DescribeImportRequest, ::AWS::DynamoDB::DescribeImportResponse,
      errors: [ImportNotFoundException],
      endpoint_params: input.context_params

    # Returns information about the status of Kinesis streaming.
    json_operation describe_kinesis_streaming_destination, "DescribeKinesisStreamingDestination", ::AWS::DynamoDB::DescribeKinesisStreamingDestinationRequest, ::AWS::DynamoDB::DescribeKinesisStreamingDestinationResponse,
      errors: [InternalServerError, InvalidEndpointException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Returns the current provisioned-capacity quotas for your Amazon Web
    # Services account in a Region, both for the Region as a whole and for
    # any one DynamoDB table that you create there.
    #
    # When you establish an Amazon Web Services account, the account has
    # initial quotas on the maximum read capacity units and write capacity
    # units that you can provision across all of your DynamoDB tables in a
    # given Region. Also, there are per-table quotas that apply when you
    # create a table there. For more information, see [Service, Account, and
    # Table
    # Quotas](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Limits.html)
    # page in the *Amazon DynamoDB Developer Guide*.
    #
    # Although you can increase these quotas by filing a case at [Amazon Web
    # Services Support
    # Center](https://console.aws.amazon.com/support/home#/), obtaining the
    # increase is not instantaneous. The `DescribeLimits` action lets you
    # write code to compare the capacity you are currently using to those
    # quotas imposed by your account so that you have enough time to apply
    # for an increase before you hit a quota.
    #
    # For example, you could use one of the Amazon Web Services SDKs to do
    # the following:
    #
    # - Call `DescribeLimits` for a particular Region to obtain your current
    #   account quotas on provisioned capacity there.
    # - Create a variable to hold the aggregate read capacity units
    #   provisioned for all your tables in that Region, and one to hold the
    #   aggregate write capacity units. Zero them both.
    # - Call `ListTables` to obtain a list of all your DynamoDB tables.
    # - For each table name listed by `ListTables`, do the following: - Call
    #   `DescribeTable` with the table name. - Use the data returned by
    #   `DescribeTable` to add the read capacity units and write capacity
    #   units provisioned for the table itself to your variables. - If the
    #   table has one or more global secondary indexes (GSIs), loop over
    #   these GSIs and add their provisioned capacity values to your
    #   variables as well.
    # - Report the account quotas for that Region returned by
    #   `DescribeLimits`, along with the total current provisioned capacity
    #   levels you have calculated.
    #
    # This will let you see whether you are getting close to your
    # account-level quotas.
    #
    # The per-table quotas apply only when you are creating a new table.
    # They restrict the sum of the provisioned capacity of the new table
    # itself and all its global secondary indexes.
    #
    # For existing tables and their GSIs, DynamoDB doesn't let you increase
    # provisioned capacity extremely rapidly, but the only quota that
    # applies is that the aggregate provisioned capacity over all your
    # tables and GSIs cannot exceed either of the per-account quotas.
    #
    # **Note:**
    #
    # `DescribeLimits` should only be called periodically. You can expect
    # throttling errors if you call it more than once in a minute.
    #
    # The `DescribeLimits` Request element has no content.
    json_operation describe_limits, "DescribeLimits", ::AWS::DynamoDB::DescribeLimitsRequest, ::AWS::DynamoDB::DescribeLimitsResponse,
      errors: [InternalServerError, InvalidEndpointException],
      traits: {endpoint_discovery_modeled: true}

    # Returns information about the table, including the current status of
    # the table, when it was created, the primary key schema, and any
    # indexes on the table.
    #
    # **Note:**
    #
    # If you issue a `DescribeTable` request immediately after a
    # `CreateTable` request, DynamoDB might return a
    # `ResourceNotFoundException`. This is because `DescribeTable` uses an
    # eventually consistent query, and the metadata for your table might not
    # be available at that moment. Wait for a few seconds, and then try the
    # `DescribeTable` request again.
    json_operation describe_table, "DescribeTable", ::AWS::DynamoDB::DescribeTableRequest, ::AWS::DynamoDB::DescribeTableResponse,
      errors: [InternalServerError, InvalidEndpointException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Describes auto scaling settings across replicas of the global table at
    # once.
    json_operation describe_table_replica_auto_scaling, "DescribeTableReplicaAutoScaling", ::AWS::DynamoDB::DescribeTableReplicaAutoScalingRequest, ::AWS::DynamoDB::DescribeTableReplicaAutoScalingResponse,
      errors: [InternalServerError, ResourceNotFoundException],
      endpoint_params: input.context_params

    # Gives a description of the Time to Live (TTL) status on the specified
    # table.
    json_operation describe_time_to_live, "DescribeTimeToLive", ::AWS::DynamoDB::DescribeTimeToLiveRequest, ::AWS::DynamoDB::DescribeTimeToLiveResponse,
      errors: [InternalServerError, InvalidEndpointException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Stops replication from the DynamoDB table to the Kinesis data stream.
    # This is done without deleting either of the resources.
    json_operation disable_kinesis_streaming_destination, "DisableKinesisStreamingDestination", ::AWS::DynamoDB::KinesisStreamingDestinationRequest, ::AWS::DynamoDB::KinesisStreamingDestinationResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Starts table data replication to the specified Kinesis data stream at
    # a timestamp chosen during the enable workflow. If this operation
    # doesn't return results immediately, use
    # DescribeKinesisStreamingDestination to check if streaming to the
    # Kinesis data stream is ACTIVE.
    json_operation enable_kinesis_streaming_destination, "EnableKinesisStreamingDestination", ::AWS::DynamoDB::KinesisStreamingDestinationRequest, ::AWS::DynamoDB::KinesisStreamingDestinationResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # This operation allows you to perform reads and singleton writes on
    # data stored in DynamoDB, using PartiQL.
    #
    # For PartiQL reads (`SELECT` statement), if the total number of
    # processed items exceeds the maximum dataset size limit of 1 MB, the
    # read stops and results are returned to the user as a
    # `LastEvaluatedKey` value to continue the read in a subsequent
    # operation. If the filter criteria in `WHERE` clause does not match any
    # data, the read will return an empty result set.
    #
    # A single `SELECT` statement response can return up to the maximum
    # number of items (if using the Limit parameter) or a maximum of 1 MB of
    # data (and then apply any filtering to the results using `WHERE`
    # clause). If `LastEvaluatedKey` is present in the response, you need to
    # paginate the result set. If `NextToken` is present, you need to
    # paginate the result set and include `NextToken`.
    json_operation execute_statement, "ExecuteStatement", ::AWS::DynamoDB::ExecuteStatementRequest, ::AWS::DynamoDB::ExecuteStatementResponse,
      errors: [ConditionalCheckFailedException, DuplicateItemException, InternalServerError, ItemCollectionSizeLimitExceededException, ProvisionedThroughputExceededException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException, TransactionConflictException]

    # This operation allows you to perform transactional reads or writes on
    # data stored in DynamoDB, using PartiQL.
    #
    # **Note:**
    #
    # The entire transaction must consist of either read statements or write
    # statements, you cannot mix both in one transaction. The EXISTS
    # function is an exception and can be used to check the condition of
    # specific attributes of the item in a similar manner to
    # `ConditionCheck` in the
    # [TransactWriteItems](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/transaction-apis.html#transaction-apis-txwriteitems)
    # API.
    json_operation execute_transaction, "ExecuteTransaction", ::AWS::DynamoDB::ExecuteTransactionRequest, ::AWS::DynamoDB::ExecuteTransactionResponse,
      errors: [IdempotentParameterMismatchException, InternalServerError, ProvisionedThroughputExceededException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException, TransactionCanceledException, TransactionInProgressException],
      idempotency_token: true

    # Exports table data to an S3 bucket. The table must have point in time
    # recovery enabled, and you can export data from any time within the
    # point in time recovery window.
    json_operation export_table_to_point_in_time, "ExportTableToPointInTime", ::AWS::DynamoDB::ExportTableToPointInTimeRequest, ::AWS::DynamoDB::ExportTableToPointInTimeResponse,
      errors: [ExportConflictException, InternalServerError, InvalidExportTimeException, LimitExceededException, PointInTimeRecoveryUnavailableException, TableNotFoundException],
      endpoint_params: input.context_params,
      idempotency_token: true

    # The `GetItem` operation returns a set of attributes for the item with
    # the given primary key. If there is no matching item, `GetItem` does
    # not return any data and there will be no `Item` element in the
    # response.
    #
    # `GetItem` provides an eventually consistent read by default. If your
    # application requires a strongly consistent read, set `ConsistentRead`
    # to `true`. Although a strongly consistent read might take more time
    # than an eventually consistent read, it always returns the last updated
    # value.
    json_operation get_item, "GetItem", ::AWS::DynamoDB::GetItemRequest, ::AWS::DynamoDB::GetItemResponse,
      errors: [InternalServerError, InvalidEndpointException, ProvisionedThroughputExceededException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Returns the resource-based policy document attached to the resource,
    # which can be a table or stream, in JSON format.
    #
    # `GetResourcePolicy` follows an [eventually
    # consistent](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.ReadConsistency.html)
    # model. The following list describes the outcomes when you issue the
    # `GetResourcePolicy` request immediately after issuing another request:
    #
    # - If you issue a `GetResourcePolicy` request immediately after a
    #   `PutResourcePolicy` request, DynamoDB might return a
    #   `PolicyNotFoundException`.
    # - If you issue a `GetResourcePolicy`request immediately after a
    #   `DeleteResourcePolicy` request, DynamoDB might return the policy
    #   that was present before the deletion request.
    # - If you issue a `GetResourcePolicy` request immediately after a
    #   `CreateTable` request, which includes a resource-based policy,
    #   DynamoDB might return a `ResourceNotFoundException` or a
    #   `PolicyNotFoundException`.
    #
    # Because `GetResourcePolicy` uses an *eventually consistent* query, the
    # metadata for your policy or table might not be available at that
    # moment. Wait for a few seconds, and then retry the `GetResourcePolicy`
    # request.
    #
    # After a `GetResourcePolicy` request returns a policy created using the
    # `PutResourcePolicy` request, the policy will be applied in the
    # authorization of requests to the resource. Because this process is
    # eventually consistent, it will take some time to apply the policy to
    # all requests to a resource. Policies that you attach while creating a
    # table using the `CreateTable` request will always be applied to all
    # requests for that table.
    json_operation get_resource_policy, "GetResourcePolicy", ::AWS::DynamoDB::GetResourcePolicyRequest, ::AWS::DynamoDB::GetResourcePolicyResponse,
      errors: [InternalServerError, InvalidEndpointException, PolicyNotFoundException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Imports table data from an S3 bucket.
    json_operation import_table, "ImportTable", ::AWS::DynamoDB::ImportTableRequest, ::AWS::DynamoDB::ImportTableResponse,
      errors: [ImportConflictException, LimitExceededException, ResourceInUseException],
      endpoint_params: (__ep = ::AWS::DynamoDB::Client::EndpointParams.new; __ep.copy_with(resource_arn: __ep.resource_arn || input.try(&.table_creation_parameters).try(&.table_name))),
      idempotency_token: true

    # List DynamoDB backups that are associated with an Amazon Web Services
    # account and weren't made with Amazon Web Services Backup. To list
    # these backups for a given table, specify `TableName`. `ListBackups`
    # returns a paginated list of results with at most 1 MB worth of items
    # in a page. You can also specify a maximum number of entries to be
    # returned in a page.
    #
    # In the request, start time is inclusive, but end time is exclusive.
    # Note that these boundaries are for the time at which the original
    # backup was requested.
    #
    # You can call `ListBackups` a maximum of five times per second.
    #
    # If you want to retrieve the complete list of backups made with Amazon
    # Web Services Backup, use the [Amazon Web Services Backup list
    # API.](https://docs.aws.amazon.com/aws-backup/latest/devguide/API_ListBackupJobs.html)
    json_operation list_backups, "ListBackups", ::AWS::DynamoDB::ListBackupsRequest, ::AWS::DynamoDB::ListBackupsResponse,
      errors: [InternalServerError, InvalidEndpointException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Lists bulk operations that started within the past 90 days for the
    # current Amazon Web Services account and Amazon Web Services Region,
    # with the most recent operations first. Results are paginated. Use the
    # `NextToken` parameter to retrieve additional results.
    json_operation list_bulk_operations, "ListBulkOperations", ::AWS::DynamoDB::ListBulkOperationsRequest, ::AWS::DynamoDB::ListBulkOperationsResponse,
      errors: [InvalidEndpointException],
      traits: {endpoint_discovery_modeled: true}

    # Returns a list of ContributorInsightsSummary for a table and all its
    # global secondary indexes.
    json_operation list_contributor_insights, "ListContributorInsights", ::AWS::DynamoDB::ListContributorInsightsRequest, ::AWS::DynamoDB::ListContributorInsightsResponse,
      errors: [InternalServerError, ResourceNotFoundException],
      endpoint_params: input.context_params

    # Lists completed exports within the past 90 days, in reverse
    # alphanumeric order of `ExportArn`.
    json_operation list_exports, "ListExports", ::AWS::DynamoDB::ListExportsRequest, ::AWS::DynamoDB::ListExportsResponse,
      errors: [InternalServerError, LimitExceededException],
      endpoint_params: input.context_params

    # Lists all global tables that have a replica in the specified Region.
    #
    # **Important:**
    #
    # This documentation is for version 2017.11.29 (Legacy) of global
    # tables, which should be avoided for new global tables. Customers
    # should use [Global Tables version 2019.11.21
    # (Current)](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html)
    # when possible, because it provides greater flexibility, higher
    # efficiency, and consumes less write capacity than 2017.11.29 (Legacy).
    #
    # To determine which version you're using, see [Determining the global
    # table version you are
    # using](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html).
    # To update existing global tables from version 2017.11.29 (Legacy) to
    # version 2019.11.21 (Current), see [Upgrading global
    # tables](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html).
    json_operation list_global_tables, "ListGlobalTables", ::AWS::DynamoDB::ListGlobalTablesRequest, ::AWS::DynamoDB::ListGlobalTablesResponse,
      errors: [InternalServerError, InvalidEndpointException],
      traits: {endpoint_discovery_modeled: true}

    # Lists completed imports within the past 90 days.
    json_operation list_imports, "ListImports", ::AWS::DynamoDB::ListImportsRequest, ::AWS::DynamoDB::ListImportsResponse,
      errors: [LimitExceededException],
      endpoint_params: input.context_params

    # Returns an array of table names associated with the current account
    # and endpoint. The output from `ListTables` is paginated, with each
    # page returning a maximum of 100 table names.
    json_operation list_tables, "ListTables", ::AWS::DynamoDB::ListTablesRequest, ::AWS::DynamoDB::ListTablesResponse,
      errors: [InternalServerError, InvalidEndpointException],
      traits: {endpoint_discovery_modeled: true}

    # List all tags on an Amazon DynamoDB resource. You can call
    # ListTagsOfResource up to 10 times per second, per account.
    #
    # For an overview on tagging DynamoDB resources, see [Tagging for
    # DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Tagging.html)
    # in the *Amazon DynamoDB Developer Guide*.
    json_operation list_tags_of_resource, "ListTagsOfResource", ::AWS::DynamoDB::ListTagsOfResourceRequest, ::AWS::DynamoDB::ListTagsOfResourceResponse,
      errors: [InternalServerError, InvalidEndpointException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Creates a new item, or replaces an old item with a new item. If an
    # item that has the same primary key as the new item already exists in
    # the specified table, the new item completely replaces the existing
    # item. You can perform a conditional put operation (add a new item if
    # one with the specified primary key doesn't exist), or replace an
    # existing item if it has certain attribute values. You can return the
    # item's attribute values in the same operation, using the
    # `ReturnValues` parameter.
    #
    # When you add an item, the primary key attributes are the only required
    # attributes.
    #
    # Empty String and Binary attribute values are allowed. Attribute values
    # of type String and Binary must have a length greater than zero if the
    # attribute is used as a key attribute for a table or index. Set type
    # attributes cannot be empty.
    #
    # Invalid Requests with empty values will be rejected with a
    # `ValidationException` exception.
    #
    # **Note:**
    #
    # To prevent a new item from replacing an existing item, use a
    # conditional expression that contains the `attribute_not_exists`
    # function with the name of the attribute being used as the partition
    # key for the table. Since every record must contain that attribute, the
    # `attribute_not_exists` function will only succeed if no matching item
    # exists.
    #
    # **Note:**
    #
    # To determine whether `PutItem` overwrote an existing item, use
    # `ReturnValues` set to `ALL_OLD`. If the response includes the
    # `Attributes` element, an existing item was overwritten.
    #
    # For more information about `PutItem`, see [Working with
    # Items](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/WorkingWithItems.html)
    # in the *Amazon DynamoDB Developer Guide*.
    json_operation put_item, "PutItem", ::AWS::DynamoDB::PutItemRequest, ::AWS::DynamoDB::PutItemResponse,
      errors: [ConditionalCheckFailedException, InternalServerError, InvalidEndpointException, ItemCollectionSizeLimitExceededException, ProvisionedThroughputExceededException, ReplicatedWriteConflictException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException, TransactionConflictException],
      traits: {endpoint_discovery_modeled: true, retryable_error_codes: RETRYABLE_ERRORS_PUTITEM},
      endpoint_params: input.context_params

    # Attaches a resource-based policy document to the resource, which can
    # be a table or stream. When you attach a resource-based policy using
    # this API, the policy application is [eventually
    # consistent](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.ReadConsistency.html).
    #
    # `PutResourcePolicy` is an idempotent operation; running it multiple
    # times on the same resource using the same policy document will return
    # the same revision ID. If you specify an `ExpectedRevisionId` that
    # doesn't match the current policy's `RevisionId`, the
    # `PolicyNotFoundException` will be returned.
    #
    # **Note:**
    #
    # `PutResourcePolicy` is an asynchronous operation. If you issue a
    # `GetResourcePolicy` request immediately after a `PutResourcePolicy`
    # request, DynamoDB might return your previous policy, if there was one,
    # or return the `PolicyNotFoundException`. This is because
    # `GetResourcePolicy` uses an eventually consistent query, and the
    # metadata for your policy or table might not be available at that
    # moment. Wait for a few seconds, and then try the `GetResourcePolicy`
    # request again.
    json_operation put_resource_policy, "PutResourcePolicy", ::AWS::DynamoDB::PutResourcePolicyRequest, ::AWS::DynamoDB::PutResourcePolicyResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, PolicyNotFoundException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # You must provide the name of the partition key attribute and a single
    # value for that attribute. `Query` returns all items with that
    # partition key value. Optionally, you can provide a sort key attribute
    # and use a comparison operator to refine the search results.
    #
    # Use the `KeyConditionExpression` parameter to provide a specific value
    # for the partition key. The `Query` operation will return all of the
    # items from the table or index with that partition key value. You can
    # optionally narrow the scope of the `Query` operation by specifying a
    # sort key value and a comparison operator in `KeyConditionExpression`.
    # To further refine the `Query` results, you can optionally provide a
    # `FilterExpression`. A `FilterExpression` determines which items within
    # the results should be returned to you. All of the other results are
    # discarded.
    #
    # A `Query` operation always returns a result set. If no matching items
    # are found, the result set will be empty. Queries that do not return
    # results consume the minimum number of read capacity units for that
    # type of read operation.
    #
    # **Note:**
    #
    # DynamoDB calculates the number of read capacity units consumed based
    # on item size, not on the amount of data that is returned to an
    # application. The number of capacity units consumed will be the same
    # whether you request all of the attributes (the default behavior) or
    # just some of them (using a projection expression). The number will
    # also be the same whether or not you use a `FilterExpression`.
    #
    # `Query` results are always sorted by the sort key value. If the data
    # type of the sort key is Number, the results are returned in numeric
    # order; otherwise, the results are returned in order of UTF-8 bytes. By
    # default, the sort order is ascending. To reverse the order, set the
    # `ScanIndexForward` parameter to false.
    #
    # A single `Query` operation will read up to the maximum number of items
    # set (if using the `Limit` parameter) or a maximum of 1 MB of data and
    # then apply any filtering to the results using `FilterExpression`. If
    # `LastEvaluatedKey` is present in the response, you will need to
    # paginate the result set. For more information, see [Paginating the
    # Results](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Query.html#Query.Pagination)
    # in the *Amazon DynamoDB Developer Guide*.
    #
    # `FilterExpression` is applied after a `Query` finishes, but before the
    # results are returned. A `FilterExpression` cannot contain partition
    # key or sort key attributes. You need to specify those attributes in
    # the `KeyConditionExpression`.
    #
    # **Note:**
    #
    # A `Query` operation can return an empty result set and a
    # `LastEvaluatedKey` if all the items read for the page of results are
    # filtered out.
    #
    # You can query a table, a local secondary index, or a global secondary
    # index. For a query on a table or on a local secondary index, you can
    # set the `ConsistentRead` parameter to `true` and obtain a strongly
    # consistent result. Global secondary indexes support eventually
    # consistent reads only, so do not specify `ConsistentRead` when
    # querying a global secondary index.
    json_operation query, "Query", ::AWS::DynamoDB::QueryRequest, ::AWS::DynamoDB::QueryResponse,
      errors: [InternalServerError, InvalidEndpointException, ProvisionedThroughputExceededException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Creates a new table from an existing backup. Any number of users can
    # execute up to 50 concurrent restores (any type of restore) in a given
    # account.
    #
    # You can call `RestoreTableFromBackup` at a maximum rate of 10 times
    # per second.
    #
    # You must manually set up the following on the restored table:
    #
    # - Auto scaling policies
    # - IAM policies
    # - Amazon CloudWatch metrics and alarms
    # - Tags
    # - Stream settings
    # - Time to Live (TTL) settings
    json_operation restore_table_from_backup, "RestoreTableFromBackup", ::AWS::DynamoDB::RestoreTableFromBackupRequest, ::AWS::DynamoDB::RestoreTableFromBackupResponse,
      errors: [BackupInUseException, BackupNotFoundException, InternalServerError, InvalidEndpointException, LimitExceededException, TableAlreadyExistsException, TableInUseException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Restores the specified table to the specified point in time within
    # `EarliestRestorableDateTime` and `LatestRestorableDateTime`. You can
    # restore your table to any point in time in the last 35 days. You can
    # set the recovery period to any value between 1 and 35 days. Any number
    # of users can execute up to 50 concurrent restores (any type of
    # restore) in a given account.
    #
    # When you restore using point in time recovery, DynamoDB restores your
    # table data to the state based on the selected date and time
    # (day:hour:minute:second) to a new table.
    #
    # Along with data, the following are also included on the new restored
    # table using point in time recovery:
    #
    # - Global secondary indexes (GSIs)
    # - Local secondary indexes (LSIs)
    # - Provisioned read and write capacity
    # - Encryption settings All these settings come from the current
    #   settings of the source table at the time of restore.
    #
    # You must manually set up the following on the restored table:
    #
    # - Auto scaling policies
    # - IAM policies
    # - Amazon CloudWatch metrics and alarms
    # - Tags
    # - Stream settings
    # - Time to Live (TTL) settings
    # - Point in time recovery settings
    json_operation restore_table_to_point_in_time, "RestoreTableToPointInTime", ::AWS::DynamoDB::RestoreTableToPointInTimeRequest, ::AWS::DynamoDB::RestoreTableToPointInTimeResponse,
      errors: [InternalServerError, InvalidEndpointException, InvalidRestoreTimeException, LimitExceededException, PointInTimeRecoveryUnavailableException, TableAlreadyExistsException, TableInUseException, TableNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # The `Scan` operation returns one or more items and item attributes by
    # accessing every item in a table or a secondary index. To have DynamoDB
    # return fewer items, you can provide a `FilterExpression` operation.
    #
    # If the total size of scanned items exceeds the maximum dataset size
    # limit of 1 MB, the scan completes and results are returned to the
    # user. The `LastEvaluatedKey` value is also returned and the requestor
    # can use the `LastEvaluatedKey` to continue the scan in a subsequent
    # operation. Each scan response also includes number of items that were
    # scanned (ScannedCount) as part of the request. If using a
    # `FilterExpression`, a scan result can result in no items meeting the
    # criteria and the `Count` will result in zero. If you did not use a
    # `FilterExpression` in the scan request, then `Count` is the same as
    # `ScannedCount`.
    #
    # **Note:**
    #
    # `Count` and `ScannedCount` only return the count of items specific to
    # a single scan request and, unless the table is less than 1MB, do not
    # represent the total number of items in the table.
    #
    # A single `Scan` operation first reads up to the maximum number of
    # items set (if using the `Limit` parameter) or a maximum of 1 MB of
    # data and then applies any filtering to the results if a
    # `FilterExpression` is provided. If `LastEvaluatedKey` is present in
    # the response, pagination is required to complete the full table scan.
    # For more information, see [Paginating the
    # Results](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Scan.html#Scan.Pagination)
    # in the *Amazon DynamoDB Developer Guide*.
    #
    # `Scan` operations proceed sequentially; however, for faster
    # performance on a large table or secondary index, applications can
    # request a parallel `Scan` operation by providing the `Segment` and
    # `TotalSegments` parameters. For more information, see [Parallel
    # Scan](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Scan.html#Scan.ParallelScan)
    # in the *Amazon DynamoDB Developer Guide*.
    #
    # By default, a `Scan` uses eventually consistent reads when accessing
    # the items in a table. Therefore, the results from an eventually
    # consistent `Scan` may not include the latest item changes at the time
    # the scan iterates through each item in the table. If you require a
    # strongly consistent read of each item as the scan iterates through the
    # items in the table, you can set the `ConsistentRead` parameter to
    # true. Strong consistency only relates to the consistency of the read
    # at the item level.
    #
    # **Note:**
    #
    # DynamoDB does not provide snapshot isolation for a scan operation when
    # the `ConsistentRead` parameter is set to true. Thus, a DynamoDB scan
    # operation does not guarantee that all reads in a scan see a consistent
    # snapshot of the table when the scan operation was requested.
    json_operation scan, "Scan", ::AWS::DynamoDB::ScanRequest, ::AWS::DynamoDB::ScanResponse,
      errors: [InternalServerError, InvalidEndpointException, ProvisionedThroughputExceededException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Performs a vector similarity search on a vector index associated with
    # an Amazon DynamoDB table, and returns the most similar items sorted by
    # similarity score based on the distance function configured for the
    # index.
    #
    # Score interpretation depends on the distance function:
    #
    # - `COSINE` - Returns the items with the *k smallest* scores. Scores
    #   range from 0 (identical) to 2 (opposite). Lower scores indicate
    #   higher similarity.
    # - `EUCLIDEAN` - Returns the items with the *k smallest* scores. Scores
    #   represent the Euclidean distance between vectors. Lower scores
    #   indicate higher similarity.
    # - `DOT_PRODUCT` - Returns the items with the *k highest* scores.
    #   Higher scores indicate higher similarity.
    json_operation search_vectors, "SearchVectors", ::AWS::DynamoDB::SearchVectorsRequest, ::AWS::DynamoDB::SearchVectorsResponse,
      errors: [InternalServerError, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException],
      endpoint_params: input.context_params,
      static_endpoint_params: ::AWS::DynamoDB::Client::EndpointParams.new(is_search_operation: true)

    # Starts an asynchronous bulk operation that reads items from Amazon S3
    # and writes them to an existing DynamoDB table, so you can efficiently
    # load or migrate large datasets.
    json_operation start_bulk_put_items, "StartBulkPutItems", ::AWS::DynamoDB::StartBulkPutItemsRequest, ::AWS::DynamoDB::StartBulkPutItemsResponse,
      errors: [IdempotentParameterMismatchException, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params,
      idempotency_token: true

    # Associate a set of tags with an Amazon DynamoDB resource. You can then
    # activate these user-defined tags so that they appear on the Billing
    # and Cost Management console for cost allocation tracking. You can call
    # TagResource up to five times per second, per account.
    #
    # - `TagResource` is an asynchronous operation. If you issue a
    #   ListTagsOfResource request immediately after a `TagResource`
    #   request, DynamoDB might return your previous tag set, if there was
    #   one, or an empty tag set. This is because `ListTagsOfResource` uses
    #   an eventually consistent query, and the metadata for your tags or
    #   table might not be available at that moment. Wait for a few seconds,
    #   and then try the `ListTagsOfResource` request again.
    # - The application or removal of tags using `TagResource` and
    #   `UntagResource` APIs is eventually consistent. `ListTagsOfResource`
    #   API will only reflect the changes after a few seconds.
    #
    # For an overview on tagging DynamoDB resources, see [Tagging for
    # DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Tagging.html)
    # in the *Amazon DynamoDB Developer Guide*.
    json_operation tag_resource, "TagResource", ::AWS::DynamoDB::TagResourceRequest, nil, return_type: Nil,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # `TransactGetItems` is a synchronous operation that atomically
    # retrieves multiple items from one or more tables (but not from
    # indexes) in a single account and Region. A `TransactGetItems` call can
    # contain up to 100 `TransactGetItem` objects, each of which contains a
    # `Get` structure that specifies an item to retrieve from a table in the
    # account and Region. A call to `TransactGetItems` cannot retrieve items
    # from tables in more than one Amazon Web Services account or Region.
    # The aggregate size of the items in the transaction cannot exceed 4 MB.
    #
    # DynamoDB rejects the entire `TransactGetItems` request if any of the
    # following is true:
    #
    # - A conflicting operation is in the process of updating an item to be
    #   read.
    # - There is insufficient provisioned capacity for the transaction to be
    #   completed.
    # - There is a user error, such as an invalid data format.
    # - The aggregate size of the items in the transaction exceeded 4 MB.
    json_operation transact_get_items, "TransactGetItems", ::AWS::DynamoDB::TransactGetItemsRequest, ::AWS::DynamoDB::TransactGetItemsResponse,
      errors: [InternalServerError, InvalidEndpointException, ProvisionedThroughputExceededException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException, TransactionCanceledException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: (__ep = ::AWS::DynamoDB::Client::EndpointParams.new; __ep.copy_with(resource_arn_list: __ep.resource_arn_list || input.try(&.transact_items).try(&.map { |__el| __el.try(&.get) }).try(&.map { |__el| __el.try(&.table_name) }).try(&.compact)))

    # `TransactWriteItems` is a synchronous write operation that groups up
    # to 100 action requests. These actions can target items in different
    # tables, but not in different Amazon Web Services accounts or Regions,
    # and no two actions can target the same item. For example, you cannot
    # both `ConditionCheck` and `Update` the same item. The aggregate size
    # of the items in the transaction cannot exceed 4 MB.
    #
    # The actions are completed atomically so that either all of them
    # succeed, or all of them fail. They are defined by the following
    # objects:
    #
    # - `Put` — Initiates a `PutItem` operation to write a new item. This
    #   structure specifies the primary key of the item to be written, the
    #   name of the table to write it in, an optional condition expression
    #   that must be satisfied for the write to succeed, a list of the
    #   item's attributes, and a field indicating whether to retrieve the
    #   item's attributes if the condition is not met.
    # - `Update` — Initiates an `UpdateItem` operation to update an
    #   existing item. This structure specifies the primary key of the item
    #   to be updated, the name of the table where it resides, an optional
    #   condition expression that must be satisfied for the update to
    #   succeed, an expression that defines one or more attributes to be
    #   updated, and a field indicating whether to retrieve the item's
    #   attributes if the condition is not met.
    # - `Delete` — Initiates a `DeleteItem` operation to delete an
    #   existing item. This structure specifies the primary key of the item
    #   to be deleted, the name of the table where it resides, an optional
    #   condition expression that must be satisfied for the deletion to
    #   succeed, and a field indicating whether to retrieve the item's
    #   attributes if the condition is not met.
    # - `ConditionCheck` — Applies a condition to an item that is not
    #   being modified by the transaction. This structure specifies the
    #   primary key of the item to be checked, the name of the table where
    #   it resides, a condition expression that must be satisfied for the
    #   transaction to succeed, and a field indicating whether to retrieve
    #   the item's attributes if the condition is not met.
    #
    # DynamoDB rejects the entire `TransactWriteItems` request if any of the
    # following is true:
    #
    # - A condition in one of the condition expressions is not met.
    # - An ongoing operation is in the process of updating the same item.
    # - There is insufficient provisioned capacity for the transaction to be
    #   completed.
    # - An item size becomes too large (bigger than 400 KB), a local
    #   secondary index (LSI) becomes too large, or a similar validation
    #   error occurs because of changes made by the transaction.
    # - The aggregate size of the items in the transaction exceeds 4 MB.
    # - There is a user error, such as an invalid data format.
    json_operation transact_write_items, "TransactWriteItems", ::AWS::DynamoDB::TransactWriteItemsRequest, ::AWS::DynamoDB::TransactWriteItemsResponse,
      errors: [IdempotentParameterMismatchException, InternalServerError, InvalidEndpointException, ProvisionedThroughputExceededException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException, TransactionCanceledException, TransactionInProgressException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: (__ep = ::AWS::DynamoDB::Client::EndpointParams.new; __ep.copy_with(resource_arn_list: __ep.resource_arn_list || input.try(&.transact_items).try(&.flat_map { |__el| [__el.try(&.condition_check).try(&.table_name), __el.try(&.put).try(&.table_name), __el.try(&.delete).try(&.table_name), __el.try(&.update).try(&.table_name)] }.compact))),
      idempotency_token: true

    # Removes the association of tags from an Amazon DynamoDB resource. You
    # can call `UntagResource` up to five times per second, per account.
    #
    # - `UntagResource` is an asynchronous operation. If you issue a
    #   ListTagsOfResource request immediately after an `UntagResource`
    #   request, DynamoDB might return your previous tag set, if there was
    #   one, or an empty tag set. This is because `ListTagsOfResource` uses
    #   an eventually consistent query, and the metadata for your tags or
    #   table might not be available at that moment. Wait for a few seconds,
    #   and then try the `ListTagsOfResource` request again.
    # - The application or removal of tags using `TagResource` and
    #   `UntagResource` APIs is eventually consistent. `ListTagsOfResource`
    #   API will only reflect the changes after a few seconds.
    #
    # For an overview on tagging DynamoDB resources, see [Tagging for
    # DynamoDB](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/Tagging.html)
    # in the *Amazon DynamoDB Developer Guide*.
    json_operation untag_resource, "UntagResource", ::AWS::DynamoDB::UntagResourceRequest, nil, return_type: Nil,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # `UpdateContinuousBackups` enables or disables point in time recovery
    # for the specified table. A successful `UpdateContinuousBackups` call
    # returns the current `ContinuousBackupsDescription`. Continuous backups
    # are `ENABLED` on all tables at table creation. If point in time
    # recovery is enabled, `PointInTimeRecoveryStatus` will be set to
    # ENABLED.
    #
    # Once continuous backups and point in time recovery are enabled, you
    # can restore to any point in time within `EarliestRestorableDateTime`
    # and `LatestRestorableDateTime`.
    #
    # `LatestRestorableDateTime` is typically 5 minutes before the current
    # time. You can restore your table to any point in time in the last 35
    # days. You can set the `RecoveryPeriodInDays` to any value between 1
    # and 35 days.
    json_operation update_continuous_backups, "UpdateContinuousBackups", ::AWS::DynamoDB::UpdateContinuousBackupsRequest, ::AWS::DynamoDB::UpdateContinuousBackupsResponse,
      errors: [ContinuousBackupsUnavailableException, InternalServerError, InvalidEndpointException, TableNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Updates the status for contributor insights for a specific table or
    # index. CloudWatch Contributor Insights for DynamoDB graphs display the
    # partition key and (if applicable) sort key of frequently accessed
    # items and frequently throttled items in plaintext. If you require the
    # use of Amazon Web Services Key Management Service (KMS) to encrypt
    # this table’s partition key and sort key data with an Amazon Web
    # Services managed key or customer managed key, you should not enable
    # CloudWatch Contributor Insights for DynamoDB for this table.
    json_operation update_contributor_insights, "UpdateContributorInsights", ::AWS::DynamoDB::UpdateContributorInsightsRequest, ::AWS::DynamoDB::UpdateContributorInsightsResponse,
      errors: [InternalServerError, ResourceNotFoundException],
      endpoint_params: input.context_params

    # Adds or removes replicas in the specified global table. The global
    # table must already exist to be able to use this operation. Any replica
    # to be added must be empty, have the same name as the global table,
    # have the same key schema, have DynamoDB Streams enabled, and have the
    # same provisioned and maximum write capacity units.
    #
    # **Important:**
    #
    # This documentation is for version 2017.11.29 (Legacy) of global
    # tables, which should be avoided for new global tables. Customers
    # should use [Global Tables version 2019.11.21
    # (Current)](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html)
    # when possible, because it provides greater flexibility, higher
    # efficiency, and consumes less write capacity than 2017.11.29 (Legacy).
    #
    # To determine which version you're using, see [Determining the global
    # table version you are
    # using](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html).
    # To update existing global tables from version 2017.11.29 (Legacy) to
    # version 2019.11.21 (Current), see [Upgrading global
    # tables](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html).
    #
    # **Note:**
    #
    # If you are using global tables [Version
    # 2019.11.21](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html)
    # (Current) you can use
    # [UpdateTable](https://docs.aws.amazon.com/amazondynamodb/latest/APIReference/API_UpdateTable.html)
    # instead.
    #
    # Although you can use `UpdateGlobalTable` to add replicas and remove
    # replicas in a single request, for simplicity we recommend that you
    # issue separate requests for adding or removing replicas.
    #
    # If global secondary indexes are specified, then the following
    # conditions must also be met:
    #
    # - The global secondary indexes must have the same name.
    # - The global secondary indexes must have the same hash key and sort
    #   key (if present).
    # - The global secondary indexes must have the same provisioned and
    #   maximum write capacity units.
    json_operation update_global_table, "UpdateGlobalTable", ::AWS::DynamoDB::UpdateGlobalTableRequest, ::AWS::DynamoDB::UpdateGlobalTableResponse,
      errors: [GlobalTableNotFoundException, InternalServerError, InvalidEndpointException, ReplicaAlreadyExistsException, ReplicaNotFoundException, TableNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Updates settings for a global table.
    #
    # **Important:**
    #
    # This documentation is for version 2017.11.29 (Legacy) of global
    # tables, which should be avoided for new global tables. Customers
    # should use [Global Tables version 2019.11.21
    # (Current)](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/GlobalTables.html)
    # when possible, because it provides greater flexibility, higher
    # efficiency, and consumes less write capacity than 2017.11.29 (Legacy).
    #
    # To determine which version you're using, see [Determining the global
    # table version you are
    # using](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables.DetermineVersion.html).
    # To update existing global tables from version 2017.11.29 (Legacy) to
    # version 2019.11.21 (Current), see [Upgrading global
    # tables](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/V2globaltables_upgrade.html).
    json_operation update_global_table_settings, "UpdateGlobalTableSettings", ::AWS::DynamoDB::UpdateGlobalTableSettingsRequest, ::AWS::DynamoDB::UpdateGlobalTableSettingsResponse,
      errors: [GlobalTableNotFoundException, IndexNotFoundException, InternalServerError, InvalidEndpointException, LimitExceededException, ReplicaNotFoundException, ResourceInUseException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Edits an existing item's attributes, or adds a new item to the table
    # if it does not already exist. You can put, delete, or add attribute
    # values. You can also perform a conditional update on an existing item
    # (insert a new attribute name-value pair if it doesn't exist, or
    # replace an existing name-value pair if it has certain expected
    # attribute values).
    #
    # You can also return the item's attribute values in the same
    # `UpdateItem` operation using the `ReturnValues` parameter.
    json_operation update_item, "UpdateItem", ::AWS::DynamoDB::UpdateItemRequest, ::AWS::DynamoDB::UpdateItemResponse,
      errors: [ConditionalCheckFailedException, InternalServerError, InvalidEndpointException, ItemCollectionSizeLimitExceededException, ProvisionedThroughputExceededException, ReplicatedWriteConflictException, RequestLimitExceeded, ResourceNotFoundException, ThrottlingException, TransactionConflictException],
      traits: {endpoint_discovery_modeled: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEITEM},
      endpoint_params: input.context_params

    # The command to update the Kinesis stream destination.
    json_operation update_kinesis_streaming_destination, "UpdateKinesisStreamingDestination", ::AWS::DynamoDB::UpdateKinesisStreamingDestinationRequest, ::AWS::DynamoDB::UpdateKinesisStreamingDestinationResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Modifies the provisioned throughput settings, global secondary
    # indexes, DynamoDB Streams settings, or global table replica settings
    # for a given table.
    #
    # You can only perform one of the following operations at once:
    #
    # - Modify the provisioned throughput settings of the table.
    # - Remove a global secondary index from the table.
    # - Create a new global secondary index on the table. After the index
    #   begins backfilling, you can use `UpdateTable` to perform other
    #   operations.
    # - Enable or disable disassociation protection for the local global
    #   table replica.
    # - Disassociate the local global table replica and keep it as a
    #   standalone regional table. The `Disassociate` action must be the
    #   only replica update in the request. If the request includes any
    #   other update, `UpdateTable` fails with a `ValidationException` and
    #   the disassociation does not start.
    #
    # `UpdateTable` is an asynchronous operation; while it's executing, the
    # table status changes from `ACTIVE` to `UPDATING`. While it's
    # `UPDATING`, you can't issue another `UpdateTable` request. Use
    # `DescribeTable` to monitor the table's status.
    #
    # To use this operation to disassociate a local replica, you must have
    # the `dynamodb:UpdateTable` and `dynamodb:DisassociateTableReplica` IAM
    # permissions on the local replica. Send disassociation and
    # disassociation protection requests to the replica's Region using
    # credentials for the account that owns the replica. For prerequisites
    # and the procedure, see [Disassociating a global table
    # replica](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/globaltables-disassociate.html)
    # in the *Amazon DynamoDB Developer Guide*.
    #
    # To confirm successful disassociation, call `DescribeTable` in the
    # replica's Region and verify that `TableStatus` is `ACTIVE` and
    # `Replicas` is absent or empty. If `TableStatus` returns to `ACTIVE`
    # but the response still includes a `Replicas` list, the disassociation
    # did not complete. Check `ReplicaStatus` for a replication-permission
    # or encryption-access problem, resolve it, and retry.
    json_operation update_table, "UpdateTable", ::AWS::DynamoDB::UpdateTableRequest, ::AWS::DynamoDB::UpdateTableResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    # Updates auto scaling settings on your global tables at once.
    json_operation update_table_replica_auto_scaling, "UpdateTableReplicaAutoScaling", ::AWS::DynamoDB::UpdateTableReplicaAutoScalingRequest, ::AWS::DynamoDB::UpdateTableReplicaAutoScalingResponse,
      errors: [InternalServerError, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      endpoint_params: input.context_params

    # The `UpdateTimeToLive` method enables or disables Time to Live (TTL)
    # for the specified table. A successful `UpdateTimeToLive` call returns
    # the current `TimeToLiveSpecification`. It can take up to one hour for
    # the change to fully process. Any additional `UpdateTimeToLive` calls
    # for the same table during this one hour duration result in a
    # `ValidationException`.
    #
    # TTL compares the current time in epoch time format to the time stored
    # in the TTL attribute of an item. If the epoch time value stored in the
    # attribute is less than the current time, the item is marked as expired
    # and subsequently deleted.
    #
    # **Note:**
    #
    # The epoch time format is the number of seconds elapsed since 12:00:00
    # AM January 1, 1970 UTC.
    #
    # DynamoDB deletes expired items on a best-effort basis to ensure
    # availability of throughput for other data operations.
    #
    # **Important:**
    #
    # DynamoDB typically deletes expired items within two days of
    # expiration. The exact duration within which an item gets deleted after
    # expiration is specific to the nature of the workload. Items that have
    # expired and not been deleted will still show up in reads, queries, and
    # scans.
    #
    # As items are deleted, they are removed from any local secondary index
    # and global secondary index immediately in the same eventually
    # consistent way as a standard delete operation.
    #
    # For more information, see [Time To
    # Live](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/TTL.html)
    # in the Amazon DynamoDB Developer Guide.
    json_operation update_time_to_live, "UpdateTimeToLive", ::AWS::DynamoDB::UpdateTimeToLiveRequest, ::AWS::DynamoDB::UpdateTimeToLiveResponse,
      errors: [InternalServerError, InvalidEndpointException, LimitExceededException, ResourceInUseException, ResourceNotFoundException],
      traits: {endpoint_discovery_modeled: true},
      endpoint_params: input.context_params

    def list_bulk_operations_pages(input : ListBulkOperationsRequest) : ::Iterator(ListBulkOperationsResponse)
      Paginators::ListBulkOperations.new(self, input)
    end

    define_kwargs_overload(:list_bulk_operations_pages, ListBulkOperationsRequest, ::Iterator(ListBulkOperationsResponse))

    def list_bulk_operations_each_item(input : ListBulkOperationsRequest) : ::Iterator(BulkOperationSummary)
      list_bulk_operations_pages(input).flat_map do |page|
        page.bulk_operations_summary_list || ::Array(BulkOperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bulk_operations_each_item, ListBulkOperationsRequest, ::Iterator(BulkOperationSummary))

    def list_contributor_insights_pages(input : ListContributorInsightsRequest) : ::Iterator(ListContributorInsightsResponse)
      Paginators::ListContributorInsights.new(self, input)
    end

    define_kwargs_overload(:list_contributor_insights_pages, ListContributorInsightsRequest, ::Iterator(ListContributorInsightsResponse))

    def list_contributor_insights_each_item(input : ListContributorInsightsRequest) : ::Iterator(ContributorInsightsSummary)
      list_contributor_insights_pages(input).flat_map do |page|
        page.contributor_insights_summaries || ::Array(ContributorInsightsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contributor_insights_each_item, ListContributorInsightsRequest, ::Iterator(ContributorInsightsSummary))

    def list_exports_pages(input : ListExportsRequest) : ::Iterator(ListExportsResponse)
      Paginators::ListExports.new(self, input)
    end

    define_kwargs_overload(:list_exports_pages, ListExportsRequest, ::Iterator(ListExportsResponse))

    def list_exports_each_item(input : ListExportsRequest) : ::Iterator(ExportSummary)
      list_exports_pages(input).flat_map do |page|
        page.export_summaries || ::Array(ExportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exports_each_item, ListExportsRequest, ::Iterator(ExportSummary))

    def list_imports_pages(input : ListImportsRequest) : ::Iterator(ListImportsResponse)
      Paginators::ListImports.new(self, input)
    end

    define_kwargs_overload(:list_imports_pages, ListImportsRequest, ::Iterator(ListImportsResponse))

    def list_imports_each_item(input : ListImportsRequest) : ::Iterator(ImportSummary)
      list_imports_pages(input).flat_map do |page|
        page.import_summary_list || ::Array(ImportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_imports_each_item, ListImportsRequest, ::Iterator(ImportSummary))

    def list_tables_pages(input : ListTablesRequest) : ::Iterator(ListTablesResponse)
      Paginators::ListTables.new(self, input)
    end

    define_kwargs_overload(:list_tables_pages, ListTablesRequest, ::Iterator(ListTablesResponse))

    def list_tables_each_item(input : ListTablesRequest) : ::Iterator(::String)
      list_tables_pages(input).flat_map do |page|
        page.table_names || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tables_each_item, ListTablesRequest, ::Iterator(::String))

    def query_pages(input : QueryRequest) : ::Iterator(QueryResponse)
      Paginators::Query.new(self, input)
    end

    define_kwargs_overload(:query_pages, QueryRequest, ::Iterator(QueryResponse))

    def query_each_item(input : QueryRequest) : ::Iterator(::Hash(::String, AttributeValue::Type))
      query_pages(input).flat_map do |page|
        page.items || ::Array(::Hash(::String, AttributeValue::Type)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:query_each_item, QueryRequest, ::Iterator(::Hash(::String, AttributeValue::Type)))

    def scan_pages(input : ScanRequest) : ::Iterator(ScanResponse)
      Paginators::Scan.new(self, input)
    end

    define_kwargs_overload(:scan_pages, ScanRequest, ::Iterator(ScanResponse))

    def scan_each_item(input : ScanRequest) : ::Iterator(::Hash(::String, AttributeValue::Type))
      scan_pages(input).flat_map do |page|
        page.items || ::Array(::Hash(::String, AttributeValue::Type)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:scan_each_item, ScanRequest, ::Iterator(::Hash(::String, AttributeValue::Type)))

    # Wait until a bulk operation is completed.
    def wait_until_bulk_operation_completed(input : DescribeBulkOperationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeBulkOperationResponse
      AWS::Waiters.poll(
        waiter_name: "BulkOperationCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeBulkOperationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_bulk_operation(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bulk_operation_description).try(&.bulk_operation_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bulk_operation_description).try(&.bulk_operation_status).try { |__v| __v.to_s == "COMPLETED_WITH_ERRORS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bulk_operation_description).try(&.bulk_operation_status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.bulk_operation_description).try(&.bulk_operation_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(DescribeBulkOperationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_bulk_operation_completed, DescribeBulkOperationRequest, DescribeBulkOperationResponse)

    def wait_until_contributor_insights_enabled(input : DescribeContributorInsightsRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeContributorInsightsResponse
      AWS::Waiters.poll(
        waiter_name: "ContributorInsightsEnabled",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeContributorInsightsResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_contributor_insights(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.contributor_insights_status).try { |__v| __v.to_s == "ENABLED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.contributor_insights_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(DescribeContributorInsightsResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_contributor_insights_enabled, DescribeContributorInsightsRequest, DescribeContributorInsightsResponse)

    def wait_until_export_completed(input : DescribeExportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeExportResponse
      AWS::Waiters.poll(
        waiter_name: "ExportCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeExportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_export(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_description).try(&.export_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_description).try(&.export_status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(DescribeExportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_export_completed, DescribeExportRequest, DescribeExportResponse)

    def wait_until_import_completed(input : DescribeImportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeImportResponse
      AWS::Waiters.poll(
        waiter_name: "ImportCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeImportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_import(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_table_description).try(&.import_status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_table_description).try(&.import_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.import_table_description).try(&.import_status).try { |__v| __v.to_s == "CANCELLED" }))))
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
      end.as(DescribeImportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_import_completed, DescribeImportRequest, DescribeImportResponse)

    def wait_until_kinesis_streaming_destination_active(input : DescribeKinesisStreamingDestinationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeKinesisStreamingDestinationResponse
      AWS::Waiters.poll(
        waiter_name: "KinesisStreamingDestinationActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeKinesisStreamingDestinationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_kinesis_streaming_destination(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.kinesis_data_stream_destinations).try(&.map { |__el| __el.try(&.destination_status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((((((__o.try(&.kinesis_data_stream_destinations)).try(&.size)).try { |__cmp_l| (0).try { |__cmp_r| __cmp_l > __cmp_r } }) && (((__o.try(&.kinesis_data_stream_destinations).try(&.select { |__el| (((__el.try(&.destination_status).try(&.to_s) == "DISABLED")).try { |__or_l| ((__el.try(&.destination_status).try(&.to_s) == "ENABLE_FAILED")).try { |__or_r| __or_l || __or_r } }) })).try(&.size)).try { |__cmp_l| ((__o.try(&.kinesis_data_stream_destinations)).try(&.size)).try { |__cmp_r| __cmp_l == __cmp_r } })) == true))))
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
      end.as(DescribeKinesisStreamingDestinationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_kinesis_streaming_destination_active, DescribeKinesisStreamingDestinationRequest, DescribeKinesisStreamingDestinationResponse)

    def wait_until_table_exists(input : DescribeTableRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeTableResponse
      AWS::Waiters.poll(
        waiter_name: "TableExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeTableResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_table(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.table).try(&.table_status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "retry"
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
      end.as(DescribeTableResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_table_exists, DescribeTableRequest, DescribeTableResponse)

    def wait_until_table_not_exists(input : DescribeTableRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "TableNotExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeTableResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_table(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_table_not_exists, DescribeTableRequest, ::Nil)
    OPERATIONS = {
      {name: :batch_execute_statement, input: BatchExecuteStatementRequest, output: BatchExecuteStatementResponse, kind: :request},
      {name: :batch_get_item, input: BatchGetItemRequest, output: BatchGetItemResponse, kind: :request},
      {name: :batch_write_item, input: BatchWriteItemRequest, output: BatchWriteItemResponse, kind: :request},
      {name: :cancel_bulk_operation, input: CancelBulkOperationRequest, output: CancelBulkOperationResponse, kind: :request},
      {name: :create_backup, input: CreateBackupRequest, output: CreateBackupResponse, kind: :request},
      {name: :create_global_table, input: CreateGlobalTableRequest, output: CreateGlobalTableResponse, kind: :request},
      {name: :create_table, input: CreateTableRequest, output: CreateTableResponse, kind: :request},
      {name: :delete_backup, input: DeleteBackupRequest, output: DeleteBackupResponse, kind: :request},
      {name: :delete_item, input: DeleteItemRequest, output: DeleteItemResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_table, input: DeleteTableRequest, output: DeleteTableResponse, kind: :request},
      {name: :describe_backup, input: DescribeBackupRequest, output: DescribeBackupResponse, kind: :request},
      {name: :describe_bulk_operation, input: DescribeBulkOperationRequest, output: DescribeBulkOperationResponse, kind: :request},
      {name: :describe_continuous_backups, input: DescribeContinuousBackupsRequest, output: DescribeContinuousBackupsResponse, kind: :request},
      {name: :describe_contributor_insights, input: DescribeContributorInsightsRequest, output: DescribeContributorInsightsResponse, kind: :request},
      {name: :describe_endpoints, input: DescribeEndpointsRequest, output: DescribeEndpointsResponse, kind: :request},
      {name: :describe_export, input: DescribeExportRequest, output: DescribeExportResponse, kind: :request},
      {name: :describe_global_table, input: DescribeGlobalTableRequest, output: DescribeGlobalTableResponse, kind: :request},
      {name: :describe_global_table_settings, input: DescribeGlobalTableSettingsRequest, output: DescribeGlobalTableSettingsResponse, kind: :request},
      {name: :describe_import, input: DescribeImportRequest, output: DescribeImportResponse, kind: :request},
      {name: :describe_kinesis_streaming_destination, input: DescribeKinesisStreamingDestinationRequest, output: DescribeKinesisStreamingDestinationResponse, kind: :request},
      {name: :describe_limits, input: DescribeLimitsRequest, output: DescribeLimitsResponse, kind: :request},
      {name: :describe_table, input: DescribeTableRequest, output: DescribeTableResponse, kind: :request},
      {name: :describe_table_replica_auto_scaling, input: DescribeTableReplicaAutoScalingRequest, output: DescribeTableReplicaAutoScalingResponse, kind: :request},
      {name: :describe_time_to_live, input: DescribeTimeToLiveRequest, output: DescribeTimeToLiveResponse, kind: :request},
      {name: :disable_kinesis_streaming_destination, input: KinesisStreamingDestinationRequest, output: KinesisStreamingDestinationResponse, kind: :request},
      {name: :enable_kinesis_streaming_destination, input: KinesisStreamingDestinationRequest, output: KinesisStreamingDestinationResponse, kind: :request},
      {name: :execute_statement, input: ExecuteStatementRequest, output: ExecuteStatementResponse, kind: :request},
      {name: :execute_transaction, input: ExecuteTransactionRequest, output: ExecuteTransactionResponse, kind: :request},
      {name: :export_table_to_point_in_time, input: ExportTableToPointInTimeRequest, output: ExportTableToPointInTimeResponse, kind: :request},
      {name: :get_item, input: GetItemRequest, output: GetItemResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :import_table, input: ImportTableRequest, output: ImportTableResponse, kind: :request},
      {name: :list_backups, input: ListBackupsRequest, output: ListBackupsResponse, kind: :request},
      {name: :list_bulk_operations, input: ListBulkOperationsRequest, output: ListBulkOperationsResponse, kind: :request},
      {name: :list_contributor_insights, input: ListContributorInsightsRequest, output: ListContributorInsightsResponse, kind: :request},
      {name: :list_exports, input: ListExportsRequest, output: ListExportsResponse, kind: :request},
      {name: :list_global_tables, input: ListGlobalTablesRequest, output: ListGlobalTablesResponse, kind: :request},
      {name: :list_imports, input: ListImportsRequest, output: ListImportsResponse, kind: :request},
      {name: :list_tables, input: ListTablesRequest, output: ListTablesResponse, kind: :request},
      {name: :list_tags_of_resource, input: ListTagsOfResourceRequest, output: ListTagsOfResourceResponse, kind: :request},
      {name: :put_item, input: PutItemRequest, output: PutItemResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :query, input: QueryRequest, output: QueryResponse, kind: :request},
      {name: :restore_table_from_backup, input: RestoreTableFromBackupRequest, output: RestoreTableFromBackupResponse, kind: :request},
      {name: :restore_table_to_point_in_time, input: RestoreTableToPointInTimeRequest, output: RestoreTableToPointInTimeResponse, kind: :request},
      {name: :scan, input: ScanRequest, output: ScanResponse, kind: :request},
      {name: :search_vectors, input: SearchVectorsRequest, output: SearchVectorsResponse, kind: :request},
      {name: :start_bulk_put_items, input: StartBulkPutItemsRequest, output: StartBulkPutItemsResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :transact_get_items, input: TransactGetItemsRequest, output: TransactGetItemsResponse, kind: :request},
      {name: :transact_write_items, input: TransactWriteItemsRequest, output: TransactWriteItemsResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_continuous_backups, input: UpdateContinuousBackupsRequest, output: UpdateContinuousBackupsResponse, kind: :request},
      {name: :update_contributor_insights, input: UpdateContributorInsightsRequest, output: UpdateContributorInsightsResponse, kind: :request},
      {name: :update_global_table, input: UpdateGlobalTableRequest, output: UpdateGlobalTableResponse, kind: :request},
      {name: :update_global_table_settings, input: UpdateGlobalTableSettingsRequest, output: UpdateGlobalTableSettingsResponse, kind: :request},
      {name: :update_item, input: UpdateItemRequest, output: UpdateItemResponse, kind: :request},
      {name: :update_kinesis_streaming_destination, input: UpdateKinesisStreamingDestinationRequest, output: UpdateKinesisStreamingDestinationResponse, kind: :request},
      {name: :update_table, input: UpdateTableRequest, output: UpdateTableResponse, kind: :request},
      {name: :update_table_replica_auto_scaling, input: UpdateTableReplicaAutoScalingRequest, output: UpdateTableReplicaAutoScalingResponse, kind: :request},
      {name: :update_time_to_live, input: UpdateTimeToLiveRequest, output: UpdateTimeToLiveResponse, kind: :request},
    }
  end
end
