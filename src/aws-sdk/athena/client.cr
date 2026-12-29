require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Athena
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("athena", config, sdk_id: "Athena")
    end

    # Returns the details of a single named query or a list of up to 50
    # queries, which you provide as an array of query ID strings. Requires
    # you to have access to the workgroup in which the queries were saved.
    # Use ListNamedQueriesInput to get the list of named query IDs in the
    # specified workgroup. If information could not be retrieved for a
    # submitted query ID, information about the query ID submitted is listed
    # under UnprocessedNamedQueryId. Named queries differ from executed
    # queries. Use BatchGetQueryExecutionInput to get details about each
    # unique query execution, and ListQueryExecutionsInput to get a list of
    # query execution IDs.
    rest_operation batch_get_named_query, "BatchGetNamedQuery", ::AWS::Athena::BatchGetNamedQueryRequest, ::AWS::Athena::BatchGetNamedQueryResponse, "POST", "/batch-get-named-queries",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Returns the details of a single prepared statement or a list of up to
    # 256 prepared statements for the array of prepared statement names that
    # you provide. Requires you to have access to the workgroup to which the
    # prepared statements belong. If a prepared statement cannot be
    # retrieved for the name specified, the statement is listed in
    # `UnprocessedPreparedStatementNames`.
    rest_operation batch_get_prepared_statement, "BatchGetPreparedStatement", ::AWS::Athena::BatchGetPreparedStatementRequest, ::AWS::Athena::BatchGetPreparedStatementResponse, "POST", "/workgroups/{WorkGroup}/batch-get-prepared-statements", path_shape: "BatchGetPreparedStatementInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Returns the details of a single query execution or a list of up to 50
    # query executions, which you provide as an array of query execution ID
    # strings. Requires you to have access to the workgroup in which the
    # queries ran. To get a list of query execution IDs, use
    # ListQueryExecutionsInput$WorkGroup. Query executions differ from named
    # (saved) queries. Use BatchGetNamedQueryInput to get details about
    # named queries.
    rest_operation batch_get_query_execution, "BatchGetQueryExecution", ::AWS::Athena::BatchGetQueryExecutionRequest, ::AWS::Athena::BatchGetQueryExecutionResponse, "POST", "/batch-get-query-executions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Cancels the capacity reservation with the specified name. Cancelled
    # reservations remain in your account and will be deleted 45 days after
    # cancellation. During the 45 days, you cannot re-purpose or reuse a
    # reservation that has been cancelled, but you can refer to its tags and
    # view it for historical reference.
    rest_operation cancel_capacity_reservation, "CancelCapacityReservation", ::AWS::Athena::CancelCapacityReservationRequest, ::AWS::Athena::CancelCapacityReservationResponse, "POST", "/capacity-reservations/{Name}/cancel", path_shape: "CancelCapacityReservationInput",
      errors: [InternalServerException, InvalidRequestException]

    # Creates a capacity reservation with the specified name and number of
    # requested data processing units.
    rest_operation create_capacity_reservation, "CreateCapacityReservation", ::AWS::Athena::CreateCapacityReservationRequest, ::AWS::Athena::CreateCapacityReservationResponse, "POST", "/capacity-reservations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Creates (registers) a data catalog with the specified name and
    # properties. Catalogs created are visible to all users of the same
    # Amazon Web Services account.
    #
    # For a `FEDERATED` catalog, this API operation creates the following
    # resources.
    #
    # - CFN Stack Name with a maximum length of 128 characters and prefix
    #   `athenafederatedcatalog-CATALOG_NAME_SANITIZED` with length 23
    #   characters.
    # - Lambda Function Name with a maximum length of 64 characters and
    #   prefix `athenafederatedcatalog_CATALOG_NAME_SANITIZED` with length
    #   23 characters.
    # - Glue Connection Name with a maximum length of 255 characters and a
    #   prefix `athenafederatedcatalog_CATALOG_NAME_SANITIZED` with length
    #   23 characters.
    rest_operation create_data_catalog, "CreateDataCatalog", ::AWS::Athena::CreateDataCatalogRequest, ::AWS::Athena::CreateDataCatalogResponse, "POST", "/data-catalogs",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Creates a named query in the specified workgroup. Requires that you
    # have access to the workgroup.
    rest_operation create_named_query, "CreateNamedQuery", ::AWS::Athena::CreateNamedQueryRequest, ::AWS::Athena::CreateNamedQueryResponse, "POST", "/named-queries",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException],
      idempotency_token: true

    # Creates an empty `ipynb` file in the specified Apache Spark enabled
    # workgroup. Throws an error if a file in the workgroup with the same
    # name already exists.
    rest_operation create_notebook, "CreateNotebook", ::AWS::Athena::CreateNotebookRequest, ::AWS::Athena::CreateNotebookResponse, "POST", "/workgroups/{WorkGroup}/notebooks", path_shape: "CreateNotebookInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Creates a prepared statement for use with SQL queries in Athena.
    rest_operation create_prepared_statement, "CreatePreparedStatement", ::AWS::Athena::CreatePreparedStatementRequest, ::AWS::Athena::CreatePreparedStatementResponse, "POST", "/workgroups/{WorkGroup}/prepared-statements", path_shape: "CreatePreparedStatementInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Gets an authentication token and the URL at which the notebook can be
    # accessed. During programmatic access, `CreatePresignedNotebookUrl`
    # must be called every 10 minutes to refresh the authentication token.
    # For information about granting programmatic access, see [Grant
    # programmatic
    # access](https://docs.aws.amazon.com/athena/latest/ug/setting-up.html#setting-up-grant-programmatic-access).
    rest_operation create_presigned_notebook_url, "CreatePresignedNotebookUrl", ::AWS::Athena::CreatePresignedNotebookUrlRequest, ::AWS::Athena::CreatePresignedNotebookUrlResponse, "POST", "/sessions/{SessionId}/presigned-notebook-url", path_shape: "CreatePresignedNotebookUrlRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Enables system tables for the current account. System tables are
    # enabled or disabled for the entire account: creating this
    # configuration enables them. If a configuration already exists, use
    # UpdateSystemTableConfiguration to update it.
    rest_operation create_system_table_configuration, "CreateSystemTableConfiguration", ::AWS::Athena::CreateSystemTableConfigurationRequest, ::AWS::Athena::CreateSystemTableConfigurationResponse, "POST", "/system-tables/configurations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException],
      idempotency_token: true

    # Creates a workgroup with the specified name. A workgroup can be an
    # Apache Spark enabled workgroup or an Athena SQL workgroup.
    rest_operation create_work_group, "CreateWorkGroup", ::AWS::Athena::CreateWorkGroupRequest, ::AWS::Athena::CreateWorkGroupResponse, "POST", "/workgroups",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Deletes a cancelled capacity reservation. A reservation must be
    # cancelled before it can be deleted. A deleted reservation is
    # immediately removed from your account and can no longer be referenced,
    # including by its ARN. A deleted reservation cannot be called by
    # `GetCapacityReservation`, and deleted reservations do not appear in
    # the output of `ListCapacityReservations`.
    rest_operation delete_capacity_reservation, "DeleteCapacityReservation", ::AWS::Athena::DeleteCapacityReservationRequest, ::AWS::Athena::DeleteCapacityReservationResponse, "DELETE", "/capacity-reservations/{Name}", path_shape: "DeleteCapacityReservationInput",
      errors: [InternalServerException, InvalidRequestException]

    # Deletes a data catalog.
    rest_operation delete_data_catalog, "DeleteDataCatalog", ::AWS::Athena::DeleteDataCatalogRequest, ::AWS::Athena::DeleteDataCatalogResponse, "DELETE", "/data-catalogs/{Name}", path_shape: "DeleteDataCatalogInput",
      errors: [InternalServerException, InvalidRequestException]

    # Deletes the named query if you have access to the workgroup in which
    # the query was saved.
    rest_operation delete_named_query, "DeleteNamedQuery", ::AWS::Athena::DeleteNamedQueryRequest, ::AWS::Athena::DeleteNamedQueryResponse, "DELETE", "/named-queries/{NamedQueryId}", path_shape: "DeleteNamedQueryInput",
      errors: [InternalServerException, InvalidRequestException],
      idempotency_token: true

    # Deletes the specified notebook.
    rest_operation delete_notebook, "DeleteNotebook", ::AWS::Athena::DeleteNotebookRequest, ::AWS::Athena::DeleteNotebookResponse, "DELETE", "/notebooks/{NotebookId}", path_shape: "DeleteNotebookInput",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Deletes the prepared statement with the specified name from the
    # specified workgroup.
    rest_operation delete_prepared_statement, "DeletePreparedStatement", ::AWS::Athena::DeletePreparedStatementRequest, ::AWS::Athena::DeletePreparedStatementResponse, "DELETE", "/workgroups/{WorkGroup}/prepared-statements/{StatementName}", path_shape: "DeletePreparedStatementInput",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Disables system tables for the current account by deleting the
    # account-level configuration. If the configuration doesn't exist, the
    # operation succeeds without making any changes. The system table and
    # previously published data are left intact.
    rest_operation delete_system_table_configuration, "DeleteSystemTableConfiguration", ::AWS::Athena::DeleteSystemTableConfigurationRequest, ::AWS::Athena::DeleteSystemTableConfigurationResponse, "DELETE", "/system-tables/configurations/{TableName}", path_shape: "DeleteSystemTableConfigurationInput",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Deletes the workgroup with the specified name. The primary workgroup
    # cannot be deleted.
    rest_operation delete_work_group, "DeleteWorkGroup", ::AWS::Athena::DeleteWorkGroupRequest, ::AWS::Athena::DeleteWorkGroupResponse, "DELETE", "/workgroups/{WorkGroup}", path_shape: "DeleteWorkGroupInput",
      errors: [InternalServerException, InvalidRequestException]

    # Exports the specified notebook and its metadata.
    rest_operation export_notebook, "ExportNotebook", ::AWS::Athena::ExportNotebookRequest, ::AWS::Athena::ExportNotebookResponse, "GET", "/notebooks/{NotebookId}/export", path_shape: "ExportNotebookInput",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Describes a previously submitted calculation execution.
    rest_operation get_calculation_execution, "GetCalculationExecution", ::AWS::Athena::GetCalculationExecutionRequest, ::AWS::Athena::GetCalculationExecutionResponse, "GET", "/calculations/{CalculationExecutionId}", path_shape: "GetCalculationExecutionRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Retrieves the unencrypted code that was executed for the calculation.
    rest_operation get_calculation_execution_code, "GetCalculationExecutionCode", ::AWS::Athena::GetCalculationExecutionCodeRequest, ::AWS::Athena::GetCalculationExecutionCodeResponse, "GET", "/calculations/{CalculationExecutionId}/code", path_shape: "GetCalculationExecutionCodeRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Gets the status of a current calculation.
    rest_operation get_calculation_execution_status, "GetCalculationExecutionStatus", ::AWS::Athena::GetCalculationExecutionStatusRequest, ::AWS::Athena::GetCalculationExecutionStatusResponse, "GET", "/calculations/{CalculationExecutionId}/status", path_shape: "GetCalculationExecutionStatusRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Gets the capacity assignment configuration for a capacity reservation,
    # if one exists.
    rest_operation get_capacity_assignment_configuration, "GetCapacityAssignmentConfiguration", ::AWS::Athena::GetCapacityAssignmentConfigurationRequest, ::AWS::Athena::GetCapacityAssignmentConfigurationResponse, "GET", "/capacity-reservations/{CapacityReservationName}/assignment-configuration", path_shape: "GetCapacityAssignmentConfigurationInput",
      errors: [InternalServerException, InvalidRequestException]

    # Returns information about the capacity reservation with the specified
    # name.
    rest_operation get_capacity_reservation, "GetCapacityReservation", ::AWS::Athena::GetCapacityReservationRequest, ::AWS::Athena::GetCapacityReservationResponse, "GET", "/capacity-reservations/{Name}", path_shape: "GetCapacityReservationInput",
      errors: [InternalServerException, InvalidRequestException]

    # Returns a database object for the specified database and data catalog.
    rest_operation get_database, "GetDatabase", ::AWS::Athena::GetDatabaseRequest, ::AWS::Athena::GetDatabaseResponse, "GET", "/data-catalogs/{CatalogName}/databases/{DatabaseName}", path_shape: "GetDatabaseInput",
      errors: [InternalServerException, InvalidRequestException, MetadataException]

    # Returns the specified data catalog.
    rest_operation get_data_catalog, "GetDataCatalog", ::AWS::Athena::GetDataCatalogRequest, ::AWS::Athena::GetDataCatalogResponse, "GET", "/data-catalogs/{Name}", path_shape: "GetDataCatalogInput",
      errors: [InternalServerException, InvalidRequestException]

    # Returns information about a single query. Requires that you have
    # access to the workgroup in which the query was saved.
    rest_operation get_named_query, "GetNamedQuery", ::AWS::Athena::GetNamedQueryRequest, ::AWS::Athena::GetNamedQueryResponse, "GET", "/named-queries/{NamedQueryId}", path_shape: "GetNamedQueryInput",
      errors: [InternalServerException, InvalidRequestException]

    # Retrieves notebook metadata for the specified notebook ID.
    rest_operation get_notebook_metadata, "GetNotebookMetadata", ::AWS::Athena::GetNotebookMetadataRequest, ::AWS::Athena::GetNotebookMetadataResponse, "GET", "/notebooks/{NotebookId}/metadata", path_shape: "GetNotebookMetadataInput",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Retrieves the prepared statement with the specified name from the
    # specified workgroup.
    rest_operation get_prepared_statement, "GetPreparedStatement", ::AWS::Athena::GetPreparedStatementRequest, ::AWS::Athena::GetPreparedStatementResponse, "GET", "/workgroups/{WorkGroup}/prepared-statements/{StatementName}", path_shape: "GetPreparedStatementInput",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Returns information about a single execution of a query if you have
    # access to the workgroup in which the query ran. Each time a query
    # executes, information about the query execution is saved with a unique
    # ID.
    rest_operation get_query_execution, "GetQueryExecution", ::AWS::Athena::GetQueryExecutionRequest, ::AWS::Athena::GetQueryExecutionResponse, "GET", "/query-executions/{QueryExecutionId}", path_shape: "GetQueryExecutionInput",
      errors: [InternalServerException, InvalidRequestException]

    # Streams the results of a single query execution specified by
    # `QueryExecutionId` from the Athena query results location in Amazon
    # S3. For more information, see [Working with query results, recent
    # queries, and output
    # files](https://docs.aws.amazon.com/athena/latest/ug/querying.html) in
    # the *Amazon Athena User Guide*. This request does not execute the
    # query but returns results. Use StartQueryExecution to run a query.
    #
    # To stream query results successfully, the IAM principal with
    # permission to call `GetQueryResults` also must have permissions to the
    # Amazon S3 `GetObject` action for the Athena query results location.
    #
    # **Important:**
    #
    # IAM principals with permission to the Amazon S3 `GetObject` action for
    # the query results location are able to retrieve query results from
    # Amazon S3 even if permission to the `GetQueryResults` action is
    # denied. To restrict user or role access, ensure that Amazon S3
    # permissions to the Athena query location are denied.
    rest_operation get_query_results, "GetQueryResults", ::AWS::Athena::GetQueryResultsRequest, ::AWS::Athena::GetQueryResultsResponse, "GET", "/query-executions/{QueryExecutionId}/results", path_shape: "GetQueryResultsInput",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Returns query results as a raw binary stream for a single query
    # execution specified by `QueryExecutionId`. Streams the raw result data
    # in Apache Arrow Inter-Process Communication (IPC) Stream format
    # without transformation. Use StartQueryExecution to run a query.
    def get_query_result_stream(input : GetQueryResultStreamRequest, &__user_block : GetQueryResultStreamResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/query-executions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.query_execution_id, "GetQueryResultStreamInput", "query_execution_id"))), "/result-stream"}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "GetQueryResultStream", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::Athena::Client::EndpointParams.new, static_endpoint_params: ::AWS::Athena::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(GetQueryResultStreamResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "InternalServerException"      then raise InternalServerException.from_response(__response, __err_body)
          when "InvalidRequestException"      then raise InvalidRequestException.from_response(__response, __err_body)
          when "RangeNotSatisfiableException" then raise RangeNotSatisfiableException.from_response(__response, __err_body)
          when "TooManyRequestsException"     then raise TooManyRequestsException.from_response(__response, __err_body)
          else                                     raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_query_result_stream, ::AWS::Athena::GetQueryResultStreamRequest, ::AWS::Athena::GetQueryResultStreamResponse)

    def get_query_result_stream(input : GetQueryResultStreamRequest) : GetQueryResultStreamResponse
      input.validate! if @config.validate_input?
      path = {"/query-executions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.query_execution_id, "GetQueryResultStreamInput", "query_execution_id"))), "/result-stream"}.join("")
      headers = input.make_headers
      body = nil
      __captured : GetQueryResultStreamResponse? = nil
      stream_exec("GET", path, "GetQueryResultStream", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::Athena::Client::EndpointParams.new, static_endpoint_params: ::AWS::Athena::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = GetQueryResultStreamResponse.from_streaming_response(__response)
          if __body = __resp.body
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.body = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "InternalServerException"      then raise InternalServerException.from_response(__response, __err_body)
          when "InvalidRequestException"      then raise InvalidRequestException.from_response(__response, __err_body)
          when "RangeNotSatisfiableException" then raise RangeNotSatisfiableException.from_response(__response, __err_body)
          when "TooManyRequestsException"     then raise TooManyRequestsException.from_response(__response, __err_body)
          else                                     raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_query_result_stream, ::AWS::Athena::GetQueryResultStreamRequest, ::AWS::Athena::GetQueryResultStreamResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_query_result_stream_request_parts(input : GetQueryResultStreamRequest) : ::AWS::PreparedRequest(::AWS::Athena::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/query-executions/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.query_execution_id, "GetQueryResultStreamInput", "query_execution_id"))), "/result-stream"}.join("")
      ::AWS::PreparedRequest(::AWS::Athena::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetQueryResultStream",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::Athena::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Returns query execution runtime statistics related to a single
    # execution of a query if you have access to the workgroup in which the
    # query ran. Statistics from the `Timeline` section of the response
    # object are available as soon as QueryExecutionStatus$State is in a
    # SUCCEEDED or FAILED state. The remaining non-timeline statistics in
    # the response (like stage-level input and output row count and data
    # size) are updated asynchronously and may not be available immediately
    # after a query completes or, in some cases, may not be returned. The
    # non-timeline statistics are also not included when a query has
    # row-level filters defined in Lake Formation.
    rest_operation get_query_runtime_statistics, "GetQueryRuntimeStatistics", ::AWS::Athena::GetQueryRuntimeStatisticsRequest, ::AWS::Athena::GetQueryRuntimeStatisticsResponse, "GET", "/query-executions/{QueryExecutionId}/runtime-statistics", path_shape: "GetQueryRuntimeStatisticsInput",
      errors: [InternalServerException, InvalidRequestException]

    # Gets the Live UI/Persistence UI for a session.
    rest_operation get_resource_dashboard, "GetResourceDashboard", ::AWS::Athena::GetResourceDashboardRequest, ::AWS::Athena::GetResourceDashboardResponse, "GET", "/resource-dashboard/{ResourceARN}", path_shape: "GetResourceDashboardRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Gets the full details of a previously created session, including the
    # session status and configuration.
    rest_operation get_session, "GetSession", ::AWS::Athena::GetSessionRequest, ::AWS::Athena::GetSessionResponse, "GET", "/sessions/{SessionId}", path_shape: "GetSessionRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Gets a connection endpoint and authentication token for a given
    # session Id.
    rest_operation get_session_endpoint, "GetSessionEndpoint", ::AWS::Athena::GetSessionEndpointRequest, ::AWS::Athena::GetSessionEndpointResponse, "GET", "/sessions/{SessionId}/endpoint", path_shape: "GetSessionEndpointRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Gets the current status of a session.
    rest_operation get_session_status, "GetSessionStatus", ::AWS::Athena::GetSessionStatusRequest, ::AWS::Athena::GetSessionStatusResponse, "GET", "/sessions/{SessionId}/status", path_shape: "GetSessionStatusRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Returns the account-level system tables configuration. Fails with a
    # `ResourceNotFoundException` if system tables are not enabled for the
    # account.
    rest_operation get_system_table_configuration, "GetSystemTableConfiguration", ::AWS::Athena::GetSystemTableConfigurationRequest, ::AWS::Athena::GetSystemTableConfigurationResponse, "GET", "/system-tables/configurations/{TableName}", path_shape: "GetSystemTableConfigurationInput",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Returns table metadata for the specified catalog, database, and table.
    rest_operation get_table_metadata, "GetTableMetadata", ::AWS::Athena::GetTableMetadataRequest, ::AWS::Athena::GetTableMetadataResponse, "GET", "/data-catalogs/{CatalogName}/databases/{DatabaseName}/tables/{TableName}", path_shape: "GetTableMetadataInput",
      errors: [InternalServerException, InvalidRequestException, MetadataException]

    # Returns information about the workgroup with the specified name.
    rest_operation get_work_group, "GetWorkGroup", ::AWS::Athena::GetWorkGroupRequest, ::AWS::Athena::GetWorkGroupResponse, "GET", "/workgroups/{WorkGroup}", path_shape: "GetWorkGroupInput",
      errors: [InternalServerException, InvalidRequestException]

    # Imports a single `ipynb` file to a Spark enabled workgroup. To import
    # the notebook, the request must specify a value for either `Payload` or
    # `NoteBookS3LocationUri`. If neither is specified or both are
    # specified, an `InvalidRequestException` occurs. The maximum file size
    # that can be imported is 10 megabytes. If an `ipynb` file with the same
    # name already exists in the workgroup, throws an error.
    rest_operation import_notebook, "ImportNotebook", ::AWS::Athena::ImportNotebookRequest, ::AWS::Athena::ImportNotebookResponse, "POST", "/workgroups/{WorkGroup}/notebooks/import", path_shape: "ImportNotebookInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Returns the supported DPU sizes for the supported application runtimes
    # (for example, `Athena notebook version 1`).
    rest_operation list_application_dpu_sizes, "ListApplicationDPUSizes", ::AWS::Athena::ListApplicationDPUSizesRequest, ::AWS::Athena::ListApplicationDPUSizesResponse, "GET", "/application-dpu-sizes",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Lists the calculations that have been submitted to a session in
    # descending order. Newer calculations are listed first; older
    # calculations are listed later.
    rest_operation list_calculation_executions, "ListCalculationExecutions", ::AWS::Athena::ListCalculationExecutionsRequest, ::AWS::Athena::ListCalculationExecutionsResponse, "GET", "/sessions/{SessionId}/calculations", path_shape: "ListCalculationExecutionsRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Lists the capacity reservations for the current account.
    rest_operation list_capacity_reservations, "ListCapacityReservations", ::AWS::Athena::ListCapacityReservationsRequest, ::AWS::Athena::ListCapacityReservationsResponse, "GET", "/capacity-reservations",
      errors: [InternalServerException, InvalidRequestException]

    # Lists the databases in the specified data catalog.
    rest_operation list_databases, "ListDatabases", ::AWS::Athena::ListDatabasesRequest, ::AWS::Athena::ListDatabasesResponse, "GET", "/data-catalogs/{CatalogName}/databases", path_shape: "ListDatabasesInput",
      errors: [InternalServerException, InvalidRequestException, MetadataException]

    # Lists the data catalogs in the current Amazon Web Services account.
    #
    # **Note:**
    #
    # In the Athena console, data catalogs are listed as "data sources" on
    # the **Data sources** page under the **Data source name** column.
    rest_operation list_data_catalogs, "ListDataCatalogs", ::AWS::Athena::ListDataCatalogsRequest, ::AWS::Athena::ListDataCatalogsResponse, "GET", "/data-catalogs",
      errors: [InternalServerException, InvalidRequestException]

    # Returns a list of engine versions that are available to choose from,
    # including the Auto option.
    rest_operation list_engine_versions, "ListEngineVersions", ::AWS::Athena::ListEngineVersionsRequest, ::AWS::Athena::ListEngineVersionsResponse, "GET", "/engine-versions",
      errors: [InternalServerException, InvalidRequestException]

    # Lists, in descending order, the executors that joined a session. Newer
    # executors are listed first; older executors are listed later. The
    # result can be optionally filtered by state.
    rest_operation list_executors, "ListExecutors", ::AWS::Athena::ListExecutorsRequest, ::AWS::Athena::ListExecutorsResponse, "GET", "/sessions/{SessionId}/executors", path_shape: "ListExecutorsRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Provides a list of available query IDs only for queries saved in the
    # specified workgroup. Requires that you have access to the specified
    # workgroup. If a workgroup is not specified, lists the saved queries
    # for the primary workgroup.
    rest_operation list_named_queries, "ListNamedQueries", ::AWS::Athena::ListNamedQueriesRequest, ::AWS::Athena::ListNamedQueriesResponse, "GET", "/named-queries",
      errors: [InternalServerException, InvalidRequestException]

    # Displays the notebook files for the specified workgroup in paginated
    # format.
    rest_operation list_notebook_metadata, "ListNotebookMetadata", ::AWS::Athena::ListNotebookMetadataRequest, ::AWS::Athena::ListNotebookMetadataResponse, "POST", "/workgroups/{WorkGroup}/notebooks/list", path_shape: "ListNotebookMetadataInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Lists, in descending order, the sessions that have been created in a
    # notebook that are in an active state like `CREATING`, `CREATED`,
    # `IDLE` or `BUSY`. Newer sessions are listed first; older sessions are
    # listed later.
    rest_operation list_notebook_sessions, "ListNotebookSessions", ::AWS::Athena::ListNotebookSessionsRequest, ::AWS::Athena::ListNotebookSessionsResponse, "GET", "/notebooks/{NotebookId}/sessions", path_shape: "ListNotebookSessionsRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Lists the prepared statements in the specified workgroup.
    rest_operation list_prepared_statements, "ListPreparedStatements", ::AWS::Athena::ListPreparedStatementsRequest, ::AWS::Athena::ListPreparedStatementsResponse, "GET", "/workgroups/{WorkGroup}/prepared-statements", path_shape: "ListPreparedStatementsInput",
      errors: [InternalServerException, InvalidRequestException]

    # Provides a list of available query execution IDs for the queries in
    # the specified workgroup. Athena keeps a query history for 45 days. If
    # a workgroup is not specified, returns a list of query execution IDs
    # for the primary workgroup. Requires you to have access to the
    # workgroup in which the queries ran.
    rest_operation list_query_executions, "ListQueryExecutions", ::AWS::Athena::ListQueryExecutionsRequest, ::AWS::Athena::ListQueryExecutionsResponse, "GET", "/query-executions",
      errors: [InternalServerException, InvalidRequestException]

    # Lists the sessions in a workgroup that are in an active state like
    # `CREATING`, `CREATED`, `IDLE`, or `BUSY`. Newer sessions are listed
    # first; older sessions are listed later.
    rest_operation list_sessions, "ListSessions", ::AWS::Athena::ListSessionsRequest, ::AWS::Athena::ListSessionsResponse, "GET", "/workgroups/{WorkGroup}/sessions", path_shape: "ListSessionsRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Lists the system tables that the account-level configuration
    # activates, along with whether each is currently enabled. Because
    # system tables are enabled at the account level, every entry reflects
    # the same account-wide state.
    rest_operation list_system_table_statuses, "ListSystemTableStatuses", ::AWS::Athena::ListSystemTableStatusesRequest, ::AWS::Athena::ListSystemTableStatusesResponse, "GET", "/system-tables/statuses",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Lists the metadata for the tables in the specified data catalog
    # database.
    rest_operation list_table_metadata, "ListTableMetadata", ::AWS::Athena::ListTableMetadataRequest, ::AWS::Athena::ListTableMetadataResponse, "GET", "/data-catalogs/{CatalogName}/databases/{DatabaseName}/tables", path_shape: "ListTableMetadataInput",
      errors: [InternalServerException, InvalidRequestException, MetadataException]

    # Lists the tags associated with an Athena resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Athena::ListTagsForResourceRequest, ::AWS::Athena::ListTagsForResourceResponse, "GET", "/tags/{ResourceARN}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Lists available workgroups for the account.
    rest_operation list_work_groups, "ListWorkGroups", ::AWS::Athena::ListWorkGroupsRequest, ::AWS::Athena::ListWorkGroupsResponse, "GET", "/workgroups",
      errors: [InternalServerException, InvalidRequestException]

    # Puts a new capacity assignment configuration for a specified capacity
    # reservation. If a capacity assignment configuration already exists for
    # the capacity reservation, replaces the existing capacity assignment
    # configuration.
    rest_operation put_capacity_assignment_configuration, "PutCapacityAssignmentConfiguration", ::AWS::Athena::PutCapacityAssignmentConfigurationRequest, ::AWS::Athena::PutCapacityAssignmentConfigurationResponse, "PUT", "/capacity-reservations/{CapacityReservationName}/assignment-configuration", path_shape: "PutCapacityAssignmentConfigurationInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Submits calculations for execution within a session. You can supply
    # the code to run as an inline code block within the request.
    #
    # **Note:**
    #
    # The request syntax requires the
    # StartCalculationExecutionRequest$CodeBlock parameter or the
    # CalculationConfiguration$CodeBlock parameter, but not both. Because
    # CalculationConfiguration$CodeBlock is deprecated, use the
    # StartCalculationExecutionRequest$CodeBlock parameter instead.
    rest_operation start_calculation_execution, "StartCalculationExecution", ::AWS::Athena::StartCalculationExecutionRequest, ::AWS::Athena::StartCalculationExecutionResponse, "POST", "/sessions/{SessionId}/calculations", path_shape: "StartCalculationExecutionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Runs the SQL query statements contained in the `Query`. Requires you
    # to have access to the workgroup in which the query ran. Running
    # queries against an external catalog requires GetDataCatalog permission
    # to the catalog. For code samples using the Amazon Web Services SDK for
    # Java, see [Examples and Code
    # Samples](http://docs.aws.amazon.com/athena/latest/ug/code-samples.html)
    # in the *Amazon Athena User Guide*.
    rest_operation start_query_execution, "StartQueryExecution", ::AWS::Athena::StartQueryExecutionRequest, ::AWS::Athena::StartQueryExecutionResponse, "POST", "/query-executions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException],
      idempotency_token: true

    # Creates a session for running calculations within a workgroup. The
    # session is ready when it reaches an `IDLE` state.
    rest_operation start_session, "StartSession", ::AWS::Athena::StartSessionRequest, ::AWS::Athena::StartSessionResponse, "POST", "/workgroups/{WorkGroup}/sessions", path_shape: "StartSessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, SessionAlreadyExistsException, TooManyRequestsException]

    # Requests the cancellation of a calculation. A
    # `StopCalculationExecution` call on a calculation that is already in a
    # terminal state (for example, `STOPPED`, `FAILED`, or `COMPLETED`)
    # succeeds but has no effect.
    #
    # **Note:**
    #
    # Cancelling a calculation is done on a best effort basis. If a
    # calculation cannot be cancelled, you can be charged for its
    # completion. If you are concerned about being charged for a calculation
    # that cannot be cancelled, consider terminating the session in which
    # the calculation is running.
    rest_operation stop_calculation_execution, "StopCalculationExecution", ::AWS::Athena::StopCalculationExecutionRequest, ::AWS::Athena::StopCalculationExecutionResponse, "POST", "/calculations/{CalculationExecutionId}/stop", path_shape: "StopCalculationExecutionRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Stops a query execution. Requires you to have access to the workgroup
    # in which the query ran.
    rest_operation stop_query_execution, "StopQueryExecution", ::AWS::Athena::StopQueryExecutionRequest, ::AWS::Athena::StopQueryExecutionResponse, "POST", "/query-executions/{QueryExecutionId}/stop", path_shape: "StopQueryExecutionInput",
      errors: [InternalServerException, InvalidRequestException],
      idempotency_token: true

    # Adds one or more tags to an Athena resource. A tag is a label that you
    # assign to a resource. Each tag consists of a key and an optional
    # value, both of which you define. For example, you can use tags to
    # categorize Athena workgroups, data catalogs, or capacity reservations
    # by purpose, owner, or environment. Use a consistent set of tag keys to
    # make it easier to search and filter the resources in your account. For
    # best practices, see [Tagging Best
    # Practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html).
    # Tag keys can be from 1 to 128 UTF-8 Unicode characters, and tag values
    # can be from 0 to 256 UTF-8 Unicode characters. Tags can use letters
    # and numbers representable in UTF-8, and the following characters: + -
    # = . _ : / @. Tag keys and values are case-sensitive. Tag keys must be
    # unique per resource. If you specify more than one tag, separate them
    # by commas.
    rest_operation tag_resource, "TagResource", ::AWS::Athena::TagResourceRequest, ::AWS::Athena::TagResourceResponse, "POST", "/tags/{ResourceARN}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Terminates an active session. A `TerminateSession` call on a session
    # that is already inactive (for example, in a `FAILED`, `TERMINATED` or
    # `TERMINATING` state) succeeds but has no effect. Calculations running
    # in the session when `TerminateSession` is called are forcefully
    # stopped, but may display as `FAILED` instead of `STOPPED`.
    rest_operation terminate_session, "TerminateSession", ::AWS::Athena::TerminateSessionRequest, ::AWS::Athena::TerminateSessionResponse, "POST", "/sessions/{SessionId}/terminate", path_shape: "TerminateSessionRequest",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Removes one or more tags from an Athena resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Athena::UntagResourceRequest, ::AWS::Athena::UntagResourceResponse, "DELETE", "/tags/{ResourceARN}", path_shape: "UntagResourceInput",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Updates the number of requested data processing units for the capacity
    # reservation with the specified name.
    rest_operation update_capacity_reservation, "UpdateCapacityReservation", ::AWS::Athena::UpdateCapacityReservationRequest, ::AWS::Athena::UpdateCapacityReservationResponse, "PATCH", "/capacity-reservations/{Name}", path_shape: "UpdateCapacityReservationInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Updates the data catalog that has the specified name.
    rest_operation update_data_catalog, "UpdateDataCatalog", ::AWS::Athena::UpdateDataCatalogRequest, ::AWS::Athena::UpdateDataCatalogResponse, "PATCH", "/data-catalogs/{Name}", path_shape: "UpdateDataCatalogInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Updates a NamedQuery object. The database or workgroup cannot be
    # updated.
    rest_operation update_named_query, "UpdateNamedQuery", ::AWS::Athena::UpdateNamedQueryRequest, ::AWS::Athena::UpdateNamedQueryResponse, "PATCH", "/named-queries/{NamedQueryId}", path_shape: "UpdateNamedQueryInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    # Updates the contents of a Spark notebook.
    rest_operation update_notebook, "UpdateNotebook", ::AWS::Athena::UpdateNotebookRequest, ::AWS::Athena::UpdateNotebookResponse, "PATCH", "/notebooks/{NotebookId}", path_shape: "UpdateNotebookInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Updates the metadata for a notebook.
    rest_operation update_notebook_metadata, "UpdateNotebookMetadata", ::AWS::Athena::UpdateNotebookMetadataRequest, ::AWS::Athena::UpdateNotebookMetadataResponse, "PATCH", "/notebooks/{NotebookId}/metadata", path_shape: "UpdateNotebookMetadataInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, TooManyRequestsException]

    # Updates a prepared statement.
    rest_operation update_prepared_statement, "UpdatePreparedStatement", ::AWS::Athena::UpdatePreparedStatementRequest, ::AWS::Athena::UpdatePreparedStatementResponse, "PATCH", "/workgroups/{WorkGroup}/prepared-statements/{StatementName}", path_shape: "UpdatePreparedStatementInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException]

    # Updates the account-level system tables configuration. If no
    # configuration exists, use CreateSystemTableConfiguration to create
    # one. Fields that you omit retain their current values.
    rest_operation update_system_table_configuration, "UpdateSystemTableConfiguration", ::AWS::Athena::UpdateSystemTableConfigurationRequest, ::AWS::Athena::UpdateSystemTableConfigurationResponse, "PATCH", "/system-tables/configurations/{TableName}", path_shape: "UpdateSystemTableConfigurationInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, ResourceNotFoundException, TooManyRequestsException]

    # Updates the workgroup with the specified name. The workgroup's name
    # cannot be changed. Only `ConfigurationUpdates` can be specified.
    rest_operation update_work_group, "UpdateWorkGroup", ::AWS::Athena::UpdateWorkGroupRequest, ::AWS::Athena::UpdateWorkGroupResponse, "PATCH", "/workgroups/{WorkGroup}", path_shape: "UpdateWorkGroupInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException]

    def get_query_results_pages(input : GetQueryResultsRequest) : ::Iterator(GetQueryResultsResponse)
      Paginators::GetQueryResults.new(self, input)
    end

    define_kwargs_overload(:get_query_results_pages, GetQueryResultsRequest, ::Iterator(GetQueryResultsResponse))

    def list_application_dpu_sizes_pages(input : ListApplicationDPUSizesRequest) : ::Iterator(ListApplicationDPUSizesResponse)
      Paginators::ListApplicationDPUSizes.new(self, input)
    end

    define_kwargs_overload(:list_application_dpu_sizes_pages, ListApplicationDPUSizesRequest, ::Iterator(ListApplicationDPUSizesResponse))

    def list_application_dpu_sizes_each_item(input : ListApplicationDPUSizesRequest) : ::Iterator(ApplicationDPUSizes)
      list_application_dpu_sizes_pages(input).flat_map do |page|
        page.application_dpu_sizes || ::Array(ApplicationDPUSizes?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_dpu_sizes_each_item, ListApplicationDPUSizesRequest, ::Iterator(ApplicationDPUSizes))

    def list_calculation_executions_pages(input : ListCalculationExecutionsRequest) : ::Iterator(ListCalculationExecutionsResponse)
      Paginators::ListCalculationExecutions.new(self, input)
    end

    define_kwargs_overload(:list_calculation_executions_pages, ListCalculationExecutionsRequest, ::Iterator(ListCalculationExecutionsResponse))

    def list_calculation_executions_each_item(input : ListCalculationExecutionsRequest) : ::Iterator(CalculationSummary)
      list_calculation_executions_pages(input).flat_map do |page|
        page.calculations || ::Array(CalculationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_calculation_executions_each_item, ListCalculationExecutionsRequest, ::Iterator(CalculationSummary))

    def list_capacity_reservations_pages(input : ListCapacityReservationsRequest) : ::Iterator(ListCapacityReservationsResponse)
      Paginators::ListCapacityReservations.new(self, input)
    end

    define_kwargs_overload(:list_capacity_reservations_pages, ListCapacityReservationsRequest, ::Iterator(ListCapacityReservationsResponse))

    def list_capacity_reservations_each_item(input : ListCapacityReservationsRequest) : ::Iterator(CapacityReservation)
      list_capacity_reservations_pages(input).flat_map do |page|
        page.capacity_reservations || ::Array(CapacityReservation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_capacity_reservations_each_item, ListCapacityReservationsRequest, ::Iterator(CapacityReservation))

    def list_databases_pages(input : ListDatabasesRequest) : ::Iterator(ListDatabasesResponse)
      Paginators::ListDatabases.new(self, input)
    end

    define_kwargs_overload(:list_databases_pages, ListDatabasesRequest, ::Iterator(ListDatabasesResponse))

    def list_databases_each_item(input : ListDatabasesRequest) : ::Iterator(Database)
      list_databases_pages(input).flat_map do |page|
        page.database_list || ::Array(Database?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_databases_each_item, ListDatabasesRequest, ::Iterator(Database))

    def list_data_catalogs_pages(input : ListDataCatalogsRequest) : ::Iterator(ListDataCatalogsResponse)
      Paginators::ListDataCatalogs.new(self, input)
    end

    define_kwargs_overload(:list_data_catalogs_pages, ListDataCatalogsRequest, ::Iterator(ListDataCatalogsResponse))

    def list_data_catalogs_each_item(input : ListDataCatalogsRequest) : ::Iterator(DataCatalogSummary)
      list_data_catalogs_pages(input).flat_map do |page|
        page.data_catalogs_summary || ::Array(DataCatalogSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_data_catalogs_each_item, ListDataCatalogsRequest, ::Iterator(DataCatalogSummary))

    def list_engine_versions_pages(input : ListEngineVersionsRequest) : ::Iterator(ListEngineVersionsResponse)
      Paginators::ListEngineVersions.new(self, input)
    end

    define_kwargs_overload(:list_engine_versions_pages, ListEngineVersionsRequest, ::Iterator(ListEngineVersionsResponse))

    def list_engine_versions_each_item(input : ListEngineVersionsRequest) : ::Iterator(EngineVersion)
      list_engine_versions_pages(input).flat_map do |page|
        page.engine_versions || ::Array(EngineVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engine_versions_each_item, ListEngineVersionsRequest, ::Iterator(EngineVersion))

    def list_executors_pages(input : ListExecutorsRequest) : ::Iterator(ListExecutorsResponse)
      Paginators::ListExecutors.new(self, input)
    end

    define_kwargs_overload(:list_executors_pages, ListExecutorsRequest, ::Iterator(ListExecutorsResponse))

    def list_executors_each_item(input : ListExecutorsRequest) : ::Iterator(ExecutorsSummary)
      list_executors_pages(input).flat_map do |page|
        page.executors_summary || ::Array(ExecutorsSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_executors_each_item, ListExecutorsRequest, ::Iterator(ExecutorsSummary))

    def list_named_queries_pages(input : ListNamedQueriesRequest) : ::Iterator(ListNamedQueriesResponse)
      Paginators::ListNamedQueries.new(self, input)
    end

    define_kwargs_overload(:list_named_queries_pages, ListNamedQueriesRequest, ::Iterator(ListNamedQueriesResponse))

    def list_named_queries_each_item(input : ListNamedQueriesRequest) : ::Iterator(::String)
      list_named_queries_pages(input).flat_map do |page|
        page.named_query_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_named_queries_each_item, ListNamedQueriesRequest, ::Iterator(::String))

    def list_prepared_statements_pages(input : ListPreparedStatementsRequest) : ::Iterator(ListPreparedStatementsResponse)
      Paginators::ListPreparedStatements.new(self, input)
    end

    define_kwargs_overload(:list_prepared_statements_pages, ListPreparedStatementsRequest, ::Iterator(ListPreparedStatementsResponse))

    def list_prepared_statements_each_item(input : ListPreparedStatementsRequest) : ::Iterator(PreparedStatementSummary)
      list_prepared_statements_pages(input).flat_map do |page|
        page.prepared_statements || ::Array(PreparedStatementSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_prepared_statements_each_item, ListPreparedStatementsRequest, ::Iterator(PreparedStatementSummary))

    def list_query_executions_pages(input : ListQueryExecutionsRequest) : ::Iterator(ListQueryExecutionsResponse)
      Paginators::ListQueryExecutions.new(self, input)
    end

    define_kwargs_overload(:list_query_executions_pages, ListQueryExecutionsRequest, ::Iterator(ListQueryExecutionsResponse))

    def list_query_executions_each_item(input : ListQueryExecutionsRequest) : ::Iterator(::String)
      list_query_executions_pages(input).flat_map do |page|
        page.query_execution_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_query_executions_each_item, ListQueryExecutionsRequest, ::Iterator(::String))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(SessionSummary)
      list_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(SessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(SessionSummary))

    def list_system_table_statuses_pages(input : ListSystemTableStatusesRequest) : ::Iterator(ListSystemTableStatusesResponse)
      Paginators::ListSystemTableStatuses.new(self, input)
    end

    define_kwargs_overload(:list_system_table_statuses_pages, ListSystemTableStatusesRequest, ::Iterator(ListSystemTableStatusesResponse))

    def list_system_table_statuses_each_item(input : ListSystemTableStatusesRequest) : ::Iterator(SystemTableStatus)
      list_system_table_statuses_pages(input).flat_map do |page|
        page.items || ::Array(SystemTableStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_system_table_statuses_each_item, ListSystemTableStatusesRequest, ::Iterator(SystemTableStatus))

    def list_table_metadata_pages(input : ListTableMetadataRequest) : ::Iterator(ListTableMetadataResponse)
      Paginators::ListTableMetadata.new(self, input)
    end

    define_kwargs_overload(:list_table_metadata_pages, ListTableMetadataRequest, ::Iterator(ListTableMetadataResponse))

    def list_table_metadata_each_item(input : ListTableMetadataRequest) : ::Iterator(TableMetadata)
      list_table_metadata_pages(input).flat_map do |page|
        page.table_metadata_list || ::Array(TableMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_table_metadata_each_item, ListTableMetadataRequest, ::Iterator(TableMetadata))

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

    def list_work_groups_pages(input : ListWorkGroupsRequest) : ::Iterator(ListWorkGroupsResponse)
      Paginators::ListWorkGroups.new(self, input)
    end

    define_kwargs_overload(:list_work_groups_pages, ListWorkGroupsRequest, ::Iterator(ListWorkGroupsResponse))

    def list_work_groups_each_item(input : ListWorkGroupsRequest) : ::Iterator(WorkGroupSummary)
      list_work_groups_pages(input).flat_map do |page|
        page.work_groups || ::Array(WorkGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_work_groups_each_item, ListWorkGroupsRequest, ::Iterator(WorkGroupSummary))
    OPERATIONS = {
      {name: :batch_get_named_query, input: BatchGetNamedQueryRequest, output: BatchGetNamedQueryResponse, kind: :request},
      {name: :batch_get_prepared_statement, input: BatchGetPreparedStatementRequest, output: BatchGetPreparedStatementResponse, kind: :request},
      {name: :batch_get_query_execution, input: BatchGetQueryExecutionRequest, output: BatchGetQueryExecutionResponse, kind: :request},
      {name: :cancel_capacity_reservation, input: CancelCapacityReservationRequest, output: CancelCapacityReservationResponse, kind: :request},
      {name: :create_capacity_reservation, input: CreateCapacityReservationRequest, output: CreateCapacityReservationResponse, kind: :request},
      {name: :create_data_catalog, input: CreateDataCatalogRequest, output: CreateDataCatalogResponse, kind: :request},
      {name: :create_named_query, input: CreateNamedQueryRequest, output: CreateNamedQueryResponse, kind: :request},
      {name: :create_notebook, input: CreateNotebookRequest, output: CreateNotebookResponse, kind: :request},
      {name: :create_prepared_statement, input: CreatePreparedStatementRequest, output: CreatePreparedStatementResponse, kind: :request},
      {name: :create_presigned_notebook_url, input: CreatePresignedNotebookUrlRequest, output: CreatePresignedNotebookUrlResponse, kind: :request},
      {name: :create_system_table_configuration, input: CreateSystemTableConfigurationRequest, output: CreateSystemTableConfigurationResponse, kind: :request},
      {name: :create_work_group, input: CreateWorkGroupRequest, output: CreateWorkGroupResponse, kind: :request},
      {name: :delete_capacity_reservation, input: DeleteCapacityReservationRequest, output: DeleteCapacityReservationResponse, kind: :request},
      {name: :delete_data_catalog, input: DeleteDataCatalogRequest, output: DeleteDataCatalogResponse, kind: :request},
      {name: :delete_named_query, input: DeleteNamedQueryRequest, output: DeleteNamedQueryResponse, kind: :request},
      {name: :delete_notebook, input: DeleteNotebookRequest, output: DeleteNotebookResponse, kind: :request},
      {name: :delete_prepared_statement, input: DeletePreparedStatementRequest, output: DeletePreparedStatementResponse, kind: :request},
      {name: :delete_system_table_configuration, input: DeleteSystemTableConfigurationRequest, output: DeleteSystemTableConfigurationResponse, kind: :request},
      {name: :delete_work_group, input: DeleteWorkGroupRequest, output: DeleteWorkGroupResponse, kind: :request},
      {name: :export_notebook, input: ExportNotebookRequest, output: ExportNotebookResponse, kind: :request},
      {name: :get_calculation_execution, input: GetCalculationExecutionRequest, output: GetCalculationExecutionResponse, kind: :request},
      {name: :get_calculation_execution_code, input: GetCalculationExecutionCodeRequest, output: GetCalculationExecutionCodeResponse, kind: :request},
      {name: :get_calculation_execution_status, input: GetCalculationExecutionStatusRequest, output: GetCalculationExecutionStatusResponse, kind: :request},
      {name: :get_capacity_assignment_configuration, input: GetCapacityAssignmentConfigurationRequest, output: GetCapacityAssignmentConfigurationResponse, kind: :request},
      {name: :get_capacity_reservation, input: GetCapacityReservationRequest, output: GetCapacityReservationResponse, kind: :request},
      {name: :get_database, input: GetDatabaseRequest, output: GetDatabaseResponse, kind: :request},
      {name: :get_data_catalog, input: GetDataCatalogRequest, output: GetDataCatalogResponse, kind: :request},
      {name: :get_named_query, input: GetNamedQueryRequest, output: GetNamedQueryResponse, kind: :request},
      {name: :get_notebook_metadata, input: GetNotebookMetadataRequest, output: GetNotebookMetadataResponse, kind: :request},
      {name: :get_prepared_statement, input: GetPreparedStatementRequest, output: GetPreparedStatementResponse, kind: :request},
      {name: :get_query_execution, input: GetQueryExecutionRequest, output: GetQueryExecutionResponse, kind: :request},
      {name: :get_query_results, input: GetQueryResultsRequest, output: GetQueryResultsResponse, kind: :request},
      {name: :get_query_result_stream, input: GetQueryResultStreamRequest, output: GetQueryResultStreamResponse, kind: :streaming},
      {name: :get_query_runtime_statistics, input: GetQueryRuntimeStatisticsRequest, output: GetQueryRuntimeStatisticsResponse, kind: :request},
      {name: :get_resource_dashboard, input: GetResourceDashboardRequest, output: GetResourceDashboardResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :get_session_endpoint, input: GetSessionEndpointRequest, output: GetSessionEndpointResponse, kind: :request},
      {name: :get_session_status, input: GetSessionStatusRequest, output: GetSessionStatusResponse, kind: :request},
      {name: :get_system_table_configuration, input: GetSystemTableConfigurationRequest, output: GetSystemTableConfigurationResponse, kind: :request},
      {name: :get_table_metadata, input: GetTableMetadataRequest, output: GetTableMetadataResponse, kind: :request},
      {name: :get_work_group, input: GetWorkGroupRequest, output: GetWorkGroupResponse, kind: :request},
      {name: :import_notebook, input: ImportNotebookRequest, output: ImportNotebookResponse, kind: :request},
      {name: :list_application_dpu_sizes, input: ListApplicationDPUSizesRequest, output: ListApplicationDPUSizesResponse, kind: :request},
      {name: :list_calculation_executions, input: ListCalculationExecutionsRequest, output: ListCalculationExecutionsResponse, kind: :request},
      {name: :list_capacity_reservations, input: ListCapacityReservationsRequest, output: ListCapacityReservationsResponse, kind: :request},
      {name: :list_databases, input: ListDatabasesRequest, output: ListDatabasesResponse, kind: :request},
      {name: :list_data_catalogs, input: ListDataCatalogsRequest, output: ListDataCatalogsResponse, kind: :request},
      {name: :list_engine_versions, input: ListEngineVersionsRequest, output: ListEngineVersionsResponse, kind: :request},
      {name: :list_executors, input: ListExecutorsRequest, output: ListExecutorsResponse, kind: :request},
      {name: :list_named_queries, input: ListNamedQueriesRequest, output: ListNamedQueriesResponse, kind: :request},
      {name: :list_notebook_metadata, input: ListNotebookMetadataRequest, output: ListNotebookMetadataResponse, kind: :request},
      {name: :list_notebook_sessions, input: ListNotebookSessionsRequest, output: ListNotebookSessionsResponse, kind: :request},
      {name: :list_prepared_statements, input: ListPreparedStatementsRequest, output: ListPreparedStatementsResponse, kind: :request},
      {name: :list_query_executions, input: ListQueryExecutionsRequest, output: ListQueryExecutionsResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :list_system_table_statuses, input: ListSystemTableStatusesRequest, output: ListSystemTableStatusesResponse, kind: :request},
      {name: :list_table_metadata, input: ListTableMetadataRequest, output: ListTableMetadataResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_work_groups, input: ListWorkGroupsRequest, output: ListWorkGroupsResponse, kind: :request},
      {name: :put_capacity_assignment_configuration, input: PutCapacityAssignmentConfigurationRequest, output: PutCapacityAssignmentConfigurationResponse, kind: :request},
      {name: :start_calculation_execution, input: StartCalculationExecutionRequest, output: StartCalculationExecutionResponse, kind: :request},
      {name: :start_query_execution, input: StartQueryExecutionRequest, output: StartQueryExecutionResponse, kind: :request},
      {name: :start_session, input: StartSessionRequest, output: StartSessionResponse, kind: :request},
      {name: :stop_calculation_execution, input: StopCalculationExecutionRequest, output: StopCalculationExecutionResponse, kind: :request},
      {name: :stop_query_execution, input: StopQueryExecutionRequest, output: StopQueryExecutionResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :terminate_session, input: TerminateSessionRequest, output: TerminateSessionResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_capacity_reservation, input: UpdateCapacityReservationRequest, output: UpdateCapacityReservationResponse, kind: :request},
      {name: :update_data_catalog, input: UpdateDataCatalogRequest, output: UpdateDataCatalogResponse, kind: :request},
      {name: :update_named_query, input: UpdateNamedQueryRequest, output: UpdateNamedQueryResponse, kind: :request},
      {name: :update_notebook, input: UpdateNotebookRequest, output: UpdateNotebookResponse, kind: :request},
      {name: :update_notebook_metadata, input: UpdateNotebookMetadataRequest, output: UpdateNotebookMetadataResponse, kind: :request},
      {name: :update_prepared_statement, input: UpdatePreparedStatementRequest, output: UpdatePreparedStatementResponse, kind: :request},
      {name: :update_system_table_configuration, input: UpdateSystemTableConfigurationRequest, output: UpdateSystemTableConfigurationResponse, kind: :request},
      {name: :update_work_group, input: UpdateWorkGroupRequest, output: UpdateWorkGroupResponse, kind: :request},
    }
  end
end
