require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::RDSData
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains an array.
  module ArrayValue
    module Readers
      define_variant_readers(
        {as_boolean_values, Variants::BooleanValues, ::Array(::Bool?)},
        {as_long_values, Variants::LongValues, ::Array(::Int64?)},
        {as_double_values, Variants::DoubleValues, ::Array(::Float64?)},
        {as_string_values, Variants::StringValues, ::Array(::String?)},
        {as_array_values, Variants::ArrayValues, ::Array(AWS::RDSData::ArrayValue::Type?)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An array of Boolean values. Can contain null values.
      class BooleanValues
        getter value : ::Array(::Bool?)

        def initialize(@value : ::Array(::Bool?))
        end

        include Readers
        override_variant_reader(as_boolean_values, ::Array(::Bool?))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::Bool?
          pull.read_array do
            if pull.kind.null?
              pull.read_null
              arr << nil
            else
              arr << ::Bool.new(pull)
            end
          end
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An array of integers. Can contain null values.
      class LongValues
        getter value : ::Array(::Int64?)

        def initialize(@value : ::Array(::Int64?))
        end

        include Readers
        override_variant_reader(as_long_values, ::Array(::Int64?))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::Int64?
          pull.read_array do
            if pull.kind.null?
              pull.read_null
              arr << nil
            else
              arr << ::Int64.new(pull)
            end
          end
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An array of floating-point numbers. Can contain null values.
      class DoubleValues
        getter value : ::Array(::Float64?)

        def initialize(@value : ::Array(::Float64?))
        end

        include Readers
        override_variant_reader(as_double_values, ::Array(::Float64?))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::Float64?
          pull.read_array do
            if pull.kind.null?
              pull.read_null
              arr << nil
            else
              arr << AWS::JSON::Float64Converter.from_json(pull)
            end
          end
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::JSON::NilableConverter(AWS::JSON::Float64Converter)).to_json(value, json)
        end
      end

      # An array of strings. Can contain null values.
      class StringValues
        getter value : ::Array(::String?)

        def initialize(@value : ::Array(::String?))
        end

        include Readers
        override_variant_reader(as_string_values, ::Array(::String?))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String?
          pull.read_array do
            if pull.kind.null?
              pull.read_null
              arr << nil
            else
              arr << ::String.new(pull)
            end
          end
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An array of arrays. Can contain null values.
      class ArrayValues
        getter value : ::Array(AWS::RDSData::ArrayValue::Type?)

        def initialize(@value : ::Array(AWS::RDSData::ArrayValue::Type?))
        end

        include Readers
        override_variant_reader(as_array_values, ::Array(AWS::RDSData::ArrayValue::Type?))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::RDSData::ArrayValue::Type?
          pull.read_array do
            if pull.kind.null?
              pull.read_null
              arr << nil
            else
              arr << AWS::RDSData::ArrayValue.from_json(pull)
            end
          end
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::JSON::NilableConverter(AWS::RDSData::ArrayValue)).to_json(value, json)
        end
      end
    end

    alias Type = Variants::BooleanValues | Variants::LongValues | Variants::DoubleValues | Variants::StringValues | Variants::ArrayValues | Unknown

    define_variant_factories(
      {boolean_values, BooleanValues, ::Array(::Bool?)},
      {long_values, LongValues, ::Array(::Int64?)},
      {double_values, DoubleValues, ::Array(::Float64?)},
      {string_values, StringValues, ::Array(::String?)},
      {array_values, ArrayValues, ::Array(AWS::RDSData::ArrayValue::Type?)},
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
                 when "booleanValues" then Variants::BooleanValues.new(pull)
                 when "longValues"    then Variants::LongValues.new(pull)
                 when "doubleValues"  then Variants::DoubleValues.new(pull)
                 when "stringValues"  then Variants::StringValues.new(pull)
                 when "arrayValues"   then Variants::ArrayValues.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ArrayValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ArrayValue",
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
              in Variants::BooleanValues then "booleanValues"
              in Variants::LongValues    then "longValues"
              in Variants::DoubleValues  then "doubleValues"
              in Variants::StringValues  then "stringValues"
              in Variants::ArrayValues   then "arrayValues"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RDSData::ArrayValue::Unknown"))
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
        pull.read_array { arr << ::AWS::RDSData::ArrayValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RDSData::ArrayValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RDSData::ArrayValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RDSData::ArrayValue.to_json(__v, json) } }
        end
      end
    end
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message returned by this `BadRequestException` error.
    member message : ::String, "message"

    define_shape_methods
  end

  # There is an error in the call or in a SQL statement. This exception is
  # deprecated.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # The request parameters represent the input of a SQL statement over an
  # array of data.
  class BatchExecuteStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The ARN of the secret that enables access to the DB cluster. Enter the
    # database user name and password for the credentials in the secret.
    #
    # For information about creating the secret, see [Create a database
    # secret](https://docs.aws.amazon.com/secretsmanager/latest/userguide/create_database_secret.html).
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The SQL statement to run. Don't include a semicolon (;) at the end of
    # the SQL statement.
    member sql : ::String, "sql", required: true

    # The name of the database.
    member database : ::String, "database"

    # The name of the database schema.
    #
    # **Note:**
    #
    # Currently, the `schema` parameter isn't supported.
    member schema : ::String, "schema"

    # The parameter set for the batch operation.
    #
    # The SQL statement is executed as many times as the number of parameter
    # sets provided. To execute a SQL statement with no parameters, use one
    # of the following options:
    #
    # - Specify one or more empty parameter sets.
    # - Use the `ExecuteStatement` operation instead of the
    #   `BatchExecuteStatement` operation.
    #
    # **Note:**
    #
    # Array parameters are not supported.
    member parameter_sets : ::Array(::Array(AWS::RDSData::SqlParameter)), "parameterSets"

    # The identifier of a transaction that was started by using the
    # `BeginTransaction` operation. Specify the transaction ID of the
    # transaction that you want to include the SQL statement in.
    #
    # If the SQL statement is not part of a transaction, don't set this
    # parameter.
    member transaction_id : ::String, "transactionId"

    define_shape_methods
  end

  # The response elements represent the output of a SQL statement over an
  # array of data.
  class BatchExecuteStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The execution results of each batch entry.
    member update_results : ::Array(AWS::RDSData::UpdateResult), "updateResults"

    define_shape_methods
  end

  # The request parameters represent the input of a request to start a SQL
  # transaction.
  class BeginTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The name or ARN of the secret that enables access to the DB cluster.
    member secret_arn : ::String, "secretArn", required: true

    # The name of the database.
    member database : ::String, "database"

    # The name of the database schema.
    member schema : ::String, "schema"

    define_shape_methods
  end

  # The response elements represent the output of a request to start a SQL
  # transaction.
  class BeginTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transaction ID of the transaction started by the call.
    member transaction_id : ::String, "transactionId"

    define_shape_methods
  end

  # Contains the metadata for a column.
  class ColumnMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the column.
    member name : ::String, "name"

    # The type of the column.
    member type_ : ::Int32, "type", default: 0

    # The database-specific data type of the column.
    member type_name : ::String, "typeName"

    # The label for the column.
    member label : ::String, "label"

    # The name of the schema that owns the table that includes the column.
    member schema_name : ::String, "schemaName"

    # The name of the table that includes the column.
    member table_name : ::String, "tableName"

    # A value that indicates whether the column increments automatically.
    member is_auto_increment : ::Bool, "isAutoIncrement", default: false

    # A value that indicates whether an integer column is signed.
    member is_signed : ::Bool, "isSigned", default: false

    # A value that indicates whether the column contains currency values.
    member is_currency : ::Bool, "isCurrency", default: false

    # A value that indicates whether the column is case-sensitive.
    member is_case_sensitive : ::Bool, "isCaseSensitive", default: false

    # A value that indicates whether the column is nullable.
    member nullable : ::Int32, "nullable", default: 0

    # The precision value of a decimal number column.
    member precision : ::Int32, "precision", default: 0

    # The scale value of a decimal number column.
    member scale : ::Int32, "scale", default: 0

    # The type of the column.
    member array_base_column_type : ::Int32, "arrayBaseColumnType", default: 0

    define_shape_methods
  end

  # The request parameters represent the input of a commit transaction
  # request.
  class CommitTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The name or ARN of the secret that enables access to the DB cluster.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The identifier of the transaction to end and commit.
    member transaction_id : ::String, "transactionId", required: true

    define_shape_methods
  end

  # The response elements represent the output of a commit transaction
  # request.
  class CommitTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the commit operation.
    member transaction_status : ::String, "transactionStatus"

    define_shape_methods
  end

  struct DatabaseErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was an error in processing the SQL statement.
  class DatabaseErrorException < ServiceError
    json_error DatabaseErrorExceptionPayload, message: message, message_key: "message"
  end

  struct DatabaseNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The DB cluster doesn't have a DB instance.
  class DatabaseNotFoundException < ServiceError
    json_error DatabaseNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct DatabaseResumingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A request was cancelled because the Aurora Serverless DB instance was
  # paused. The Data API request automatically resumes the DB instance. Wait
  # a few seconds and try again.
  class DatabaseResumingException < ServiceError
    json_error DatabaseResumingExceptionPayload, message: message, message_key: "message"
  end

  struct DatabaseUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The writer instance in the DB cluster isn't available.
  class DatabaseUnavailableException < ServiceError
    json_error DatabaseUnavailableExceptionPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::RDSData::DecimalReturnType, DecimalReturnType,
    {String, "STRING", ""},
    {DoubleOrLong, "DOUBLE_OR_LONG", ""},
  )

  # The request parameters represent the input of a request to run one or
  # more SQL statements.
  class ExecuteSqlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Aurora Serverless DB cluster.
    member db_cluster_or_instance_arn : ::String, "dbClusterOrInstanceArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the secret that enables access to
    # the DB cluster. Enter the database user name and password for the
    # credentials in the secret.
    #
    # For information about creating the secret, see [Create a database
    # secret](https://docs.aws.amazon.com/secretsmanager/latest/userguide/create_database_secret.html).
    member aws_secret_store_arn : ::String, "awsSecretStoreArn", required: true

    # **Required.**
    # One or more SQL statements to run on the DB cluster.
    #
    # You can separate SQL statements from each other with a semicolon (;).
    # Any valid SQL statement is permitted, including data definition, data
    # manipulation, and commit statements.
    member sql_statements : ::String, "sqlStatements", required: true

    # The name of the database.
    member database : ::String, "database"

    # The name of the database schema.
    member schema : ::String, "schema"

    define_shape_methods
  end

  # The response elements represent the output of a request to run one or
  # more SQL statements.
  class ExecuteSqlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The results of the SQL statement or statements.
    member sql_statement_results : ::Array(AWS::RDSData::SqlStatementResult), "sqlStatementResults"

    define_shape_methods
  end

  # The request parameters represent the input of a request to run a SQL
  # statement against a database.
  class ExecuteStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The ARN of the secret that enables access to the DB cluster. Enter the
    # database user name and password for the credentials in the secret.
    #
    # For information about creating the secret, see [Create a database
    # secret](https://docs.aws.amazon.com/secretsmanager/latest/userguide/create_database_secret.html).
    #
    # **Note:**
    #
    # When you use the CLI on Linux to reference a secret created in the RDS
    # console, the ARN might include special characters like `rds!cluster`.
    # If you enclose the ARN in double quotes, the `!` character might
    # trigger a shell expansion error, such as `-bash: !cluster: event not
    # found`. To avoid this, escape the exclamation mark (\!) in the ARN or
    # enclose the entire ARN in single quotes (') instead of double quotes.
    #
    # Alternatively, disable shell history expansion by running `set +H`
    # before you execute the command.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The SQL statement to run.
    member sql : ::String, "sql", required: true

    # The name of the database.
    member database : ::String, "database"

    # The name of the database schema.
    #
    # **Note:**
    #
    # Currently, the `schema` parameter isn't supported.
    member schema : ::String, "schema"

    # The parameters for the SQL statement.
    #
    # **Note:**
    #
    # Array parameters are not supported.
    member parameters : ::Array(AWS::RDSData::SqlParameter), "parameters"

    # The identifier of a transaction that was started by using the
    # `BeginTransaction` operation. Specify the transaction ID of the
    # transaction that you want to include the SQL statement in.
    #
    # If the SQL statement is not part of a transaction, don't set this
    # parameter.
    member transaction_id : ::String, "transactionId"

    # A value that indicates whether to include metadata in the results.
    member include_result_metadata : ::Bool, "includeResultMetadata"

    # A value that indicates whether to continue running the statement after
    # the call times out. By default, the statement stops running when the
    # call times out.
    #
    # **Note:**
    #
    # For DDL statements, we recommend continuing to run the statement after
    # the call times out. When a DDL statement terminates before it is
    # finished running, it can result in errors and possibly corrupted data
    # structures.
    member continue_after_timeout : ::Bool, "continueAfterTimeout"

    # Options that control how the result set is returned.
    member result_set_options : AWS::RDSData::ResultSetOptions, "resultSetOptions"

    # A value that indicates whether to format the result set as a single
    # JSON string. This parameter only applies to `SELECT` statements and is
    # ignored for other types of statements. Allowed values are `NONE` and
    # `JSON`. The default value is `NONE`. The result is returned in the
    # `formattedRecords` field.
    #
    # For usage information about the JSON format for result sets, see
    # [Using the Data
    # API](https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/data-api.html)
    # in the *Amazon Aurora User Guide*.
    member format_records_as : (AWS::RDSData::RecordsFormatType | ::String), "formatRecordsAs", converter: AWS::RDSData::Converters::RecordsFormatType

    define_shape_methods
  end

  # The response elements represent the output of a request to run a SQL
  # statement against a database.
  class ExecuteStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The records returned by the SQL statement. This field is blank if the
    # `formatRecordsAs` parameter is set to `JSON`.
    member records : ::Array(::Array(AWS::RDSData::Field::Type)), "records", converter: ::JSON::ArrayConverter(AWS::RDSData::Field::JSONArrayConverter)

    # Metadata for the columns included in the results. This field is blank
    # if the `formatRecordsAs` parameter is set to `JSON`.
    member column_metadata : ::Array(AWS::RDSData::ColumnMetadata), "columnMetadata"

    # The number of records updated by the request.
    member number_of_records_updated : ::Int64, "numberOfRecordsUpdated", default: 0_i64

    # Values for fields generated during a DML request.
    #
    # **Note:**
    #
    # The `generatedFields` data isn't supported by Aurora PostgreSQL. To
    # get the values of generated fields, use the `RETURNING` clause. For
    # more information, see [Returning Data From Modified
    # Rows](https://www.postgresql.org/docs/10/dml-returning.html) in the
    # PostgreSQL documentation.
    member generated_fields : ::Array(AWS::RDSData::Field::Type), "generatedFields", converter: AWS::RDSData::Field::JSONArrayConverter

    # A string value that represents the result set of a `SELECT` statement
    # in JSON format. This value is only present when the `formatRecordsAs`
    # parameter is set to `JSON`.
    #
    # The size limit for this field is currently 10 MB. If the
    # JSON-formatted string representing the result set requires more than
    # 10 MB, the call returns an error.
    member formatted_records : ::String, "formattedRecords"

    define_shape_methods
  end

  # Contains a value.
  module Field
    module Readers
      define_variant_readers(
        {as_is_null, Variants::IsNull, ::Bool},
        {as_boolean_value, Variants::BooleanValue, ::Bool},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_string_value, Variants::StringValue, ::String},
        {as_blob_value, Variants::BlobValue, ::Bytes},
        {as_array_value, Variants::ArrayValue, AWS::RDSData::ArrayValue::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A NULL value.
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

      # A value of Boolean data type.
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

      # A value of long data type.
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

      # A value of double data type.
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

      # A value of string data type.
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

      # A value of BLOB data type.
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

      # An array of values.
      class ArrayValue
        getter value : AWS::RDSData::ArrayValue::Type

        def initialize(@value : AWS::RDSData::ArrayValue::Type)
        end

        include Readers
        override_variant_reader(as_array_value, AWS::RDSData::ArrayValue::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RDSData::ArrayValue.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::RDSData::ArrayValue.to_json(value, json)
        end
      end
    end

    alias Type = Variants::IsNull | Variants::BooleanValue | Variants::LongValue | Variants::DoubleValue | Variants::StringValue | Variants::BlobValue | Variants::ArrayValue | Unknown

    define_variant_factories(
      {is_null, IsNull, ::Bool},
      {boolean_value, BooleanValue, ::Bool},
      {long_value, LongValue, ::Int64},
      {double_value, DoubleValue, ::Float64},
      {string_value, StringValue, ::String},
      {blob_value, BlobValue, ::Bytes},
      {array_value, ArrayValue, AWS::RDSData::ArrayValue::Type},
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
                 when "arrayValue"   then Variants::ArrayValue.new(pull)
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
              in Variants::ArrayValue   then "arrayValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RDSData::Field::Unknown"))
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
        pull.read_array { arr << ::AWS::RDSData::Field.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RDSData::Field.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RDSData::Field.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RDSData::Field.to_json(__v, json) } }
        end
      end
    end
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message returned by this `ForbiddenException` error.
    member message : ::String, "message"

    define_shape_methods
  end

  # There are insufficient privileges to make the call.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  struct HttpEndpointNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The HTTP endpoint for using RDS Data API isn't enabled for the DB
  # cluster.
  class HttpEndpointNotEnabledException < ServiceError
    json_error HttpEndpointNotEnabledExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An internal error occurred.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload
  end

  struct InvalidResourceStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is in an invalid state.
  class InvalidResourceStateException < ServiceError
    json_error InvalidResourceStateExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSecretExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The Secrets Manager secret used with the request isn't valid.
  class InvalidSecretException < ServiceError
    json_error InvalidSecretExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RDSData::LongReturnType, LongReturnType,
    {String, "STRING", ""},
    {Long, "LONG", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message returned by this `NotFoundException` error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The `resourceArn`, `secretArn`, or `transactionId` value can't be found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A record returned by a call.
  #
  # **Note:**
  #
  # This data structure is only used with the deprecated `ExecuteSql`
  # operation. Use the `BatchExecuteStatement` or `ExecuteStatement`
  # operation instead.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The values returned in the record.
    member values : ::Array(AWS::RDSData::Value::Type), "values", converter: AWS::RDSData::Value::JSONArrayConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::RDSData::RecordsFormatType, RecordsFormatType,
    {None, "NONE", ""},
    {Json, "JSON", ""},
  )

  # The result set returned by a SQL statement.
  #
  # **Note:**
  #
  # This data structure is only used with the deprecated `ExecuteSql`
  # operation. Use the `BatchExecuteStatement` or `ExecuteStatement`
  # operation instead.
  class ResultFrame
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result-set metadata in the result set.
    member result_set_metadata : AWS::RDSData::ResultSetMetadata, "resultSetMetadata"

    # The records in the result set.
    member records : ::Array(AWS::RDSData::Record), "records"

    define_shape_methods
  end

  # The metadata of the result set returned by a SQL statement.
  class ResultSetMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of columns in the result set.
    member column_count : ::Int64, "columnCount", default: 0_i64

    # The metadata of the columns in the result set.
    member column_metadata : ::Array(AWS::RDSData::ColumnMetadata), "columnMetadata"

    define_shape_methods
  end

  # Options that control how the result set is returned.
  class ResultSetOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A value that indicates how a field of `DECIMAL` type is represented in
    # the response. The value of `STRING`, the default, specifies that it is
    # converted to a String value. The value of `DOUBLE_OR_LONG` specifies
    # that it is converted to a Long value if its scale is 0, or to a Double
    # value otherwise.
    #
    # **Note:**
    #
    # Conversion to Double or Long can result in roundoff errors due to
    # precision loss. We recommend converting to String, especially when
    # working with currency values.
    member decimal_return_type : (AWS::RDSData::DecimalReturnType | ::String), "decimalReturnType", converter: AWS::RDSData::Converters::DecimalReturnType

    # A value that indicates how a field of `LONG` type is represented.
    # Allowed values are `LONG` and `STRING`. The default is `LONG`. Specify
    # `STRING` if the length or precision of numeric values might cause
    # truncation or rounding errors.
    member long_return_type : (AWS::RDSData::LongReturnType | ::String), "longReturnType", converter: AWS::RDSData::Converters::LongReturnType

    define_shape_methods
  end

  # The request parameters represent the input of a request to perform a
  # rollback of a transaction.
  class RollbackTransactionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Aurora Serverless DB cluster.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The name or ARN of the secret that enables access to the DB cluster.
    member secret_arn : ::String, "secretArn", required: true

    # **Required.**
    # The identifier of the transaction to roll back.
    member transaction_id : ::String, "transactionId", required: true

    define_shape_methods
  end

  # The response elements represent the output of a request to perform a
  # rollback of a transaction.
  class RollbackTransactionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the rollback operation.
    member transaction_status : ::String, "transactionStatus"

    define_shape_methods
  end

  struct SecretsErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was a problem with the Secrets Manager secret used with the
  # request, caused by one of the following conditions:
  #
  # - RDS Data API timed out retrieving the secret.
  # - The secret provided wasn't found.
  # - The secret couldn't be decrypted.
  class SecretsErrorException < ServiceError
    json_error SecretsErrorExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The service specified by the `resourceArn` parameter isn't available.
  class ServiceUnavailableError < ServiceError
    json_error ServiceUnavailableErrorPayload
  end

  # A parameter used in a SQL statement.
  class SqlParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the parameter.
    member name : ::String, "name"

    # The value of the parameter.
    member value : AWS::RDSData::Field::Type, "value", converter: AWS::RDSData::Field

    # A hint that specifies the correct object type for data type mapping.
    # Possible values are as follows:
    #
    # - `DATE` - The corresponding `String` parameter value is sent as an
    #   object of `DATE` type to the database. The accepted format is
    #   `YYYY-MM-DD`.
    # - `DECIMAL` - The corresponding `String` parameter value is sent as an
    #   object of `DECIMAL` type to the database.
    # - `JSON` - The corresponding `String` parameter value is sent as an
    #   object of `JSON` type to the database.
    # - `TIME` - The corresponding `String` parameter value is sent as an
    #   object of `TIME` type to the database. The accepted format is
    #   `HH:MM:SS[.FFF]`.
    # - `TIMESTAMP` - The corresponding `String` parameter value is sent as
    #   an object of `TIMESTAMP` type to the database. The accepted format
    #   is `YYYY-MM-DD HH:MM:SS[.FFF]`.
    # - `UUID` - The corresponding `String` parameter value is sent as an
    #   object of `UUID` type to the database.
    member type_hint : (AWS::RDSData::TypeHint | ::String), "typeHint", converter: AWS::RDSData::Converters::TypeHint

    define_shape_methods
  end

  # The result of a SQL statement.
  #
  # **Note:**
  #
  # This data structure is only used with the deprecated `ExecuteSql`
  # operation. Use the `BatchExecuteStatement` or `ExecuteStatement`
  # operation instead.
  class SqlStatementResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result set of the SQL statement.
    member result_frame : AWS::RDSData::ResultFrame, "resultFrame"

    # The number of records updated by a SQL statement.
    member number_of_records_updated : ::Int64, "numberOfRecordsUpdated", default: 0_i64

    define_shape_methods
  end

  struct StatementTimeoutExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message returned by this `StatementTimeoutException` error.
    member message : ::String, "message"

    # The database connection ID that executed the SQL statement.
    member db_connection_id : ::Int64, "dbConnectionId"

    define_shape_methods
  end

  # The execution of the SQL statement timed out.
  class StatementTimeoutException < ServiceError
    json_error StatementTimeoutExceptionPayload, message: message, message_key: "message"
  end

  # A structure value returned by a call.
  #
  # **Note:**
  #
  # This data structure is only used with the deprecated `ExecuteSql`
  # operation. Use the `BatchExecuteStatement` or `ExecuteStatement`
  # operation instead.
  class StructValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The attributes returned in the record.
    member attributes : ::Array(AWS::RDSData::Value::Type), "attributes", converter: AWS::RDSData::Value::JSONArrayConverter

    define_shape_methods
  end

  struct TransactionNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The transaction ID wasn't found.
  class TransactionNotFoundException < ServiceError
    json_error TransactionNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::RDSData::TypeHint, TypeHint,
    {Json, "JSON", ""},
    {Uuid, "UUID", ""},
    {Timestamp, "TIMESTAMP", ""},
    {Date, "DATE", ""},
    {Time, "TIME", ""},
    {Decimal, "DECIMAL", ""},
  )

  struct UnsupportedResultExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was a problem with the result because of one of the following
  # conditions:
  #
  # - It contained an unsupported data type.
  # - It contained a multidimensional array.
  # - The size was too large.
  class UnsupportedResultException < ServiceError
    json_error UnsupportedResultExceptionPayload, message: message, message_key: "message"
  end

  # The response elements represent the results of an update.
  class UpdateResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Values for fields generated during the request.
    member generated_fields : ::Array(AWS::RDSData::Field::Type), "generatedFields", converter: AWS::RDSData::Field::JSONArrayConverter

    define_shape_methods
  end

  # Contains the value of a column.
  #
  # **Note:**
  #
  # This data structure is only used with the deprecated `ExecuteSql`
  # operation. Use the `BatchExecuteStatement` or `ExecuteStatement` operation
  # instead.
  module Value
    module Readers
      define_variant_readers(
        {as_is_null, Variants::IsNull, ::Bool},
        {as_bit_value, Variants::BitValue, ::Bool},
        {as_big_int_value, Variants::BigIntValue, ::Int64},
        {as_int_value, Variants::IntValue, ::Int32},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_real_value, Variants::RealValue, ::Float32},
        {as_string_value, Variants::StringValue, ::String},
        {as_blob_value, Variants::BlobValue, ::Bytes},
        {as_array_values, Variants::ArrayValues, ::Array(AWS::RDSData::Value::Type)},
        {as_struct_value, Variants::StructValue, AWS::RDSData::StructValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A NULL value.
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

      # A value for a column of BIT data type.
      class BitValue
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_bit_value, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A value for a column of big integer data type.
      class BigIntValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_big_int_value, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A value for a column of integer data type.
      class IntValue
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_int_value, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A value for a column of double data type.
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

      # A value for a column of real data type.
      class RealValue
        getter value : ::Float32

        def initialize(@value : ::Float32)
        end

        include Readers
        override_variant_reader(as_real_value, ::Float32)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float32Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float32Converter.to_json(value, json)
        end
      end

      # A value for a column of string data type.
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

      # A value for a column of BLOB data type.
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

      # An array of column values.
      class ArrayValues
        getter value : ::Array(AWS::RDSData::Value::Type)

        def initialize(@value : ::Array(AWS::RDSData::Value::Type))
        end

        include Readers
        override_variant_reader(as_array_values, ::Array(AWS::RDSData::Value::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::RDSData::Value::Type
          pull.read_array { arr << AWS::RDSData::Value.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::RDSData::Value::JSONArrayConverter.to_json(value, json)
        end
      end

      # A value for a column of STRUCT data type.
      class StructValue
        getter value : AWS::RDSData::StructValue

        def initialize(@value : AWS::RDSData::StructValue)
        end

        include Readers
        override_variant_reader(as_struct_value, AWS::RDSData::StructValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::RDSData::StructValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IsNull | Variants::BitValue | Variants::BigIntValue | Variants::IntValue | Variants::DoubleValue | Variants::RealValue | Variants::StringValue | Variants::BlobValue | Variants::ArrayValues | Variants::StructValue | Unknown

    define_variant_factories(
      {is_null, IsNull, ::Bool},
      {bit_value, BitValue, ::Bool},
      {big_int_value, BigIntValue, ::Int64},
      {int_value, IntValue, ::Int32},
      {double_value, DoubleValue, ::Float64},
      {real_value, RealValue, ::Float32},
      {string_value, StringValue, ::String},
      {blob_value, BlobValue, ::Bytes},
      {array_values, ArrayValues, ::Array(AWS::RDSData::Value::Type)},
      {struct_value, StructValue, AWS::RDSData::StructValue},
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
                 when "isNull"      then Variants::IsNull.new(pull)
                 when "bitValue"    then Variants::BitValue.new(pull)
                 when "bigIntValue" then Variants::BigIntValue.new(pull)
                 when "intValue"    then Variants::IntValue.new(pull)
                 when "doubleValue" then Variants::DoubleValue.new(pull)
                 when "realValue"   then Variants::RealValue.new(pull)
                 when "stringValue" then Variants::StringValue.new(pull)
                 when "blobValue"   then Variants::BlobValue.new(pull)
                 when "arrayValues" then Variants::ArrayValues.new(pull)
                 when "structValue" then Variants::StructValue.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Value",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Value",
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
              in Variants::IsNull      then "isNull"
              in Variants::BitValue    then "bitValue"
              in Variants::BigIntValue then "bigIntValue"
              in Variants::IntValue    then "intValue"
              in Variants::DoubleValue then "doubleValue"
              in Variants::RealValue   then "realValue"
              in Variants::StringValue then "stringValue"
              in Variants::BlobValue   then "blobValue"
              in Variants::ArrayValues then "arrayValues"
              in Variants::StructValue then "structValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("RDSData::Value::Unknown"))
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
        pull.read_array { arr << ::AWS::RDSData::Value.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::RDSData::Value.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::RDSData::Value.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::RDSData::Value.to_json(__v, json) } }
        end
      end
    end
  end
end
