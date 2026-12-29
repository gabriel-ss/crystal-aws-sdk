require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Athena
  # Indicates that an Amazon S3 canned ACL should be set to control
  # ownership of stored query results, including data files inserted by
  # Athena as the result of statements like CTAS or INSERT INTO. When Athena
  # stores query results in Amazon S3, the canned ACL is set with the
  # `x-amz-acl` request header. For more information about S3 Object
  # Ownership, see [Object Ownership
  # settings](https://docs.aws.amazon.com/AmazonS3/latest/userguide/about-object-ownership.html#object-ownership-overview)
  # in the *Amazon S3 User Guide*.
  class AclConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 canned ACL that Athena should specify when storing query
    # results, including data files inserted by Athena as the result of
    # statements like CTAS or INSERT INTO. Currently the only supported
    # canned ACL is `BUCKET_OWNER_FULL_CONTROL`. If a query runs in a
    # workgroup and the workgroup overrides client-side settings, then the
    # Amazon S3 canned ACL specified in the workgroup's settings is used for
    # all queries that run in the workgroup. For more information about
    # Amazon S3 canned ACLs, see [Canned
    # ACL](https://docs.aws.amazon.com/AmazonS3/latest/userguide/acl-overview.html#canned-acl)
    # in the *Amazon S3 User Guide*.
    member s3_acl_option : (AWS::Athena::S3AclOption | ::String), "S3AclOption", converter: AWS::Athena::Converters::S3AclOption, required: true

    define_shape_methods
  end

  # Contains the application runtime IDs and their supported DPU sizes.
  class ApplicationDPUSizes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the supported application runtime (for example, `Athena
    # notebook version 1`).
    member application_runtime_id : ::String, "ApplicationRuntimeId"

    # A list of the supported DPU sizes that the application runtime
    # supports.
    member supported_dpu_sizes : ::Array(::Int32), "SupportedDPUSizes"

    define_shape_methods
  end

  # Provides information about an Athena query error. The `AthenaError`
  # feature provides standardized error information to help you understand
  # failed queries and take steps after a query failure occurs.
  # `AthenaError` includes an `ErrorCategory` field that specifies whether
  # the cause of the failed query is due to system error, user error, or
  # other error.
  class AthenaError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An integer value that specifies the category of a query failure error.
    # The following list shows the category for each integer value.
    #
    # **1** - System
    #
    # **2** - User
    #
    # **3** - Other
    member error_category : ::Int32, "ErrorCategory"

    # An integer value that provides specific information about an Athena
    # query error. For the meaning of specific values, see the [Error Type
    # Reference](https://docs.aws.amazon.com/athena/latest/ug/error-reference.html#error-reference-error-type-reference)
    # in the *Amazon Athena User Guide*.
    member error_type : ::Int32, "ErrorType"

    # True if the query might succeed if resubmitted.
    member retryable : ::Bool, "Retryable", default: false

    # Contains a short description of the error that occurred.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::AuthenticationType, AuthenticationType,
    {DirectoryIdentity, "DIRECTORY_IDENTITY", ""},
  )

  # Contains an array of named query IDs.
  class BatchGetNamedQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of query IDs.
    member named_query_ids : ::Array(::String), "NamedQueryIds", required: true

    define_shape_methods
  end

  class BatchGetNamedQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the named query IDs submitted.
    member named_queries : ::Array(AWS::Athena::NamedQuery), "NamedQueries"

    # Information about provided query IDs.
    member unprocessed_named_query_ids : ::Array(AWS::Athena::UnprocessedNamedQueryId), "UnprocessedNamedQueryIds"

    define_shape_methods
  end

  class BatchGetPreparedStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of prepared statement names to return.
    member prepared_statement_names : ::Array(::String), "PreparedStatementNames", required: true

    # **Required.**
    # The name of the workgroup to which the prepared statements belong.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    define_shape_methods
  end

  class BatchGetPreparedStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of prepared statements returned.
    member prepared_statements : ::Array(AWS::Athena::PreparedStatement), "PreparedStatements"

    # A list of one or more prepared statements that were requested but
    # could not be returned.
    member unprocessed_prepared_statement_names : ::Array(AWS::Athena::UnprocessedPreparedStatementName), "UnprocessedPreparedStatementNames"

    define_shape_methods
  end

  # Contains an array of query execution IDs.
  class BatchGetQueryExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array of query execution IDs.
    member query_execution_ids : ::Array(::String), "QueryExecutionIds", required: true

    define_shape_methods
  end

  class BatchGetQueryExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a query execution.
    member query_executions : ::Array(AWS::Athena::QueryExecution), "QueryExecutions"

    # Information about the query executions that failed to run.
    member unprocessed_query_execution_ids : ::Array(AWS::Athena::UnprocessedQueryExecutionId), "UnprocessedQueryExecutionIds"

    define_shape_methods
  end

  # Contains configuration information for the calculation.
  class CalculationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A string that contains the code for the calculation.
    member code_block : ::String, "CodeBlock"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::CalculationExecutionState, CalculationExecutionState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Canceling, "CANCELING", ""},
    {Canceled, "CANCELED", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Contains information about an application-specific calculation result.
  class CalculationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 location of the `stdout` file for the calculation.
    member std_out_s3_uri : ::String, "StdOutS3Uri"

    # The Amazon S3 location of the `stderr` error messages file for the
    # calculation.
    member std_error_s3_uri : ::String, "StdErrorS3Uri"

    # The Amazon S3 location of the folder for the calculation results.
    member result_s3_uri : ::String, "ResultS3Uri"

    # The data format of the calculation result.
    member result_type : ::String, "ResultType"

    define_shape_methods
  end

  # Contains statistics for a notebook calculation.
  class CalculationStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data processing unit execution time in milliseconds for the
    # calculation.
    member dpu_execution_in_millis : ::Int64, "DpuExecutionInMillis"

    # The progress of the calculation.
    member progress : ::String, "Progress"

    define_shape_methods
  end

  # Contains information about the status of a notebook calculation.
  class CalculationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time the calculation was submitted for processing.
    member submission_date_time : ::Time, "SubmissionDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the calculation completed processing.
    member completion_date_time : ::Time, "CompletionDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The state of the calculation execution. A description of each state
    # follows.
    #
    # `CREATING` - The calculation is in the process of being created.
    #
    # `CREATED` - The calculation has been created and is ready to run.
    #
    # `QUEUED` - The calculation has been queued for processing.
    #
    # `RUNNING` - The calculation is running.
    #
    # `CANCELING` - A request to cancel the calculation has been received
    # and the system is working to stop it.
    #
    # `CANCELED` - The calculation is no longer running as the result of a
    # cancel request.
    #
    # `COMPLETED` - The calculation has completed without error.
    #
    # `FAILED` - The calculation failed and is no longer running.
    member state : (AWS::Athena::CalculationExecutionState | ::String), "State", converter: AWS::Athena::Converters::CalculationExecutionState

    # The reason for the calculation state change (for example, the
    # calculation was canceled because the session was terminated).
    member state_change_reason : ::String, "StateChangeReason"

    define_shape_methods
  end

  # Summary information for a notebook calculation.
  class CalculationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The calculation execution UUID.
    member calculation_execution_id : ::String, "CalculationExecutionId"

    # A description of the calculation.
    member description : ::String, "Description"

    # Contains information about the status of the calculation.
    member status : AWS::Athena::CalculationStatus, "Status"

    define_shape_methods
  end

  class CancelCapacityReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity reservation to cancel.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class CancelCapacityReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the submission time of a single allocation request for a
  # capacity reservation and the most recent status of the attempted
  # allocation.
  class CapacityAllocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the capacity allocation.
    member status : (AWS::Athena::CapacityAllocationStatus | ::String), "Status", converter: AWS::Athena::Converters::CapacityAllocationStatus, required: true

    # **Required.**
    # The time when the capacity allocation was requested.
    member request_time : ::Time, "RequestTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The status message of the capacity allocation.
    member status_message : ::String, "StatusMessage"

    # The time when the capacity allocation request was completed.
    member request_completion_time : ::Time, "RequestCompletionTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::CapacityAllocationStatus, CapacityAllocationStatus,
    {Pending, "PENDING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # A mapping between one or more workgroups and a capacity reservation.
  class CapacityAssignment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of workgroup names for the capacity assignment.
    member work_group_names : ::Array(::String), "WorkGroupNames"

    define_shape_methods
  end

  # Assigns Athena workgroups (and hence their queries) to capacity
  # reservations. A capacity reservation can have only one capacity
  # assignment configuration, but the capacity assignment configuration can
  # be made up of multiple individual assignments. Each assignment specifies
  # how Athena queries can consume capacity from the capacity reservation
  # that their workgroup is mapped to.
  class CapacityAssignmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the reservation that the capacity assignment configuration
    # is for.
    member capacity_reservation_name : ::String, "CapacityReservationName"

    # The list of assignments that make up the capacity assignment
    # configuration.
    member capacity_assignments : ::Array(AWS::Athena::CapacityAssignment), "CapacityAssignments"

    define_shape_methods
  end

  # A reservation for a specified number of data processing units (DPUs).
  # When a reservation is initially created, it has no DPUs. Athena
  # allocates DPUs until the allocated amount equals the requested amount.
  class CapacityReservation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the capacity reservation.
    member name : ::String, "Name", required: true

    # **Required.**
    # The status of the capacity reservation.
    member status : (AWS::Athena::CapacityReservationStatus | ::String), "Status", converter: AWS::Athena::Converters::CapacityReservationStatus, required: true

    # **Required.**
    # The number of data processing units requested.
    member target_dpus : ::Int32, "TargetDpus", required: true

    # **Required.**
    # The number of data processing units currently allocated.
    member allocated_dpus : ::Int32, "AllocatedDpus", required: true

    # **Required.**
    # The time in UTC epoch millis when the capacity reservation was
    # created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    member last_allocation : AWS::Athena::CapacityAllocation, "LastAllocation"

    # The time of the most recent capacity allocation that succeeded.
    member last_successful_allocation_time : ::Time, "LastSuccessfulAllocationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::CapacityReservationStatus, CapacityReservationStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {UpdatePending, "UPDATE_PENDING", ""},
  )

  # A classification refers to a set of specific configurations.
  class Classification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the configuration classification.
    member name : ::String, "Name"

    # A set of properties specified within a configuration classification.
    member properties : ::Hash(::String, ::String), "Properties"

    define_shape_methods
  end

  # Configuration settings for delivering logs to Amazon CloudWatch log
  # groups.
  class CloudWatchLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables CloudWatch logging.
    member enabled : ::Bool, "Enabled", required: true

    # The name of the log group in Amazon CloudWatch Logs where you want to
    # publish your logs.
    member log_group : ::String, "LogGroup"

    # Prefix for the CloudWatch log stream name.
    member log_stream_name_prefix : ::String, "LogStreamNamePrefix"

    # The types of logs that you want to publish to CloudWatch.
    member log_types : ::Hash(::String, ::Array(::String)), "LogTypes"

    define_shape_methods
  end

  # Contains metadata for a column in a table.
  class Column
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the column.
    member name : ::String, "Name", required: true

    # The data type of the column.
    member type_ : ::String, "Type"

    # Optional information about the column.
    member comment : ::String, "Comment"

    define_shape_methods
  end

  # Information about the columns in a query execution result.
  class ColumnInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the column.
    member name : ::String, "Name", required: true

    # **Required.**
    # The data type of the column.
    member type_ : ::String, "Type", required: true

    # The catalog to which the query results belong.
    member catalog_name : ::String, "CatalogName"

    # The schema name (database name) to which the query results belong.
    member schema_name : ::String, "SchemaName"

    # The table name for the query results.
    member table_name : ::String, "TableName"

    # A column label.
    member label : ::String, "Label"

    # For `DECIMAL` data types, specifies the total number of digits, up to
    # 38. For performance reasons, we recommend up to 18 digits.
    member precision : ::Int32, "Precision", default: 0

    # For `DECIMAL` data types, specifies the total number of digits in the
    # fractional part of the value. Defaults to 0.
    member scale : ::Int32, "Scale", default: 0

    # Unsupported constraint. This value always shows as `UNKNOWN`.
    member nullable : (AWS::Athena::ColumnNullable | ::String), "Nullable", converter: AWS::Athena::Converters::ColumnNullable

    # Indicates whether values in the column are case-sensitive.
    member case_sensitive : ::Bool, "CaseSensitive", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::ColumnNullable, ColumnNullable,
    {NotNull, "NOT_NULL", ""},
    {Nullable, "NULLABLE", ""},
    {Unknown, "UNKNOWN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Athena::CompatibilityConfidence, CompatibilityConfidence,
    {NoTranslationNeeded, "NO_TRANSLATION_NEEDED", ""},
    {TranslatedToTargetDialect, "TRANSLATED_TO_TARGET_DIALECT", ""},
    {TranslationNeedsHumanReview, "TRANSLATION_NEEDS_HUMAN_REVIEW", ""},
  )

  # Identifies the original query that a DuckDB query was translated from as
  # part of a compatibility validation.
  class CompatibilityContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the translation.
    member id : ::String, "Id"

    # The ID of the original query execution that was translated.
    member source_query_execution_id : ::String, "SourceQueryExecutionId"

    # The name of the workgroup that ran the original query.
    member source_work_group : ::String, "SourceWorkGroup"

    define_shape_methods
  end

  # The result of translating a query to DuckDB, and of validating the
  # translated query, if performed.
  class CompatibilityResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the translation.
    member id : ::String, "Id"

    # The translated query string for DuckDB.
    member target_query : ::String, "TargetQuery"

    # The status of the translation, and of the validation if one was run.
    # Valid values are `SUCCEEDED` and `FAILED`.
    member status : (AWS::Athena::CompatibilityStatus | ::String), "Status", converter: AWS::Athena::Converters::CompatibilityStatus

    # The confidence that the translated query is equivalent to the original
    # query. Valid values are `NO_TRANSLATION_NEEDED`,
    # `TRANSLATED_TO_TARGET_DIALECT`, and `TRANSLATION_NEEDS_HUMAN_REVIEW`.
    member confidence : (AWS::Athena::CompatibilityConfidence | ::String), "Confidence", converter: AWS::Athena::Converters::CompatibilityConfidence

    # The ID of a previous query execution whose translation result was
    # reused for this query, if any.
    member source_query_execution_id : ::String, "SourceQueryExecutionId"

    # The ID of the query execution that ran the translated query on DuckDB
    # for validation.
    member target_query_execution_id : ::String, "TargetQueryExecutionId"

    # The IDs of all query executions that were attempted to validate the
    # translated query on DuckDB. Present only when the translated query was
    # validated.
    member target_query_execution_attempts : ::Array(::String), "TargetQueryExecutionAttempts"

    # A JSON-formatted summary of the validation, including execution and
    # data validation checks, the checks that passed and failed, and the
    # execution times of the original and translated queries.
    member result_summary : ::String, "ResultSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::CompatibilityStatus, CompatibilityStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Athena::ConnectionType, ConnectionType,
    {Dynamodb, "DYNAMODB", ""},
    {Mysql, "MYSQL", ""},
    {Postgresql, "POSTGRESQL", ""},
    {Redshift, "REDSHIFT", ""},
    {Oracle, "ORACLE", ""},
    {Synapse, "SYNAPSE", ""},
    {Sqlserver, "SQLSERVER", ""},
    {Db2, "DB2", ""},
    {Opensearch, "OPENSEARCH", ""},
    {Bigquery, "BIGQUERY", ""},
    {Googlecloudstorage, "GOOGLECLOUDSTORAGE", ""},
    {Hbase, "HBASE", ""},
    {Documentdb, "DOCUMENTDB", ""},
    {Cmdb, "CMDB", ""},
    {Tpcds, "TPCDS", ""},
    {Timestream, "TIMESTREAM", ""},
    {Saphana, "SAPHANA", ""},
    {Snowflake, "SNOWFLAKE", ""},
    {Datalakegen2, "DATALAKEGEN2", ""},
    {Db2As400, "DB2AS400", ""},
  )

  class CreateCapacityReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of requested data processing units.
    member target_dpus : ::Int32, "TargetDpus", required: true

    # **Required.**
    # The name of the capacity reservation to create.
    member name : ::String, "Name", required: true

    # The tags for the capacity reservation.
    member tags : ::Array(AWS::Athena::Tag), "Tags"

    define_shape_methods
  end

  class CreateCapacityReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateDataCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data catalog to create. The catalog name must be
    # unique for the Amazon Web Services account and can use a maximum of
    # 127 alphanumeric, underscore, at sign, or hyphen characters. The
    # remainder of the length constraint of 256 is reserved for use by
    # Athena.
    #
    # For `FEDERATED` type the catalog name has following considerations and
    # limits:
    #
    # - The catalog name allows special characters such as `_ , @ , \ , -`.
    #   These characters are replaced with a hyphen (-) when creating the
    #   CFN Stack Name and with an underscore (_) when creating the Lambda
    #   Function and Glue Connection Name.
    # - The catalog name has a theoretical limit of 128 characters. However,
    #   since we use it to create other resources that allow less characters
    #   and we prepend a prefix to it, the actual catalog name limit for
    #   `FEDERATED` catalog is 64 - 23 = 41 characters.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of data catalog to create: `LAMBDA` for a federated catalog,
    # `GLUE` for an Glue Data Catalog, and `HIVE` for an external Apache
    # Hive metastore. `FEDERATED` is a federated catalog for which Athena
    # creates the connection and the Lambda function for you based on the
    # parameters that you pass.
    #
    # For `FEDERATED` type, we do not support IAM identity center.
    member type_ : (AWS::Athena::DataCatalogType | ::String), "Type", converter: AWS::Athena::Converters::DataCatalogType, required: true

    # A description of the data catalog to be created.
    member description : ::String, "Description"

    # Specifies the Lambda function or functions to use for creating the
    # data catalog. This is a mapping whose values depend on the catalog
    # type.
    #
    # - For the `HIVE` data catalog type, use the following syntax. The
    #   `metadata-function` parameter is required. `The sdk-version`
    #   parameter is optional and defaults to the currently supported
    #   version. `metadata-function=lambda_arn, sdk-version=version_number`
    # - For the `LAMBDA` data catalog type, use one of the following sets of
    #   required parameters, but not both. If you have one Lambda function
    #   that processes metadata and another for reading the actual data, use
    #   the following syntax. Both parameters are required.
    #   `metadata-function=lambda_arn, record-function=lambda_arn`
    # - If you have a composite Lambda function that processes both metadata
    #   and data, use the following syntax to specify your Lambda function.
    #   `function=lambda_arn`
    #
    # The `GLUE` type takes a catalog ID parameter and is required. The
    # `catalog_id` is the account ID of the Amazon Web Services account to
    # which the Glue Data Catalog belongs.
    #
    # `catalog-id=catalog_id`
    #
    # - The `GLUE` data catalog type also applies to the default
    #   `AwsDataCatalog` that already exists in your account, of which you
    #   can have only one and cannot modify.
    #
    # The `FEDERATED` data catalog type uses one of the following
    # parameters, but not both. Use `connection-arn` for an existing Glue
    # connection. Use `connection-type` and `connection-properties` to
    # specify the configuration setting for a new connection.
    #
    # - `connection-arn:`
    # - `lambda-role-arn` (optional): The execution role to use for the
    #   Lambda function. If not provided, one is created.
    # - `connection-type:MYSQL|REDSHIFT|...., connection-properties:""` For
    #   , use escaped JSON text, as in the following example.
    #   `"{\"spill_bucket\":\"my_spill\",\"spill_prefix\":\"athena-spill\",\"host\":\"abc12345.snowflakecomputing.com\",\"port\":\"1234\",\"warehouse\":\"DEV_WH\",\"database\":\"TEST\",\"schema\":\"PUBLIC\",\"SecretArn\":\"arn:aws:secretsmanager:ap-south-1:111122223333:secret:snowflake-XHb67j\"}"`
    member parameters : ::Hash(::String, ::String), "Parameters"

    # A list of comma separated tags to add to the data catalog that is
    # created. All the resources that are created by the `CreateDataCatalog`
    # API operation with `FEDERATED` type will have the tag
    # `federated_athena_datacatalog="true"`. This includes the CFN Stack,
    # Glue Connection, Athena DataCatalog, and all the resources created as
    # part of the CFN Stack (Lambda Function, IAM policies/roles).
    member tags : ::Array(AWS::Athena::Tag), "Tags"

    define_shape_methods
  end

  class CreateDataCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member data_catalog : AWS::Athena::DataCatalog, "DataCatalog"

    define_shape_methods
  end

  class CreateNamedQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The query name.
    member name : ::String, "Name", required: true

    # The query description.
    member description : ::String, "Description"

    # **Required.**
    # The database to which the query belongs.
    member database : ::String, "Database", required: true

    # **Required.**
    # The contents of the query with all query statements.
    member query_string : ::String, "QueryString", required: true

    # A unique case-sensitive string used to ensure the request to create
    # the query is idempotent (executes only once). If another
    # `CreateNamedQuery` request is received, the same response is returned
    # and another query is not created. If a parameter has changed, for
    # example, the `QueryString`, an error is returned.
    #
    # **Important:**
    #
    # This token is listed as not required because Amazon Web Services SDKs
    # (for example the Amazon Web Services SDK for Java) auto-generate the
    # token for users. If you are not using the Amazon Web Services SDK or
    # the Amazon Web Services CLI, you must provide this token or the action
    # will fail.
    member client_request_token : ::String, "ClientRequestToken"

    # The name of the workgroup in which the named query is being created.
    member work_group : ::String, "WorkGroup"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateNamedQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the query.
    member named_query_id : ::String, "NamedQueryId"

    define_shape_methods
  end

  class CreateNotebookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Spark enabled workgroup in which the notebook will be
    # created.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # **Required.**
    # The name of the `ipynb` file to be created in the Spark workgroup,
    # without the `.ipynb` extension.
    member name : ::String, "Name", required: true

    # A unique case-sensitive string used to ensure the request to create
    # the notebook is idempotent (executes only once).
    #
    # **Important:**
    #
    # This token is listed as not required because Amazon Web Services SDKs
    # (for example the Amazon Web Services SDK for Java) auto-generate the
    # token for you. If you are not using the Amazon Web Services SDK or the
    # Amazon Web Services CLI, you must provide this token or the action
    # will fail.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  class CreateNotebookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the notebook.
    member notebook_id : ::String, "NotebookId"

    define_shape_methods
  end

  class CreatePreparedStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the prepared statement.
    member statement_name : ::String, "StatementName", required: true

    # **Required.**
    # The name of the workgroup to which the prepared statement belongs.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # **Required.**
    # The query string for the prepared statement.
    member query_statement : ::String, "QueryStatement", required: true

    # The description of the prepared statement.
    member description : ::String, "Description"

    define_shape_methods
  end

  class CreatePreparedStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreatePresignedNotebookUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    define_shape_methods
  end

  class CreatePresignedNotebookUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the notebook. The URL includes the authentication token and
    # notebook file name and points directly to the opened notebook.
    member notebook_url : ::String, "NotebookUrl", required: true

    # **Required.**
    # The authentication token for the notebook.
    member auth_token : ::String, "AuthToken", required: true

    # **Required.**
    # The UTC epoch time when the authentication token expires.
    member auth_token_expiration_time : ::Int64, "AuthTokenExpirationTime", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notebook_url="
      @notebook_url.inspect(io)
      io << ", auth_token="
      io << "[REDACTED]"
      io << ", auth_token_expiration_time="
      @auth_token_expiration_time.inspect(io)
      io << ">"
    end
  end

  class CreateSystemTableConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique case-sensitive string used to ensure the request to create
    # the system table configuration is idempotent (executes only once). If
    # another `CreateSystemTableConfiguration` request is received with the
    # same client token but different parameters, the request fails with an
    # `InvalidRequestException`.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The system table configuration to create. The only accepted value is
    # `ALL`, the reserved keyword that enables all system tables for the
    # account.
    member table_name : (AWS::Athena::SystemTableName | ::String), "TableName", converter: AWS::Athena::Converters::SystemTableName, required: true

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # to use for encrypting the system table data.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The tags to add to the system table configuration.
    member tags : ::Array(AWS::Athena::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSystemTableConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system table configuration that was created. Always `ALL`.
    member table_name : (AWS::Athena::SystemTableName | ::String), "TableName", converter: AWS::Athena::Converters::SystemTableName

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # used for encrypting the system table data.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The date and time the system table configuration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the system table configuration was last modified.
    member last_modified_at : ::Time, "LastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateWorkGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workgroup name.
    member name : ::String, "Name", required: true

    # Contains configuration information for creating an Athena SQL
    # workgroup or Spark enabled Athena workgroup. Athena SQL workgroup
    # configuration includes the location in Amazon S3 where query and
    # calculation results are stored, the encryption configuration, if any,
    # used for encrypting query results, whether the Amazon CloudWatch
    # Metrics are enabled for the workgroup, the limit for the amount of
    # bytes scanned (cutoff) per query, if it is specified, and whether
    # workgroup's settings (specified with `EnforceWorkGroupConfiguration`)
    # in the `WorkGroupConfiguration` override client-side settings. See
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration.
    member configuration : AWS::Athena::WorkGroupConfiguration, "Configuration"

    # The workgroup description.
    member description : ::String, "Description"

    # A list of comma separated tags to add to the workgroup that is
    # created.
    member tags : ::Array(AWS::Athena::Tag), "Tags"

    define_shape_methods
  end

  class CreateWorkGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the customer managed KMS key that is used to encrypt the
  # user's data stores in Athena. When an Amazon Web Services managed key is
  # used, this value is null. This setting does not apply to Athena SQL
  # workgroups.
  class CustomerContentEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The customer managed KMS key that is used to encrypt the user's data
    # stores in Athena.
    member kms_key : ::String, "KmsKey", required: true

    define_shape_methods
  end

  # Contains information about a data catalog in an Amazon Web Services
  # account.
  #
  # **Note:**
  #
  # In the Athena console, data catalogs are listed as "data sources" on the
  # **Data sources** page under the **Data source name** column.
  class DataCatalog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data catalog. The catalog name must be unique for the
    # Amazon Web Services account and can use a maximum of 127 alphanumeric,
    # underscore, at sign, or hyphen characters. The remainder of the length
    # constraint of 256 is reserved for use by Athena.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of data catalog to create: `LAMBDA` for a federated catalog,
    # `GLUE` for an Glue Data Catalog, and `HIVE` for an external Apache
    # Hive metastore. `FEDERATED` is a federated catalog for which Athena
    # creates the connection and the Lambda function for you based on the
    # parameters that you pass.
    member type_ : (AWS::Athena::DataCatalogType | ::String), "Type", converter: AWS::Athena::Converters::DataCatalogType, required: true

    # An optional description of the data catalog.
    member description : ::String, "Description"

    # Specifies the Lambda function or functions to use for the data
    # catalog. This is a mapping whose values depend on the catalog type.
    #
    # - For the `HIVE` data catalog type, use the following syntax. The
    #   `metadata-function` parameter is required. `The sdk-version`
    #   parameter is optional and defaults to the currently supported
    #   version. `metadata-function=lambda_arn, sdk-version=version_number`
    # - For the `LAMBDA` data catalog type, use one of the following sets of
    #   required parameters, but not both. If you have one Lambda function
    #   that processes metadata and another for reading the actual data, use
    #   the following syntax. Both parameters are required.
    #   `metadata-function=lambda_arn, record-function=lambda_arn`
    # - If you have a composite Lambda function that processes both metadata
    #   and data, use the following syntax to specify your Lambda function.
    #   `function=lambda_arn`
    #
    # The `GLUE` type takes a catalog ID parameter and is required. The
    # `catalog_id` is the account ID of the Amazon Web Services account to
    # which the Glue catalog belongs.
    #
    # `catalog-id=catalog_id`
    #
    # - The `GLUE` data catalog type also applies to the default
    #   `AwsDataCatalog` that already exists in your account, of which you
    #   can have only one and cannot modify.
    #
    # The `FEDERATED` data catalog type uses one of the following
    # parameters, but not both. Use `connection-arn` for an existing Glue
    # connection. Use `connection-type` and `connection-properties` to
    # specify the configuration setting for a new connection.
    #
    # - `connection-arn:`
    # - `connection-type:MYSQL|REDSHIFT|...., connection-properties:""` For
    #   , use escaped JSON text, as in the following example.
    #   `"{\"spill_bucket\":\"my_spill\",\"spill_prefix\":\"athena-spill\",\"host\":\"abc12345.snowflakecomputing.com\",\"port\":\"1234\",\"warehouse\":\"DEV_WH\",\"database\":\"TEST\",\"schema\":\"PUBLIC\",\"SecretArn\":\"arn:aws:secretsmanager:ap-south-1:111122223333:secret:snowflake-XHb67j\"}"`
    member parameters : ::Hash(::String, ::String), "Parameters"

    # The status of the creation or deletion of the data catalog.
    #
    # - The `LAMBDA`, `GLUE`, and `HIVE` data catalog types are created
    #   synchronously. Their status is either `CREATE_COMPLETE` or
    #   `CREATE_FAILED`.
    # - The `FEDERATED` data catalog type is created asynchronously.
    #
    # Data catalog creation status:
    #
    # - `CREATE_IN_PROGRESS`: Federated data catalog creation in progress.
    # - `CREATE_COMPLETE`: Data catalog creation complete.
    # - `CREATE_FAILED`: Data catalog could not be created.
    # - `CREATE_FAILED_CLEANUP_IN_PROGRESS`: Federated data catalog creation
    #   failed and is being removed.
    # - `CREATE_FAILED_CLEANUP_COMPLETE`: Federated data catalog creation
    #   failed and was removed.
    # - `CREATE_FAILED_CLEANUP_FAILED`: Federated data catalog creation
    #   failed but could not be removed.
    #
    # Data catalog deletion status:
    #
    # - `DELETE_IN_PROGRESS`: Federated data catalog deletion in progress.
    # - `DELETE_COMPLETE`: Federated data catalog deleted.
    # - `DELETE_FAILED`: Federated data catalog could not be deleted.
    member status : (AWS::Athena::DataCatalogStatus | ::String), "Status", converter: AWS::Athena::Converters::DataCatalogStatus

    # The type of connection for a `FEDERATED` data catalog (for example,
    # `REDSHIFT`, `MYSQL`, or `SQLSERVER`). For information about individual
    # connectors, see [Available data source
    # connectors](https://docs.aws.amazon.com/athena/latest/ug/connectors-available.html).
    member connection_type : (AWS::Athena::ConnectionType | ::String), "ConnectionType", converter: AWS::Athena::Converters::ConnectionType

    # Text of the error that occurred during data catalog creation or
    # deletion.
    member error : ::String, "Error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::DataCatalogStatus, DataCatalogStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {CreateFailedCleanupInProgress, "CREATE_FAILED_CLEANUP_IN_PROGRESS", ""},
    {CreateFailedCleanupComplete, "CREATE_FAILED_CLEANUP_COMPLETE", ""},
    {CreateFailedCleanupFailed, "CREATE_FAILED_CLEANUP_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # The summary information for the data catalog, which includes its name
  # and type.
  class DataCatalogSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the data catalog. The catalog name is unique for the
    # Amazon Web Services account and can use a maximum of 127 alphanumeric,
    # underscore, at sign, or hyphen characters. The remainder of the length
    # constraint of 256 is reserved for use by Athena.
    member catalog_name : ::String, "CatalogName"

    # The data catalog type.
    member type_ : (AWS::Athena::DataCatalogType | ::String), "Type", converter: AWS::Athena::Converters::DataCatalogType

    # The status of the creation or deletion of the data catalog.
    #
    # - The `LAMBDA`, `GLUE`, and `HIVE` data catalog types are created
    #   synchronously. Their status is either `CREATE_COMPLETE` or
    #   `CREATE_FAILED`.
    # - The `FEDERATED` data catalog type is created asynchronously.
    #
    # Data catalog creation status:
    #
    # - `CREATE_IN_PROGRESS`: Federated data catalog creation in progress.
    # - `CREATE_COMPLETE`: Data catalog creation complete.
    # - `CREATE_FAILED`: Data catalog could not be created.
    # - `CREATE_FAILED_CLEANUP_IN_PROGRESS`: Federated data catalog creation
    #   failed and is being removed.
    # - `CREATE_FAILED_CLEANUP_COMPLETE`: Federated data catalog creation
    #   failed and was removed.
    # - `CREATE_FAILED_CLEANUP_FAILED`: Federated data catalog creation
    #   failed but could not be removed.
    #
    # Data catalog deletion status:
    #
    # - `DELETE_IN_PROGRESS`: Federated data catalog deletion in progress.
    # - `DELETE_COMPLETE`: Federated data catalog deleted.
    # - `DELETE_FAILED`: Federated data catalog could not be deleted.
    member status : (AWS::Athena::DataCatalogStatus | ::String), "Status", converter: AWS::Athena::Converters::DataCatalogStatus

    # The type of connection for a `FEDERATED` data catalog (for example,
    # `REDSHIFT`, `MYSQL`, or `SQLSERVER`). For information about individual
    # connectors, see [Available data source
    # connectors](https://docs.aws.amazon.com/athena/latest/ug/connectors-available.html).
    member connection_type : (AWS::Athena::ConnectionType | ::String), "ConnectionType", converter: AWS::Athena::Converters::ConnectionType

    # Text of the error that occurred during data catalog creation or
    # deletion.
    member error : ::String, "Error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::DataCatalogType, DataCatalogType,
    {Lambda, "LAMBDA", ""},
    {Glue, "GLUE", ""},
    {Hive, "HIVE", ""},
    {Federated, "FEDERATED", ""},
  )

  # Contains metadata information for a database in a data catalog.
  class Database
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the database.
    member name : ::String, "Name", required: true

    # An optional description of the database.
    member description : ::String, "Description"

    # A set of custom key/value pairs.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  # A database property that can be requested in the `AttributesToGet`
  # parameter of `ListDatabases`.
  ::AWS::Core.define_aws_enum(::AWS::Athena::DatabaseAttributes, DatabaseAttributes,
    {Name, "NAME", ""},
  )

  # A piece of data (a field in the table).
  class Datum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of the datum.
    member var_char_value : ::String, "VarCharValue"

    define_shape_methods
  end

  class DeleteCapacityReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity reservation to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteCapacityReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data catalog to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # Deletes the Athena Data Catalog. You can only use this with the
    # `FEDERATED` catalogs. You usually perform this before registering the
    # connector with Glue Data Catalog. After deletion, you will have to
    # manage the Glue Connection and Lambda function.
    member delete_catalog_only : ::Bool, "DeleteCatalogOnly", ignore_serialize: true, http: {location: :query, wire: "DeleteCatalogOnly"}

    define_shape_methods
  end

  class DeleteDataCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member data_catalog : AWS::Athena::DataCatalog, "DataCatalog"

    define_shape_methods
  end

  class DeleteNamedQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the query to delete.
    member named_query_id : ::String, "NamedQueryId", ignore_serialize: true, required: true, http: {location: :label, wire: "NamedQueryId"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @named_query_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteNamedQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNotebookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the notebook to delete.
    member notebook_id : ::String, "NotebookId", ignore_serialize: true, required: true, http: {location: :label, wire: "NotebookId"}

    define_shape_methods
  end

  class DeleteNotebookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePreparedStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the prepared statement to delete.
    member statement_name : ::String, "StatementName", ignore_serialize: true, required: true, http: {location: :label, wire: "StatementName"}

    # **Required.**
    # The workgroup to which the statement to be deleted belongs.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    define_shape_methods
  end

  class DeletePreparedStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSystemTableConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The system table configuration to delete. The only accepted value is
    # `ALL`.
    member table_name : (AWS::Athena::SystemTableName | ::String), "TableName", converter: AWS::Athena::Converters::SystemTableName, ignore_serialize: true, required: true, http: {location: :label, wire: "TableName"}

    define_shape_methods
  end

  class DeleteSystemTableConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWorkGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of the workgroup to delete.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # The option to delete the workgroup and its contents even if the
    # workgroup contains any named queries, query executions, or notebooks.
    member recursive_delete_option : ::Bool, "RecursiveDeleteOption", ignore_serialize: true, http: {location: :query, wire: "RecursiveDeleteOption"}

    define_shape_methods
  end

  class DeleteWorkGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # If query and calculation results are encrypted in Amazon S3, indicates
  # the encryption option used (for example, `SSE_KMS` or `CSE_KMS`) and key
  # information.
  class EncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether Amazon S3 server-side encryption with Amazon
    # S3-managed keys (`SSE_S3`), server-side encryption with KMS-managed
    # keys (`SSE_KMS`), or client-side encryption with KMS-managed keys
    # (`CSE_KMS`) is used.
    #
    # If a query runs in a workgroup and the workgroup overrides client-side
    # settings, then the workgroup's setting for encryption is used. It
    # specifies whether query results must be encrypted, for all queries
    # that run in this workgroup.
    member encryption_option : (AWS::Athena::EncryptionOption | ::String), "EncryptionOption", converter: AWS::Athena::Converters::EncryptionOption, required: true

    # For `SSE_KMS` and `CSE_KMS`, this is the KMS key ARN or ID.
    member kms_key : ::String, "KmsKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::EncryptionOption, EncryptionOption,
    {SseS3, "SSE_S3", ""},
    {SseKms, "SSE_KMS", ""},
    {CseKms, "CSE_KMS", ""},
  )

  # The engine configuration for the workgroup, which includes the
  # minimum/maximum number of Data Processing Units (DPU) that queries
  # should use when running in provisioned capacity. If not specified,
  # Athena uses default values (Default value for min is 4 and for max is
  # Minimum of 124 and allocated DPUs).
  #
  # To specify DPU values for PC queries the WG containing
  # EngineConfiguration should have the following values: The name of the
  # Classifications should be `athena-query-engine-properties`, with the
  # only allowed properties as `max-dpu-count` and `min-dpu-count`.
  class EngineConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of DPUs to use for the coordinator. A coordinator is a
    # special executor that orchestrates processing work and manages other
    # executors in a notebook session. The default is 1.
    member coordinator_dpu_size : ::Int32, "CoordinatorDpuSize"

    # The maximum number of DPUs that can run concurrently.
    member max_concurrent_dpus : ::Int32, "MaxConcurrentDpus", default: 20

    # The default number of DPUs to use for executors. An executor is the
    # smallest unit of compute that a notebook session can request from
    # Athena. The default is 1.
    member default_executor_dpu_size : ::Int32, "DefaultExecutorDpuSize"

    # Contains additional notebook engine `MAP` parameter mappings in the
    # form of key-value pairs. To specify an Athena notebook that the
    # Jupyter server will download and serve, specify a value for the
    # StartSessionRequest$NotebookVersion field, and then add a key named
    # `NotebookId` to `AdditionalConfigs` that has the value of the Athena
    # notebook ID.
    member additional_configs : ::Hash(::String, ::String), "AdditionalConfigs"

    # Specifies custom jar files and Spark properties for use cases like
    # cluster encryption, table formats, and general Spark tuning.
    member spark_properties : ::Hash(::String, ::String), "SparkProperties"

    # The configuration classifications that can be specified for the
    # engine.
    member classifications : ::Array(AWS::Athena::Classification), "Classifications"

    define_shape_methods
  end

  # The Athena engine version for running queries, or the PySpark engine
  # version for running sessions.
  class EngineVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The engine version requested by the user. Possible values are
    # determined by the output of `ListEngineVersions`, including AUTO. The
    # default is AUTO.
    member selected_engine_version : ::String, "SelectedEngineVersion"

    # Read only. The engine version on which the query runs. If the user
    # requests a valid engine version other than Auto, the effective engine
    # version is the same as the engine version that the user requested. If
    # the user requests Auto, the effective engine version is chosen by
    # Athena. When a request to update the engine version is made by a
    # `CreateWorkGroup` or `UpdateWorkGroup` operation, the
    # `EffectiveEngineVersion` field is ignored.
    member effective_engine_version : ::String, "EffectiveEngineVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::ExecutorState, ExecutorState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Registered, "REGISTERED", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Athena::ExecutorType, ExecutorType,
    {Coordinator, "COORDINATOR", ""},
    {Gateway, "GATEWAY", ""},
    {Worker, "WORKER", ""},
  )

  # Contains summary information about an executor.
  class ExecutorsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The UUID of the executor.
    member executor_id : ::String, "ExecutorId", required: true

    # The type of executor used for the application (`COORDINATOR`,
    # `GATEWAY`, or `WORKER`).
    member executor_type : (AWS::Athena::ExecutorType | ::String), "ExecutorType", converter: AWS::Athena::Converters::ExecutorType

    # The date and time that the executor started.
    member start_date_time : ::Int64, "StartDateTime"

    # The date and time that the executor was terminated.
    member termination_date_time : ::Int64, "TerminationDateTime"

    # The processing state of the executor. A description of each state
    # follows.
    #
    # `CREATING` - The executor is being started, including acquiring
    # resources.
    #
    # `CREATED` - The executor has been started.
    #
    # `REGISTERED` - The executor has been registered.
    #
    # `TERMINATING` - The executor is in the process of shutting down.
    #
    # `TERMINATED` - The executor is no longer running.
    #
    # `FAILED` - Due to a failure, the executor is no longer running.
    member executor_state : (AWS::Athena::ExecutorState | ::String), "ExecutorState", converter: AWS::Athena::Converters::ExecutorState

    # The smallest unit of compute that a session can request from Athena.
    # Size is measured in data processing unit (DPU) values, a relative
    # measure of processing power.
    member executor_size : ::Int64, "ExecutorSize"

    define_shape_methods
  end

  class ExportNotebookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the notebook to export.
    member notebook_id : ::String, "NotebookId", ignore_serialize: true, required: true, http: {location: :label, wire: "NotebookId"}

    define_shape_methods
  end

  class ExportNotebookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The notebook metadata, including notebook ID, notebook name, and
    # workgroup name.
    member notebook_metadata : AWS::Athena::NotebookMetadata, "NotebookMetadata"

    # The content of the exported notebook.
    member payload : ::String, "Payload"

    define_shape_methods
  end

  # A string for searching notebook names.
  class FilterDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the notebook to search for.
    member name : ::String, "Name"

    define_shape_methods
  end

  class GetCalculationExecutionCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The calculation execution UUID.
    member calculation_execution_id : ::String, "CalculationExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculationExecutionId"}

    define_shape_methods
  end

  class GetCalculationExecutionCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unencrypted code that was executed for the calculation.
    member code_block : ::String, "CodeBlock"

    define_shape_methods
  end

  class GetCalculationExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The calculation execution UUID.
    member calculation_execution_id : ::String, "CalculationExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculationExecutionId"}

    define_shape_methods
  end

  class GetCalculationExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The calculation execution UUID.
    member calculation_execution_id : ::String, "CalculationExecutionId"

    # The session ID that the calculation ran in.
    member session_id : ::String, "SessionId"

    # The description of the calculation execution.
    member description : ::String, "Description"

    # The Amazon S3 location in which calculation results are stored.
    member working_directory : ::String, "WorkingDirectory"

    # Contains information about the status of the calculation.
    member status : AWS::Athena::CalculationStatus, "Status"

    # Contains information about the data processing unit (DPU) execution
    # time and progress. This field is populated only when statistics are
    # available.
    member statistics : AWS::Athena::CalculationStatistics, "Statistics"

    # Contains result information. This field is populated only if the
    # calculation is completed.
    member result : AWS::Athena::CalculationResult, "Result"

    define_shape_methods
  end

  class GetCalculationExecutionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The calculation execution UUID.
    member calculation_execution_id : ::String, "CalculationExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculationExecutionId"}

    define_shape_methods
  end

  class GetCalculationExecutionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the calculation execution status.
    member status : AWS::Athena::CalculationStatus, "Status"

    # Contains information about the DPU execution time and progress.
    member statistics : AWS::Athena::CalculationStatistics, "Statistics"

    define_shape_methods
  end

  class GetCapacityAssignmentConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity reservation to retrieve the capacity
    # assignment configuration for.
    member capacity_reservation_name : ::String, "CapacityReservationName", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityReservationName"}

    define_shape_methods
  end

  class GetCapacityAssignmentConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested capacity assignment configuration for the specified
    # capacity reservation.
    member capacity_assignment_configuration : AWS::Athena::CapacityAssignmentConfiguration, "CapacityAssignmentConfiguration", required: true

    define_shape_methods
  end

  class GetCapacityReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity reservation.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class GetCapacityReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested capacity reservation structure.
    member capacity_reservation : AWS::Athena::CapacityReservation, "CapacityReservation", required: true

    define_shape_methods
  end

  class GetDataCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data catalog to return.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The name of the workgroup. Required if making an IAM Identity Center
    # request.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, http: {location: :query, wire: "WorkGroup"}

    define_shape_methods
  end

  class GetDataCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data catalog returned.
    member data_catalog : AWS::Athena::DataCatalog, "DataCatalog"

    define_shape_methods
  end

  class GetDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data catalog that contains the database to return.
    member catalog_name : ::String, "CatalogName", ignore_serialize: true, required: true, http: {location: :label, wire: "CatalogName"}

    # **Required.**
    # The name of the database to return.
    member database_name : ::String, "DatabaseName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatabaseName"}

    # The name of the workgroup for which the metadata is being fetched.
    # Required if requesting an IAM Identity Center enabled Glue Data
    # Catalog.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, http: {location: :query, wire: "WorkGroup"}

    define_shape_methods
  end

  class GetDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The database returned.
    member database : AWS::Athena::Database, "Database"

    define_shape_methods
  end

  class GetNamedQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the query. Use ListNamedQueries to get query IDs.
    member named_query_id : ::String, "NamedQueryId", ignore_serialize: true, required: true, http: {location: :label, wire: "NamedQueryId"}

    define_shape_methods
  end

  class GetNamedQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the query.
    member named_query : AWS::Athena::NamedQuery, "NamedQuery"

    define_shape_methods
  end

  class GetNotebookMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the notebook whose metadata is to be retrieved.
    member notebook_id : ::String, "NotebookId", ignore_serialize: true, required: true, http: {location: :label, wire: "NotebookId"}

    define_shape_methods
  end

  class GetNotebookMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata that is returned for the specified notebook ID.
    member notebook_metadata : AWS::Athena::NotebookMetadata, "NotebookMetadata"

    define_shape_methods
  end

  class GetPreparedStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the prepared statement to retrieve.
    member statement_name : ::String, "StatementName", ignore_serialize: true, required: true, http: {location: :label, wire: "StatementName"}

    # **Required.**
    # The workgroup to which the statement to be retrieved belongs.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    define_shape_methods
  end

  class GetPreparedStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the prepared statement that was retrieved.
    member prepared_statement : AWS::Athena::PreparedStatement, "PreparedStatement"

    define_shape_methods
  end

  class GetQueryExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the query execution.
    member query_execution_id : ::String, "QueryExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QueryExecutionId"}

    define_shape_methods
  end

  class GetQueryExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the query execution.
    member query_execution : AWS::Athena::QueryExecution, "QueryExecution"

    define_shape_methods
  end

  class GetQueryResultStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the query execution.
    member query_execution_id : ::String, "QueryExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QueryExecutionId"}

    # An optional byte range header. Format: `bytes=N-M`. When specified,
    # returns HTTP 206 with the requested byte slice.
    member range : ::String, "Range", ignore_serialize: true, http: {location: :header, wire: "Range"}

    define_shape_methods
  end

  class GetQueryResultStreamResponse
    include ::JSON::Serializable

    # **Required.**
    # The raw binary stream of query result data.
    @[::JSON::Field(key: "Body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    # The MIME type of the result data.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # The content range for partial responses (HTTP 206).
    @[::JSON::Field(key: "ContentRange", ignore_serialize: true)]
    @content_range : ::String? = nil
    define_field_accessors(content_range, ::String)

    # Indicates the server accepts byte-range requests. Value: `bytes`.
    @[::JSON::Field(key: "AcceptRanges", ignore_serialize: true)]
    @accept_ranges : ::String? = nil
    define_field_accessors(accept_ranges, ::String)

    def initialize(
      @body : ::IO? = nil,
      @content_type : ::String? = nil,
      @content_range : ::String? = nil,
      @accept_ranges : ::String? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.body = ::IO::Memory.new(response.body.to_slice.dup)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.content_range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result.accept_ranges = AWS::Core::HttpField.from_header(response.headers["Accept-Ranges"]?, ::String)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.content_range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result.accept_ranges = AWS::Core::HttpField.from_header(response.headers["Accept-Ranges"]?, ::String)
      result
    end
  end

  class GetQueryResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the query execution.
    member query_execution_id : ::String, "QueryExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QueryExecutionId"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results (rows) to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # When you set this to `DATA_ROWS` or empty, `GetQueryResults` returns
    # the query results in rows. If set to `DATA_MANIFEST`, it returns the
    # manifest file in rows. Only the query types `CREATE TABLE AS SELECT`,
    # `UNLOAD`, and `INSERT` can generate a manifest file. If you use
    # `DATA_MANIFEST` for other query types, the query will fail.
    member query_result_type : (AWS::Athena::QueryResultType | ::String), "QueryResultType", converter: AWS::Athena::Converters::QueryResultType, ignore_serialize: true, http: {location: :query, wire: "QueryResultType"}

    define_shape_methods
  end

  class GetQueryResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of rows inserted with a `CREATE TABLE AS SELECT`, `INSERT
    # INTO`, or `UPDATE` statement.
    member update_count : ::Int64, "UpdateCount"

    # The results of the query execution.
    member result_set : AWS::Athena::ResultSet, "ResultSet"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetQueryRuntimeStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the query execution.
    member query_execution_id : ::String, "QueryExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QueryExecutionId"}

    define_shape_methods
  end

  class GetQueryRuntimeStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Runtime statistics about the query execution.
    member query_runtime_statistics : AWS::Athena::QueryRuntimeStatistics, "QueryRuntimeStatistics"

    define_shape_methods
  end

  class GetResourceDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The The Amazon Resource Name (ARN) for a session.
    member resource_arn : ::String, "ResourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceARN"}

    define_shape_methods
  end

  class GetResourceDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Live UI/Persistence UI url for a session.
    member url : ::String, "Url", required: true

    define_shape_methods
  end

  class GetSessionEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    define_shape_methods
  end

  class GetSessionEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The endpoint for connecting to the session.
    member endpoint_url : ::String, "EndpointUrl", required: true

    # **Required.**
    # Authentication token for the connection
    member auth_token : ::String, "AuthToken", required: true

    # **Required.**
    # Expiration time of the auth token.
    member auth_token_expiration_time : ::Time, "AuthTokenExpirationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " endpoint_url="
      @endpoint_url.inspect(io)
      io << ", auth_token="
      io << "[REDACTED]"
      io << ", auth_token_expiration_time="
      @auth_token_expiration_time.inspect(io)
      io << ">"
    end
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session ID.
    member session_id : ::String, "SessionId"

    # The session description.
    member description : ::String, "Description"

    # The workgroup to which the session belongs.
    member work_group : ::String, "WorkGroup"

    # The engine version used by the session (for example, `PySpark engine
    # version 3`). You can get a list of engine versions by calling
    # ListEngineVersions.
    member engine_version : ::String, "EngineVersion"

    # Contains engine configuration information like DPU usage.
    member engine_configuration : AWS::Athena::EngineConfiguration, "EngineConfiguration"

    # The notebook version.
    member notebook_version : ::String, "NotebookVersion"

    member monitoring_configuration : AWS::Athena::MonitoringConfiguration, "MonitoringConfiguration"

    # Contains the workgroup configuration information used by the session.
    member session_configuration : AWS::Athena::SessionConfiguration, "SessionConfiguration"

    # Contains information about the status of the session.
    member status : AWS::Athena::SessionStatus, "Status"

    # Contains the DPU execution time.
    member statistics : AWS::Athena::SessionStatistics, "Statistics"

    define_shape_methods
  end

  class GetSessionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    define_shape_methods
  end

  class GetSessionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session ID.
    member session_id : ::String, "SessionId"

    # Contains information about the status of the session.
    member status : AWS::Athena::SessionStatus, "Status"

    define_shape_methods
  end

  class GetSystemTableConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The system table configuration to retrieve. The only accepted value is
    # `ALL`.
    member table_name : (AWS::Athena::SystemTableName | ::String), "TableName", converter: AWS::Athena::Converters::SystemTableName, ignore_serialize: true, required: true, http: {location: :label, wire: "TableName"}

    define_shape_methods
  end

  class GetSystemTableConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system table configuration. Always `ALL`.
    member table_name : (AWS::Athena::SystemTableName | ::String), "TableName", converter: AWS::Athena::Converters::SystemTableName

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # used for encrypting the system table data.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The date and time the system table configuration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the system table configuration was last modified.
    member last_modified_at : ::Time, "LastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetTableMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data catalog that contains the database and table
    # metadata to return.
    member catalog_name : ::String, "CatalogName", ignore_serialize: true, required: true, http: {location: :label, wire: "CatalogName"}

    # **Required.**
    # The name of the database that contains the table metadata to return.
    member database_name : ::String, "DatabaseName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatabaseName"}

    # **Required.**
    # The name of the table for which metadata is returned.
    member table_name : ::String, "TableName", ignore_serialize: true, required: true, http: {location: :label, wire: "TableName"}

    # The name of the workgroup for which the metadata is being fetched.
    # Required if requesting an IAM Identity Center enabled Glue Data
    # Catalog.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, http: {location: :query, wire: "WorkGroup"}

    define_shape_methods
  end

  class GetTableMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains table metadata.
    member table_metadata : AWS::Athena::TableMetadata, "TableMetadata"

    define_shape_methods
  end

  class GetWorkGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workgroup.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    define_shape_methods
  end

  class GetWorkGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the workgroup.
    member work_group : AWS::Athena::WorkGroup, "WorkGroup"

    define_shape_methods
  end

  # Specifies whether the workgroup is IAM Identity Center supported.
  class IdentityCenterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether the workgroup is IAM Identity Center supported.
    member enable_identity_center : ::Bool, "EnableIdentityCenter"

    # The IAM Identity Center instance ARN that the workgroup associates to.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceArn"

    define_shape_methods
  end

  class ImportNotebookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Spark enabled workgroup to import the notebook to.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # **Required.**
    # The name of the notebook to import.
    member name : ::String, "Name", required: true

    # The notebook content to be imported. The payload must be in `ipynb`
    # format.
    member payload : ::String, "Payload"

    # **Required.**
    # The notebook content type. Currently, the only valid type is `IPYNB`.
    member type_ : (AWS::Athena::NotebookType | ::String), "Type", converter: AWS::Athena::Converters::NotebookType, required: true

    # A URI that specifies the Amazon S3 location of a notebook file in
    # `ipynb` format.
    member notebook_s3_location_uri : ::String, "NotebookS3LocationUri"

    # A unique case-sensitive string used to ensure the request to import
    # the notebook is idempotent (executes only once).
    #
    # **Important:**
    #
    # This token is listed as not required because Amazon Web Services SDKs
    # (for example the Amazon Web Services SDK for Java) auto-generate the
    # token for you. If you are not using the Amazon Web Services SDK or the
    # Amazon Web Services CLI, you must provide this token or the action
    # will fail.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  class ImportNotebookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID assigned to the imported notebook.
    member notebook_id : ::String, "NotebookId"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates a platform issue, which may be due to a transient condition or
  # outage.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member athena_error_code : ::String, "AthenaErrorCode"

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that something is wrong with the input to the request. For
  # example, a required parameter may be missing or out of range.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "Message"
  end

  class ListApplicationDPUSizesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListApplicationDPUSizesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the supported DPU sizes that the application runtime
    # supports.
    member application_dpu_sizes : ::Array(AWS::Athena::ApplicationDPUSizes), "ApplicationDPUSizes"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCalculationExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    # A filter for a specific calculation execution state. A description of
    # each state follows.
    #
    # `CREATING` - The calculation is in the process of being created.
    #
    # `CREATED` - The calculation has been created and is ready to run.
    #
    # `QUEUED` - The calculation has been queued for processing.
    #
    # `RUNNING` - The calculation is running.
    #
    # `CANCELING` - A request to cancel the calculation has been received
    # and the system is working to stop it.
    #
    # `CANCELED` - The calculation is no longer running as the result of a
    # cancel request.
    #
    # `COMPLETED` - The calculation has completed without error.
    #
    # `FAILED` - The calculation failed and is no longer running.
    member state_filter : (AWS::Athena::CalculationExecutionState | ::String), "StateFilter", converter: AWS::Athena::Converters::CalculationExecutionState, ignore_serialize: true, http: {location: :query, wire: "StateFilter"}

    # The maximum number of calculation executions to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListCalculationExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    # A list of CalculationSummary objects.
    member calculations : ::Array(AWS::Athena::CalculationSummary), "Calculations"

    define_shape_methods
  end

  class ListCapacityReservationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Specifies the maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListCapacityReservationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The capacity reservations for the current account.
    member capacity_reservations : ::Array(AWS::Athena::CapacityReservation), "CapacityReservations", required: true

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the NextToken from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDataCatalogsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the NextToken from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Specifies the maximum number of data catalogs to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The name of the workgroup. Required if making an IAM Identity Center
    # request.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, http: {location: :query, wire: "WorkGroup"}

    define_shape_methods
  end

  class ListDataCatalogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary list of data catalogs.
    member data_catalogs_summary : ::Array(AWS::Athena::DataCatalogSummary), "DataCatalogsSummary"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the NextToken from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDatabasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data catalog that contains the databases to return.
    member catalog_name : ::String, "CatalogName", ignore_serialize: true, required: true, http: {location: :label, wire: "CatalogName"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Specifies the maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The name of the workgroup for which the metadata is being fetched.
    # Required if requesting an IAM Identity Center enabled Glue Data
    # Catalog.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, http: {location: :query, wire: "WorkGroup"}

    # Specifies the database properties returned by the `ListDatabases`
    # call. The only valid value is `NAME`, which returns only the name of
    # each database and omits the remaining properties. If you omit this
    # parameter or specify an empty list, all database properties are
    # returned.
    #
    # Requesting only names can reduce response time for catalogs that
    # contain many databases, especially resource links to databases shared
    # from other accounts.
    #
    # This parameter applies only to the Glue Data Catalog. For other data
    # catalog types, it is ignored.
    member attributes_to_get : ::Array((AWS::Athena::DatabaseAttributes | ::String)), "AttributesToGet", converter: ::JSON::ArrayConverter(AWS::Athena::Converters::DatabaseAttributes), ignore_serialize: true, http: {location: :query, wire: "AttributesToGet", list: true}

    define_shape_methods
  end

  class ListDatabasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of databases from a data catalog.
    member database_list : ::Array(AWS::Athena::Database), "DatabaseList"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the NextToken from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEngineVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of engine versions to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListEngineVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of engine versions that are available to choose from.
    member engine_versions : ::Array(AWS::Athena::EngineVersion), "EngineVersions"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExecutorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    # A filter for a specific executor state. A description of each state
    # follows.
    #
    # `CREATING` - The executor is being started, including acquiring
    # resources.
    #
    # `CREATED` - The executor has been started.
    #
    # `REGISTERED` - The executor has been registered.
    #
    # `TERMINATING` - The executor is in the process of shutting down.
    #
    # `TERMINATED` - The executor is no longer running.
    #
    # `FAILED` - Due to a failure, the executor is no longer running.
    member executor_state_filter : (AWS::Athena::ExecutorState | ::String), "ExecutorStateFilter", converter: AWS::Athena::Converters::ExecutorState, ignore_serialize: true, http: {location: :query, wire: "ExecutorStateFilter"}

    # The maximum number of executors to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListExecutorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", required: true

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    # Contains summary information about the executor.
    member executors_summary : ::Array(AWS::Athena::ExecutorsSummary), "ExecutorsSummary"

    define_shape_methods
  end

  class ListNamedQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of queries to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The name of the workgroup from which the named queries are being
    # returned. If a workgroup is not specified, the saved queries for the
    # primary workgroup are returned.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, http: {location: :query, wire: "WorkGroup"}

    define_shape_methods
  end

  class ListNamedQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of unique query IDs.
    member named_query_ids : ::Array(::String), "NamedQueryIds"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNotebookMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Search filter string.
    member filters : AWS::Athena::FilterDefinition, "Filters"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated.
    member next_token : ::String, "NextToken"

    # Specifies the maximum number of results to return.
    member max_results : ::Int32, "MaxResults"

    # **Required.**
    # The name of the Spark enabled workgroup to retrieve notebook metadata
    # for.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    define_shape_methods
  end

  class ListNotebookMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    # The list of notebook metadata for the specified workgroup.
    member notebook_metadata_list : ::Array(AWS::Athena::NotebookMetadata), "NotebookMetadataList"

    define_shape_methods
  end

  class ListNotebookSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the notebook to list sessions for.
    member notebook_id : ::String, "NotebookId", ignore_serialize: true, required: true, http: {location: :label, wire: "NotebookId"}

    # The maximum number of notebook sessions to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListNotebookSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the sessions belonging to the notebook.
    member notebook_sessions_list : ::Array(AWS::Athena::NotebookSessionSummary), "NotebookSessionsList", required: true

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPreparedStatementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workgroup to list the prepared statements for.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListPreparedStatementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of prepared statements for the workgroup.
    member prepared_statements : ::Array(AWS::Athena::PreparedStatementSummary), "PreparedStatements"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListQueryExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of query executions to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The name of the workgroup from which queries are being returned. If a
    # workgroup is not specified, a list of available query execution IDs
    # for the queries in the primary workgroup is returned.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, http: {location: :query, wire: "WorkGroup"}

    define_shape_methods
  end

  class ListQueryExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique IDs of each query execution as an array of strings.
    member query_execution_ids : ::Array(::String), "QueryExecutionIds"

    # A token to be used by the next request if this request is truncated.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The workgroup to which the session belongs.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # A filter for a specific session state. A description of each state
    # follows.
    #
    # `CREATING` - The session is being started, including acquiring
    # resources.
    #
    # `CREATED` - The session has been started.
    #
    # `IDLE` - The session is able to accept a calculation.
    #
    # `BUSY` - The session is processing another task and is unable to
    # accept a calculation.
    #
    # `TERMINATING` - The session is in the process of shutting down.
    #
    # `TERMINATED` - The session and its resources are no longer running.
    #
    # `DEGRADED` - The session has no healthy coordinators.
    #
    # `FAILED` - Due to a failure, the session and its resources are no
    # longer running.
    member state_filter : (AWS::Athena::SessionState | ::String), "StateFilter", converter: AWS::Athena::Converters::SessionState, ignore_serialize: true, http: {location: :query, wire: "StateFilter"}

    # The maximum number of sessions to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    # A list of sessions.
    member sessions : ::Array(AWS::Athena::SessionSummary), "Sessions"

    define_shape_methods
  end

  class ListSystemTableStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Specifies the maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListSystemTableStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of system tables and their enablement status for the current
    # account.
    member items : ::Array(AWS::Athena::SystemTableStatus), "Items", required: true

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the NextToken from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTableMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data catalog for which table metadata should be
    # returned.
    member catalog_name : ::String, "CatalogName", ignore_serialize: true, required: true, http: {location: :label, wire: "CatalogName"}

    # **Required.**
    # The name of the database for which table metadata should be returned.
    member database_name : ::String, "DatabaseName", ignore_serialize: true, required: true, http: {location: :label, wire: "DatabaseName"}

    # A regex filter that pattern-matches table names. If no expression is
    # supplied, metadata for all tables are listed.
    member expression : ::String, "Expression", ignore_serialize: true, http: {location: :query, wire: "Expression"}

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the NextToken from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Specifies the maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The name of the workgroup for which the metadata is being fetched.
    # Required if requesting an IAM Identity Center enabled Glue Data
    # Catalog.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, http: {location: :query, wire: "WorkGroup"}

    # Specifies the table properties returned by the `ListTableMetadata`
    # call. This parameter doesn't accept an empty list, and the request
    # must include `NAME`. The valid combinations of values are `NAME`,
    # which returns the name of each table, and `NAME` and `TABLE_TYPE`,
    # which return the name and table type of each table. The remaining
    # properties are omitted. If you omit this parameter, all table
    # properties are returned.
    #
    # Requesting only the properties you need can reduce response time for
    # databases that contain many tables.
    #
    # This parameter applies only to the Glue Data Catalog. For other data
    # catalog types, it is ignored.
    member attributes_to_get : ::Array((AWS::Athena::TableAttributes | ::String)), "AttributesToGet", converter: ::JSON::ArrayConverter(AWS::Athena::Converters::TableAttributes), ignore_serialize: true, http: {location: :query, wire: "AttributesToGet", list: true}

    define_shape_methods
  end

  class ListTableMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of table metadata.
    member table_metadata_list : ::Array(AWS::Athena::TableMetadata), "TableMetadataList"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the NextToken from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Lists the tags for the resource with the specified ARN.
    member resource_arn : ::String, "ResourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceARN"}

    # The token for the next set of results, or null if there are no
    # additional results for this request, where the request lists the tags
    # for the resource with the specified ARN.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of results to be returned per request that lists
    # the tags for the resource.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the specified resource.
    member tags : ::Array(AWS::Athena::Tag), "Tags"

    # A token to be used by the next request if this request is truncated.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListWorkGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of workgroups to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListWorkGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of WorkGroupSummary objects that include the names,
    # descriptions, creation times, and states for each workgroup.
    member work_groups : ::Array(AWS::Athena::WorkGroupSummary), "WorkGroups"

    # A token generated by the Athena service that specifies where to
    # continue pagination if a previous request was truncated. To obtain the
    # next set of pages, pass in the `NextToken` from the response object of
    # the previous page call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Configuration settings for delivering logs to Amazon S3 buckets.
  class ManagedLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables mamanged log persistence.
    member enabled : ::Bool, "Enabled", required: true

    # The KMS key ARN to encrypt the logs stored in managed log persistence.
    member kms_key : ::String, "KmsKey"

    define_shape_methods
  end

  # The configuration for storing results in Athena owned storage, which
  # includes whether this feature is enabled; whether encryption
  # configuration, if any, is used for encrypting query results.
  class ManagedQueryResultsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # If set to true, allows you to store query results in Athena owned
    # storage. If set to false, workgroup member stores query results in
    # location specified under `ResultConfiguration$OutputLocation`. The
    # default is false. A workgroup cannot have the
    # `ResultConfiguration$OutputLocation` parameter when you set this field
    # to true.
    member enabled : ::Bool, "Enabled", default: false, required: true

    # If you encrypt query and calculation results in Athena owned storage,
    # this field indicates the encryption option (for example, SSE_KMS or
    # CSE_KMS) and key information.
    member encryption_configuration : AWS::Athena::ManagedQueryResultsEncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  # Updates the configuration for managed query results.
  class ManagedQueryResultsConfigurationUpdates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If set to true, specifies that Athena manages query results in Athena
    # owned storage.
    member enabled : ::Bool, "Enabled"

    # If you encrypt query and calculation results in Athena owned storage,
    # this field indicates the encryption option (for example, SSE_KMS or
    # CSE_KMS) and key information.
    member encryption_configuration : AWS::Athena::ManagedQueryResultsEncryptionConfiguration, "EncryptionConfiguration"

    # If set to true, it removes workgroup from Athena owned storage. The
    # existing query results are cleaned up after 24hrs. You must provide
    # query results in location specified under
    # `ResultConfiguration$OutputLocation`.
    member remove_encryption_configuration : ::Bool, "RemoveEncryptionConfiguration"

    define_shape_methods
  end

  # If you encrypt query and calculation results in Athena owned storage,
  # this field indicates the encryption option (for example, SSE_KMS or
  # CSE_KMS) and key information.
  class ManagedQueryResultsEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of an KMS key for encrypting managed query results.
    member kms_key : ::String, "KmsKey", required: true

    define_shape_methods
  end

  struct MetadataExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An exception that Athena received when it called a custom metastore.
  # Occurs if the error is not caused by user input
  # (`InvalidRequestException`) or from the Athena platform
  # (`InternalServerException`). For example, if a user-created Lambda
  # function is missing permissions, the Lambda `4XX` exception is returned
  # in a `MetadataException`.
  class MetadataException < ServiceError
    json_error MetadataExceptionPayload, message: message, message_key: "Message"
  end

  # Contains the configuration settings for managed log persistence,
  # delivering logs to Amazon S3 buckets, Amazon CloudWatch log groups etc.
  class MonitoringConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration settings for delivering logs to Amazon CloudWatch log
    # groups.
    member cloud_watch_logging_configuration : AWS::Athena::CloudWatchLoggingConfiguration, "CloudWatchLoggingConfiguration"

    # Configuration settings for managed log persistence.
    member managed_logging_configuration : AWS::Athena::ManagedLoggingConfiguration, "ManagedLoggingConfiguration"

    # Configuration settings for delivering logs to Amazon S3 buckets.
    member s3_logging_configuration : AWS::Athena::S3LoggingConfiguration, "S3LoggingConfiguration"

    define_shape_methods
  end

  # A query, where `QueryString` contains the SQL statements that make up
  # the query.
  class NamedQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The query name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The database to which the query belongs.
    member database : ::String, "Database", required: true

    # **Required.**
    # The SQL statements that make up the query.
    member query_string : ::String, "QueryString", required: true

    # The query description.
    member description : ::String, "Description"

    # The unique identifier of the query.
    member named_query_id : ::String, "NamedQueryId"

    # The name of the workgroup that contains the named query.
    member work_group : ::String, "WorkGroup"

    # The result of translating the named query to DuckDB, if a translation
    # has been performed.
    member compatibility_result : AWS::Athena::NamedQueryCompatibilityResult, "CompatibilityResult"

    define_shape_methods
  end

  # The result of translating a named query to DuckDB.
  class NamedQueryCompatibilityResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the translation.
    member id : ::String, "Id"

    # The translated query string for DuckDB.
    member target_query : ::String, "TargetQuery"

    # The status of the translation. Valid values are `SUCCEEDED` and
    # `FAILED`.
    member status : (AWS::Athena::CompatibilityStatus | ::String), "Status", converter: AWS::Athena::Converters::CompatibilityStatus

    # The confidence that the translated query is equivalent to the original
    # query. Valid values are `NO_TRANSLATION_NEEDED`,
    # `TRANSLATED_TO_TARGET_DIALECT`, and `TRANSLATION_NEEDS_HUMAN_REVIEW`.
    member confidence : (AWS::Athena::CompatibilityConfidence | ::String), "Confidence", converter: AWS::Athena::Converters::CompatibilityConfidence

    # A JSON-formatted summary of the translation, including any validation
    # checks that were run and their results.
    member result_summary : ::String, "ResultSummary"

    define_shape_methods
  end

  # Contains metadata for notebook, including the notebook name, ID,
  # workgroup, and time created.
  class NotebookMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The notebook ID.
    member notebook_id : ::String, "NotebookId"

    # The name of the notebook.
    member name : ::String, "Name"

    # The name of the Spark enabled workgroup to which the notebook belongs.
    member work_group : ::String, "WorkGroup"

    # The time when the notebook was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of notebook. Currently, the only valid type is `IPYNB`.
    member type_ : (AWS::Athena::NotebookType | ::String), "Type", converter: AWS::Athena::Converters::NotebookType

    # The time when the notebook was last modified.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains the notebook session ID and notebook session creation time.
  class NotebookSessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The notebook session ID.
    member session_id : ::String, "SessionId"

    # The time when the notebook session was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::NotebookType, NotebookType,
    {Ipynb, "IPYNB", ""},
  )

  # A prepared SQL statement for use with Athena.
  class PreparedStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the prepared statement.
    member statement_name : ::String, "StatementName"

    # The query string for the prepared statement.
    member query_statement : ::String, "QueryStatement"

    # The name of the workgroup to which the prepared statement belongs.
    member work_group_name : ::String, "WorkGroupName"

    # The description of the prepared statement.
    member description : ::String, "Description"

    # The last modified time of the prepared statement.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The name and last modified time of the prepared statement.
  class PreparedStatementSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the prepared statement.
    member statement_name : ::String, "StatementName"

    # The last modified time of the prepared statement.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class PutCapacityAssignmentConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the capacity reservation to put a capacity assignment
    # configuration for.
    member capacity_reservation_name : ::String, "CapacityReservationName", ignore_serialize: true, required: true, http: {location: :label, wire: "CapacityReservationName"}

    # **Required.**
    # The list of assignments for the capacity assignment configuration.
    member capacity_assignments : ::Array(AWS::Athena::CapacityAssignment), "CapacityAssignments", required: true

    define_shape_methods
  end

  class PutCapacityAssignmentConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a single instance of a query execution.
  class QueryExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for each query execution.
    member query_execution_id : ::String, "QueryExecutionId"

    # The SQL query statements which the query execution ran.
    member query : ::String, "Query"

    # The type of query statement that was run. `DDL` indicates DDL query
    # statements. `DML` indicates DML (Data Manipulation Language) query
    # statements, such as `CREATE TABLE AS SELECT`. `UTILITY` indicates
    # query statements other than DDL and DML, such as `SHOW CREATE TABLE`,
    # `EXPLAIN`, `DESCRIBE`, or `SHOW TABLES`.
    member statement_type : (AWS::Athena::StatementType | ::String), "StatementType", converter: AWS::Athena::Converters::StatementType

    # The configuration for storing results in Athena owned storage, which
    # includes whether this feature is enabled; whether encryption
    # configuration, if any, is used for encrypting query results.
    member managed_query_results_configuration : AWS::Athena::ManagedQueryResultsConfiguration, "ManagedQueryResultsConfiguration"

    # The location in Amazon S3 where query and calculation results are
    # stored and the encryption option, if any, used for query results.
    # These are known as "client-side settings". If workgroup settings
    # override client-side settings, then the query uses the location for
    # the query results and the encryption configuration that are specified
    # for the workgroup.
    member result_configuration : AWS::Athena::ResultConfiguration, "ResultConfiguration"

    # Specifies the query result reuse behavior that was used for the query.
    member result_reuse_configuration : AWS::Athena::ResultReuseConfiguration, "ResultReuseConfiguration"

    # The database in which the query execution occurred.
    member query_execution_context : AWS::Athena::QueryExecutionContext, "QueryExecutionContext"

    # The completion date, current state, submission time, and state change
    # reason (if applicable) for the query execution.
    member status : AWS::Athena::QueryExecutionStatus, "Status"

    # Query execution statistics, such as the amount of data scanned, the
    # amount of time that the query took to process, and the type of
    # statement that was run.
    member statistics : AWS::Athena::QueryExecutionStatistics, "Statistics"

    # The name of the workgroup in which the query ran.
    member work_group : ::String, "WorkGroup"

    # The engine version that executed the query.
    member engine_version : AWS::Athena::EngineVersion, "EngineVersion"

    # A list of values for the parameters in a query. The values are applied
    # sequentially to the parameters in the query in the order in which the
    # parameters occur. The list of parameters is not returned in the
    # response.
    member execution_parameters : ::Array(::String), "ExecutionParameters"

    # The kind of query statement that was run.
    member substatement_type : ::String, "SubstatementType"

    # Specifies whether Amazon S3 access grants are enabled for query
    # results.
    member query_results_s3_access_grants_configuration : AWS::Athena::QueryResultsS3AccessGrantsConfiguration, "QueryResultsS3AccessGrantsConfiguration"

    # The effective engine configuration that was applied to the query, such
    # as the minimum and maximum number of DPUs used when the query runs in
    # a capacity reservation.
    member engine_configuration : AWS::Athena::EngineConfiguration, "EngineConfiguration"

    # The result of translating this query to DuckDB, and of validating the
    # translated query, if performed. Returned only for queries in the
    # `SUCCEEDED` state.
    member compatibility_result : AWS::Athena::CompatibilityResult, "CompatibilityResult"

    # For a query that ran on DuckDB as part of a compatibility validation,
    # identifies the original query that it was translated from.
    member compatibility_context : AWS::Athena::CompatibilityContext, "CompatibilityContext"

    define_shape_methods
  end

  # The database and data catalog context in which the query execution
  # occurs.
  class QueryExecutionContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the database used in the query execution. The database
    # must exist in the catalog.
    member database : ::String, "Database"

    # The name of the data catalog used in the query execution.
    member catalog : ::String, "Catalog"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::QueryExecutionState, QueryExecutionState,
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The amount of data scanned during the query execution and the amount of
  # time that it took to execute, and the type of statement that was run.
  class QueryExecutionStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of milliseconds that the query took to execute.
    member engine_execution_time_in_millis : ::Int64, "EngineExecutionTimeInMillis"

    # The number of bytes in the data that was queried.
    member data_scanned_in_bytes : ::Int64, "DataScannedInBytes"

    # The location and file name of a data manifest file. The manifest file
    # is saved to the Athena query results location in Amazon S3. The
    # manifest file tracks files that the query wrote to Amazon S3. If the
    # query fails, the manifest file also tracks files that the query
    # intended to write. The manifest is useful for identifying orphaned
    # files resulting from a failed query. For more information, see
    # [Working with Query Results, Output Files, and Query
    # History](https://docs.aws.amazon.com/athena/latest/ug/querying.html)
    # in the *Amazon Athena User Guide*.
    member data_manifest_location : ::String, "DataManifestLocation"

    # The number of milliseconds that Athena took to run the query.
    member total_execution_time_in_millis : ::Int64, "TotalExecutionTimeInMillis"

    # The number of milliseconds that the query was in your query queue
    # waiting for resources. Note that if transient errors occur, Athena
    # might automatically add the query back to the queue.
    member query_queue_time_in_millis : ::Int64, "QueryQueueTimeInMillis"

    # The number of milliseconds that Athena took to preprocess the query
    # before submitting the query to the query engine.
    member service_pre_processing_time_in_millis : ::Int64, "ServicePreProcessingTimeInMillis"

    # The number of milliseconds that Athena took to plan the query
    # processing flow. This includes the time spent retrieving table
    # partitions from the data source. Note that because the query engine
    # performs the query planning, query planning time is a subset of engine
    # processing time.
    member query_planning_time_in_millis : ::Int64, "QueryPlanningTimeInMillis"

    # The number of milliseconds that Athena took to finalize and publish
    # the query results after the query engine finished running the query.
    member service_processing_time_in_millis : ::Int64, "ServiceProcessingTimeInMillis"

    # Contains information about whether previous query results were reused
    # for the query.
    member result_reuse_information : AWS::Athena::ResultReuseInformation, "ResultReuseInformation"

    # The number of Data Processing Units (DPUs) that Athena used to run the
    # query.
    member dpu_count : ::Float64, "DpuCount", converter: AWS::JSON::Float64Converter

    # The compute that the query consumed, in DPU-milliseconds (the number
    # of DPUs multiplied by the time, in milliseconds, that they were used).
    member dpu_consumed_in_millis : ::Int64, "DpuConsumedInMillis"

    define_shape_methods
  end

  # The completion date, current state, submission time, and state change
  # reason (if applicable) for the query execution.
  class QueryExecutionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of query execution. `QUEUED` indicates that the query has
    # been submitted to the service, and Athena will execute the query as
    # soon as resources are available. `RUNNING` indicates that the query is
    # in execution phase. `SUCCEEDED` indicates that the query completed
    # without errors. `FAILED` indicates that the query experienced an error
    # and did not complete processing. `CANCELLED` indicates that a user
    # input interrupted query execution.
    #
    # **Note:**
    #
    # For queries that experience certain transient errors, the state
    # transitions from `RUNNING` back to `QUEUED`. The `FAILED` state is
    # always terminal with no automatic retry.
    member state : (AWS::Athena::QueryExecutionState | ::String), "State", converter: AWS::Athena::Converters::QueryExecutionState

    # Further detail about the status of the query.
    member state_change_reason : ::String, "StateChangeReason"

    # The date and time that the query was submitted.
    member submission_date_time : ::Time, "SubmissionDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the query completed.
    member completion_date_time : ::Time, "CompletionDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Provides information about an Athena query error.
    member athena_error : AWS::Athena::AthenaError, "AthenaError"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::QueryResultType, QueryResultType,
    {DataManifest, "DATA_MANIFEST", ""},
    {DataRows, "DATA_ROWS", ""},
  )

  # Specifies whether Amazon S3 access grants are enabled for query results.
  class QueryResultsS3AccessGrantsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether Amazon S3 access grants are enabled for query
    # results.
    member enable_s3_access_grants : ::Bool, "EnableS3AccessGrants", required: true

    # **Required.**
    # The authentication type used for Amazon S3 access grants. Currently,
    # only `DIRECTORY_IDENTITY` is supported.
    member authentication_type : (AWS::Athena::AuthenticationType | ::String), "AuthenticationType", converter: AWS::Athena::Converters::AuthenticationType, required: true

    # When enabled, appends the user ID as an Amazon S3 path prefix to the
    # query result output location.
    member create_user_level_prefix : ::Bool, "CreateUserLevelPrefix"

    define_shape_methods
  end

  # The query execution timeline, statistics on input and output rows and
  # bytes, and the different query stages that form the query execution
  # plan.
  class QueryRuntimeStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member timeline : AWS::Athena::QueryRuntimeStatisticsTimeline, "Timeline"

    member rows : AWS::Athena::QueryRuntimeStatisticsRows, "Rows"

    # Stage statistics such as input and output rows and bytes, execution
    # time, and stage state. This information also includes substages and
    # the query stage plan.
    member output_stage : AWS::Athena::QueryStage, "OutputStage"

    define_shape_methods
  end

  # Statistics such as input rows and bytes read by the query, rows and
  # bytes output by the query, and the number of rows written by the query.
  class QueryRuntimeStatisticsRows
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of rows read to execute the query.
    member input_rows : ::Int64, "InputRows"

    # The number of bytes read to execute the query.
    member input_bytes : ::Int64, "InputBytes"

    # The number of bytes returned by the query.
    member output_bytes : ::Int64, "OutputBytes"

    # The number of rows returned by the query.
    member output_rows : ::Int64, "OutputRows"

    define_shape_methods
  end

  # Timeline statistics such as query queue time, planning time, execution
  # time, service processing time, and total execution time.
  class QueryRuntimeStatisticsTimeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of milliseconds that the query was in your query queue
    # waiting for resources. Note that if transient errors occur, Athena
    # might automatically add the query back to the queue.
    member query_queue_time_in_millis : ::Int64, "QueryQueueTimeInMillis"

    # The number of milliseconds that Athena spends on preprocessing before
    # it submits the query to the engine.
    member service_pre_processing_time_in_millis : ::Int64, "ServicePreProcessingTimeInMillis"

    # The number of milliseconds that Athena took to plan the query
    # processing flow. This includes the time spent retrieving table
    # partitions from the data source. Note that because the query engine
    # performs the query planning, query planning time is a subset of engine
    # processing time.
    member query_planning_time_in_millis : ::Int64, "QueryPlanningTimeInMillis"

    # The number of milliseconds that the query took to execute.
    member engine_execution_time_in_millis : ::Int64, "EngineExecutionTimeInMillis"

    # The number of milliseconds that Athena took to finalize and publish
    # the query results after the query engine finished running the query.
    member service_processing_time_in_millis : ::Int64, "ServiceProcessingTimeInMillis"

    # The number of milliseconds that Athena took to run the query.
    member total_execution_time_in_millis : ::Int64, "TotalExecutionTimeInMillis"

    define_shape_methods
  end

  # Stage statistics such as input and output rows and bytes, execution time
  # and stage state. This information also includes substages and the query
  # stage plan.
  class QueryStage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for a stage.
    member stage_id : ::Int64, "StageId"

    # State of the stage after query execution.
    member state : ::String, "State"

    # The number of bytes output from the stage after execution.
    member output_bytes : ::Int64, "OutputBytes"

    # The number of rows output from the stage after execution.
    member output_rows : ::Int64, "OutputRows"

    # The number of bytes input into the stage for execution.
    member input_bytes : ::Int64, "InputBytes"

    # The number of rows input into the stage for execution.
    member input_rows : ::Int64, "InputRows"

    # Time taken to execute this stage.
    member execution_time : ::Int64, "ExecutionTime"

    # Stage plan information such as name, identifier, sub plans, and source
    # stages.
    member query_stage_plan : AWS::Athena::QueryStagePlanNode, "QueryStagePlan"

    # List of sub query stages that form this stage execution plan.
    member sub_stages : ::Array(AWS::Athena::QueryStage), "SubStages"

    define_shape_methods
  end

  # Stage plan information such as name, identifier, sub plans, and remote
  # sources.
  class QueryStagePlanNode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the query stage plan that describes the operation this stage
    # is performing as part of query execution.
    member name : ::String, "Name"

    # Information about the operation this query stage plan node is
    # performing.
    member identifier : ::String, "Identifier"

    # Stage plan information such as name, identifier, sub plans, and remote
    # sources of child plan nodes/
    member children : ::Array(AWS::Athena::QueryStagePlanNode), "Children"

    # Source plan node IDs.
    member remote_sources : ::Array(::String), "RemoteSources"

    define_shape_methods
  end

  struct RangeNotSatisfiableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message describing why the requested range cannot be satisfied.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The byte range specified in the `Range` header cannot be satisfied for
  # the query result. Returned with HTTP status code 416.
  class RangeNotSatisfiableException < ServiceError
    json_error RangeNotSatisfiableExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The name of the Amazon resource.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # A resource, such as a workgroup, was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The location in Amazon S3 where query and calculation results are stored
  # and the encryption option, if any, used for query and calculation
  # results. These are known as "client-side settings". If workgroup
  # settings override client-side settings, then the query uses the
  # workgroup settings.
  class ResultConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The location in Amazon S3 where your query and calculation results are
    # stored, such as `s3://path/to/query/bucket/`. To run the query, you
    # must specify the query results location using one of the ways: either
    # for individual queries using either this setting (client-side), or in
    # the workgroup, using WorkGroupConfiguration. If none of them is set,
    # Athena issues an error that no output location is provided. If
    # workgroup settings override client-side settings, then the query uses
    # the settings specified for the workgroup. See
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration.
    member output_location : ::String, "OutputLocation"

    # If query and calculation results are encrypted in Amazon S3, indicates
    # the encryption option used (for example, `SSE_KMS` or `CSE_KMS`) and
    # key information. This is a client-side setting. If workgroup settings
    # override client-side settings, then the query uses the encryption
    # configuration that is specified for the workgroup, and also uses the
    # location for storing query results specified in the workgroup. See
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration and [Workgroup
    # Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member encryption_configuration : AWS::Athena::EncryptionConfiguration, "EncryptionConfiguration"

    # The Amazon Web Services account ID that you expect to be the owner of
    # the Amazon S3 bucket specified by ResultConfiguration$OutputLocation.
    # If set, Athena uses the value for `ExpectedBucketOwner` when it makes
    # Amazon S3 calls to your specified output location. If the
    # `ExpectedBucketOwner` Amazon Web Services account ID does not match
    # the actual owner of the Amazon S3 bucket, the call fails with a
    # permissions error.
    #
    # This is a client-side setting. If workgroup settings override
    # client-side settings, then the query uses the `ExpectedBucketOwner`
    # setting that is specified for the workgroup, and also uses the
    # location for storing query results specified in the workgroup. See
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration and [Workgroup
    # Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member expected_bucket_owner : ::String, "ExpectedBucketOwner"

    # Indicates that an Amazon S3 canned ACL should be set to control
    # ownership of stored query results. Currently the only supported canned
    # ACL is `BUCKET_OWNER_FULL_CONTROL`. This is a client-side setting. If
    # workgroup settings override client-side settings, then the query uses
    # the ACL configuration that is specified for the workgroup, and also
    # uses the location for storing query results specified in the
    # workgroup. For more information, see
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration and [Workgroup
    # Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member acl_configuration : AWS::Athena::AclConfiguration, "AclConfiguration"

    define_shape_methods
  end

  # The information about the updates in the query results, such as output
  # location and encryption configuration for the query results.
  class ResultConfigurationUpdates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The location in Amazon S3 where your query and calculation results are
    # stored, such as `s3://path/to/query/bucket/`. If workgroup settings
    # override client-side settings, then the query uses the location for
    # the query results and the encryption configuration that are specified
    # for the workgroup. The "workgroup settings override" is specified in
    # `EnforceWorkGroupConfiguration` (true/false) in the
    # `WorkGroupConfiguration`. See
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration.
    member output_location : ::String, "OutputLocation"

    # If set to "true", indicates that the previously-specified query
    # results location (also known as a client-side setting) for queries in
    # this workgroup should be ignored and set to null. If set to "false" or
    # not set, and a value is present in the `OutputLocation` in
    # `ResultConfigurationUpdates` (the client-side setting), the
    # `OutputLocation` in the workgroup's `ResultConfiguration` will be
    # updated with the new value. For more information, see [Workgroup
    # Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member remove_output_location : ::Bool, "RemoveOutputLocation"

    # The encryption configuration for query and calculation results.
    member encryption_configuration : AWS::Athena::EncryptionConfiguration, "EncryptionConfiguration"

    # If set to "true", indicates that the previously-specified encryption
    # configuration (also known as the client-side setting) for queries in
    # this workgroup should be ignored and set to null. If set to "false" or
    # not set, and a value is present in the `EncryptionConfiguration` in
    # `ResultConfigurationUpdates` (the client-side setting), the
    # `EncryptionConfiguration` in the workgroup's `ResultConfiguration`
    # will be updated with the new value. For more information, see
    # [Workgroup Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member remove_encryption_configuration : ::Bool, "RemoveEncryptionConfiguration"

    # The Amazon Web Services account ID that you expect to be the owner of
    # the Amazon S3 bucket specified by ResultConfiguration$OutputLocation.
    # If set, Athena uses the value for `ExpectedBucketOwner` when it makes
    # Amazon S3 calls to your specified output location. If the
    # `ExpectedBucketOwner` Amazon Web Services account ID does not match
    # the actual owner of the Amazon S3 bucket, the call fails with a
    # permissions error.
    #
    # If workgroup settings override client-side settings, then the query
    # uses the `ExpectedBucketOwner` setting that is specified for the
    # workgroup, and also uses the location for storing query results
    # specified in the workgroup. See
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration and [Workgroup
    # Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member expected_bucket_owner : ::String, "ExpectedBucketOwner"

    # If set to "true", removes the Amazon Web Services account ID
    # previously specified for ResultConfiguration$ExpectedBucketOwner. If
    # set to "false" or not set, and a value is present in the
    # `ExpectedBucketOwner` in `ResultConfigurationUpdates` (the client-side
    # setting), the `ExpectedBucketOwner` in the workgroup's
    # `ResultConfiguration` is updated with the new value. For more
    # information, see [Workgroup Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member remove_expected_bucket_owner : ::Bool, "RemoveExpectedBucketOwner"

    # The ACL configuration for the query results.
    member acl_configuration : AWS::Athena::AclConfiguration, "AclConfiguration"

    # If set to `true`, indicates that the previously-specified ACL
    # configuration for queries in this workgroup should be ignored and set
    # to null. If set to `false` or not set, and a value is present in the
    # `AclConfiguration` of `ResultConfigurationUpdates`, the
    # `AclConfiguration` in the workgroup's `ResultConfiguration` is updated
    # with the new value. For more information, see [Workgroup Settings
    # Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member remove_acl_configuration : ::Bool, "RemoveAclConfiguration"

    define_shape_methods
  end

  # Specifies whether previous query results are reused, and if so, their
  # maximum age.
  class ResultReuseByAgeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # True if previous query results can be reused when the query is run;
    # otherwise, false. The default is false.
    member enabled : ::Bool, "Enabled", default: false, required: true

    # Specifies, in minutes, the maximum age of a previous query result that
    # Athena should consider for reuse. The default is 60.
    member max_age_in_minutes : ::Int32, "MaxAgeInMinutes"

    define_shape_methods
  end

  # Specifies the query result reuse behavior for the query.
  class ResultReuseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether previous query results are reused, and if so, their
    # maximum age.
    member result_reuse_by_age_configuration : AWS::Athena::ResultReuseByAgeConfiguration, "ResultReuseByAgeConfiguration"

    define_shape_methods
  end

  # Contains information about whether the result of a previous query was
  # reused.
  class ResultReuseInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # True if a previous query result was reused; false if the result was
    # generated from a new run of the query.
    member reused_previous_result : ::Bool, "ReusedPreviousResult", default: false, required: true

    define_shape_methods
  end

  # The metadata and rows that make up a query result set. The metadata
  # describes the column structure and data types. To return a `ResultSet`
  # object, use GetQueryResults.
  class ResultSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rows in the table.
    member rows : ::Array(AWS::Athena::Row), "Rows"

    # The metadata that describes the column structure and data types of a
    # table of query results.
    member result_set_metadata : AWS::Athena::ResultSetMetadata, "ResultSetMetadata"

    define_shape_methods
  end

  # The metadata that describes the column structure and data types of a
  # table of query results. To return a `ResultSetMetadata` object, use
  # GetQueryResults.
  class ResultSetMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the columns returned in a query result metadata.
    member column_info : ::Array(AWS::Athena::ColumnInfo), "ColumnInfo"

    define_shape_methods
  end

  # The rows that make up a query result table.
  class Row
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data that populates a row in a query result table.
    member data : ::Array(AWS::Athena::Datum), "Data"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::S3AclOption, S3AclOption,
    {BucketOwnerFullControl, "BUCKET_OWNER_FULL_CONTROL", ""},
  )

  # Configuration settings for delivering logs to Amazon S3 buckets.
  class S3LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables S3 log delivery.
    member enabled : ::Bool, "Enabled", required: true

    # The KMS key ARN to encrypt the logs published to the given Amazon S3
    # destination.
    member kms_key : ::String, "KmsKey"

    # The Amazon S3 destination URI for log publishing.
    member log_location : ::String, "LogLocation"

    define_shape_methods
  end

  struct SessionAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified session already exists.
  class SessionAlreadyExistsException < ServiceError
    json_error SessionAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  # Contains session configuration information.
  class SessionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the execution role used to access user resources for Spark
    # sessions and Identity Center enabled workgroups. This property applies
    # only to Spark enabled workgroups and Identity Center enabled
    # workgroups.
    member execution_role : ::String, "ExecutionRole"

    # The Amazon S3 location that stores information for the notebook.
    member working_directory : ::String, "WorkingDirectory"

    # The idle timeout in seconds for the session.
    member idle_timeout_seconds : ::Int64, "IdleTimeoutSeconds"

    # The idle timeout in seconds for the session.
    member session_idle_timeout_in_minutes : ::Int32, "SessionIdleTimeoutInMinutes"

    member encryption_configuration : AWS::Athena::EncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::SessionState, SessionState,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Idle, "IDLE", ""},
    {Busy, "BUSY", ""},
    {Terminating, "TERMINATING", ""},
    {Terminated, "TERMINATED", ""},
    {Degraded, "DEGRADED", ""},
    {Failed, "FAILED", ""},
  )

  # Contains statistics for a session.
  class SessionStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data processing unit execution time for a session in milliseconds.
    member dpu_execution_in_millis : ::Int64, "DpuExecutionInMillis"

    define_shape_methods
  end

  # Contains information about the status of a session.
  class SessionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time that the session started.
    member start_date_time : ::Time, "StartDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent date and time that the session was modified.
    member last_modified_date_time : ::Time, "LastModifiedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the session ended.
    member end_date_time : ::Time, "EndDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time starting at which the session became idle. Can be
    # empty if the session is not currently idle.
    member idle_since_date_time : ::Time, "IdleSinceDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The state of the session. A description of each state follows.
    #
    # `CREATING` - The session is being started, including acquiring
    # resources.
    #
    # `CREATED` - The session has been started.
    #
    # `IDLE` - The session is able to accept a calculation.
    #
    # `BUSY` - The session is processing another task and is unable to
    # accept a calculation.
    #
    # `TERMINATING` - The session is in the process of shutting down.
    #
    # `TERMINATED` - The session and its resources are no longer running.
    #
    # `DEGRADED` - The session has no healthy coordinators.
    #
    # `FAILED` - Due to a failure, the session and its resources are no
    # longer running.
    member state : (AWS::Athena::SessionState | ::String), "State", converter: AWS::Athena::Converters::SessionState

    # The reason for the session state change (for example, canceled because
    # the session was terminated).
    member state_change_reason : ::String, "StateChangeReason"

    define_shape_methods
  end

  # Contains summary information about a session.
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session ID.
    member session_id : ::String, "SessionId"

    # The session description.
    member description : ::String, "Description"

    # The engine version used by the session (for example, `PySpark engine
    # version 3`).
    member engine_version : AWS::Athena::EngineVersion, "EngineVersion"

    # The notebook version.
    member notebook_version : ::String, "NotebookVersion"

    # Contains information about the session status.
    member status : AWS::Athena::SessionStatus, "Status"

    define_shape_methods
  end

  class StartCalculationExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    # A description of the calculation.
    member description : ::String, "Description"

    # **Deprecated.** Structure is deprecated.
    #
    # Contains configuration information for the calculation.
    member calculation_configuration : AWS::Athena::CalculationConfiguration, "CalculationConfiguration"

    # A string that contains the code of the calculation. Use this parameter
    # instead of CalculationConfiguration$CodeBlock, which is deprecated.
    member code_block : ::String, "CodeBlock"

    # A unique case-sensitive string used to ensure the request to create
    # the calculation is idempotent (executes only once). If another
    # `StartCalculationExecutionRequest` is received, the same response is
    # returned and another calculation is not created. If a parameter has
    # changed, an error is returned.
    #
    # **Important:**
    #
    # This token is listed as not required because Amazon Web Services SDKs
    # (for example the Amazon Web Services SDK for Java) auto-generate the
    # token for users. If you are not using the Amazon Web Services SDK or
    # the Amazon Web Services CLI, you must provide this token or the action
    # will fail.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  class StartCalculationExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The calculation execution UUID.
    member calculation_execution_id : ::String, "CalculationExecutionId"

    # `CREATING` - The calculation is in the process of being created.
    #
    # `CREATED` - The calculation has been created and is ready to run.
    #
    # `QUEUED` - The calculation has been queued for processing.
    #
    # `RUNNING` - The calculation is running.
    #
    # `CANCELING` - A request to cancel the calculation has been received
    # and the system is working to stop it.
    #
    # `CANCELED` - The calculation is no longer running as the result of a
    # cancel request.
    #
    # `COMPLETED` - The calculation has completed without error.
    #
    # `FAILED` - The calculation failed and is no longer running.
    member state : (AWS::Athena::CalculationExecutionState | ::String), "State", converter: AWS::Athena::Converters::CalculationExecutionState

    define_shape_methods
  end

  class StartQueryExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SQL query statements to be executed.
    member query_string : ::String, "QueryString", required: true

    # A unique case-sensitive string used to ensure the request to create
    # the query is idempotent (executes only once). If another
    # `StartQueryExecution` request is received, the same response is
    # returned and another query is not created. An error is returned if a
    # parameter, such as `QueryString`, has changed. A call to
    # `StartQueryExecution` that uses a previous client request token
    # returns the same `QueryExecutionId` even if the requester doesn't have
    # permission on the tables specified in `QueryString`.
    #
    # **Important:**
    #
    # This token is listed as not required because Amazon Web Services SDKs
    # (for example the Amazon Web Services SDK for Java) auto-generate the
    # token for users. If you are not using the Amazon Web Services SDK or
    # the Amazon Web Services CLI, you must provide this token or the action
    # will fail.
    member client_request_token : ::String, "ClientRequestToken"

    # The database within which the query executes.
    member query_execution_context : AWS::Athena::QueryExecutionContext, "QueryExecutionContext"

    # Specifies information about where and how to save the results of the
    # query execution. If the query runs in a workgroup, then workgroup's
    # settings may override query settings. This affects the query results
    # location. The workgroup settings override is specified in
    # EnforceWorkGroupConfiguration (true/false) in the
    # WorkGroupConfiguration. See
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration.
    member result_configuration : AWS::Athena::ResultConfiguration, "ResultConfiguration"

    # The name of the workgroup in which the query is being started.
    member work_group : ::String, "WorkGroup"

    # A list of values for the parameters in a query. The values are applied
    # sequentially to the parameters in the query in the order in which the
    # parameters occur.
    member execution_parameters : ::Array(::String), "ExecutionParameters"

    # Specifies the query result reuse behavior for the query.
    member result_reuse_configuration : AWS::Athena::ResultReuseConfiguration, "ResultReuseConfiguration"

    # The engine configuration for the workgroup, which includes the
    # minimum/maximum number of Data Processing Units (DPU) that queries
    # should use when running in provisioned capacity. If not specified,
    # Athena uses default values (Default value for min is 4 and for max is
    # Minimum of 124 and allocated DPUs).
    #
    # To specify minimum and maximum DPU values for Capacity Reservations
    # queries, the workgroup containing `EngineConfiguration` should have
    # the following values: The name of the `Classifications` should be
    # `athena-query-engine-properties`, with the only allowed properties as
    # `max-dpu-count` and `min-dpu-count`.
    #
    # **Note:** When using StartQueryExecution, only the Classifications
    # field applies. Do not specify the other fields (AdditionalConfigs,
    # CoordinatorDpuSize, DefaultExecutorDpuSize, MaxConcurrentDpus, and
    # SparkProperties), as these are used only with StartSession to
    # configure Apache Spark-based sessions.
    member engine_configuration : AWS::Athena::EngineConfiguration, "EngineConfiguration"

    # The engine version to run this query on, overriding the engine version
    # of the workgroup for this query only. Possible values are determined
    # by the output of `ListEngineVersions`. `AUTO` is not supported. If not
    # specified, the query runs on the engine version of the workgroup.
    member engine_version : ::String, "EngineVersion"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartQueryExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the query that ran as a result of this request.
    member query_execution_id : ::String, "QueryExecutionId"

    define_shape_methods
  end

  class StartSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The session description.
    member description : ::String, "Description"

    # **Required.**
    # The workgroup to which the session belongs.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # **Required.**
    # Contains engine data processing unit (DPU) configuration settings and
    # parameter mappings.
    member engine_configuration : AWS::Athena::EngineConfiguration, "EngineConfiguration", required: true

    # The ARN of the execution role used to access user resources for Spark
    # sessions and Identity Center enabled workgroups. This property applies
    # only to Spark enabled workgroups and Identity Center enabled
    # workgroups.
    member execution_role : ::String, "ExecutionRole"

    # Contains the configuration settings for managed log persistence,
    # delivering logs to Amazon S3 buckets, Amazon CloudWatch log groups
    # etc.
    member monitoring_configuration : AWS::Athena::MonitoringConfiguration, "MonitoringConfiguration"

    # The notebook version. This value is supplied automatically for
    # notebook sessions in the Athena console and is not required for
    # programmatic session access. The only valid notebook version is
    # `Athena notebook version 1`. If you specify a value for
    # `NotebookVersion`, you must also specify a value for `NotebookId`. See
    # EngineConfiguration$AdditionalConfigs.
    member notebook_version : ::String, "NotebookVersion"

    # The idle timeout in minutes for the session.
    member session_idle_timeout_in_minutes : ::Int32, "SessionIdleTimeoutInMinutes"

    # A unique case-sensitive string used to ensure the request to create
    # the session is idempotent (executes only once). If another
    # `StartSessionRequest` is received, the same response is returned and
    # another session is not created. If a parameter has changed, an error
    # is returned.
    #
    # **Important:**
    #
    # This token is listed as not required because Amazon Web Services SDKs
    # (for example the Amazon Web Services SDK for Java) auto-generate the
    # token for users. If you are not using the Amazon Web Services SDK or
    # the Amazon Web Services CLI, you must provide this token or the action
    # will fail.
    member client_request_token : ::String, "ClientRequestToken"

    # A list of comma separated tags to add to the session that is created.
    member tags : ::Array(AWS::Athena::Tag), "Tags"

    # Copies the tags from the Workgroup to the Session when.
    member copy_work_group_tags : ::Bool, "CopyWorkGroupTags"

    define_shape_methods
  end

  class StartSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session ID.
    member session_id : ::String, "SessionId"

    # The state of the session. A description of each state follows.
    #
    # `CREATING` - The session is being started, including acquiring
    # resources.
    #
    # `CREATED` - The session has been started.
    #
    # `IDLE` - The session is able to accept a calculation.
    #
    # `BUSY` - The session is processing another task and is unable to
    # accept a calculation.
    #
    # `TERMINATING` - The session is in the process of shutting down.
    #
    # `TERMINATED` - The session and its resources are no longer running.
    #
    # `DEGRADED` - The session has no healthy coordinators.
    #
    # `FAILED` - Due to a failure, the session and its resources are no
    # longer running.
    member state : (AWS::Athena::SessionState | ::String), "State", converter: AWS::Athena::Converters::SessionState

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::StatementType, StatementType,
    {Ddl, "DDL", ""},
    {Dml, "DML", ""},
    {Utility, "UTILITY", ""},
  )

  class StopCalculationExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The calculation execution UUID.
    member calculation_execution_id : ::String, "CalculationExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CalculationExecutionId"}

    define_shape_methods
  end

  class StopCalculationExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `CREATING` - The calculation is in the process of being created.
    #
    # `CREATED` - The calculation has been created and is ready to run.
    #
    # `QUEUED` - The calculation has been queued for processing.
    #
    # `RUNNING` - The calculation is running.
    #
    # `CANCELING` - A request to cancel the calculation has been received
    # and the system is working to stop it.
    #
    # `CANCELED` - The calculation is no longer running as the result of a
    # cancel request.
    #
    # `COMPLETED` - The calculation has completed without error.
    #
    # `FAILED` - The calculation failed and is no longer running.
    member state : (AWS::Athena::CalculationExecutionState | ::String), "State", converter: AWS::Athena::Converters::CalculationExecutionState

    define_shape_methods
  end

  class StopQueryExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the query execution to stop.
    member query_execution_id : ::String, "QueryExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "QueryExecutionId"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @query_execution_id ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StopQueryExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::SystemTableName, SystemTableName,
    {All, "ALL", ""},
  )

  # The enablement status of a single system table. Because system tables
  # are enabled at the account level, every status reflects the same
  # account-wide state.
  class SystemTableStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the system table, such as `QUERY_EXECUTIONS`.
    member table_name : (AWS::Athena::SystemTableType | ::String), "TableName", converter: AWS::Athena::Converters::SystemTableType, required: true

    # **Required.**
    # Indicates whether the system table is enabled for the account.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::SystemTableType, SystemTableType,
    {QueryExecutions, "QUERY_EXECUTIONS", ""},
  )

  # A table property that can be requested in the `AttributesToGet`
  # parameter of `ListTableMetadata`.
  ::AWS::Core.define_aws_enum(::AWS::Athena::TableAttributes, TableAttributes,
    {Name, "NAME", ""},
    {TableType, "TABLE_TYPE", ""},
  )

  # Contains metadata for a table.
  class TableMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the table.
    member name : ::String, "Name", required: true

    # The time that the table was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the table was accessed.
    member last_access_time : ::Time, "LastAccessTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of table. In Athena, only `EXTERNAL_TABLE` is supported.
    member table_type : ::String, "TableType"

    # A list of the columns in the table.
    member columns : ::Array(AWS::Athena::Column), "Columns"

    # A list of the partition keys in the table.
    member partition_keys : ::Array(AWS::Athena::Column), "PartitionKeys"

    # A set of custom key/value pairs for table properties.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  # A label that you assign to a resource. Athena resources include
  # workgroups, data catalogs, and capacity reservations. Each tag consists
  # of a key and an optional value, both of which you define. For example,
  # you can use tags to categorize Athena resources by purpose, owner, or
  # environment. Use a consistent set of tag keys to make it easier to
  # search and filter the resources in your account. For best practices, see
  # [Tagging Best
  # Practices](https://docs.aws.amazon.com/whitepapers/latest/tagging-best-practices/tagging-best-practices.html).
  # Tag keys can be from 1 to 128 UTF-8 Unicode characters, and tag values
  # can be from 0 to 256 UTF-8 Unicode characters. Tags can use letters and
  # numbers representable in UTF-8, and the following characters: + - = . _
  # : / @. Tag keys and values are case-sensitive. Tag keys must be unique
  # per resource. If you specify more than one tag, separate them by commas.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A tag key. The tag key length is from 1 to 128 Unicode characters in
    # UTF-8. You can use letters and numbers representable in UTF-8, and the
    # following characters: + - = . _ : / @. Tag keys are case-sensitive and
    # must be unique per resource.
    member key : ::String, "Key"

    # A tag value. The tag value length is from 0 to 256 Unicode characters
    # in UTF-8. You can use letters and numbers representable in UTF-8, and
    # the following characters: + - = . _ : / @. Tag values are
    # case-sensitive.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the Athena resource to which tags are to be
    # added.
    member resource_arn : ::String, "ResourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceARN"}

    # **Required.**
    # A collection of one or more tags, separated by commas, to be added to
    # an Athena resource.
    member tags : ::Array(AWS::Athena::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TerminateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session ID.
    member session_id : ::String, "SessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "SessionId"}

    define_shape_methods
  end

  class TerminateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the session. A description of each state follows.
    #
    # `CREATING` - The session is being started, including acquiring
    # resources.
    #
    # `CREATED` - The session has been started.
    #
    # `IDLE` - The session is able to accept a calculation.
    #
    # `BUSY` - The session is processing another task and is unable to
    # accept a calculation.
    #
    # `TERMINATING` - The session is in the process of shutting down.
    #
    # `TERMINATED` - The session and its resources are no longer running.
    #
    # `DEGRADED` - The session has no healthy coordinators.
    #
    # `FAILED` - Due to a failure, the session and its resources are no
    # longer running.
    member state : (AWS::Athena::SessionState | ::String), "State", converter: AWS::Athena::Converters::SessionState

    define_shape_methods
  end

  # The reason for the query throttling, for example, when it exceeds the
  # concurrent query limit.
  ::AWS::Core.define_aws_enum(::AWS::Athena::ThrottleReason, ThrottleReason,
    {ConcurrentQueryLimitExceeded, "CONCURRENT_QUERY_LIMIT_EXCEEDED", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member reason : (AWS::Athena::ThrottleReason | ::String), "Reason", converter: AWS::Athena::Converters::ThrottleReason

    define_shape_methods
  end

  # Indicates that the request was throttled.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a named query ID that could not be processed.
  class UnprocessedNamedQueryId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the named query.
    member named_query_id : ::String, "NamedQueryId"

    # The error code returned when the processing request for the named
    # query failed, if applicable.
    member error_code : ::String, "ErrorCode"

    # The error message returned when the processing request for the named
    # query failed, if applicable.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # The name of a prepared statement that could not be returned.
  class UnprocessedPreparedStatementName
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a prepared statement that could not be returned due to an
    # error.
    member statement_name : ::String, "StatementName"

    # The error code returned when the request for the prepared statement
    # failed.
    member error_code : ::String, "ErrorCode"

    # The error message containing the reason why the prepared statement
    # could not be returned. The following error messages are possible:
    #
    # - `INVALID_INPUT` - The name of the prepared statement that was
    #   provided is not valid (for example, the name is too long).
    # - `STATEMENT_NOT_FOUND` - A prepared statement with the name provided
    #   could not be found.
    # - `UNAUTHORIZED` - The requester does not have permission to access
    #   the workgroup that contains the prepared statement.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Describes a query execution that failed to process.
  class UnprocessedQueryExecutionId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the query execution.
    member query_execution_id : ::String, "QueryExecutionId"

    # The error code returned when the query execution failed to process, if
    # applicable.
    member error_code : ::String, "ErrorCode"

    # The error message returned when the query execution failed to process,
    # if applicable.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the resource from which tags are to be removed.
    member resource_arn : ::String, "ResourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceARN"}

    # **Required.**
    # A comma-separated list of one or more tag keys whose tags are to be
    # removed from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "TagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCapacityReservationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The new number of requested data processing units.
    member target_dpus : ::Int32, "TargetDpus", required: true

    # **Required.**
    # The name of the capacity reservation.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class UpdateCapacityReservationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDataCatalogRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data catalog to update. The catalog name must be
    # unique for the Amazon Web Services account and can use a maximum of
    # 127 alphanumeric, underscore, at sign, or hyphen characters. The
    # remainder of the length constraint of 256 is reserved for use by
    # Athena.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # Specifies the type of data catalog to update. Specify `LAMBDA` for a
    # federated catalog, `HIVE` for an external hive metastore, or `GLUE`
    # for an Glue Data Catalog.
    member type_ : (AWS::Athena::DataCatalogType | ::String), "Type", converter: AWS::Athena::Converters::DataCatalogType, required: true

    # New or modified text that describes the data catalog.
    member description : ::String, "Description"

    # Specifies the Lambda function or functions to use for updating the
    # data catalog. This is a mapping whose values depend on the catalog
    # type.
    #
    # - For the `HIVE` data catalog type, use the following syntax. The
    #   `metadata-function` parameter is required. `The sdk-version`
    #   parameter is optional and defaults to the currently supported
    #   version. `metadata-function=lambda_arn, sdk-version=version_number`
    # - For the `LAMBDA` data catalog type, use one of the following sets of
    #   required parameters, but not both. If you have one Lambda function
    #   that processes metadata and another for reading the actual data, use
    #   the following syntax. Both parameters are required.
    #   `metadata-function=lambda_arn, record-function=lambda_arn`
    # - If you have a composite Lambda function that processes both metadata
    #   and data, use the following syntax to specify your Lambda function.
    #   `function=lambda_arn`
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  class UpdateDataCatalogResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNamedQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier (UUID) of the query.
    member named_query_id : ::String, "NamedQueryId", ignore_serialize: true, required: true, http: {location: :label, wire: "NamedQueryId"}

    # **Required.**
    # The name of the query.
    member name : ::String, "Name", required: true

    # The query description.
    member description : ::String, "Description"

    # **Required.**
    # The contents of the query with all query statements.
    member query_string : ::String, "QueryString", required: true

    define_shape_methods
  end

  class UpdateNamedQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNotebookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the notebook to update.
    member notebook_id : ::String, "NotebookId", ignore_serialize: true, required: true, http: {location: :label, wire: "NotebookId"}

    # **Required.**
    # The updated content for the notebook.
    member payload : ::String, "Payload", required: true

    # **Required.**
    # The notebook content type. Currently, the only valid type is `IPYNB`.
    member type_ : (AWS::Athena::NotebookType | ::String), "Type", converter: AWS::Athena::Converters::NotebookType, required: true

    # The active notebook session ID. Required if the notebook has an active
    # session.
    member session_id : ::String, "SessionId"

    # A unique case-sensitive string used to ensure the request to create
    # the notebook is idempotent (executes only once).
    #
    # **Important:**
    #
    # This token is listed as not required because Amazon Web Services SDKs
    # (for example the Amazon Web Services SDK for Java) auto-generate the
    # token for you. If you are not using the Amazon Web Services SDK or the
    # Amazon Web Services CLI, you must provide this token or the action
    # will fail.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  class UpdateNotebookMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the notebook to update the metadata for.
    member notebook_id : ::String, "NotebookId", ignore_serialize: true, required: true, http: {location: :label, wire: "NotebookId"}

    # A unique case-sensitive string used to ensure the request to create
    # the notebook is idempotent (executes only once).
    #
    # **Important:**
    #
    # This token is listed as not required because Amazon Web Services SDKs
    # (for example the Amazon Web Services SDK for Java) auto-generate the
    # token for you. If you are not using the Amazon Web Services SDK or the
    # Amazon Web Services CLI, you must provide this token or the action
    # will fail.
    member client_request_token : ::String, "ClientRequestToken"

    # **Required.**
    # The name to update the notebook to.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class UpdateNotebookMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNotebookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePreparedStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the prepared statement.
    member statement_name : ::String, "StatementName", ignore_serialize: true, required: true, http: {location: :label, wire: "StatementName"}

    # **Required.**
    # The workgroup for the prepared statement.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # **Required.**
    # The query string for the prepared statement.
    member query_statement : ::String, "QueryStatement", required: true

    # The description of the prepared statement.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdatePreparedStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateSystemTableConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The system table configuration to update. The only accepted value is
    # `ALL`.
    member table_name : (AWS::Athena::SystemTableName | ::String), "TableName", converter: AWS::Athena::Converters::SystemTableName, ignore_serialize: true, required: true, http: {location: :label, wire: "TableName"}

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # to use for encrypting the system table data. The encryption key is
    # immutable while the system table exists, so a change takes effect only
    # after the table has been deleted.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  class UpdateSystemTableConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system table configuration. Always `ALL`.
    member table_name : (AWS::Athena::SystemTableName | ::String), "TableName", converter: AWS::Athena::Converters::SystemTableName

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # used for encrypting the system table data.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The date and time the system table configuration was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the system table configuration was last modified.
    member last_modified_at : ::Time, "LastModifiedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateWorkGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specified workgroup that will be updated.
    member work_group : ::String, "WorkGroup", ignore_serialize: true, required: true, http: {location: :label, wire: "WorkGroup"}

    # The workgroup description.
    member description : ::String, "Description"

    # Contains configuration updates for an Athena SQL workgroup.
    member configuration_updates : AWS::Athena::WorkGroupConfigurationUpdates, "ConfigurationUpdates"

    # The workgroup state that will be updated for the given workgroup.
    member state : (AWS::Athena::WorkGroupState | ::String), "State", converter: AWS::Athena::Converters::WorkGroupState

    define_shape_methods
  end

  class UpdateWorkGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A workgroup, which contains a name, description, creation time, state,
  # and other configuration, listed under WorkGroup$Configuration. Each
  # workgroup enables you to isolate queries for you or your group of users
  # from other queries in the same account, to configure the query results
  # location and the encryption configuration (known as workgroup settings),
  # to enable sending query metrics to Amazon CloudWatch, and to establish
  # per-query data usage control limits for all queries in a workgroup. The
  # workgroup settings override is specified in
  # `EnforceWorkGroupConfiguration` (true/false) in the
  # `WorkGroupConfiguration`. See
  # WorkGroupConfiguration$EnforceWorkGroupConfiguration.
  class WorkGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The workgroup name.
    member name : ::String, "Name", required: true

    # The state of the workgroup: ENABLED or DISABLED.
    member state : (AWS::Athena::WorkGroupState | ::String), "State", converter: AWS::Athena::Converters::WorkGroupState

    # The configuration of the workgroup, which includes the location in
    # Amazon S3 where query and calculation results are stored, the
    # encryption configuration, if any, used for query and calculation
    # results; whether the Amazon CloudWatch Metrics are enabled for the
    # workgroup; whether workgroup settings override client-side settings;
    # and the data usage limits for the amount of data scanned per query or
    # per workgroup. The workgroup settings override is specified in
    # `EnforceWorkGroupConfiguration` (true/false) in the
    # `WorkGroupConfiguration`. See
    # WorkGroupConfiguration$EnforceWorkGroupConfiguration.
    member configuration : AWS::Athena::WorkGroupConfiguration, "Configuration"

    # The workgroup description.
    member description : ::String, "Description"

    # The date and time the workgroup was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the IAM Identity Center enabled application associated with
    # the workgroup.
    member identity_center_application_arn : ::String, "IdentityCenterApplicationArn"

    define_shape_methods
  end

  # The configuration of the workgroup, which includes the location in
  # Amazon S3 where query and calculation results are stored, the encryption
  # option, if any, used for query and calculation results, whether the
  # Amazon CloudWatch Metrics are enabled for the workgroup and whether
  # workgroup settings override query settings, and the data usage limits
  # for the amount of data scanned per query or per workgroup. The workgroup
  # settings override is specified in `EnforceWorkGroupConfiguration`
  # (true/false) in the `WorkGroupConfiguration`. See
  # WorkGroupConfiguration$EnforceWorkGroupConfiguration.
  class WorkGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration for the workgroup, which includes the location in
    # Amazon S3 where query and calculation results are stored and the
    # encryption option, if any, used for query and calculation results. To
    # run the query, you must specify the query results location using one
    # of the ways: either in the workgroup using this setting, or for
    # individual queries (client-side), using
    # ResultConfiguration$OutputLocation. If none of them is set, Athena
    # issues an error that no output location is provided.
    member result_configuration : AWS::Athena::ResultConfiguration, "ResultConfiguration"

    # The configuration for storing results in Athena owned storage, which
    # includes whether this feature is enabled; whether encryption
    # configuration, if any, is used for encrypting query results.
    member managed_query_results_configuration : AWS::Athena::ManagedQueryResultsConfiguration, "ManagedQueryResultsConfiguration"

    # If set to "true", the settings for the workgroup override client-side
    # settings. If set to "false", client-side settings are used. This
    # property is not required for Apache Spark enabled workgroups. For more
    # information, see [Workgroup Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member enforce_work_group_configuration : ::Bool, "EnforceWorkGroupConfiguration"

    # Indicates that the Amazon CloudWatch metrics are enabled for the
    # workgroup.
    member publish_cloud_watch_metrics_enabled : ::Bool, "PublishCloudWatchMetricsEnabled"

    # The upper data usage limit (cutoff) for the amount of bytes a single
    # query in a workgroup is allowed to scan.
    member bytes_scanned_cutoff_per_query : ::Int64, "BytesScannedCutoffPerQuery"

    # If set to `true`, allows members assigned to a workgroup to reference
    # Amazon S3 Requester Pays buckets in queries. If set to `false`,
    # workgroup members cannot query data from Requester Pays buckets, and
    # queries that retrieve data from Requester Pays buckets cause an error.
    # The default is `false`. For more information about Requester Pays
    # buckets, see [Requester Pays
    # Buckets](https://docs.aws.amazon.com/AmazonS3/latest/dev/RequesterPaysBuckets.html)
    # in the *Amazon Simple Storage Service Developer Guide*.
    member requester_pays_enabled : ::Bool, "RequesterPaysEnabled"

    # The engine version that all queries running on the workgroup use.
    member engine_version : AWS::Athena::EngineVersion, "EngineVersion"

    # Specifies a user defined JSON string that is passed to the notebook
    # engine.
    member additional_configuration : ::String, "AdditionalConfiguration"

    # The ARN of the execution role used to access user resources for Spark
    # sessions and IAM Identity Center enabled workgroups. This property
    # applies only to Spark enabled workgroups and IAM Identity Center
    # enabled workgroups. The property is required for IAM Identity Center
    # enabled workgroups.
    member execution_role : ::String, "ExecutionRole"

    # Contains the configuration settings for managed log persistence,
    # delivering logs to Amazon S3 buckets, Amazon CloudWatch log groups
    # etc.
    member monitoring_configuration : AWS::Athena::MonitoringConfiguration, "MonitoringConfiguration"

    member engine_configuration : AWS::Athena::EngineConfiguration, "EngineConfiguration"

    # Specifies the KMS key that is used to encrypt the user's data stores
    # in Athena. This setting does not apply to Athena SQL workgroups.
    member customer_content_encryption_configuration : AWS::Athena::CustomerContentEncryptionConfiguration, "CustomerContentEncryptionConfiguration"

    # Enforces a minimal level of encryption for the workgroup for query and
    # calculation results that are written to Amazon S3. When enabled,
    # workgroup users can set encryption only to the minimum level set by
    # the administrator or higher when they submit queries.
    #
    # The `EnforceWorkGroupConfiguration` setting takes precedence over the
    # `EnableMinimumEncryptionConfiguration` flag. This means that if
    # `EnforceWorkGroupConfiguration` is true, the
    # `EnableMinimumEncryptionConfiguration` flag is ignored, and the
    # workgroup configuration for encryption is used.
    member enable_minimum_encryption_configuration : ::Bool, "EnableMinimumEncryptionConfiguration"

    # Specifies whether the workgroup is IAM Identity Center supported.
    member identity_center_configuration : AWS::Athena::IdentityCenterConfiguration, "IdentityCenterConfiguration"

    # Specifies whether Amazon S3 access grants are enabled for query
    # results.
    member query_results_s3_access_grants_configuration : AWS::Athena::QueryResultsS3AccessGrantsConfiguration, "QueryResultsS3AccessGrantsConfiguration"

    # The read-only enablement status of each system table for the account.
    # This field is returned by GetWorkGroup and is ignored on write.
    member system_table_statuses : ::Array(AWS::Athena::SystemTableStatus), "SystemTableStatuses"

    define_shape_methods
  end

  # The configuration information that will be updated for this workgroup,
  # which includes the location in Amazon S3 where query and calculation
  # results are stored, the encryption option, if any, used for query
  # results, whether the Amazon CloudWatch Metrics are enabled for the
  # workgroup, whether the workgroup settings override the client-side
  # settings, and the data usage limit for the amount of bytes scanned per
  # query, if it is specified.
  class WorkGroupConfigurationUpdates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If set to "true", the settings for the workgroup override client-side
    # settings. If set to "false" client-side settings are used. For more
    # information, see [Workgroup Settings Override Client-Side
    # Settings](https://docs.aws.amazon.com/athena/latest/ug/workgroups-settings-override.html).
    member enforce_work_group_configuration : ::Bool, "EnforceWorkGroupConfiguration"

    # The result configuration information about the queries in this
    # workgroup that will be updated. Includes the updated results location
    # and an updated option for encrypting query results.
    member result_configuration_updates : AWS::Athena::ResultConfigurationUpdates, "ResultConfigurationUpdates"

    # Updates configuration information for managed query results in the
    # workgroup.
    member managed_query_results_configuration_updates : AWS::Athena::ManagedQueryResultsConfigurationUpdates, "ManagedQueryResultsConfigurationUpdates"

    # Indicates whether this workgroup enables publishing metrics to Amazon
    # CloudWatch.
    member publish_cloud_watch_metrics_enabled : ::Bool, "PublishCloudWatchMetricsEnabled"

    # The upper limit (cutoff) for the amount of bytes a single query in a
    # workgroup is allowed to scan.
    member bytes_scanned_cutoff_per_query : ::Int64, "BytesScannedCutoffPerQuery"

    # Indicates that the data usage control limit per query is removed.
    # WorkGroupConfiguration$BytesScannedCutoffPerQuery
    member remove_bytes_scanned_cutoff_per_query : ::Bool, "RemoveBytesScannedCutoffPerQuery"

    # If set to `true`, allows members assigned to a workgroup to specify
    # Amazon S3 Requester Pays buckets in queries. If set to `false`,
    # workgroup members cannot query data from Requester Pays buckets, and
    # queries that retrieve data from Requester Pays buckets cause an error.
    # The default is `false`. For more information about Requester Pays
    # buckets, see [Requester Pays
    # Buckets](https://docs.aws.amazon.com/AmazonS3/latest/dev/RequesterPaysBuckets.html)
    # in the *Amazon Simple Storage Service Developer Guide*.
    member requester_pays_enabled : ::Bool, "RequesterPaysEnabled"

    # The engine version requested when a workgroup is updated. After the
    # update, all queries on the workgroup run on the requested engine
    # version. If no value was previously set, the default is Auto.
    member engine_version : AWS::Athena::EngineVersion, "EngineVersion"

    # Removes content encryption configuration from an Apache Spark-enabled
    # Athena workgroup.
    member remove_customer_content_encryption_configuration : ::Bool, "RemoveCustomerContentEncryptionConfiguration"

    # Contains a user defined string in JSON format for a Spark-enabled
    # workgroup.
    member additional_configuration : ::String, "AdditionalConfiguration"

    # The ARN of the execution role used to access user resources for Spark
    # sessions and Identity Center enabled workgroups. This property applies
    # only to Spark enabled workgroups and Identity Center enabled
    # workgroups.
    member execution_role : ::String, "ExecutionRole"

    member customer_content_encryption_configuration : AWS::Athena::CustomerContentEncryptionConfiguration, "CustomerContentEncryptionConfiguration"

    # Enforces a minimal level of encryption for the workgroup for query and
    # calculation results that are written to Amazon S3. When enabled,
    # workgroup users can set encryption only to the minimum level set by
    # the administrator or higher when they submit queries. This setting
    # does not apply to Spark-enabled workgroups.
    #
    # The `EnforceWorkGroupConfiguration` setting takes precedence over the
    # `EnableMinimumEncryptionConfiguration` flag. This means that if
    # `EnforceWorkGroupConfiguration` is true, the
    # `EnableMinimumEncryptionConfiguration` flag is ignored, and the
    # workgroup configuration for encryption is used.
    member enable_minimum_encryption_configuration : ::Bool, "EnableMinimumEncryptionConfiguration"

    # Specifies whether Amazon S3 access grants are enabled for query
    # results.
    member query_results_s3_access_grants_configuration : AWS::Athena::QueryResultsS3AccessGrantsConfiguration, "QueryResultsS3AccessGrantsConfiguration"

    # Contains the configuration settings for managed log persistence,
    # delivering logs to Amazon S3 buckets, Amazon CloudWatch log groups
    # etc.
    member monitoring_configuration : AWS::Athena::MonitoringConfiguration, "MonitoringConfiguration"

    member engine_configuration : AWS::Athena::EngineConfiguration, "EngineConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Athena::WorkGroupState, WorkGroupState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The summary information for the workgroup, which includes its name,
  # state, description, and the date and time it was created.
  class WorkGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the workgroup.
    member name : ::String, "Name"

    # The state of the workgroup.
    member state : (AWS::Athena::WorkGroupState | ::String), "State", converter: AWS::Athena::Converters::WorkGroupState

    # The workgroup description.
    member description : ::String, "Description"

    # The workgroup creation date and time.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The engine version setting for all queries on the workgroup.
    member engine_version : AWS::Athena::EngineVersion, "EngineVersion"

    # The ARN of the IAM Identity Center enabled application associated with
    # the workgroup.
    member identity_center_application_arn : ::String, "IdentityCenterApplicationArn"

    define_shape_methods
  end
end
