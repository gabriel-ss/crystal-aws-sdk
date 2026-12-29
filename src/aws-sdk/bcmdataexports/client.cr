require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BCMDataExports
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSBillingAndCostManagementDataExports", "bcm-data-exports", "1.1", config, sdk_id: "BCM Data Exports")
    end

    # Exports data based on the source data update.
    json_operation get_execution, "GetExecution", ::AWS::BCMDataExports::GetExecutionRequest, ::AWS::BCMDataExports::GetExecutionResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the metadata for the specified table and table properties.
    # This includes the list of columns in the table schema, their data
    # types, and column descriptions.
    json_operation get_table, "GetTable", ::AWS::BCMDataExports::GetTableRequest, ::AWS::BCMDataExports::GetTableResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # Lists the historical executions for the export.
    json_operation list_executions, "ListExecutions", ::AWS::BCMDataExports::ListExecutionsRequest, ::AWS::BCMDataExports::ListExecutionsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all available tables in data exports.
    json_operation list_tables, "ListTables", ::AWS::BCMDataExports::ListTablesRequest, ::AWS::BCMDataExports::ListTablesResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    # List tags associated with an existing data export.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BCMDataExports::ListTagsForResourceRequest, ::AWS::BCMDataExports::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds tags for an existing data export definition.
    json_operation tag_resource, "TagResource", ::AWS::BCMDataExports::TagResourceRequest, ::AWS::BCMDataExports::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes tags associated with an existing data export definition.
    json_operation untag_resource, "UntagResource", ::AWS::BCMDataExports::UntagResourceRequest, ::AWS::BCMDataExports::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a data export and specifies the data query, the delivery
    # preference, and any optional resource tags.
    #
    # A `DataQuery` consists of both a `QueryStatement` and
    # `TableConfigurations`.
    #
    # The `QueryStatement` is an SQL statement. Data Exports only supports a
    # limited subset of the SQL syntax. For more information on the SQL
    # syntax that is supported, see [Data
    # query](https://docs.aws.amazon.com/cur/latest/userguide/de-data-query.html).
    # To view the available tables and columns, see the [Data Exports table
    # dictionary](https://docs.aws.amazon.com/cur/latest/userguide/de-table-dictionary.html).
    #
    # The `TableConfigurations` is a collection of specified
    # `TableProperties` for the table being queried in the `QueryStatement`.
    # TableProperties are additional configurations you can provide to
    # change the data and schema of a table. Each table can have different
    # TableProperties. However, tables are not required to have any
    # TableProperties. Each table property has a default value that it
    # assumes if not specified. For more information on table
    # configurations, see [Data
    # query](https://docs.aws.amazon.com/cur/latest/userguide/de-data-query.html).
    # To view the table properties available for each table, see the [Data
    # Exports table
    # dictionary](https://docs.aws.amazon.com/cur/latest/userguide/de-table-dictionary.html)
    # or use the `ListTables` API to get a response of all tables and their
    # available properties.
    json_operation create_export, "CreateExport", ::AWS::BCMDataExports::CreateExportRequest, ::AWS::BCMDataExports::CreateExportResponse,
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Views the definition of an existing data export.
    json_operation get_export, "GetExport", ::AWS::BCMDataExports::GetExportRequest, ::AWS::BCMDataExports::GetExportResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing data export by overwriting all export parameters.
    # All export parameters must be provided in the UpdateExport request.
    json_operation update_export, "UpdateExport", ::AWS::BCMDataExports::UpdateExportRequest, ::AWS::BCMDataExports::UpdateExportResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an existing data export.
    json_operation delete_export, "DeleteExport", ::AWS::BCMDataExports::DeleteExportRequest, ::AWS::BCMDataExports::DeleteExportResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all data export definitions.
    json_operation list_exports, "ListExports", ::AWS::BCMDataExports::ListExportsRequest, ::AWS::BCMDataExports::ListExportsResponse,
      errors: [InternalServerException, ThrottlingException, ValidationException]

    def list_executions_pages(input : ListExecutionsRequest) : ::Iterator(ListExecutionsResponse)
      Paginators::ListExecutions.new(self, input)
    end

    define_kwargs_overload(:list_executions_pages, ListExecutionsRequest, ::Iterator(ListExecutionsResponse))

    def list_executions_each_item(input : ListExecutionsRequest) : ::Iterator(ExecutionReference)
      list_executions_pages(input).flat_map do |page|
        page.executions || ::Array(ExecutionReference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_executions_each_item, ListExecutionsRequest, ::Iterator(ExecutionReference))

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

    def list_exports_pages(input : ListExportsRequest) : ::Iterator(ListExportsResponse)
      Paginators::ListExports.new(self, input)
    end

    define_kwargs_overload(:list_exports_pages, ListExportsRequest, ::Iterator(ListExportsResponse))

    def list_exports_each_item(input : ListExportsRequest) : ::Iterator(ExportReference)
      list_exports_pages(input).flat_map do |page|
        page.exports || ::Array(ExportReference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exports_each_item, ListExportsRequest, ::Iterator(ExportReference))
    OPERATIONS = {
      {name: :get_execution, input: GetExecutionRequest, output: GetExecutionResponse, kind: :request},
      {name: :get_table, input: GetTableRequest, output: GetTableResponse, kind: :request},
      {name: :list_executions, input: ListExecutionsRequest, output: ListExecutionsResponse, kind: :request},
      {name: :list_tables, input: ListTablesRequest, output: ListTablesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_export, input: CreateExportRequest, output: CreateExportResponse, kind: :request},
      {name: :get_export, input: GetExportRequest, output: GetExportResponse, kind: :request},
      {name: :update_export, input: UpdateExportRequest, output: UpdateExportResponse, kind: :request},
      {name: :delete_export, input: DeleteExportRequest, output: DeleteExportResponse, kind: :request},
      {name: :list_exports, input: ListExportsRequest, output: ListExportsResponse, kind: :request},
    }
  end
end
