require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::RDSData
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "rds-data", sdk_id: "RDS Data")
    end

    # Runs a batch SQL statement over an array of data.
    #
    # You can run bulk update and insert operations for multiple records
    # using a DML statement with different parameter sets. Bulk operations
    # can provide a significant performance improvement over individual
    # insert and update operations.
    #
    # **Note:**
    #
    # If a call isn't part of a transaction because it doesn't include the
    # `transactionID` parameter, changes that result from the call are
    # committed automatically.
    #
    # There isn't a fixed upper limit on the number of parameter sets.
    # However, the maximum size of the HTTP request submitted through the
    # Data API is 4 MiB. If the request exceeds this limit, the Data API
    # returns an error and doesn't process the request. This 4-MiB limit
    # includes the size of the HTTP headers and the JSON notation in the
    # request. Thus, the number of parameter sets that you can include
    # depends on a combination of factors, such as the size of the SQL
    # statement and the size of each parameter set.
    #
    # The response size limit is 1 MiB. If the call returns more than 1 MiB
    # of response data, the call is terminated.
    rest_operation batch_execute_statement, "BatchExecuteStatement", ::AWS::RDSData::BatchExecuteStatementRequest, ::AWS::RDSData::BatchExecuteStatementResponse, "POST", "/BatchExecute",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, DatabaseErrorException, DatabaseNotFoundException, DatabaseResumingException, DatabaseUnavailableException, ForbiddenException, HttpEndpointNotEnabledException, InternalServerErrorException, InvalidResourceStateException, InvalidSecretException, SecretsErrorException, ServiceUnavailableError, StatementTimeoutException, TransactionNotFoundException]

    # Starts a SQL transaction.
    #
    # **Note:**
    #
    # A transaction can run for a maximum of 24 hours. A transaction is
    # terminated and rolled back automatically after 24 hours.
    #
    # A transaction times out if no calls use its transaction ID in three
    # minutes. If a transaction times out before it's committed, it's rolled
    # back automatically.
    #
    # For Aurora MySQL, DDL statements inside a transaction cause an
    # implicit commit. We recommend that you run each MySQL DDL statement in
    # a separate `ExecuteStatement` call with `continueAfterTimeout`
    # enabled.
    rest_operation begin_transaction, "BeginTransaction", ::AWS::RDSData::BeginTransactionRequest, ::AWS::RDSData::BeginTransactionResponse, "POST", "/BeginTransaction",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, DatabaseErrorException, DatabaseNotFoundException, DatabaseResumingException, DatabaseUnavailableException, ForbiddenException, HttpEndpointNotEnabledException, InternalServerErrorException, InvalidResourceStateException, InvalidSecretException, SecretsErrorException, ServiceUnavailableError, StatementTimeoutException, TransactionNotFoundException]

    # Ends a SQL transaction started with the `BeginTransaction` operation
    # and commits the changes.
    rest_operation commit_transaction, "CommitTransaction", ::AWS::RDSData::CommitTransactionRequest, ::AWS::RDSData::CommitTransactionResponse, "POST", "/CommitTransaction",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, DatabaseErrorException, DatabaseNotFoundException, DatabaseUnavailableException, ForbiddenException, HttpEndpointNotEnabledException, InternalServerErrorException, InvalidResourceStateException, InvalidSecretException, NotFoundException, SecretsErrorException, ServiceUnavailableError, StatementTimeoutException, TransactionNotFoundException]

    # **Deprecated since 2019-03-21.** The ExecuteSql API is deprecated,
    # please use the ExecuteStatement API.
    #
    # Runs one or more SQL statements.
    #
    # **Note:**
    #
    # This operation is deprecated. Please use the `BatchExecuteStatement`
    # or `ExecuteStatement` operation.
    @[Deprecated("The ExecuteSql API is deprecated, please use the ExecuteStatement API. (since 2019-03-21)")]
    rest_operation execute_sql, "ExecuteSql", ::AWS::RDSData::ExecuteSqlRequest, ::AWS::RDSData::ExecuteSqlResponse, "POST", "/ExecuteSql",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, InternalServerErrorException, ServiceUnavailableError]

    # Runs a SQL statement against a database.
    #
    # **Note:**
    #
    # If a call isn't part of a transaction because it doesn't include the
    # `transactionID` parameter, changes that result from the call are
    # committed automatically.
    #
    # If the binary response data from the database is more than 1 MB, the
    # call is terminated.
    rest_operation execute_statement, "ExecuteStatement", ::AWS::RDSData::ExecuteStatementRequest, ::AWS::RDSData::ExecuteStatementResponse, "POST", "/Execute",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, DatabaseErrorException, DatabaseNotFoundException, DatabaseResumingException, DatabaseUnavailableException, ForbiddenException, HttpEndpointNotEnabledException, InternalServerErrorException, InvalidResourceStateException, InvalidSecretException, SecretsErrorException, ServiceUnavailableError, StatementTimeoutException, TransactionNotFoundException, UnsupportedResultException]

    # Performs a rollback of a transaction. Rolling back a transaction
    # cancels its changes.
    rest_operation rollback_transaction, "RollbackTransaction", ::AWS::RDSData::RollbackTransactionRequest, ::AWS::RDSData::RollbackTransactionResponse, "POST", "/RollbackTransaction",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, DatabaseErrorException, DatabaseNotFoundException, DatabaseUnavailableException, ForbiddenException, HttpEndpointNotEnabledException, InternalServerErrorException, InvalidResourceStateException, InvalidSecretException, NotFoundException, SecretsErrorException, ServiceUnavailableError, StatementTimeoutException, TransactionNotFoundException]

    OPERATIONS = {
      {name: :batch_execute_statement, input: BatchExecuteStatementRequest, output: BatchExecuteStatementResponse, kind: :request},
      {name: :begin_transaction, input: BeginTransactionRequest, output: BeginTransactionResponse, kind: :request},
      {name: :commit_transaction, input: CommitTransactionRequest, output: CommitTransactionResponse, kind: :request},
      {name: :execute_sql, input: ExecuteSqlRequest, output: ExecuteSqlResponse, kind: :request},
      {name: :execute_statement, input: ExecuteStatementRequest, output: ExecuteStatementResponse, kind: :request},
      {name: :rollback_transaction, input: RollbackTransactionRequest, output: RollbackTransactionResponse, kind: :request},
    }
  end
end
