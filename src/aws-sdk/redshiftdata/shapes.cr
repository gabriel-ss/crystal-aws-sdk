require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RedshiftData
  struct ActiveSessionsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Amazon Redshift Data API operation failed because the maximum number
  # of active sessions exceeded.
  class ActiveSessionsExceededException < ServiceError
    json_error ActiveSessionsExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ActiveStatementsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of active statements exceeds the limit.
  class ActiveStatementsExceededException < ServiceError
    json_error ActiveStatementsExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ActiveWaitingRequestsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of active requests with `WaitTimeSeconds` for the same SQL
  # statement exceeds the limit.
  class ActiveWaitingRequestsExceededException < ServiceError
    json_error ActiveWaitingRequestsExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct BatchExecuteStatementExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # Statement identifier of the exception.
    member statement_id : ::String, "StatementId"

    define_shape_methods
  end

  # An SQL statement encountered an environmental error while running.
  class BatchExecuteStatementException < ServiceError
    json_error BatchExecuteStatementExceptionPayload, message: message, message_key: "Message"
  end

  class BatchExecuteStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more SQL statements to run. The SQL statements run serially in
    # the order of the array. Subsequent SQL statements don't start until
    # the previous statement in the array completes. By default, the SQL
    # statements are run as a single transaction. If any SQL statement
    # fails, all work is rolled back. To change this behavior, see the
    # `ExecutionMode` parameter.
    member sqls : ::Array(::String), "Sqls", required: true

    # The cluster identifier. This parameter is required when connecting to
    # a cluster and authenticating using either Secrets Manager or temporary
    # credentials.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The name or ARN of the secret that enables access to the database.
    # This parameter is required when authenticating using Secrets Manager.
    member secret_arn : ::String, "SecretArn"

    # The database user name. This parameter is required when connecting to
    # a cluster as a database user and authenticating using temporary
    # credentials.
    member db_user : ::String, "DbUser"

    # The name of the database. This parameter is required when
    # authenticating using either Secrets Manager or temporary credentials.
    # When connecting to Amazon Redshift Serverless with express
    # configuration, this parameter is optional and defaults to `dev`; you
    # can also specify `dev` or an external database in the format
    # `database@catalog`.
    member database : ::String, "Database"

    # A value that indicates whether to send an event to the Amazon
    # EventBridge event bus after the SQL statements run.
    member with_event : ::Bool, "WithEvent"

    # The name of the SQL statements. You can name the SQL statements when
    # you create them to identify the query.
    member statement_name : ::String, "StatementName"

    # The parameters for the SQL statements. The parameters are available to
    # all SQL statements in the batch. Each statement can reference any
    # subset of the provided parameters. Each provided parameter must be
    # referenced by at least one SQL statement in the batch.
    member parameters : ::Array(AWS::RedshiftData::SqlParameter), "Parameters"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # parameter is required when connecting to a serverless workgroup and
    # authenticating using either Secrets Manager or temporary credentials.
    member workgroup_name : ::String, "WorkgroupName"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # The data format of the result of the SQL statement. If no format is
    # specified, the default is JSON.
    member result_format : (AWS::RedshiftData::ResultFormatString | ::String), "ResultFormat", converter: AWS::RedshiftData::Converters::ResultFormatString

    # The number of seconds to keep the session alive after the query
    # finishes. The maximum time a session can keep alive is 24 hours. After
    # 24 hours, the session is forced closed and the query is terminated.
    member session_keep_alive_seconds : ::Int32, "SessionKeepAliveSeconds"

    # The session identifier of the query.
    member session_id : ::String, "SessionId"

    # Determines how the SQL statements in the batch are run. If set to
    # `TRANSACTION` (the default), all SQL statements are run as a single
    # transaction and they are committed or rolled back together. If set to
    # `AUTO_COMMIT`, each SQL statement is committed individually, and a
    # failure of one statement does not affect the others.
    member execution_mode : (AWS::RedshiftData::ExecutionMode | ::String), "ExecutionMode", converter: AWS::RedshiftData::Converters::ExecutionMode

    # The number of seconds to wait for all SQL statements in the batch to
    # complete execution before returning the response. If the SQL
    # statements do not complete within the specified time, the response
    # returns the current status. The maximum value is 30 seconds.
    member wait_time_seconds : ::Int32, "WaitTimeSeconds"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class BatchExecuteStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the SQL statement whose results are to be fetched.
    # This value is a universally unique identifier (UUID) generated by
    # Amazon Redshift Data API. This identifier is returned by
    # `BatchExecuteStatment`.
    member id : ::String, "Id"

    # The date and time (UTC) the statement was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The cluster identifier. This element is not returned when connecting
    # to a serverless workgroup.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The database user name.
    member db_user : ::String, "DbUser"

    # A list of colon (:) separated names of database groups.
    member db_groups : ::Array(::String), "DbGroups"

    # The name of the database.
    member database : ::String, "Database"

    # The name or ARN of the secret that enables access to the database.
    member secret_arn : ::String, "SecretArn"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # element is not returned when connecting to a provisioned cluster.
    member workgroup_name : ::String, "WorkgroupName"

    # The session identifier of the query.
    member session_id : ::String, "SessionId"

    # The status of the SQL statement. Status values are defined as follows:
    #
    # - ABORTED - The query run was stopped by the user.
    # - FAILED - The query run failed.
    # - FINISHED - The query has finished running.
    # - PICKED - The query has been chosen to be run.
    # - STARTED - The query run has started.
    # - SUBMITTED - The query was submitted, but not yet processed.
    member status : (AWS::RedshiftData::StatementStatusString | ::String), "Status", converter: AWS::RedshiftData::Converters::StatementStatusString

    # The process identifier from Amazon Redshift.
    member redshift_pid : ::Int64, "RedshiftPid"

    # A value that indicates whether the statement has a result set. The
    # result set can be empty. The value is true for an empty result set.
    # The value is true if any substatement returns a result set.
    member has_result_set : ::Bool, "HasResultSet"

    define_shape_methods
  end

  class CancelStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the SQL statement to cancel. This value is a
    # universally unique identifier (UUID) generated by Amazon Redshift Data
    # API. This identifier is returned by `BatchExecuteStatment`,
    # `ExecuteStatment`, and `ListStatements`.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class CancelStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value that indicates whether the cancel statement succeeded (true).
    member status : ::Bool, "Status"

    define_shape_methods
  end

  # The properties (metadata) of a column.
  class ColumnMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value that indicates whether the column is case-sensitive.
    member is_case_sensitive : ::Bool, "isCaseSensitive", default: false

    # A value that indicates whether the column contains currency values.
    member is_currency : ::Bool, "isCurrency", default: false

    # A value that indicates whether an integer column is signed.
    member is_signed : ::Bool, "isSigned", default: false

    # The label for the column.
    member label : ::String, "label"

    # The name of the column.
    member name : ::String, "name"

    # A value that indicates whether the column is nullable.
    member nullable : ::Int32, "nullable", default: 0

    # The precision value of a decimal number column, or the column length
    # for a non-numeric column.
    member precision : ::Int32, "precision", default: 0

    # The scale value of a decimal number column.
    member scale : ::Int32, "scale", default: 0

    # The name of the schema that contains the table that includes the
    # column.
    member schema_name : ::String, "schemaName"

    # The name of the table that includes the column.
    member table_name : ::String, "tableName"

    # The database-specific data type of the column.
    member type_name : ::String, "typeName"

    # The length of the column.
    member length : ::Int32, "length", default: 0

    # The default value of the column.
    member column_default : ::String, "columnDefault"

    define_shape_methods
  end

  struct DatabaseConnectionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # Connection to a database failed.
  class DatabaseConnectionException < ServiceError
    json_error DatabaseConnectionExceptionPayload, message: message, message_key: "Message"
  end

  class DescribeStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the SQL statement to describe. This value is a
    # universally unique identifier (UUID) generated by Amazon Redshift Data
    # API. A suffix indicates the number of the SQL statement. For example,
    # `d9b6c0c9-0747-4bf4-b142-e8883122f766:2` has a suffix of `:2` that
    # indicates the second SQL statement of a batch query. This identifier
    # is returned by `BatchExecuteStatment`, `ExecuteStatement`, and
    # `ListStatements`.
    member id : ::String, "Id", required: true

    # The number of seconds to wait for the SQL statement to complete
    # execution before returning the description. The maximum value is 30
    # seconds.
    member wait_time_seconds : ::Int32, "WaitTimeSeconds"

    define_shape_methods
  end

  class DescribeStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the SQL statement described. This value is a
    # universally unique identifier (UUID) generated by Amazon Redshift Data
    # API.
    member id : ::String, "Id", required: true

    # The name or Amazon Resource Name (ARN) of the secret that enables
    # access to the database.
    member secret_arn : ::String, "SecretArn"

    # The database user name.
    member db_user : ::String, "DbUser"

    # The name of the database.
    member database : ::String, "Database"

    # The cluster identifier.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The amount of time in nanoseconds that the statement ran.
    member duration : ::Int64, "Duration", default: 0_i64

    # The error message from the cluster if the SQL statement encountered an
    # error while running.
    member error : ::String, "Error"

    # The status of the SQL statement being described. Status values are
    # defined as follows:
    #
    # - ABORTED - The query run was stopped by the user.
    # - ALL - A status value that includes all query statuses. This value
    #   can be used to filter results.
    # - FAILED - The query run failed.
    # - FINISHED - The query has finished running.
    # - PICKED - The query has been chosen to be run.
    # - STARTED - The query run has started.
    # - SUBMITTED - The query was submitted, but not yet processed.
    member status : (AWS::RedshiftData::StatusString | ::String), "Status", converter: AWS::RedshiftData::Converters::StatusString

    # The date and time (UTC) when the SQL statement was submitted to run.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time (UTC) that the metadata for the SQL statement was
    # last updated. An example is the time the status last changed.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The process identifier from Amazon Redshift.
    member redshift_pid : ::Int64, "RedshiftPid", default: 0_i64

    # A value that indicates whether the statement has a result set. The
    # result set can be empty. The value is true for an empty result set.
    # The value is true if any substatement returns a result set.
    member has_result_set : ::Bool, "HasResultSet"

    # The SQL statement text.
    member query_string : ::String, "QueryString"

    # Either the number of rows returned from the SQL statement or the
    # number of rows affected. If result size is greater than zero, the
    # result rows can be the number of rows affected by SQL statements such
    # as INSERT, UPDATE, DELETE, COPY, and others. A `-1` indicates the
    # value is null.
    member result_rows : ::Int64, "ResultRows", default: 0_i64

    # The size in bytes of the returned results. A `-1` indicates the value
    # is null.
    member result_size : ::Int64, "ResultSize", default: 0_i64

    # The identifier of the query generated by Amazon Redshift. These
    # identifiers are also available in the `query_id` column of the
    # `SYS_QUERY_HISTORY` system view.
    member redshift_query_id : ::Int64, "RedshiftQueryId", default: 0_i64

    # The global unique identifier of the query generated by Amazon
    # Redshift. These identifiers are also available in the `query_uuid`
    # column of the `SYS_QUERY_HISTORY` system view.
    member redshift_query_uuid : ::String, "RedshiftQueryUuid"

    # The parameters for the SQL statement.
    member query_parameters : ::Array(AWS::RedshiftData::SqlParameter), "QueryParameters"

    # The SQL statements from a multiple statement run.
    member sub_statements : ::Array(AWS::RedshiftData::SubStatementData), "SubStatements"

    # The serverless workgroup name or Amazon Resource Name (ARN).
    member workgroup_name : ::String, "WorkgroupName"

    # The data format of the result of the SQL statement.
    member result_format : (AWS::RedshiftData::ResultFormatString | ::String), "ResultFormat", converter: AWS::RedshiftData::Converters::ResultFormatString

    # The session identifier of the query.
    member session_id : ::String, "SessionId"

    # The execution mode of the batch request. `TRANSACTION` indicates all
    # SQL statements are run as a single transaction. `AUTO_COMMIT`
    # indicates each SQL statement is committed individually.
    member execution_mode : (AWS::RedshiftData::ExecutionMode | ::String), "ExecutionMode", converter: AWS::RedshiftData::Converters::ExecutionMode

    define_shape_methods
  end

  class DescribeTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster identifier. This parameter is required when connecting to
    # a cluster and authenticating using either Secrets Manager or temporary
    # credentials.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The name or ARN of the secret that enables access to the database.
    # This parameter is required when authenticating using Secrets Manager.
    member secret_arn : ::String, "SecretArn"

    # The database user name. This parameter is required when connecting to
    # a cluster as a database user and authenticating using temporary
    # credentials.
    member db_user : ::String, "DbUser"

    # **Required.**
    # The name of the database that contains the tables to be described. If
    # `ConnectedDatabase` is not specified, this is also the database to
    # connect to with your authentication credentials.
    member database : ::String, "Database", required: true

    # A database name. The connected database is specified when you connect
    # with your authentication credentials. This parameter isn't supported
    # when connecting to Amazon Redshift Serverless with express
    # configuration.
    member connected_database : ::String, "ConnectedDatabase"

    # The schema that contains the table. If no schema is specified, then
    # matching tables for all schemas are returned.
    member schema : ::String, "Schema"

    # The table name. If no table is specified, then all tables for all
    # matching schemas are returned. If no table and no schema is specified,
    # then all tables for all schemas in the database are returned
    member table : ::String, "Table"

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    # The maximum number of tables to return in the response. If more tables
    # exist than fit in one response, then `NextToken` is returned to page
    # through the results.
    member max_results : ::Int32, "MaxResults"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # parameter is required when connecting to a serverless workgroup and
    # authenticating using either Secrets Manager or temporary credentials.
    member workgroup_name : ::String, "WorkgroupName"

    define_shape_methods
  end

  class DescribeTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The table name.
    member table_name : ::String, "TableName"

    # A list of columns in the table.
    member column_list : ::Array(AWS::RedshiftData::ColumnMetadata), "ColumnList"

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ExecuteStatementExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "Message"

    # **Required.**
    # Statement identifier of the exception.
    member statement_id : ::String, "StatementId"

    define_shape_methods
  end

  # The SQL statement encountered an environmental error while running.
  class ExecuteStatementException < ServiceError
    json_error ExecuteStatementExceptionPayload, message: message, message_key: "Message"
  end

  class ExecuteStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SQL statement text to run.
    member sql : ::String, "Sql", required: true

    # The cluster identifier. This parameter is required when connecting to
    # a cluster and authenticating using either Secrets Manager or temporary
    # credentials.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The name or ARN of the secret that enables access to the database.
    # This parameter is required when authenticating using Secrets Manager.
    member secret_arn : ::String, "SecretArn"

    # The database user name. This parameter is required when connecting to
    # a cluster as a database user and authenticating using temporary
    # credentials.
    member db_user : ::String, "DbUser"

    # The name of the database. This parameter is required when
    # authenticating using either Secrets Manager or temporary credentials.
    # When connecting to Amazon Redshift Serverless with express
    # configuration, this parameter is optional and defaults to `dev`; you
    # can also specify `dev` or an external database in the format
    # `database@catalog`.
    member database : ::String, "Database"

    # A value that indicates whether to send an event to the Amazon
    # EventBridge event bus after the SQL statement runs.
    member with_event : ::Bool, "WithEvent"

    # The name of the SQL statement. You can name the SQL statement when you
    # create it to identify the query.
    member statement_name : ::String, "StatementName"

    # The parameters for the SQL statement.
    member parameters : ::Array(AWS::RedshiftData::SqlParameter), "Parameters"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # parameter is required when connecting to a serverless workgroup and
    # authenticating using either Secrets Manager or temporary credentials.
    member workgroup_name : ::String, "WorkgroupName"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    # The data format of the result of the SQL statement. If no format is
    # specified, the default is JSON.
    member result_format : (AWS::RedshiftData::ResultFormatString | ::String), "ResultFormat", converter: AWS::RedshiftData::Converters::ResultFormatString

    # The number of seconds to keep the session alive after the query
    # finishes. The maximum time a session can keep alive is 24 hours. After
    # 24 hours, the session is forced closed and the query is terminated.
    member session_keep_alive_seconds : ::Int32, "SessionKeepAliveSeconds"

    # The session identifier of the query.
    member session_id : ::String, "SessionId"

    # The number of seconds to wait for the SQL statement to complete
    # execution before returning the response. If the SQL statement does not
    # complete within the specified time, the response returns the current
    # status. The maximum value is 30 seconds.
    member wait_time_seconds : ::Int32, "WaitTimeSeconds"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ExecuteStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the SQL statement whose results are to be fetched.
    # This value is a universally unique identifier (UUID) generated by
    # Amazon Redshift Data API.
    member id : ::String, "Id"

    # The date and time (UTC) the statement was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The cluster identifier. This element is not returned when connecting
    # to a serverless workgroup.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The database user name.
    member db_user : ::String, "DbUser"

    # A list of colon (:) separated names of database groups.
    member db_groups : ::Array(::String), "DbGroups"

    # The name of the database.
    member database : ::String, "Database"

    # The name or ARN of the secret that enables access to the database.
    member secret_arn : ::String, "SecretArn"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # element is not returned when connecting to a provisioned cluster.
    member workgroup_name : ::String, "WorkgroupName"

    # The session identifier of the query.
    member session_id : ::String, "SessionId"

    # The status of the SQL statement. Status values are defined as follows:
    #
    # - ABORTED - The query run was stopped by the user.
    # - FAILED - The query run failed.
    # - FINISHED - The query has finished running.
    # - PICKED - The query has been chosen to be run.
    # - STARTED - The query run has started.
    # - SUBMITTED - The query was submitted, but not yet processed.
    member status : (AWS::RedshiftData::StatementStatusString | ::String), "Status", converter: AWS::RedshiftData::Converters::StatementStatusString

    # The process identifier from Amazon Redshift.
    member redshift_pid : ::Int64, "RedshiftPid"

    # A value that indicates whether the statement has a result set. The
    # result set can be empty. The value is true for an empty result set.
    member has_result_set : ::Bool, "HasResultSet"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftData::ExecutionMode, ExecutionMode,
    {Transaction, "TRANSACTION", ""},
    {AutoCommit, "AUTO_COMMIT", ""},
  )

  # A data value in a column.
  module Field
    module Readers
      define_variant_readers(
        {as_is_null, Variants::IsNull, ::Bool},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_string_value, Variants::StringValue, ::String},
        {as_blob_value, Variants::BlobValue, ::Bytes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A value that indicates whether the data is NULL.
      class IsNull
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_is_null, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A value of the Boolean data type.
      class BooleanValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A value of the long data type.
      class LongValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_value, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A value of the double data type.
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # A value of the string data type.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A value of the BLOB data type.
      class BlobValue
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_blob_value, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::IsNull | Variants::BooleanValue | Variants::LongValue | Variants::DoubleValue | Variants::StringValue | Variants::BlobValue | Unknown

    define_variant_factories(
      {is_null, IsNull, ::Bool},
      {boolean_value, BooleanValue, ::Bool},
      {long_value, LongValue, ::Int64},
      {double_value, DoubleValue, ::Float64},
      {string_value, StringValue, ::String},
      {blob_value, BlobValue, ::Bytes},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "isNull"       then Variants::IsNull.new(pull)
                 when "booleanValue" then Variants::BooleanValue.new(pull)
                 when "longValue"    then Variants::LongValue.new(pull)
                 when "doubleValue"  then Variants::DoubleValue.new(pull)
                 when "stringValue"  then Variants::StringValue.new(pull)
                 when "blobValue"    then Variants::BlobValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Field",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Field",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::IsNull       then "isNull"
              in Variants::BooleanValue then "booleanValue"
              in Variants::LongValue    then "longValue"
              in Variants::DoubleValue  then "doubleValue"
              in Variants::StringValue  then "stringValue"
              in Variants::BlobValue    then "blobValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RedshiftData::Field::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RedshiftData::Field.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RedshiftData::Field.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RedshiftData::Field.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RedshiftData::Field.to_json(__v, json) } }
        end
      end
    end
  end

  class GetStatementResultRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the SQL statement whose results are to be fetched.
    # This value is a universally unique identifier (UUID) generated by
    # Amazon Redshift Data API. A suffix indicates then number of the SQL
    # statement. For example, `d9b6c0c9-0747-4bf4-b142-e8883122f766:2` has a
    # suffix of `:2` that indicates the second SQL statement of a batch
    # query. This identifier is returned by `BatchExecuteStatment`,
    # `ExecuteStatment`, and `ListStatements`.
    member id : ::String, "Id", required: true

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    # The number of seconds to wait for the SQL statement to complete
    # execution before returning the result. The maximum value is 30
    # seconds.
    member wait_time_seconds : ::Int32, "WaitTimeSeconds"

    define_shape_methods
  end

  class GetStatementResultResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the SQL statement in JSON format.
    member records : ::Array(::Array(AWS::RedshiftData::Field::Type)), "Records", converter: ::JSON::ArrayConverter(AWS::RedshiftData::Field::JSONArrayConverter), required: true

    # The properties (metadata) of a column.
    member column_metadata : ::Array(AWS::RedshiftData::ColumnMetadata), "ColumnMetadata"

    # The total number of rows in the result set returned from a query. You
    # can use this number to estimate the number of calls to the
    # `GetStatementResult` operation needed to page through the results.
    member total_num_rows : ::Int64, "TotalNumRows", default: 0_i64

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetStatementResultV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the SQL statement whose results are to be fetched.
    # This value is a universally unique identifier (UUID) generated by
    # Amazon Redshift Data API. A suffix indicates then number of the SQL
    # statement. For example, `d9b6c0c9-0747-4bf4-b142-e8883122f766:2` has a
    # suffix of `:2` that indicates the second SQL statement of a batch
    # query. This identifier is returned by `BatchExecuteStatment`,
    # `ExecuteStatment`, and `ListStatements`.
    member id : ::String, "Id", required: true

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    # The number of seconds to wait for the SQL statement to complete
    # execution before returning the result. The maximum value is 30
    # seconds.
    member wait_time_seconds : ::Int32, "WaitTimeSeconds"

    define_shape_methods
  end

  class GetStatementResultV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the SQL statement in CSV format.
    member records : ::Array(AWS::RedshiftData::QueryRecords::Type), "Records", converter: AWS::RedshiftData::QueryRecords::JSONArrayConverter, required: true

    # The properties (metadata) of a column.
    member column_metadata : ::Array(AWS::RedshiftData::ColumnMetadata), "ColumnMetadata"

    # The total number of rows in the result set returned from a query. You
    # can use this number to estimate the number of calls to the
    # `GetStatementResultV2` operation needed to page through the results.
    member total_num_rows : ::Int64, "TotalNumRows", default: 0_i64

    # The data format of the result of the SQL statement.
    member result_format : (AWS::RedshiftData::ResultFormatString | ::String), "ResultFormat", converter: AWS::RedshiftData::Converters::ResultFormatString

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The Amazon Redshift Data API operation failed due to invalid input.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListDatabasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster identifier. This parameter is required when connecting to
    # a cluster and authenticating using either Secrets Manager or temporary
    # credentials.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The name of the database. This parameter is required when
    # authenticating using either Secrets Manager or temporary credentials.
    # This parameter isn't supported when connecting to Amazon Redshift
    # Serverless with express configuration.
    member database : ::String, "Database"

    # The name or ARN of the secret that enables access to the database.
    # This parameter is required when authenticating using Secrets Manager.
    member secret_arn : ::String, "SecretArn"

    # The database user name. This parameter is required when connecting to
    # a cluster as a database user and authenticating using temporary
    # credentials.
    member db_user : ::String, "DbUser"

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    # The maximum number of databases to return in the response. If more
    # databases exist than fit in one response, then `NextToken` is returned
    # to page through the results.
    member max_results : ::Int32, "MaxResults"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # parameter is required when connecting to a serverless workgroup and
    # authenticating using either Secrets Manager or temporary credentials.
    member workgroup_name : ::String, "WorkgroupName"

    define_shape_methods
  end

  class ListDatabasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of databases.
    member databases : ::Array(::String), "Databases"

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSchemasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster identifier. This parameter is required when connecting to
    # a cluster and authenticating using either Secrets Manager or temporary
    # credentials.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The name or ARN of the secret that enables access to the database.
    # This parameter is required when authenticating using Secrets Manager.
    member secret_arn : ::String, "SecretArn"

    # The database user name. This parameter is required when connecting to
    # a cluster as a database user and authenticating using temporary
    # credentials.
    member db_user : ::String, "DbUser"

    # **Required.**
    # The name of the database that contains the schemas to list. If
    # `ConnectedDatabase` is not specified, this is also the database to
    # connect to with your authentication credentials.
    member database : ::String, "Database", required: true

    # A database name. The connected database is specified when you connect
    # with your authentication credentials. This parameter isn't supported
    # when connecting to Amazon Redshift Serverless with express
    # configuration.
    member connected_database : ::String, "ConnectedDatabase"

    # A pattern to filter results by schema name. Within a schema pattern,
    # "%" means match any substring of 0 or more characters and "_" means
    # match any one character. Only schema name entries matching the search
    # pattern are returned.
    member schema_pattern : ::String, "SchemaPattern"

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    # The maximum number of schemas to return in the response. If more
    # schemas exist than fit in one response, then `NextToken` is returned
    # to page through the results.
    member max_results : ::Int32, "MaxResults"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # parameter is required when connecting to a serverless workgroup and
    # authenticating using either Secrets Manager or temporary credentials.
    member workgroup_name : ::String, "WorkgroupName"

    define_shape_methods
  end

  class ListSchemasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The schemas that match the request pattern.
    member schemas : ::Array(::String), "Schemas"

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    # The maximum number of sessions to return in the response. If more
    # sessions exist than fit in one response, the operation returns
    # `NextToken` to paginate the results.
    member max_results : ::Int32, "MaxResults"

    # The identifier of a specific session to return metadata for. This
    # value is a universally unique identifier (UUID) generated by Amazon
    # Redshift Data API. When you provide `SessionId`, you can't specify
    # `Status`, `ClusterIdentifier`, `WorkgroupName`, or `Database`.
    member session_id : ::String, "SessionId"

    # The status of the sessions to list. If no status is specified,
    # sessions with a status of `AVAILABLE` or `BUSY` are returned. Status
    # values are defined as follows:
    #
    # - AVAILABLE – The session is open and ready to run a SQL statement.
    # - BUSY – The session is currently running a SQL statement.
    # - CLOSED – The session is closed and can no longer run SQL
    #   statements.
    member status : (AWS::RedshiftData::SessionStatusString | ::String), "Status", converter: AWS::RedshiftData::Converters::SessionStatusString

    # Specifies whether to return all sessions created by the caller's IAM
    # role, including sessions from previous IAM sessions. If false, only
    # sessions created in the current IAM session are returned. The default
    # is true.
    member role_level : ::Bool, "RoleLevel"

    # The cluster identifier. Only sessions on this cluster are returned.
    # When providing `ClusterIdentifier`, then `WorkgroupName` can't be
    # specified.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The serverless workgroup name or Amazon Resource Name (ARN). Only
    # sessions on this workgroup are returned. When providing
    # `WorkgroupName`, then `ClusterIdentifier` can't be specified.
    member workgroup_name : ::String, "WorkgroupName"

    # The name of the database. Only sessions connected to this database are
    # returned.
    member database : ::String, "Database"

    define_shape_methods
  end

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sessions that match the request.
    member sessions : ::Array(AWS::RedshiftData::SessionData), "Sessions", required: true

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListStatementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    # The maximum number of SQL statements to return in the response. If
    # more SQL statements exist than fit in one response, then `NextToken`
    # is returned to page through the results.
    member max_results : ::Int32, "MaxResults"

    # The name of the SQL statement specified as input to
    # `BatchExecuteStatement` or `ExecuteStatement` to identify the query.
    # You can list multiple statements by providing a prefix that matches
    # the beginning of the statement name. For example, to list
    # myStatement1, myStatement2, myStatement3, and so on, then provide the
    # a value of `myStatement`. Data API does a case-sensitive match of SQL
    # statement names to the prefix value you provide.
    member statement_name : ::String, "StatementName"

    # The status of the SQL statement to list. Status values are defined as
    # follows:
    #
    # - ABORTED - The query run was stopped by the user.
    # - ALL - A status value that includes all query statuses. This value
    #   can be used to filter results.
    # - FAILED - The query run failed.
    # - FINISHED - The query has finished running.
    # - PICKED - The query has been chosen to be run.
    # - STARTED - The query run has started.
    # - SUBMITTED - The query was submitted, but not yet processed.
    member status : (AWS::RedshiftData::StatusString | ::String), "Status", converter: AWS::RedshiftData::Converters::StatusString

    # A value that filters which statements to return in the response. If
    # true, all statements run by the caller's IAM role are returned. If
    # false, only statements run by the caller's IAM role in the current IAM
    # session are returned. The default is true.
    member role_level : ::Bool, "RoleLevel"

    # The name of the database when listing statements run against a
    # `ClusterIdentifier` or `WorkgroupName`. When listing statements run
    # against the `express-default` workgroup, omit this parameter to list
    # statements for all databases, or specify `dev` or an external database
    # in the format `database@catalog`.
    member database : ::String, "Database"

    # The cluster identifier. Only statements that ran on this cluster are
    # returned. When providing `ClusterIdentifier`, then `WorkgroupName`
    # can't be specified.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The serverless workgroup name or Amazon Resource Name (ARN). Only
    # statements that ran on this workgroup are returned. When providing
    # `WorkgroupName`, then `ClusterIdentifier` can't be specified.
    member workgroup_name : ::String, "WorkgroupName"

    define_shape_methods
  end

  class ListStatementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SQL statements.
    member statements : ::Array(AWS::RedshiftData::StatementData), "Statements", required: true

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster identifier. This parameter is required when connecting to
    # a cluster and authenticating using either Secrets Manager or temporary
    # credentials.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The name or ARN of the secret that enables access to the database.
    # This parameter is required when authenticating using Secrets Manager.
    member secret_arn : ::String, "SecretArn"

    # The database user name. This parameter is required when connecting to
    # a cluster as a database user and authenticating using temporary
    # credentials.
    member db_user : ::String, "DbUser"

    # **Required.**
    # The name of the database that contains the tables to list. If
    # `ConnectedDatabase` is not specified, this is also the database to
    # connect to with your authentication credentials.
    member database : ::String, "Database", required: true

    # A database name. The connected database is specified when you connect
    # with your authentication credentials. This parameter isn't supported
    # when connecting to Amazon Redshift Serverless with express
    # configuration.
    member connected_database : ::String, "ConnectedDatabase"

    # A pattern to filter results by schema name. Within a schema pattern,
    # "%" means match any substring of 0 or more characters and "_" means
    # match any one character. Only schema name entries matching the search
    # pattern are returned. If `SchemaPattern` is not specified, then all
    # tables that match `TablePattern` are returned. If neither
    # `SchemaPattern` or `TablePattern` are specified, then all tables are
    # returned.
    member schema_pattern : ::String, "SchemaPattern"

    # A pattern to filter results by table name. Within a table pattern, "%"
    # means match any substring of 0 or more characters and "_" means match
    # any one character. Only table name entries matching the search pattern
    # are returned. If `TablePattern` is not specified, then all tables that
    # match `SchemaPattern`are returned. If neither `SchemaPattern` or
    # `TablePattern` are specified, then all tables are returned.
    member table_pattern : ::String, "TablePattern"

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    # The maximum number of tables to return in the response. If more tables
    # exist than fit in one response, then `NextToken` is returned to page
    # through the results.
    member max_results : ::Int32, "MaxResults"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # parameter is required when connecting to a serverless workgroup and
    # authenticating using either Secrets Manager or temporary credentials.
    member workgroup_name : ::String, "WorkgroupName"

    define_shape_methods
  end

  class ListTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tables that match the request pattern.
    member tables : ::Array(AWS::RedshiftData::TableMember), "Tables"

    # A value that indicates the starting point for the next set of response
    # records in a subsequent request. If a value is returned in a response,
    # you can retrieve the next set of records by providing this returned
    # NextToken value in the next NextToken parameter and retrying the
    # command. If the NextToken field is empty, all response records have
    # been retrieved for the request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The results of the SQL statement.
  module QueryRecords
    module Readers
      define_variant_readers(
        {as_csv_records, Variants::CSVRecords, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The results of the SQL statement in CSV format.
      class CSVRecords
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_csv_records, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CSVRecords | Unknown

    define_variant_factories(
      {csv_records, CSVRecords, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "CSVRecords" then Variants::CSVRecords.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "QueryRecords",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "QueryRecords",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::CSVRecords then "CSVRecords"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RedshiftData::QueryRecords::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::RedshiftData::QueryRecords.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RedshiftData::QueryRecords.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RedshiftData::QueryRecords.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RedshiftData::QueryRecords.to_json(__v, json) } }
        end
      end
    end
  end

  struct QueryTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Amazon Redshift Data API operation failed due to timeout.
  class QueryTimeoutException < ServiceError
    json_error QueryTimeoutExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The exception message.
    member message : ::String, "Message"

    # **Required.**
    # Resource identifier associated with the exception.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The Amazon Redshift Data API operation failed due to a missing resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftData::ResultFormatString, ResultFormatString,
    {Json, "JSON", ""},
    {Csv, "CSV", ""},
  )

  # Contains the metadata for a session returned by `ListSessions`,
  # including its status, compute target, database connection, and lifecycle
  # timestamps.
  class SessionData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session identifier. This value is a universally unique identifier
    # (UUID) generated by Amazon Redshift Data API.
    member session_id : ::String, "SessionId", required: true

    # **Required.**
    # The status of the session. Status values are defined as follows:
    #
    # - AVAILABLE – The session is open and ready to run a SQL statement.
    # - BUSY – The session is currently running a SQL statement.
    # - CLOSED – The session is closed and can no longer run SQL
    #   statements.
    member status : (AWS::RedshiftData::SessionStatusString | ::String), "Status", converter: AWS::RedshiftData::Converters::SessionStatusString, required: true

    # **Required.**
    # The date and time (UTC) when the session was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time (UTC) that the session metadata was last updated. An
    # example is the time the status last changed.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the database that the session is connected to.
    member database : ::String, "Database"

    # The database user name.
    member db_user : ::String, "DbUser"

    # The cluster identifier. This element is not returned when connecting
    # to a serverless workgroup.
    member cluster_identifier : ::String, "ClusterIdentifier"

    # The serverless workgroup name or Amazon Resource Name (ARN). This
    # element is not returned when connecting to a provisioned cluster.
    member workgroup_name : ::String, "WorkgroupName"

    # The number of seconds that the session is kept alive after a query
    # finishes.
    member session_alive_seconds : ::Int32, "SessionAliveSeconds"

    # The date and time (UTC) when the session is set to expire and be
    # closed.
    member session_ttl : ::Time, "SessionTtl", converter: AWS::JSON::EpochSecondsConverter

    # The identifier of the SQL statement currently running in the session.
    # This value is a universally unique identifier (UUID) generated by
    # Amazon Redshift Data API. This element is returned only when the
    # session status is `BUSY`.
    member current_statement_id : ::String, "CurrentStatementId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftData::SessionStatusString, SessionStatusString,
    {Available, "AVAILABLE", ""},
    {Busy, "BUSY", ""},
    {Closed, "CLOSED", ""},
  )

  # A parameter used in a SQL statement.
  class SqlParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter.
    member name : ::String, "name", required: true

    # **Required.**
    # The value of the parameter. Amazon Redshift implicitly converts to the
    # proper data type. For more information, see [Data
    # types](https://docs.aws.amazon.com/redshift/latest/dg/c_Supported_data_types.html)
    # in the *Amazon Redshift Database Developer Guide*.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The SQL statement to run.
  class StatementData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SQL statement identifier. This value is a universally unique
    # identifier (UUID) generated by Amazon Redshift Data API.
    member id : ::String, "Id", required: true

    # The SQL statement.
    member query_string : ::String, "QueryString"

    # One or more SQL statements. Each query string in the array corresponds
    # to one of the queries in a batch query request.
    member query_strings : ::Array(::String), "QueryStrings"

    # The name or Amazon Resource Name (ARN) of the secret that enables
    # access to the database.
    member secret_arn : ::String, "SecretArn"

    # The status of the SQL statement. An example is the that the SQL
    # statement finished.
    member status : (AWS::RedshiftData::StatusString | ::String), "Status", converter: AWS::RedshiftData::Converters::StatusString

    # The name of the SQL statement.
    member statement_name : ::String, "StatementName"

    # The date and time (UTC) the statement was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time (UTC) that the statement metadata was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The parameters used in a SQL statement.
    member query_parameters : ::Array(AWS::RedshiftData::SqlParameter), "QueryParameters"

    # A value that indicates whether the statement is a batch query request.
    member is_batch_statement : ::Bool, "IsBatchStatement"

    # The data format of the result of the SQL statement.
    member result_format : (AWS::RedshiftData::ResultFormatString | ::String), "ResultFormat", converter: AWS::RedshiftData::Converters::ResultFormatString

    # The session identifier of the query.
    member session_id : ::String, "SessionId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RedshiftData::StatementStatusString, StatementStatusString,
    {Submitted, "SUBMITTED", ""},
    {Picked, "PICKED", ""},
    {Started, "STARTED", ""},
    {Finished, "FINISHED", ""},
    {Aborted, "ABORTED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::RedshiftData::StatusString, StatusString,
    {Submitted, "SUBMITTED", ""},
    {Picked, "PICKED", ""},
    {Started, "STARTED", ""},
    {Finished, "FINISHED", ""},
    {Aborted, "ABORTED", ""},
    {Failed, "FAILED", ""},
    {All, "ALL", ""},
  )

  # Information about an SQL statement.
  class SubStatementData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the SQL statement. This value is a universally
    # unique identifier (UUID) generated by Amazon Redshift Data API. A
    # suffix indicates the number of the SQL statement. For example,
    # `d9b6c0c9-0747-4bf4-b142-e8883122f766:2` has a suffix of `:2` that
    # indicates the second SQL statement of a batch query.
    member id : ::String, "Id", required: true

    # The amount of time in nanoseconds that the statement ran.
    member duration : ::Int64, "Duration", default: 0_i64

    # The error message from the cluster if the SQL statement encountered an
    # error while running.
    member error : ::String, "Error"

    # The status of the SQL statement. An example is the that the SQL
    # statement finished.
    member status : (AWS::RedshiftData::StatementStatusString | ::String), "Status", converter: AWS::RedshiftData::Converters::StatementStatusString

    # The date and time (UTC) the statement was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time (UTC) that the statement metadata was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The SQL statement text.
    member query_string : ::String, "QueryString"

    # Either the number of rows returned from the SQL statement or the
    # number of rows affected. If result size is greater than zero, the
    # result rows can be the number of rows affected by SQL statements such
    # as INSERT, UPDATE, DELETE, COPY, and others. A `-1` indicates the
    # value is null.
    member result_rows : ::Int64, "ResultRows", default: 0_i64

    # The size in bytes of the returned results. A `-1` indicates the value
    # is null.
    member result_size : ::Int64, "ResultSize", default: 0_i64

    # The identifier of the query generated by Amazon Redshift. These
    # identifiers are also available in the `query_id` column of the
    # `SYS_QUERY_HISTORY` system view.
    member redshift_query_id : ::Int64, "RedshiftQueryId", default: 0_i64

    # The global unique identifier of the query generated by Amazon
    # Redshift. These identifiers are also available in the `query_uuid`
    # column of the `SYS_QUERY_HISTORY` system view.
    member redshift_query_uuid : ::String, "RedshiftQueryUuid"

    # A value that indicates whether the statement has a result set. The
    # result set can be empty. The value is true for an empty result set.
    member has_result_set : ::Bool, "HasResultSet"

    define_shape_methods
  end

  # The properties of a table.
  class TableMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the table.
    member name : ::String, "name"

    # The type of the table. Possible values include TABLE, VIEW, SYSTEM
    # TABLE, GLOBAL TEMPORARY, LOCAL TEMPORARY, ALIAS, and SYNONYM.
    member type_ : ::String, "type"

    # The schema containing the table.
    member schema : ::String, "schema"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The exception message.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The Amazon Redshift Data API operation failed due to invalid input.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
