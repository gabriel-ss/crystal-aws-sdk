require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::RedshiftData
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("RedshiftData", "redshift-data", "1.1", config, sdk_id: "Redshift Data")
    end

    # Runs one or more SQL statements, which can be data manipulation
    # language (DML) or data definition language (DDL). Depending on the
    # authorization method, use one of the following combinations of request
    # parameters:
    #
    # - Secrets Manager - when connecting to a cluster, provide the
    #   `secret-arn` of a secret stored in Secrets Manager which has
    #   `username` and `password`. The specified secret contains credentials
    #   to connect to the `database` you specify. When you are connecting to
    #   a cluster, you also supply the database name, If you provide a
    #   cluster identifier (`dbClusterIdentifier`), it must match the
    #   cluster identifier stored in the secret. When you are connecting to
    #   a serverless workgroup, you also supply the database name.
    # - Temporary credentials - when connecting to your data warehouse,
    #   choose one of the following options: When connecting to a serverless
    #   workgroup, specify the workgroup name and database name. The
    #   database user name is derived from the IAM identity. For example,
    #   `arn:iam::123456789012:user:foo` has the database user name
    #   `IAM:foo`. Also, permission to call the
    #   `redshift-serverless:GetCredentials` operation is required.
    # - When connecting to a cluster as an IAM identity, specify the cluster
    #   identifier and the database name. The database user name is derived
    #   from the IAM identity. For example, `arn:iam::123456789012:user:foo`
    #   has the database user name `IAM:foo`. Also, permission to call the
    #   `redshift:GetClusterCredentialsWithIAM` operation is required.
    # - When connecting to a cluster as a database user, specify the cluster
    #   identifier, the database name, and the database user name. Also,
    #   permission to call the `redshift:GetClusterCredentials` operation is
    #   required.
    #
    # Express configuration - to run SQL on Amazon Redshift Serverless with
    # express configuration, omit `ClusterIdentifier` and `WorkgroupName`,
    # or set `WorkgroupName` to `express-default`. The Data API signs in
    # with your IAM identity. Also, permission to call the
    # `redshift-serverless:GetCredentials` operation is required.
    # `SecretArn` isn't supported. Omit `Database` to use `dev`, or specify
    # `dev` or an external database in the format `database@catalog`.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation batch_execute_statement, "BatchExecuteStatement", ::AWS::RedshiftData::BatchExecuteStatementRequest, ::AWS::RedshiftData::BatchExecuteStatementResponse,
      errors: [ActiveSessionsExceededException, ActiveStatementsExceededException, BatchExecuteStatementException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Cancels a running query. To be canceled, a query must be running.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation cancel_statement, "CancelStatement", ::AWS::RedshiftData::CancelStatementRequest, ::AWS::RedshiftData::CancelStatementResponse,
      errors: [DatabaseConnectionException, InternalServerException, QueryTimeoutException, ResourceNotFoundException, ValidationException]

    # Describes the details about a specific instance when a query was run
    # by the Amazon Redshift Data API. The information includes when the
    # query started, when it finished, the query status, the number of rows
    # returned, and the SQL statement.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation describe_statement, "DescribeStatement", ::AWS::RedshiftData::DescribeStatementRequest, ::AWS::RedshiftData::DescribeStatementResponse,
      errors: [ActiveWaitingRequestsExceededException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Describes the detailed information about a table from metadata in the
    # cluster. The information includes its columns. A token is returned to
    # page through the column list. Depending on the authorization method,
    # use one of the following combinations of request parameters:
    #
    # - Secrets Manager - when connecting to a cluster, provide the
    #   `secret-arn` of a secret stored in Secrets Manager which has
    #   `username` and `password`. The specified secret contains credentials
    #   to connect to the `database` you specify. When you are connecting to
    #   a cluster, you also supply the database name, If you provide a
    #   cluster identifier (`dbClusterIdentifier`), it must match the
    #   cluster identifier stored in the secret. When you are connecting to
    #   a serverless workgroup, you also supply the database name.
    # - Temporary credentials - when connecting to your data warehouse,
    #   choose one of the following options: When connecting to a serverless
    #   workgroup, specify the workgroup name and database name. The
    #   database user name is derived from the IAM identity. For example,
    #   `arn:iam::123456789012:user:foo` has the database user name
    #   `IAM:foo`. Also, permission to call the
    #   `redshift-serverless:GetCredentials` operation is required.
    # - When connecting to a cluster as an IAM identity, specify the cluster
    #   identifier and the database name. The database user name is derived
    #   from the IAM identity. For example, `arn:iam::123456789012:user:foo`
    #   has the database user name `IAM:foo`. Also, permission to call the
    #   `redshift:GetClusterCredentialsWithIAM` operation is required.
    # - When connecting to a cluster as a database user, specify the cluster
    #   identifier, the database name, and the database user name. Also,
    #   permission to call the `redshift:GetClusterCredentials` operation is
    #   required.
    #
    # Express configuration - to look up schemas, tables, or columns in
    # Amazon Redshift Serverless with express configuration, set `Database`
    # to the database that contains them, and omit `ClusterIdentifier` and
    # `WorkgroupName` or set `WorkgroupName` to `express-default`. Access
    # uses your IAM identity. Also, permission to call the
    # `redshift-serverless:GetCredentials` operation is required.
    # `SecretArn` and `ConnectedDatabase` aren't supported.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation describe_table, "DescribeTable", ::AWS::RedshiftData::DescribeTableRequest, ::AWS::RedshiftData::DescribeTableResponse,
      errors: [DatabaseConnectionException, InternalServerException, QueryTimeoutException, ResourceNotFoundException, ValidationException]

    # Runs an SQL statement, which can be data manipulation language (DML)
    # or data definition language (DDL). This statement must be a single SQL
    # statement. Depending on the authorization method, use one of the
    # following combinations of request parameters:
    #
    # - Secrets Manager - when connecting to a cluster, provide the
    #   `secret-arn` of a secret stored in Secrets Manager which has
    #   `username` and `password`. The specified secret contains credentials
    #   to connect to the `database` you specify. When you are connecting to
    #   a cluster, you also supply the database name, If you provide a
    #   cluster identifier (`dbClusterIdentifier`), it must match the
    #   cluster identifier stored in the secret. When you are connecting to
    #   a serverless workgroup, you also supply the database name.
    # - Temporary credentials - when connecting to your data warehouse,
    #   choose one of the following options: When connecting to a serverless
    #   workgroup, specify the workgroup name and database name. The
    #   database user name is derived from the IAM identity. For example,
    #   `arn:iam::123456789012:user:foo` has the database user name
    #   `IAM:foo`. Also, permission to call the
    #   `redshift-serverless:GetCredentials` operation is required.
    # - When connecting to a cluster as an IAM identity, specify the cluster
    #   identifier and the database name. The database user name is derived
    #   from the IAM identity. For example, `arn:iam::123456789012:user:foo`
    #   has the database user name `IAM:foo`. Also, permission to call the
    #   `redshift:GetClusterCredentialsWithIAM` operation is required.
    # - When connecting to a cluster as a database user, specify the cluster
    #   identifier, the database name, and the database user name. Also,
    #   permission to call the `redshift:GetClusterCredentials` operation is
    #   required.
    #
    # Express configuration - to run SQL on Amazon Redshift Serverless with
    # express configuration, omit `ClusterIdentifier` and `WorkgroupName`,
    # or set `WorkgroupName` to `express-default`. The Data API signs in
    # with your IAM identity. Also, permission to call the
    # `redshift-serverless:GetCredentials` operation is required.
    # `SecretArn` isn't supported. Omit `Database` to use `dev`, or specify
    # `dev` or an external database in the format `database@catalog`.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation execute_statement, "ExecuteStatement", ::AWS::RedshiftData::ExecuteStatementRequest, ::AWS::RedshiftData::ExecuteStatementResponse,
      errors: [ActiveSessionsExceededException, ActiveStatementsExceededException, ExecuteStatementException, InternalServerException, ResourceNotFoundException, ValidationException],
      idempotency_token: true

    # Fetches the temporarily cached result of an SQL statement in JSON
    # format. The `ExecuteStatement` or `BatchExecuteStatement` operation
    # that ran the SQL statement must have specified `ResultFormat` as
    # `JSON` , or let the format default to JSON. A token is returned to
    # page through the statement results.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation get_statement_result, "GetStatementResult", ::AWS::RedshiftData::GetStatementResultRequest, ::AWS::RedshiftData::GetStatementResultResponse,
      errors: [ActiveWaitingRequestsExceededException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Fetches the temporarily cached result of an SQL statement in CSV
    # format. The `ExecuteStatement` or `BatchExecuteStatement` operation
    # that ran the SQL statement must have specified `ResultFormat` as
    # `CSV`. A token is returned to page through the statement results.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation get_statement_result_v2, "GetStatementResultV2", ::AWS::RedshiftData::GetStatementResultV2Request, ::AWS::RedshiftData::GetStatementResultV2Response,
      errors: [ActiveWaitingRequestsExceededException, InternalServerException, ResourceNotFoundException, ValidationException]

    # List the databases in a cluster. A token is returned to page through
    # the database list. Depending on the authorization method, use one of
    # the following combinations of request parameters:
    #
    # - Secrets Manager - when connecting to a cluster, provide the
    #   `secret-arn` of a secret stored in Secrets Manager which has
    #   `username` and `password`. The specified secret contains credentials
    #   to connect to the `database` you specify. When you are connecting to
    #   a cluster, you also supply the database name, If you provide a
    #   cluster identifier (`dbClusterIdentifier`), it must match the
    #   cluster identifier stored in the secret. When you are connecting to
    #   a serverless workgroup, you also supply the database name.
    # - Temporary credentials - when connecting to your data warehouse,
    #   choose one of the following options: When connecting to a serverless
    #   workgroup, specify the workgroup name and database name. The
    #   database user name is derived from the IAM identity. For example,
    #   `arn:iam::123456789012:user:foo` has the database user name
    #   `IAM:foo`. Also, permission to call the
    #   `redshift-serverless:GetCredentials` operation is required.
    # - When connecting to a cluster as an IAM identity, specify the cluster
    #   identifier and the database name. The database user name is derived
    #   from the IAM identity. For example, `arn:iam::123456789012:user:foo`
    #   has the database user name `IAM:foo`. Also, permission to call the
    #   `redshift:GetClusterCredentialsWithIAM` operation is required.
    # - When connecting to a cluster as a database user, specify the cluster
    #   identifier, the database name, and the database user name. Also,
    #   permission to call the `redshift:GetClusterCredentials` operation is
    #   required.
    #
    # Express configuration - to list the databases in Amazon Redshift
    # Serverless with express configuration, omit `ClusterIdentifier`,
    # `WorkgroupName`, and `Database`, or set only `WorkgroupName` to
    # `express-default`. The Data API uses your IAM identity, and
    # `SecretArn` isn't supported. Also, permission to call the
    # `redshift-serverless:GetCredentials` operation is required.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation list_databases, "ListDatabases", ::AWS::RedshiftData::ListDatabasesRequest, ::AWS::RedshiftData::ListDatabasesResponse,
      errors: [DatabaseConnectionException, InternalServerException, QueryTimeoutException, ResourceNotFoundException, ValidationException]

    # Lists the schemas in a database. A token is returned to page through
    # the schema list. Depending on the authorization method, use one of the
    # following combinations of request parameters:
    #
    # - Secrets Manager - when connecting to a cluster, provide the
    #   `secret-arn` of a secret stored in Secrets Manager which has
    #   `username` and `password`. The specified secret contains credentials
    #   to connect to the `database` you specify. When you are connecting to
    #   a cluster, you also supply the database name, If you provide a
    #   cluster identifier (`dbClusterIdentifier`), it must match the
    #   cluster identifier stored in the secret. When you are connecting to
    #   a serverless workgroup, you also supply the database name.
    # - Temporary credentials - when connecting to your data warehouse,
    #   choose one of the following options: When connecting to a serverless
    #   workgroup, specify the workgroup name and database name. The
    #   database user name is derived from the IAM identity. For example,
    #   `arn:iam::123456789012:user:foo` has the database user name
    #   `IAM:foo`. Also, permission to call the
    #   `redshift-serverless:GetCredentials` operation is required.
    # - When connecting to a cluster as an IAM identity, specify the cluster
    #   identifier and the database name. The database user name is derived
    #   from the IAM identity. For example, `arn:iam::123456789012:user:foo`
    #   has the database user name `IAM:foo`. Also, permission to call the
    #   `redshift:GetClusterCredentialsWithIAM` operation is required.
    # - When connecting to a cluster as a database user, specify the cluster
    #   identifier, the database name, and the database user name. Also,
    #   permission to call the `redshift:GetClusterCredentials` operation is
    #   required.
    #
    # Express configuration - to look up schemas, tables, or columns in
    # Amazon Redshift Serverless with express configuration, set `Database`
    # to the database that contains them, and omit `ClusterIdentifier` and
    # `WorkgroupName` or set `WorkgroupName` to `express-default`. Access
    # uses your IAM identity. Also, permission to call the
    # `redshift-serverless:GetCredentials` operation is required.
    # `SecretArn` and `ConnectedDatabase` aren't supported.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation list_schemas, "ListSchemas", ::AWS::RedshiftData::ListSchemasRequest, ::AWS::RedshiftData::ListSchemasResponse,
      errors: [DatabaseConnectionException, InternalServerException, QueryTimeoutException, ResourceNotFoundException, ValidationException]

    # Lists the sessions that the caller created in the last 24 hours. By
    # default, only sessions with a status of `AVAILABLE` or `BUSY` are
    # returned. You can filter the results by session status, compute target
    # (cluster or serverless workgroup), or database. To retrieve the
    # metadata for a single session, provide the `SessionId` parameter. Use
    # `NextToken` to page through the session list.
    #
    # Returns only the sessions that the caller created. When
    # identity-enhanced role sessions are used, you must provide either the
    # `ClusterIdentifier` or `WorkgroupName` parameter to ensure that the
    # IAM Identity Center user can only access the Amazon Redshift IAM
    # Identity Center applications they are assigned. For more information,
    # see [Trusted identity propagation
    # overview](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-overview.html).
    json_operation list_sessions, "ListSessions", ::AWS::RedshiftData::ListSessionsRequest, ::AWS::RedshiftData::ListSessionsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # List of SQL statements. By default, only finished statements are
    # shown. A token is returned to page through the statement list.
    #
    # When you use identity-enhanced role sessions to list statements, you
    # must provide either the `cluster-identifier` or `workgroup-name`
    # parameter. This ensures that the IdC user can only access the Amazon
    # Redshift IdC applications they are assigned. For more information, see
    # [Trusted identity propagation
    # overview](https://docs.aws.amazon.com/singlesignon/latest/userguide/trustedidentitypropagation-overview.html).
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation list_statements, "ListStatements", ::AWS::RedshiftData::ListStatementsRequest, ::AWS::RedshiftData::ListStatementsResponse,
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # List the tables in a database. If neither `SchemaPattern` nor
    # `TablePattern` are specified, then all tables in the database are
    # returned. A token is returned to page through the table list.
    # Depending on the authorization method, use one of the following
    # combinations of request parameters:
    #
    # - Secrets Manager - when connecting to a cluster, provide the
    #   `secret-arn` of a secret stored in Secrets Manager which has
    #   `username` and `password`. The specified secret contains credentials
    #   to connect to the `database` you specify. When you are connecting to
    #   a cluster, you also supply the database name, If you provide a
    #   cluster identifier (`dbClusterIdentifier`), it must match the
    #   cluster identifier stored in the secret. When you are connecting to
    #   a serverless workgroup, you also supply the database name.
    # - Temporary credentials - when connecting to your data warehouse,
    #   choose one of the following options: When connecting to a serverless
    #   workgroup, specify the workgroup name and database name. The
    #   database user name is derived from the IAM identity. For example,
    #   `arn:iam::123456789012:user:foo` has the database user name
    #   `IAM:foo`. Also, permission to call the
    #   `redshift-serverless:GetCredentials` operation is required.
    # - When connecting to a cluster as an IAM identity, specify the cluster
    #   identifier and the database name. The database user name is derived
    #   from the IAM identity. For example, `arn:iam::123456789012:user:foo`
    #   has the database user name `IAM:foo`. Also, permission to call the
    #   `redshift:GetClusterCredentialsWithIAM` operation is required.
    # - When connecting to a cluster as a database user, specify the cluster
    #   identifier, the database name, and the database user name. Also,
    #   permission to call the `redshift:GetClusterCredentials` operation is
    #   required.
    #
    # Express configuration - to look up schemas, tables, or columns in
    # Amazon Redshift Serverless with express configuration, set `Database`
    # to the database that contains them, and omit `ClusterIdentifier` and
    # `WorkgroupName` or set `WorkgroupName` to `express-default`. Access
    # uses your IAM identity. Also, permission to call the
    # `redshift-serverless:GetCredentials` operation is required.
    # `SecretArn` and `ConnectedDatabase` aren't supported.
    #
    # For more information about the Amazon Redshift Data API and CLI usage
    # examples, see [Using the Amazon Redshift Data
    # API](https://docs.aws.amazon.com/redshift/latest/mgmt/data-api.html)
    # in the *Amazon Redshift Management Guide*.
    json_operation list_tables, "ListTables", ::AWS::RedshiftData::ListTablesRequest, ::AWS::RedshiftData::ListTablesResponse,
      errors: [DatabaseConnectionException, InternalServerException, QueryTimeoutException, ResourceNotFoundException, ValidationException]

    def describe_table_pages(input : DescribeTableRequest) : ::Iterator(DescribeTableResponse)
      Paginators::DescribeTable.new(self, input)
    end

    define_kwargs_overload(:describe_table_pages, DescribeTableRequest, ::Iterator(DescribeTableResponse))

    def describe_table_each_item(input : DescribeTableRequest) : ::Iterator(ColumnMetadata)
      describe_table_pages(input).flat_map do |page|
        page.column_list || ::Array(ColumnMetadata?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_table_each_item, DescribeTableRequest, ::Iterator(ColumnMetadata))

    def get_statement_result_pages(input : GetStatementResultRequest) : ::Iterator(GetStatementResultResponse)
      Paginators::GetStatementResult.new(self, input)
    end

    define_kwargs_overload(:get_statement_result_pages, GetStatementResultRequest, ::Iterator(GetStatementResultResponse))

    def get_statement_result_each_item(input : GetStatementResultRequest) : ::Iterator(::Array(Field::Type))
      get_statement_result_pages(input).flat_map do |page|
        page.records || ::Array(::Array(Field::Type)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_statement_result_each_item, GetStatementResultRequest, ::Iterator(::Array(Field::Type)))

    def get_statement_result_v2_pages(input : GetStatementResultV2Request) : ::Iterator(GetStatementResultV2Response)
      Paginators::GetStatementResultV2.new(self, input)
    end

    define_kwargs_overload(:get_statement_result_v2_pages, GetStatementResultV2Request, ::Iterator(GetStatementResultV2Response))

    def get_statement_result_v2_each_item(input : GetStatementResultV2Request) : ::Iterator(QueryRecords::Type)
      get_statement_result_v2_pages(input).flat_map do |page|
        page.records || ::Array(QueryRecords::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_statement_result_v2_each_item, GetStatementResultV2Request, ::Iterator(QueryRecords::Type))

    def list_databases_pages(input : ListDatabasesRequest) : ::Iterator(ListDatabasesResponse)
      Paginators::ListDatabases.new(self, input)
    end

    define_kwargs_overload(:list_databases_pages, ListDatabasesRequest, ::Iterator(ListDatabasesResponse))

    def list_databases_each_item(input : ListDatabasesRequest) : ::Iterator(::String)
      list_databases_pages(input).flat_map do |page|
        page.databases || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_databases_each_item, ListDatabasesRequest, ::Iterator(::String))

    def list_schemas_pages(input : ListSchemasRequest) : ::Iterator(ListSchemasResponse)
      Paginators::ListSchemas.new(self, input)
    end

    define_kwargs_overload(:list_schemas_pages, ListSchemasRequest, ::Iterator(ListSchemasResponse))

    def list_schemas_each_item(input : ListSchemasRequest) : ::Iterator(::String)
      list_schemas_pages(input).flat_map do |page|
        page.schemas || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schemas_each_item, ListSchemasRequest, ::Iterator(::String))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(SessionData)
      list_sessions_pages(input).flat_map do |page|
        page.sessions || ::Array(SessionData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(SessionData))

    def list_statements_pages(input : ListStatementsRequest) : ::Iterator(ListStatementsResponse)
      Paginators::ListStatements.new(self, input)
    end

    define_kwargs_overload(:list_statements_pages, ListStatementsRequest, ::Iterator(ListStatementsResponse))

    def list_statements_each_item(input : ListStatementsRequest) : ::Iterator(StatementData)
      list_statements_pages(input).flat_map do |page|
        page.statements || ::Array(StatementData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_statements_each_item, ListStatementsRequest, ::Iterator(StatementData))

    def list_tables_pages(input : ListTablesRequest) : ::Iterator(ListTablesResponse)
      Paginators::ListTables.new(self, input)
    end

    define_kwargs_overload(:list_tables_pages, ListTablesRequest, ::Iterator(ListTablesResponse))

    def list_tables_each_item(input : ListTablesRequest) : ::Iterator(TableMember)
      list_tables_pages(input).flat_map do |page|
        page.tables || ::Array(TableMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tables_each_item, ListTablesRequest, ::Iterator(TableMember))
    OPERATIONS = {
      {name: :batch_execute_statement, input: BatchExecuteStatementRequest, output: BatchExecuteStatementResponse, kind: :request},
      {name: :cancel_statement, input: CancelStatementRequest, output: CancelStatementResponse, kind: :request},
      {name: :describe_statement, input: DescribeStatementRequest, output: DescribeStatementResponse, kind: :request},
      {name: :describe_table, input: DescribeTableRequest, output: DescribeTableResponse, kind: :request},
      {name: :execute_statement, input: ExecuteStatementRequest, output: ExecuteStatementResponse, kind: :request},
      {name: :get_statement_result, input: GetStatementResultRequest, output: GetStatementResultResponse, kind: :request},
      {name: :get_statement_result_v2, input: GetStatementResultV2Request, output: GetStatementResultV2Response, kind: :request},
      {name: :list_databases, input: ListDatabasesRequest, output: ListDatabasesResponse, kind: :request},
      {name: :list_schemas, input: ListSchemasRequest, output: ListSchemasResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :list_statements, input: ListStatementsRequest, output: ListStatementsResponse, kind: :request},
      {name: :list_tables, input: ListTablesRequest, output: ListTablesResponse, kind: :request},
    }
  end
end
