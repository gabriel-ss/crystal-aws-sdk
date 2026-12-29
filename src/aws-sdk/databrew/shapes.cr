require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DataBrew
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access to the specified resource was denied.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Configuration of statistics that are allowed to be run on columns that
  # contain detected entities. When undefined, no statistics will be
  # computed on columns that contain detected entities.
  class AllowedStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # One or more column statistics to allow for columns that contain
    # detected entities.
    member statistics : ::Array(::String), "Statistics", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::AnalyticsMode, AnalyticsMode,
    {Enable, "ENABLE", ""},
    {Disable, "DISABLE", ""},
  )

  class BatchDeleteRecipeVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the recipe whose versions are to be deleted.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # An array of version identifiers, for the recipe versions to be
    # deleted. You can specify numeric versions (`X.Y`) or `LATEST_WORKING`.
    # `LATEST_PUBLISHED` is not supported.
    member recipe_versions : ::Array(::String), "RecipeVersions", required: true

    define_shape_methods
  end

  class BatchDeleteRecipeVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recipe that was modified.
    member name : ::String, "Name", required: true

    # Errors, if any, that occurred while attempting to delete the recipe
    # versions.
    member errors : ::Array(AWS::DataBrew::RecipeVersionErrorDetail), "Errors"

    define_shape_methods
  end

  # Selector of a column from a dataset for profile job configuration. One
  # selector includes either a column name or a regular expression.
  class ColumnSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A regular expression for selecting a column from a dataset.
    member regex : ::String, "Regex"

    # The name of a column from a dataset.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Configuration for column evaluations for a profile job.
  # ColumnStatisticsConfiguration can be used to select evaluations and
  # override parameters of evaluations for particular columns.
  class ColumnStatisticsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration for evaluations. Statistics can be used to select
    # evaluations and override parameters of evaluations.
    member statistics : AWS::DataBrew::StatisticsConfiguration, "Statistics", required: true

    # List of column selectors. Selectors can be used to select columns from
    # the dataset. When selectors are undefined, configuration will be
    # applied to all supported columns.
    member selectors : ::Array(AWS::DataBrew::ColumnSelector), "Selectors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::CompressionFormat, CompressionFormat,
    {Gzip, "GZIP", ""},
    {Lz4, "LZ4", ""},
    {Snappy, "SNAPPY", ""},
    {Bzip2, "BZIP2", ""},
    {Deflate, "DEFLATE", ""},
    {Lzo, "LZO", ""},
    {Brotli, "BROTLI", ""},
    {Zstd, "ZSTD", ""},
    {Zlib, "ZLIB", ""},
  )

  # Represents an individual condition that evaluates to true or false.
  #
  # Conditions are used with recipe actions. The action is only performed
  # for column values where the condition evaluates to true.
  #
  # If a recipe requires more than one condition, then the recipe must
  # specify multiple `ConditionExpression` elements. Each condition is
  # applied to the rows in a dataset first, before the recipe action is
  # performed.
  class ConditionExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A specific condition to apply to a recipe action. For more
    # information, see [Recipe
    # structure](https://docs.aws.amazon.com/databrew/latest/dg/recipes.html#recipes.structure)
    # in the *Glue DataBrew Developer Guide*.
    member condition : ::String, "Condition", required: true

    # **Required.**
    # A column to apply this condition to.
    member target_column : ::String, "TargetColumn", required: true

    # A value that the condition must evaluate to for the condition to
    # succeed.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dataset to be created. Valid characters are
    # alphanumeric (A-Z, a-z, 0-9), hyphen (-), period (.), and space.
    member name : ::String, "Name", required: true

    # The file format of a dataset that is created from an Amazon S3 file or
    # folder.
    member format : (AWS::DataBrew::InputFormat | ::String), "Format", converter: AWS::DataBrew::Converters::InputFormat

    member format_options : AWS::DataBrew::FormatOptions, "FormatOptions"

    # **Required.**
    member input : AWS::DataBrew::Input, "Input", required: true

    # A set of options that defines how DataBrew interprets an Amazon S3
    # path of the dataset.
    member path_options : AWS::DataBrew::PathOptions, "PathOptions"

    # Metadata tags to apply to this dataset.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset that you created.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateProfileJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dataset that this job is to act upon.
    member dataset_name : ::String, "DatasetName", required: true

    # The Amazon Resource Name (ARN) of an encryption key that is used to
    # protect the job.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The encryption mode for the job, which can be one of the following:
    #
    # - `SSE-KMS` - `SSE-KMS` - Server-side encryption with KMS-managed
    #   keys.
    # - `SSE-S3` - Server-side encryption with keys managed by Amazon S3.
    member encryption_mode : (AWS::DataBrew::EncryptionMode | ::String), "EncryptionMode", converter: AWS::DataBrew::Converters::EncryptionMode

    # **Required.**
    # The name of the job to be created. Valid characters are alphanumeric
    # (A-Z, a-z, 0-9), hyphen (-), period (.), and space.
    member name : ::String, "Name", required: true

    # Enables or disables Amazon CloudWatch logging for the job. If logging
    # is enabled, CloudWatch writes one log stream for each job run.
    member log_subscription : (AWS::DataBrew::LogSubscription | ::String), "LogSubscription", converter: AWS::DataBrew::Converters::LogSubscription

    # The maximum number of nodes that DataBrew can use when the job
    # processes data.
    member max_capacity : ::Int32, "MaxCapacity"

    # The maximum number of times to retry the job after a job run fails.
    member max_retries : ::Int32, "MaxRetries"

    # **Required.**
    member output_location : AWS::DataBrew::S3Location, "OutputLocation", required: true

    # Configuration for profile jobs. Used to select columns, do
    # evaluations, and override default parameters of evaluations. When
    # configuration is null, the profile job will run with default settings.
    member configuration : AWS::DataBrew::ProfileConfiguration, "Configuration"

    # List of validation configurations that are applied to the profile job.
    member validation_configurations : ::Array(AWS::DataBrew::ValidationConfiguration), "ValidationConfigurations"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role to be assumed when DataBrew runs the job.
    member role_arn : ::String, "RoleArn", required: true

    # Metadata tags to apply to this job.
    member tags : ::Hash(::String, ::String), "Tags"

    # The job's timeout in minutes. A job that attempts to run longer than
    # this timeout period ends with a status of `TIMEOUT`.
    member timeout : ::Int32, "Timeout"

    # Sample configuration for profile jobs only. Determines the number of
    # rows on which the profile job will be executed. If a JobSample value
    # is not provided, the default value will be used. The default value is
    # CUSTOM_ROWS for the mode parameter and 20000 for the size parameter.
    member job_sample : AWS::DataBrew::JobSample, "JobSample"

    define_shape_methods
  end

  class CreateProfileJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the job that was created.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an existing dataset to associate this project with.
    member dataset_name : ::String, "DatasetName", required: true

    # **Required.**
    # A unique name for the new project. Valid characters are alphanumeric
    # (A-Z, a-z, 0-9), hyphen (-), period (.), and space.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of an existing recipe to associate with the project.
    member recipe_name : ::String, "RecipeName", required: true

    member sample : AWS::DataBrew::Sample, "Sample"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role to be assumed for this request.
    member role_arn : ::String, "RoleArn", required: true

    # Metadata tags to apply to this project.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project that you created.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateRecipeJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the dataset that this job processes.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of an encryption key that is used to
    # protect the job.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The encryption mode for the job, which can be one of the following:
    #
    # - `SSE-KMS` - Server-side encryption with keys managed by KMS.
    # - `SSE-S3` - Server-side encryption with keys managed by Amazon S3.
    member encryption_mode : (AWS::DataBrew::EncryptionMode | ::String), "EncryptionMode", converter: AWS::DataBrew::Converters::EncryptionMode

    # **Required.**
    # A unique name for the job. Valid characters are alphanumeric (A-Z,
    # a-z, 0-9), hyphen (-), period (.), and space.
    member name : ::String, "Name", required: true

    # Enables or disables Amazon CloudWatch logging for the job. If logging
    # is enabled, CloudWatch writes one log stream for each job run.
    member log_subscription : (AWS::DataBrew::LogSubscription | ::String), "LogSubscription", converter: AWS::DataBrew::Converters::LogSubscription

    # The maximum number of nodes that DataBrew can consume when the job
    # processes data.
    member max_capacity : ::Int32, "MaxCapacity"

    # The maximum number of times to retry the job after a job run fails.
    member max_retries : ::Int32, "MaxRetries"

    # One or more artifacts that represent the output from running the job.
    member outputs : ::Array(AWS::DataBrew::Output), "Outputs"

    # One or more artifacts that represent the Glue Data Catalog output from
    # running the job.
    member data_catalog_outputs : ::Array(AWS::DataBrew::DataCatalogOutput), "DataCatalogOutputs"

    # Represents a list of JDBC database output objects which defines the
    # output destination for a DataBrew recipe job to write to.
    member database_outputs : ::Array(AWS::DataBrew::DatabaseOutput), "DatabaseOutputs"

    # Either the name of an existing project, or a combination of a recipe
    # and a dataset to associate with the recipe.
    member project_name : ::String, "ProjectName"

    member recipe_reference : AWS::DataBrew::RecipeReference, "RecipeReference"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role to be assumed when DataBrew runs the job.
    member role_arn : ::String, "RoleArn", required: true

    # Metadata tags to apply to this job.
    member tags : ::Hash(::String, ::String), "Tags"

    # The job's timeout in minutes. A job that attempts to run longer than
    # this timeout period ends with a status of `TIMEOUT`.
    member timeout : ::Int32, "Timeout"

    define_shape_methods
  end

  class CreateRecipeJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the job that you created.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description for the recipe.
    member description : ::String, "Description"

    # **Required.**
    # A unique name for the recipe. Valid characters are alphanumeric (A-Z,
    # a-z, 0-9), hyphen (-), period (.), and space.
    member name : ::String, "Name", required: true

    # **Required.**
    # An array containing the steps to be performed by the recipe. Each
    # recipe step consists of one recipe action and (optionally) an array of
    # condition expressions.
    member steps : ::Array(AWS::DataBrew::RecipeStep), "Steps", required: true

    # Metadata tags to apply to this recipe.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recipe that you created.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateRulesetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ruleset to be created. Valid characters are
    # alphanumeric (A-Z, a-z, 0-9), hyphen (-), period (.), and space.
    member name : ::String, "Name", required: true

    # The description of the ruleset.
    member description : ::String, "Description"

    # **Required.**
    # The Amazon Resource Name (ARN) of a resource (dataset) that the
    # ruleset is associated with.
    member target_arn : ::String, "TargetArn", required: true

    # **Required.**
    # A list of rules that are defined with the ruleset. A rule includes one
    # or more checks to be validated on a DataBrew dataset.
    member rules : ::Array(AWS::DataBrew::Rule), "Rules", required: true

    # Metadata tags to apply to the ruleset.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateRulesetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the created ruleset.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name or names of one or more jobs to be run.
    member job_names : ::Array(::String), "JobNames"

    # **Required.**
    # The date or dates and time or times when the jobs are to be run. For
    # more information, see [Cron
    # expressions](https://docs.aws.amazon.com/databrew/latest/dg/jobs.cron.html)
    # in the *Glue DataBrew Developer Guide*.
    member cron_expression : ::String, "CronExpression", required: true

    # Metadata tags to apply to this schedule.
    member tags : ::Hash(::String, ::String), "Tags"

    # **Required.**
    # A unique name for the schedule. Valid characters are alphanumeric
    # (A-Z, a-z, 0-9), hyphen (-), period (.), and space.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class CreateScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schedule that was created.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Represents a set of options that define how DataBrew will read a
  # comma-separated value (CSV) file when creating a dataset from that file.
  class CsvOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A single character that specifies the delimiter being used in the CSV
    # file.
    member delimiter : ::String, "Delimiter"

    # A variable that specifies whether the first row in the file is parsed
    # as the header. If this value is false, column names are
    # auto-generated.
    member header_row : ::Bool, "HeaderRow"

    define_shape_methods
  end

  # Represents a set of options that define how DataBrew will write a
  # comma-separated value (CSV) file.
  class CsvOutputOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A single character that specifies the delimiter used to create CSV job
    # output.
    member delimiter : ::String, "Delimiter"

    define_shape_methods
  end

  # Represents how metadata stored in the Glue Data Catalog is defined in a
  # DataBrew dataset.
  class DataCatalogInputDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a database in the Data Catalog.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of a database table in the Data Catalog. This table
    # corresponds to a DataBrew dataset.
    member table_name : ::String, "TableName", required: true

    # The unique identifier of the Amazon Web Services account that holds
    # the Data Catalog that stores the data.
    member catalog_id : ::String, "CatalogId"

    # Represents an Amazon location where DataBrew can store intermediate
    # results.
    member temp_directory : AWS::DataBrew::S3Location, "TempDirectory"

    define_shape_methods
  end

  # Represents options that specify how and where in the Glue Data Catalog
  # DataBrew writes the output generated by recipe jobs.
  class DataCatalogOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a database in the Data Catalog.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The name of a table in the Data Catalog.
    member table_name : ::String, "TableName", required: true

    # The unique identifier of the Amazon Web Services account that holds
    # the Data Catalog that stores the data.
    member catalog_id : ::String, "CatalogId"

    # Represents options that specify how and where DataBrew writes the
    # Amazon S3 output generated by recipe jobs.
    member s3_options : AWS::DataBrew::S3TableOutputOptions, "S3Options"

    # Represents options that specify how and where DataBrew writes the
    # database output generated by recipe jobs.
    member database_options : AWS::DataBrew::DatabaseTableOutputOptions, "DatabaseOptions"

    # A value that, if true, means that any data in the location specified
    # for output is overwritten with new output. Not supported with
    # DatabaseOptions.
    member overwrite : ::Bool, "Overwrite", default: false

    define_shape_methods
  end

  # Connection information for dataset input files stored in a database.
  class DatabaseInputDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Glue Connection that stores the connection information for the
    # target database.
    member glue_connection_name : ::String, "GlueConnectionName", required: true

    # The table within the target database.
    member database_table_name : ::String, "DatabaseTableName"

    member temp_directory : AWS::DataBrew::S3Location, "TempDirectory"

    # Custom SQL to run against the provided Glue connection. This SQL will
    # be used as the input for DataBrew projects and jobs.
    member query_string : ::String, "QueryString"

    define_shape_methods
  end

  # Represents a JDBC database output object which defines the output
  # destination for a DataBrew recipe job to write into.
  class DatabaseOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Glue connection that stores the connection information for the
    # target database.
    member glue_connection_name : ::String, "GlueConnectionName", required: true

    # **Required.**
    # Represents options that specify how and where DataBrew writes the
    # database output generated by recipe jobs.
    member database_options : AWS::DataBrew::DatabaseTableOutputOptions, "DatabaseOptions", required: true

    # The output mode to write into the database. Currently supported
    # option: NEW_TABLE.
    member database_output_mode : (AWS::DataBrew::DatabaseOutputMode | ::String), "DatabaseOutputMode", converter: AWS::DataBrew::Converters::DatabaseOutputMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::DatabaseOutputMode, DatabaseOutputMode,
    {NewTable, "NEW_TABLE", ""},
  )

  # Represents options that specify how and where DataBrew writes the
  # database output generated by recipe jobs.
  class DatabaseTableOutputOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A prefix for the name of a table DataBrew will create in the database.
    member table_name : ::String, "TableName", required: true

    # Represents an Amazon S3 location (bucket name and object key) where
    # DataBrew can store intermediate results.
    member temp_directory : AWS::DataBrew::S3Location, "TempDirectory"

    define_shape_methods
  end

  # Represents a dataset that can be processed by DataBrew.
  class Dataset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the dataset.
    member name : ::String, "Name", required: true

    # **Required.**
    # Information on how DataBrew can find the dataset, in either the Glue
    # Data Catalog or Amazon S3.
    member input : AWS::DataBrew::Input, "Input", required: true

    # The ID of the Amazon Web Services account that owns the dataset.
    member account_id : ::String, "AccountId"

    # The Amazon Resource Name (ARN) of the user who created the dataset.
    member created_by : ::String, "CreatedBy"

    # The date and time that the dataset was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The file format of a dataset that is created from an Amazon S3 file or
    # folder.
    member format : (AWS::DataBrew::InputFormat | ::String), "Format", converter: AWS::DataBrew::Converters::InputFormat

    # A set of options that define how DataBrew interprets the data in the
    # dataset.
    member format_options : AWS::DataBrew::FormatOptions, "FormatOptions"

    # The last modification date and time of the dataset.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the user who last modified the
    # dataset.
    member last_modified_by : ::String, "LastModifiedBy"

    # The location of the data for the dataset, either Amazon S3 or the Glue
    # Data Catalog.
    member source : (AWS::DataBrew::Source | ::String), "Source", converter: AWS::DataBrew::Converters::Source

    # A set of options that defines how DataBrew interprets an Amazon S3
    # path of the dataset.
    member path_options : AWS::DataBrew::PathOptions, "PathOptions"

    # Metadata tags that have been applied to the dataset.
    member tags : ::Hash(::String, ::String), "Tags"

    # The unique Amazon Resource Name (ARN) for the dataset.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  # Represents a dataset parameter that defines type and conditions for a
  # parameter in the Amazon S3 path of the dataset.
  class DatasetParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the parameter that is used in the dataset's Amazon S3
    # path.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the dataset parameter, can be one of a 'String', 'Number'
    # or 'Datetime'.
    member type_ : (AWS::DataBrew::ParameterType | ::String), "Type", converter: AWS::DataBrew::Converters::ParameterType, required: true

    # Additional parameter options such as a format and a timezone. Required
    # for datetime parameters.
    member datetime_options : AWS::DataBrew::DatetimeOptions, "DatetimeOptions"

    # Optional boolean value that defines whether the captured value of this
    # parameter should be used to create a new column in a dataset.
    member create_column : ::Bool, "CreateColumn", default: false

    # The optional filter expression structure to apply additional matching
    # criteria to the parameter.
    member filter : AWS::DataBrew::FilterExpression, "Filter"

    define_shape_methods
  end

  # Represents additional options for correct interpretation of datetime
  # parameters used in the Amazon S3 path of a dataset.
  class DatetimeOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required option, that defines the datetime format used for a date
    # parameter in the Amazon S3 path. Should use only supported datetime
    # specifiers and separation characters, all literal a-z or A-Z
    # characters should be escaped with single quotes. E.g.
    # "MM.dd.yyyy-'at'-HH:mm".
    member format : ::String, "Format", required: true

    # Optional value for a timezone offset of the datetime parameter value
    # in the Amazon S3 path. Shouldn't be used if Format for this parameter
    # includes timezone fields. If no offset specified, UTC is assumed.
    member timezone_offset : ::String, "TimezoneOffset"

    # Optional value for a non-US locale code, needed for correct
    # interpretation of some date formats.
    member locale_code : ::String, "LocaleCode"

    define_shape_methods
  end

  class DeleteDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dataset to be deleted.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset that you deleted.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the job to be deleted.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the job that you deleted.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the project to be deleted.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project that you deleted.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteRecipeVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the recipe.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The version of the recipe to be deleted. You can specify a numeric
    # versions (`X.Y`) or `LATEST_WORKING`. `LATEST_PUBLISHED` is not
    # supported.
    member recipe_version : ::String, "RecipeVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "RecipeVersion"}

    define_shape_methods
  end

  class DeleteRecipeVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recipe that was deleted.
    member name : ::String, "Name", required: true

    # **Required.**
    # The version of the recipe that was deleted.
    member recipe_version : ::String, "RecipeVersion", required: true

    define_shape_methods
  end

  class DeleteRulesetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ruleset to be deleted.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteRulesetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the deleted ruleset.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule to be deleted.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DeleteScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schedule that was deleted.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DescribeDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dataset to be described.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DescribeDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset.
    member name : ::String, "Name", required: true

    # **Required.**
    member input : AWS::DataBrew::Input, "Input", required: true

    # The identifier (user name) of the user who created the dataset.
    member created_by : ::String, "CreatedBy"

    # The date and time that the dataset was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The file format of a dataset that is created from an Amazon S3 file or
    # folder.
    member format : (AWS::DataBrew::InputFormat | ::String), "Format", converter: AWS::DataBrew::Converters::InputFormat

    member format_options : AWS::DataBrew::FormatOptions, "FormatOptions"

    # The date and time that the dataset was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The identifier (user name) of the user who last modified the dataset.
    member last_modified_by : ::String, "LastModifiedBy"

    # The location of the data for this dataset, Amazon S3 or the Glue Data
    # Catalog.
    member source : (AWS::DataBrew::Source | ::String), "Source", converter: AWS::DataBrew::Converters::Source

    # A set of options that defines how DataBrew interprets an Amazon S3
    # path of the dataset.
    member path_options : AWS::DataBrew::PathOptions, "PathOptions"

    # Metadata tags associated with this dataset.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the dataset.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  class DescribeJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the job to be described.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DescribeJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the job.
    member name : ::String, "Name", required: true

    # The date and time that the job was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The identifier (user name) of the user associated with the creation of
    # the job.
    member created_by : ::String, "CreatedBy"

    # The dataset that the job acts upon.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of an encryption key that is used to
    # protect the job.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The encryption mode for the job, which can be one of the following:
    #
    # - `SSE-KMS` - Server-side encryption with keys managed by KMS.
    # - `SSE-S3` - Server-side encryption with keys managed by Amazon S3.
    member encryption_mode : (AWS::DataBrew::EncryptionMode | ::String), "EncryptionMode", converter: AWS::DataBrew::Converters::EncryptionMode

    # The job type, which must be one of the following:
    #
    # - `PROFILE` - The job analyzes the dataset to determine its size, data
    #   types, data distribution, and more.
    # - `RECIPE` - The job applies one or more transformations to a dataset.
    member type_ : (AWS::DataBrew::JobType | ::String), "Type", converter: AWS::DataBrew::Converters::JobType

    # The identifier (user name) of the user who last modified the job.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time that the job was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether Amazon CloudWatch logging is enabled for this job.
    member log_subscription : (AWS::DataBrew::LogSubscription | ::String), "LogSubscription", converter: AWS::DataBrew::Converters::LogSubscription

    # The maximum number of compute nodes that DataBrew can consume when the
    # job processes data.
    member max_capacity : ::Int32, "MaxCapacity", default: 0

    # The maximum number of times to retry the job after a job run fails.
    member max_retries : ::Int32, "MaxRetries", default: 0

    # One or more artifacts that represent the output from running the job.
    member outputs : ::Array(AWS::DataBrew::Output), "Outputs"

    # One or more artifacts that represent the Glue Data Catalog output from
    # running the job.
    member data_catalog_outputs : ::Array(AWS::DataBrew::DataCatalogOutput), "DataCatalogOutputs"

    # Represents a list of JDBC database output objects which defines the
    # output destination for a DataBrew recipe job to write into.
    member database_outputs : ::Array(AWS::DataBrew::DatabaseOutput), "DatabaseOutputs"

    # The DataBrew project associated with this job.
    member project_name : ::String, "ProjectName"

    # Configuration for profile jobs. Used to select columns, do
    # evaluations, and override default parameters of evaluations. When
    # configuration is null, the profile job will run with default settings.
    member profile_configuration : AWS::DataBrew::ProfileConfiguration, "ProfileConfiguration"

    # List of validation configurations that are applied to the profile job.
    member validation_configurations : ::Array(AWS::DataBrew::ValidationConfiguration), "ValidationConfigurations"

    member recipe_reference : AWS::DataBrew::RecipeReference, "RecipeReference"

    # The Amazon Resource Name (ARN) of the job.
    member resource_arn : ::String, "ResourceArn"

    # The ARN of the Identity and Access Management (IAM) role to be assumed
    # when DataBrew runs the job.
    member role_arn : ::String, "RoleArn"

    # Metadata tags associated with this job.
    member tags : ::Hash(::String, ::String), "Tags"

    # The job's timeout in minutes. A job that attempts to run longer than
    # this timeout period ends with a status of `TIMEOUT`.
    member timeout : ::Int32, "Timeout", default: 0

    # Sample configuration for profile jobs only. Determines the number of
    # rows on which the profile job will be executed.
    member job_sample : AWS::DataBrew::JobSample, "JobSample"

    define_shape_methods
  end

  class DescribeJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the job being processed during this run.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The unique identifier of the job run.
    member run_id : ::String, "RunId", ignore_serialize: true, required: true, http: {location: :label, wire: "RunId"}

    define_shape_methods
  end

  class DescribeJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the job being processed during this run.
    member job_name : ::String, "JobName", required: true

    # The number of times that DataBrew has attempted to run the job.
    member attempt : ::Int32, "Attempt", default: 0

    # The date and time when the job completed processing.
    member completed_on : ::Time, "CompletedOn", converter: AWS::JSON::EpochSecondsConverter

    # The name of the dataset for the job to process.
    member dataset_name : ::String, "DatasetName"

    # A message indicating an error (if any) that was encountered when the
    # job ran.
    member error_message : ::String, "ErrorMessage"

    # The amount of time, in seconds, during which the job run consumed
    # resources.
    member execution_time : ::Int32, "ExecutionTime", default: 0

    # Configuration for profile jobs. Used to select columns, do
    # evaluations, and override default parameters of evaluations. When
    # configuration is null, the profile job will run with default settings.
    member profile_configuration : AWS::DataBrew::ProfileConfiguration, "ProfileConfiguration"

    # List of validation configurations that are applied to the profile job.
    member validation_configurations : ::Array(AWS::DataBrew::ValidationConfiguration), "ValidationConfigurations"

    # The unique identifier of the job run.
    member run_id : ::String, "RunId"

    # The current state of the job run entity itself.
    member state : (AWS::DataBrew::JobRunState | ::String), "State", converter: AWS::DataBrew::Converters::JobRunState

    # The current status of Amazon CloudWatch logging for the job run.
    member log_subscription : (AWS::DataBrew::LogSubscription | ::String), "LogSubscription", converter: AWS::DataBrew::Converters::LogSubscription

    # The name of an Amazon CloudWatch log group, where the job writes
    # diagnostic messages when it runs.
    member log_group_name : ::String, "LogGroupName"

    # One or more output artifacts from a job run.
    member outputs : ::Array(AWS::DataBrew::Output), "Outputs"

    # One or more artifacts that represent the Glue Data Catalog output from
    # running the job.
    member data_catalog_outputs : ::Array(AWS::DataBrew::DataCatalogOutput), "DataCatalogOutputs"

    # Represents a list of JDBC database output objects which defines the
    # output destination for a DataBrew recipe job to write into.
    member database_outputs : ::Array(AWS::DataBrew::DatabaseOutput), "DatabaseOutputs"

    member recipe_reference : AWS::DataBrew::RecipeReference, "RecipeReference"

    # The Amazon Resource Name (ARN) of the user who started the job run.
    member started_by : ::String, "StartedBy"

    # The date and time when the job run began.
    member started_on : ::Time, "StartedOn", converter: AWS::JSON::EpochSecondsConverter

    # Sample configuration for profile jobs only. Determines the number of
    # rows on which the profile job will be executed. If a JobSample value
    # is not provided, the default value will be used. The default value is
    # CUSTOM_ROWS for the mode parameter and 20000 for the size parameter.
    member job_sample : AWS::DataBrew::JobSample, "JobSample"

    define_shape_methods
  end

  class DescribeProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the project to be described.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DescribeProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project.
    member name : ::String, "Name", required: true

    # The date and time that the project was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The identifier (user name) of the user who created the project.
    member created_by : ::String, "CreatedBy"

    # The dataset associated with the project.
    member dataset_name : ::String, "DatasetName"

    # The date and time that the project was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The identifier (user name) of the user who last modified the project.
    member last_modified_by : ::String, "LastModifiedBy"

    # The recipe associated with this job.
    member recipe_name : ::String, "RecipeName"

    # The Amazon Resource Name (ARN) of the project.
    member resource_arn : ::String, "ResourceArn"

    member sample : AWS::DataBrew::Sample, "Sample"

    # The ARN of the Identity and Access Management (IAM) role to be assumed
    # when DataBrew runs the job.
    member role_arn : ::String, "RoleArn"

    # Metadata tags associated with this project.
    member tags : ::Hash(::String, ::String), "Tags"

    # Describes the current state of the session:
    #
    # - `PROVISIONING` - allocating resources for the session.
    # - `INITIALIZING` - getting the session ready for first use.
    # - `ASSIGNED` - the session is ready for use.
    member session_status : (AWS::DataBrew::SessionStatus | ::String), "SessionStatus", converter: AWS::DataBrew::Converters::SessionStatus

    # The identifier (user name) of the user that opened the project for
    # use.
    member opened_by : ::String, "OpenedBy"

    # The date and time when the project was opened.
    member open_date : ::Time, "OpenDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the recipe to be described.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The recipe version identifier. If this parameter isn't specified, then
    # the latest published version is returned.
    member recipe_version : ::String, "RecipeVersion", ignore_serialize: true, http: {location: :query, wire: "recipeVersion"}

    define_shape_methods
  end

  class DescribeRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recipe.
    member name : ::String, "Name", required: true

    # The identifier (user name) of the user who created the recipe.
    member created_by : ::String, "CreatedBy"

    # The date and time that the recipe was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The identifier (user name) of the user who last modified the recipe.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time that the recipe was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The name of the project associated with this recipe.
    member project_name : ::String, "ProjectName"

    # The identifier (user name) of the user who last published the recipe.
    member published_by : ::String, "PublishedBy"

    # The date and time when the recipe was last published.
    member published_date : ::Time, "PublishedDate", converter: AWS::JSON::EpochSecondsConverter

    # The description of the recipe.
    member description : ::String, "Description"

    # One or more steps to be performed by the recipe. Each step consists of
    # an action, and the conditions under which the action should succeed.
    member steps : ::Array(AWS::DataBrew::RecipeStep), "Steps"

    # Metadata tags associated with this project.
    member tags : ::Hash(::String, ::String), "Tags"

    # The ARN of the recipe.
    member resource_arn : ::String, "ResourceArn"

    # The recipe version identifier.
    member recipe_version : ::String, "RecipeVersion"

    define_shape_methods
  end

  class DescribeRulesetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ruleset to be described.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DescribeRulesetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ruleset.
    member name : ::String, "Name", required: true

    # The description of the ruleset.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of a resource (dataset) that the
    # ruleset is associated with.
    member target_arn : ::String, "TargetArn"

    # A list of rules that are defined with the ruleset. A rule includes one
    # or more checks to be validated on a DataBrew dataset.
    member rules : ::Array(AWS::DataBrew::Rule), "Rules"

    # The date and time that the ruleset was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the user who created the ruleset.
    member created_by : ::String, "CreatedBy"

    # The Amazon Resource Name (ARN) of the user who last modified the
    # ruleset.
    member last_modified_by : ::String, "LastModifiedBy"

    # The modification date and time of the ruleset.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) for the ruleset.
    member resource_arn : ::String, "ResourceArn"

    # Metadata tags that have been applied to the ruleset.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class DescribeScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the schedule to be described.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class DescribeScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schedule.
    member name : ::String, "Name", required: true

    # The date and time that the schedule was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The identifier (user name) of the user who created the schedule.
    member created_by : ::String, "CreatedBy"

    # The name or names of one or more jobs to be run by using the schedule.
    member job_names : ::Array(::String), "JobNames"

    # The identifier (user name) of the user who last modified the schedule.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time that the schedule was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the schedule.
    member resource_arn : ::String, "ResourceArn"

    # The date or dates and time or times when the jobs are to be run for
    # the schedule. For more information, see [Cron
    # expressions](https://docs.aws.amazon.com/databrew/latest/dg/jobs.cron.html)
    # in the *Glue DataBrew Developer Guide*.
    member cron_expression : ::String, "CronExpression"

    # Metadata tags associated with this schedule.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::EncryptionMode, EncryptionMode,
    {Ssekms, "SSE-KMS", ""},
    {Sses3, "SSE-S3", ""},
  )

  # Configuration of entity detection for a profile job. When undefined,
  # entity detection is disabled.
  class EntityDetectorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Entity types to detect. Can be any of the following:
    #
    # - USA_SSN
    # - EMAIL
    # - USA_ITIN
    # - USA_PASSPORT_NUMBER
    # - PHONE_NUMBER
    # - USA_DRIVING_LICENSE
    # - BANK_ACCOUNT
    # - CREDIT_CARD
    # - IP_ADDRESS
    # - MAC_ADDRESS
    # - USA_DEA_NUMBER
    # - USA_HCPCS_CODE
    # - USA_NATIONAL_PROVIDER_IDENTIFIER
    # - USA_NATIONAL_DRUG_CODE
    # - USA_HEALTH_INSURANCE_CLAIM_NUMBER
    # - USA_MEDICARE_BENEFICIARY_IDENTIFIER
    # - USA_CPT_CODE
    # - PERSON_NAME
    # - DATE
    #
    # The Entity type group USA_ALL is also supported, and includes all of
    # the above entity types except PERSON_NAME and DATE.
    member entity_types : ::Array(::String), "EntityTypes", required: true

    # Configuration of statistics that are allowed to be run on columns that
    # contain detected entities. When undefined, no statistics will be
    # computed on columns that contain detected entities.
    member allowed_statistics : ::Array(AWS::DataBrew::AllowedStatistics), "AllowedStatistics"

    define_shape_methods
  end

  # Represents a set of options that define how DataBrew will interpret a
  # Microsoft Excel file when creating a dataset from that file.
  class ExcelOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # One or more named sheets in the Excel file that will be included in
    # the dataset.
    member sheet_names : ::Array(::String), "SheetNames"

    # One or more sheet numbers in the Excel file that will be included in
    # the dataset.
    member sheet_indexes : ::Array(::Int32), "SheetIndexes"

    # A variable that specifies whether the first row in the file is parsed
    # as the header. If this value is false, column names are
    # auto-generated.
    member header_row : ::Bool, "HeaderRow"

    define_shape_methods
  end

  # Represents a limit imposed on number of Amazon S3 files that should be
  # selected for a dataset from a connected Amazon S3 path.
  class FilesLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of Amazon S3 files to select.
    member max_files : ::Int32, "MaxFiles", required: true

    # A criteria to use for Amazon S3 files sorting before their selection.
    # By default uses LAST_MODIFIED_DATE as a sorting criteria. Currently
    # it's the only allowed value.
    member ordered_by : (AWS::DataBrew::OrderedBy | ::String), "OrderedBy", converter: AWS::DataBrew::Converters::OrderedBy

    # A criteria to use for Amazon S3 files sorting before their selection.
    # By default uses DESCENDING order, i.e. most recent files are selected
    # first. Another possible value is ASCENDING.
    member order : (AWS::DataBrew::Order | ::String), "Order", converter: AWS::DataBrew::Converters::Order

    define_shape_methods
  end

  # Represents a structure for defining parameter conditions. Supported
  # conditions are described here: [Supported conditions for dynamic
  # datasets](https://docs.aws.amazon.com/databrew/latest/dg/datasets.multiple-files.html#conditions.for.dynamic.datasets)
  # in the *Glue DataBrew Developer Guide*.
  class FilterExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression which includes condition names followed by substitution
    # variables, possibly grouped and combined with other conditions. For
    # example, "(starts_with :prefix1 or starts_with :prefix2) and
    # (ends_with :suffix1 or ends_with :suffix2)". Substitution variables
    # should start with ':' symbol.
    member expression : ::String, "Expression", required: true

    # **Required.**
    # The map of substitution variable names to their values used in this
    # filter expression.
    member values_map : ::Hash(::String, ::String), "ValuesMap", required: true

    define_shape_methods
  end

  # Represents a set of options that define the structure of either
  # comma-separated value (CSV), Excel, or JSON input.
  class FormatOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Options that define how JSON input is to be interpreted by DataBrew.
    member json : AWS::DataBrew::JsonOptions, "Json"

    # Options that define how Excel input is to be interpreted by DataBrew.
    member excel : AWS::DataBrew::ExcelOptions, "Excel"

    # Options that define how CSV input is to be interpreted by DataBrew.
    member csv : AWS::DataBrew::CsvOptions, "Csv"

    define_shape_methods
  end

  # Represents information on how DataBrew can find data, in either the Glue
  # Data Catalog or Amazon S3.
  class Input
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 location where the data is stored.
    member s3_input_definition : AWS::DataBrew::S3Location, "S3InputDefinition"

    # The Glue Data Catalog parameters for the data.
    member data_catalog_input_definition : AWS::DataBrew::DataCatalogInputDefinition, "DataCatalogInputDefinition"

    # Connection information for dataset input files stored in a database.
    member database_input_definition : AWS::DataBrew::DatabaseInputDefinition, "DatabaseInputDefinition"

    # Contains additional resource information needed for specific datasets.
    member metadata : AWS::DataBrew::Metadata, "Metadata"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::InputFormat, InputFormat,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
    {Parquet, "PARQUET", ""},
    {Excel, "EXCEL", ""},
    {Orc, "ORC", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal service failure occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Represents all of the attributes of a DataBrew job.
  class Job
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the job.
    member name : ::String, "Name", required: true

    # The ID of the Amazon Web Services account that owns the job.
    member account_id : ::String, "AccountId"

    # The Amazon Resource Name (ARN) of the user who created the job.
    member created_by : ::String, "CreatedBy"

    # The date and time that the job was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # A dataset that the job is to process.
    member dataset_name : ::String, "DatasetName"

    # The Amazon Resource Name (ARN) of an encryption key that is used to
    # protect the job output. For more information, see [Encrypting data
    # written by DataBrew
    # jobs](https://docs.aws.amazon.com/databrew/latest/dg/encryption-security-configuration.html)
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The encryption mode for the job, which can be one of the following:
    #
    # - `SSE-KMS` - Server-side encryption with keys managed by KMS.
    # - `SSE-S3` - Server-side encryption with keys managed by Amazon S3.
    member encryption_mode : (AWS::DataBrew::EncryptionMode | ::String), "EncryptionMode", converter: AWS::DataBrew::Converters::EncryptionMode

    # The job type of the job, which must be one of the following:
    #
    # - `PROFILE` - A job to analyze a dataset, to determine its size, data
    #   types, data distribution, and more.
    # - `RECIPE` - A job to apply one or more transformations to a dataset.
    member type_ : (AWS::DataBrew::JobType | ::String), "Type", converter: AWS::DataBrew::Converters::JobType

    # The Amazon Resource Name (ARN) of the user who last modified the job.
    member last_modified_by : ::String, "LastModifiedBy"

    # The modification date and time of the job.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The current status of Amazon CloudWatch logging for the job.
    member log_subscription : (AWS::DataBrew::LogSubscription | ::String), "LogSubscription", converter: AWS::DataBrew::Converters::LogSubscription

    # The maximum number of nodes that can be consumed when the job
    # processes data.
    member max_capacity : ::Int32, "MaxCapacity", default: 0

    # The maximum number of times to retry the job after a job run fails.
    member max_retries : ::Int32, "MaxRetries", default: 0

    # One or more artifacts that represent output from running the job.
    member outputs : ::Array(AWS::DataBrew::Output), "Outputs"

    # One or more artifacts that represent the Glue Data Catalog output from
    # running the job.
    member data_catalog_outputs : ::Array(AWS::DataBrew::DataCatalogOutput), "DataCatalogOutputs"

    # Represents a list of JDBC database output objects which defines the
    # output destination for a DataBrew recipe job to write into.
    member database_outputs : ::Array(AWS::DataBrew::DatabaseOutput), "DatabaseOutputs"

    # The name of the project that the job is associated with.
    member project_name : ::String, "ProjectName"

    # A set of steps that the job runs.
    member recipe_reference : AWS::DataBrew::RecipeReference, "RecipeReference"

    # The unique Amazon Resource Name (ARN) for the job.
    member resource_arn : ::String, "ResourceArn"

    # The Amazon Resource Name (ARN) of the role to be assumed for this job.
    member role_arn : ::String, "RoleArn"

    # The job's timeout in minutes. A job that attempts to run longer than
    # this timeout period ends with a status of `TIMEOUT`.
    member timeout : ::Int32, "Timeout", default: 0

    # Metadata tags that have been applied to the job.
    member tags : ::Hash(::String, ::String), "Tags"

    # A sample configuration for profile jobs only, which determines the
    # number of rows on which the profile job is run. If a `JobSample` value
    # isn't provided, the default value is used. The default value is
    # CUSTOM_ROWS for the mode parameter and 20,000 for the size parameter.
    member job_sample : AWS::DataBrew::JobSample, "JobSample"

    # List of validation configurations that are applied to the profile job.
    member validation_configurations : ::Array(AWS::DataBrew::ValidationConfiguration), "ValidationConfigurations"

    define_shape_methods
  end

  # Represents one run of a DataBrew job.
  class JobRun
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of times that DataBrew has attempted to run the job.
    member attempt : ::Int32, "Attempt", default: 0

    # The date and time when the job completed processing.
    member completed_on : ::Time, "CompletedOn", converter: AWS::JSON::EpochSecondsConverter

    # The name of the dataset for the job to process.
    member dataset_name : ::String, "DatasetName"

    # A message indicating an error (if any) that was encountered when the
    # job ran.
    member error_message : ::String, "ErrorMessage"

    # The amount of time, in seconds, during which a job run consumed
    # resources.
    member execution_time : ::Int32, "ExecutionTime", default: 0

    # The name of the job being processed during this run.
    member job_name : ::String, "JobName"

    # The unique identifier of the job run.
    member run_id : ::String, "RunId"

    # The current state of the job run entity itself.
    member state : (AWS::DataBrew::JobRunState | ::String), "State", converter: AWS::DataBrew::Converters::JobRunState

    # The current status of Amazon CloudWatch logging for the job run.
    member log_subscription : (AWS::DataBrew::LogSubscription | ::String), "LogSubscription", converter: AWS::DataBrew::Converters::LogSubscription

    # The name of an Amazon CloudWatch log group, where the job writes
    # diagnostic messages when it runs.
    member log_group_name : ::String, "LogGroupName"

    # One or more output artifacts from a job run.
    member outputs : ::Array(AWS::DataBrew::Output), "Outputs"

    # One or more artifacts that represent the Glue Data Catalog output from
    # running the job.
    member data_catalog_outputs : ::Array(AWS::DataBrew::DataCatalogOutput), "DataCatalogOutputs"

    # Represents a list of JDBC database output objects which defines the
    # output destination for a DataBrew recipe job to write into.
    member database_outputs : ::Array(AWS::DataBrew::DatabaseOutput), "DatabaseOutputs"

    # The set of steps processed by the job.
    member recipe_reference : AWS::DataBrew::RecipeReference, "RecipeReference"

    # The Amazon Resource Name (ARN) of the user who initiated the job run.
    member started_by : ::String, "StartedBy"

    # The date and time when the job run began.
    member started_on : ::Time, "StartedOn", converter: AWS::JSON::EpochSecondsConverter

    # A sample configuration for profile jobs only, which determines the
    # number of rows on which the profile job is run. If a `JobSample` value
    # isn't provided, the default is used. The default value is CUSTOM_ROWS
    # for the mode parameter and 20,000 for the size parameter.
    member job_sample : AWS::DataBrew::JobSample, "JobSample"

    # List of validation configurations that are applied to the profile job
    # run.
    member validation_configurations : ::Array(AWS::DataBrew::ValidationConfiguration), "ValidationConfigurations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::JobRunState, JobRunState,
    {Starting, "STARTING", ""},
    {Running, "RUNNING", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Timeout, "TIMEOUT", ""},
  )

  # A sample configuration for profile jobs only, which determines the
  # number of rows on which the profile job is run. If a `JobSample` value
  # isn't provided, the default is used. The default value is CUSTOM_ROWS
  # for the mode parameter and 20,000 for the size parameter.
  class JobSample
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A value that determines whether the profile job is run on the entire
    # dataset or a specified number of rows. This value must be one of the
    # following:
    #
    # - FULL_DATASET - The profile job is run on the entire dataset.
    # - CUSTOM_ROWS - The profile job is run on the number of rows specified
    #   in the `Size` parameter.
    member mode : (AWS::DataBrew::SampleMode | ::String), "Mode", converter: AWS::DataBrew::Converters::SampleMode

    # The `Size` parameter is only required when the mode is CUSTOM_ROWS.
    # The profile job is run on the specified number of rows. The maximum
    # value for size is Long.MAX_VALUE.
    #
    # Long.MAX_VALUE = 9223372036854775807
    member size : ::Int64, "Size"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::JobType, JobType,
    {Profile, "PROFILE", ""},
    {Recipe, "RECIPE", ""},
  )

  # Represents the JSON-specific options that define how input is to be
  # interpreted by Glue DataBrew.
  class JsonOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A value that specifies whether JSON input contains embedded new line
    # characters.
    member multi_line : ::Bool, "MultiLine", default: false

    define_shape_methods
  end

  class ListDatasetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDatasetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of datasets that are defined.
    member datasets : ::Array(AWS::DataBrew::Dataset), "Datasets", required: true

    # A token that you can use in a subsequent call to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListJobRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the job.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListJobRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of job runs that have occurred for the specified job.
    member job_runs : ::Array(AWS::DataBrew::JobRun), "JobRuns", required: true

    # A token that you can use in a subsequent call to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of a dataset. Using this parameter indicates to return only
    # those jobs that act on the specified dataset.
    member dataset_name : ::String, "DatasetName", ignore_serialize: true, http: {location: :query, wire: "datasetName"}

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token generated by DataBrew that specifies where to continue
    # pagination if a previous request was truncated. To get the next set of
    # pages, pass in the NextToken value from the response object of the
    # previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The name of a project. Using this parameter indicates to return only
    # those jobs that are associated with the specified project.
    member project_name : ::String, "ProjectName", ignore_serialize: true, http: {location: :query, wire: "projectName"}

    define_shape_methods
  end

  class ListJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of jobs that are defined.
    member jobs : ::Array(AWS::DataBrew::Job), "Jobs", required: true

    # A token that you can use in a subsequent call to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProjectsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListProjectsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of projects that are defined .
    member projects : ::Array(AWS::DataBrew::Project), "Projects", required: true

    # A token that you can use in a subsequent call to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRecipeVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # The name of the recipe for which to return version information.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :query, wire: "name"}

    define_shape_methods
  end

  class ListRecipeVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of versions for the specified recipe.
    member recipes : ::Array(AWS::DataBrew::Recipe), "Recipes", required: true

    # A token that you can use in a subsequent call to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRecipesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Return only those recipes with a version identifier of
    # `LATEST_WORKING` or `LATEST_PUBLISHED`. If `RecipeVersion` is omitted,
    # `ListRecipes` returns all of the `LATEST_PUBLISHED` recipe versions.
    #
    # Valid values: `LATEST_WORKING` | `LATEST_PUBLISHED`
    member recipe_version : ::String, "RecipeVersion", ignore_serialize: true, http: {location: :query, wire: "recipeVersion"}

    define_shape_methods
  end

  class ListRecipesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of recipes that are defined.
    member recipes : ::Array(AWS::DataBrew::Recipe), "Recipes", required: true

    # A token that you can use in a subsequent call to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRulesetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of a resource (dataset). Using this
    # parameter indicates to return only those rulesets that are associated
    # with the specified resource.
    member target_arn : ::String, "TargetArn", ignore_serialize: true, http: {location: :query, wire: "targetArn"}

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token generated by DataBrew that specifies where to continue
    # pagination if a previous request was truncated. To get the next set of
    # pages, pass in the NextToken value from the response object of the
    # previous page call.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRulesetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of RulesetItem. RulesetItem contains meta data of a ruleset.
    member rulesets : ::Array(AWS::DataBrew::RulesetItem), "Rulesets", required: true

    # A token that you can use in a subsequent call to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSchedulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the job that these schedules apply to.
    member job_name : ::String, "JobName", ignore_serialize: true, http: {location: :query, wire: "jobName"}

    # The maximum number of results to return in this request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token returned by a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSchedulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of schedules that are defined.
    member schedules : ::Array(AWS::DataBrew::Schedule), "Schedules", required: true

    # A token that you can use in a subsequent call to retrieve the next set
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) string that uniquely identifies the
    # DataBrew resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags associated with the DataBrew resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::LogSubscription, LogSubscription,
    {Enable, "ENABLE", ""},
    {Disable, "DISABLE", ""},
  )

  # Contains additional resource information needed for specific datasets.
  class Metadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) associated with the dataset. Currently,
    # DataBrew only supports ARNs from Amazon AppFlow.
    member source_arn : ::String, "SourceArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::Order, Order,
    {Descending, "DESCENDING", ""},
    {Ascending, "ASCENDING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::OrderedBy, OrderedBy,
    {LastModifiedDate, "LAST_MODIFIED_DATE", ""},
  )

  # Represents options that specify how and where in Amazon S3 DataBrew
  # writes the output generated by recipe jobs or profile jobs.
  class Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The location in Amazon S3 where the job writes its output.
    member location : AWS::DataBrew::S3Location, "Location", required: true

    # The compression algorithm used to compress the output text of the job.
    member compression_format : (AWS::DataBrew::CompressionFormat | ::String), "CompressionFormat", converter: AWS::DataBrew::Converters::CompressionFormat

    # The data format of the output of the job.
    member format : (AWS::DataBrew::OutputFormat | ::String), "Format", converter: AWS::DataBrew::Converters::OutputFormat

    # The names of one or more partition columns for the output of the job.
    member partition_columns : ::Array(::String), "PartitionColumns"

    # A value that, if true, means that any data in the location specified
    # for output is overwritten with new output.
    member overwrite : ::Bool, "Overwrite", default: false

    # Represents options that define how DataBrew formats job output files.
    member format_options : AWS::DataBrew::OutputFormatOptions, "FormatOptions"

    # Maximum number of files to be generated by the job and written to the
    # output folder. For output partitioned by column(s), the MaxOutputFiles
    # value is the maximum number of files per partition.
    member max_output_files : ::Int32, "MaxOutputFiles"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::OutputFormat, OutputFormat,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
    {Parquet, "PARQUET", ""},
    {Glueparquet, "GLUEPARQUET", ""},
    {Avro, "AVRO", ""},
    {Orc, "ORC", ""},
    {Xml, "XML", ""},
    {Tableauhyper, "TABLEAUHYPER", ""},
  )

  # Represents a set of options that define the structure of comma-separated
  # (CSV) job output.
  class OutputFormatOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Represents a set of options that define the structure of
    # comma-separated value (CSV) job output.
    member csv : AWS::DataBrew::CsvOutputOptions, "Csv"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::ParameterType, ParameterType,
    {Datetime, "Datetime", ""},
    {Number, "Number", ""},
    {String, "String", ""},
  )

  # Represents a set of options that define how DataBrew selects files for a
  # given Amazon S3 path in a dataset.
  class PathOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If provided, this structure defines a date range for matching Amazon
    # S3 objects based on their LastModifiedDate attribute in Amazon S3.
    member last_modified_date_condition : AWS::DataBrew::FilterExpression, "LastModifiedDateCondition"

    # If provided, this structure imposes a limit on a number of files that
    # should be selected.
    member files_limit : AWS::DataBrew::FilesLimit, "FilesLimit"

    # A structure that maps names of parameters used in the Amazon S3 path
    # of a dataset to their definitions.
    member parameters : ::Hash(::String, AWS::DataBrew::DatasetParameter), "Parameters"

    define_shape_methods
  end

  # Configuration for profile jobs. Configuration can be used to select
  # columns, do evaluations, and override default parameters of evaluations.
  # When configuration is undefined, the profile job will apply default
  # settings to all supported columns.
  class ProfileConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for inter-column evaluations. Configuration can be used
    # to select evaluations and override parameters of evaluations. When
    # configuration is undefined, the profile job will run all supported
    # inter-column evaluations.
    member dataset_statistics_configuration : AWS::DataBrew::StatisticsConfiguration, "DatasetStatisticsConfiguration"

    # List of column selectors. ProfileColumns can be used to select columns
    # from the dataset. When ProfileColumns is undefined, the profile job
    # will profile all supported columns.
    member profile_columns : ::Array(AWS::DataBrew::ColumnSelector), "ProfileColumns"

    # List of configurations for column evaluations.
    # ColumnStatisticsConfigurations are used to select evaluations and
    # override parameters of evaluations for particular columns. When
    # ColumnStatisticsConfigurations is undefined, the profile job will
    # profile all supported columns and run all supported evaluations.
    member column_statistics_configurations : ::Array(AWS::DataBrew::ColumnStatisticsConfiguration), "ColumnStatisticsConfigurations"

    # Configuration of entity detection for a profile job. When undefined,
    # entity detection is disabled.
    member entity_detector_configuration : AWS::DataBrew::EntityDetectorConfiguration, "EntityDetectorConfiguration"

    define_shape_methods
  end

  # Represents all of the attributes of a DataBrew project.
  class Project
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of a project.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of a recipe that will be developed during a project session.
    member recipe_name : ::String, "RecipeName", required: true

    # The ID of the Amazon Web Services account that owns the project.
    member account_id : ::String, "AccountId"

    # The date and time that the project was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the user who crated the project.
    member created_by : ::String, "CreatedBy"

    # The dataset that the project is to act upon.
    member dataset_name : ::String, "DatasetName"

    # The last modification date and time for the project.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the user who last modified the
    # project.
    member last_modified_by : ::String, "LastModifiedBy"

    # The Amazon Resource Name (ARN) for the project.
    member resource_arn : ::String, "ResourceArn"

    # The sample size and sampling type to apply to the data. If this
    # parameter isn't specified, then the sample consists of the first 500
    # rows from the dataset.
    member sample : AWS::DataBrew::Sample, "Sample"

    # Metadata tags that have been applied to the project.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the role that will be assumed for
    # this project.
    member role_arn : ::String, "RoleArn"

    # The Amazon Resource Name (ARN) of the user that opened the project for
    # use.
    member opened_by : ::String, "OpenedBy"

    # The date and time when the project was opened.
    member open_date : ::Time, "OpenDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class PublishRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the recipe to be published, for this version of the
    # recipe.
    member description : ::String, "Description"

    # **Required.**
    # The name of the recipe to be published.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class PublishRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recipe that you published.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Represents one or more actions to be performed on a DataBrew dataset.
  class Recipe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name for the recipe.
    member name : ::String, "Name", required: true

    # The Amazon Resource Name (ARN) of the user who created the recipe.
    member created_by : ::String, "CreatedBy"

    # The date and time that the recipe was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the user who last modified the
    # recipe.
    member last_modified_by : ::String, "LastModifiedBy"

    # The last modification date and time of the recipe.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The name of the project that the recipe is associated with.
    member project_name : ::String, "ProjectName"

    # The Amazon Resource Name (ARN) of the user who published the recipe.
    member published_by : ::String, "PublishedBy"

    # The date and time when the recipe was published.
    member published_date : ::Time, "PublishedDate", converter: AWS::JSON::EpochSecondsConverter

    # The description of the recipe.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) for the recipe.
    member resource_arn : ::String, "ResourceArn"

    # A list of steps that are defined by the recipe.
    member steps : ::Array(AWS::DataBrew::RecipeStep), "Steps"

    # Metadata tags that have been applied to the recipe.
    member tags : ::Hash(::String, ::String), "Tags"

    # The identifier for the version for the recipe. Must be one of the
    # following:
    #
    # - Numeric version (`X.Y`) - `X` and `Y` stand for major and minor
    #   version numbers. The maximum length of each is 6 digits, and neither
    #   can be negative values. Both `X` and `Y` are required, and "0.0"
    #   isn't a valid version.
    # - `LATEST_WORKING` - the most recent valid version being developed in
    #   a DataBrew project.
    # - `LATEST_PUBLISHED` - the most recent published version.
    member recipe_version : ::String, "RecipeVersion"

    define_shape_methods
  end

  # Represents a transformation and associated parameters that are used to
  # apply a change to a DataBrew dataset. For more information, see [Recipe
  # actions
  # reference](https://docs.aws.amazon.com/databrew/latest/dg/recipe-actions-reference.html).
  class RecipeAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a valid DataBrew transformation to be performed on the
    # data.
    member operation : ::String, "Operation", required: true

    # Contextual parameters for the transformation.
    member parameters : ::Hash(::String, ::String), "Parameters"

    define_shape_methods
  end

  # Represents the name and version of a DataBrew recipe.
  class RecipeReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the recipe.
    member name : ::String, "Name", required: true

    # The identifier for the version for the recipe.
    member recipe_version : ::String, "RecipeVersion"

    define_shape_methods
  end

  # Represents a single step from a DataBrew recipe to be performed.
  class RecipeStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The particular action to be performed in the recipe step.
    member action : AWS::DataBrew::RecipeAction, "Action", required: true

    # One or more conditions that must be met for the recipe step to
    # succeed.
    #
    # **Note:**
    #
    # All of the conditions in the array must be met. In other words, all of
    # the conditions must be combined using a logical AND operation.
    member condition_expressions : ::Array(AWS::DataBrew::ConditionExpression), "ConditionExpressions"

    define_shape_methods
  end

  # Represents any errors encountered when attempting to delete multiple
  # recipe versions.
  class RecipeVersionErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HTTP status code for the error.
    member error_code : ::String, "ErrorCode"

    # The text of the error message.
    member error_message : ::String, "ErrorMessage"

    # The identifier for the recipe version associated with this error.
    member recipe_version : ::String, "RecipeVersion"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more resources can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Represents a single data quality requirement that should be validated in
  # the scope of this dataset.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the rule.
    member name : ::String, "Name", required: true

    # **Required.**
    # The expression which includes column references, condition names
    # followed by variable references, possibly grouped and combined with
    # other conditions. For example, `(:col1 starts_with :prefix1 or :col1
    # starts_with :prefix2) and (:col1 ends_with :suffix1 or :col1 ends_with
    # :suffix2)`. Column and value references are substitution variables
    # that should start with the ':' symbol. Depending on the context,
    # substitution variables' values can be either an actual value or a
    # column name. These values are defined in the SubstitutionMap. If a
    # CheckExpression starts with a column reference, then ColumnSelectors
    # in the rule should be null. If ColumnSelectors has been defined, then
    # there should be no column reference in the left side of a condition,
    # for example, `is_between :val1 and :val2`.
    #
    # For more information, see [Available
    # checks](https://docs.aws.amazon.com/databrew/latest/dg/profile.data-quality-available-checks.html)
    member check_expression : ::String, "CheckExpression", required: true

    # A value that specifies whether the rule is disabled. Once a rule is
    # disabled, a profile job will not validate it during a job run. Default
    # value is false.
    member disabled : ::Bool, "Disabled", default: false

    # The map of substitution variable names to their values used in a check
    # expression. Variable names should start with a ':' (colon). Variable
    # values can either be actual values or column names. To differentiate
    # between the two, column names should be enclosed in backticks, for
    # example, `":col1": "`Column A`".`
    member substitution_map : ::Hash(::String, ::String), "SubstitutionMap"

    # The threshold used with a non-aggregate check expression.
    # Non-aggregate check expressions will be applied to each row in a
    # specific column, and the threshold will be used to determine whether
    # the validation succeeds.
    member threshold : AWS::DataBrew::Threshold, "Threshold"

    # List of column selectors. Selectors can be used to select columns
    # using a name or regular expression from the dataset. Rule will be
    # applied to selected columns.
    member column_selectors : ::Array(AWS::DataBrew::ColumnSelector), "ColumnSelectors"

    define_shape_methods
  end

  # Contains metadata about the ruleset.
  class RulesetItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the ruleset.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of a resource (dataset) that the
    # ruleset is associated with.
    member target_arn : ::String, "TargetArn", required: true

    # The ID of the Amazon Web Services account that owns the ruleset.
    member account_id : ::String, "AccountId"

    # The Amazon Resource Name (ARN) of the user who created the ruleset.
    member created_by : ::String, "CreatedBy"

    # The date and time that the ruleset was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # The description of the ruleset.
    member description : ::String, "Description"

    # The Amazon Resource Name (ARN) of the user who last modified the
    # ruleset.
    member last_modified_by : ::String, "LastModifiedBy"

    # The modification date and time of the ruleset.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) for the ruleset.
    member resource_arn : ::String, "ResourceArn"

    # The number of rules that are defined in the ruleset.
    member rule_count : ::Int32, "RuleCount", default: 0

    # Metadata tags that have been applied to the ruleset.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Represents an Amazon S3 location (bucket name, bucket owner, and object
  # key) where DataBrew can read input data, or write output from a job.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket name.
    member bucket : ::String, "Bucket", required: true

    # The unique name of the object in the bucket.
    member key : ::String, "Key"

    # The Amazon Web Services account ID of the bucket owner.
    member bucket_owner : ::String, "BucketOwner"

    define_shape_methods
  end

  # Represents options that specify how and where DataBrew writes the Amazon
  # S3 output generated by recipe jobs.
  class S3TableOutputOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Represents an Amazon S3 location (bucket name and object key) where
    # DataBrew can write output from a job.
    member location : AWS::DataBrew::S3Location, "Location", required: true

    define_shape_methods
  end

  # Represents the sample size and sampling type for DataBrew to use for
  # interactive data analysis.
  class Sample
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The way in which DataBrew obtains rows from a dataset.
    member type_ : (AWS::DataBrew::SampleType | ::String), "Type", converter: AWS::DataBrew::Converters::SampleType, required: true

    # The number of rows in the sample.
    member size : ::Int32, "Size"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::SampleMode, SampleMode,
    {FullDataset, "FULL_DATASET", ""},
    {CustomRows, "CUSTOM_ROWS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::SampleType, SampleType,
    {FirstN, "FIRST_N", ""},
    {LastN, "LAST_N", ""},
    {Random, "RANDOM", ""},
  )

  # Represents one or more dates and times when a job is to run.
  class Schedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schedule.
    member name : ::String, "Name", required: true

    # The ID of the Amazon Web Services account that owns the schedule.
    member account_id : ::String, "AccountId"

    # The Amazon Resource Name (ARN) of the user who created the schedule.
    member created_by : ::String, "CreatedBy"

    # The date and time that the schedule was created.
    member create_date : ::Time, "CreateDate", converter: AWS::JSON::EpochSecondsConverter

    # A list of jobs to be run, according to the schedule.
    member job_names : ::Array(::String), "JobNames"

    # The Amazon Resource Name (ARN) of the user who last modified the
    # schedule.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time when the schedule was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the schedule.
    member resource_arn : ::String, "ResourceArn"

    # The dates and times when the job is to run. For more information, see
    # [Cron
    # expressions](https://docs.aws.amazon.com/databrew/latest/dg/jobs.cron.html)
    # in the *Glue DataBrew Developer Guide*.
    member cron_expression : ::String, "CronExpression"

    # Metadata tags that have been applied to the schedule.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class SendProjectSessionActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If true, the result of the recipe step will be returned, but not
    # applied.
    member preview : ::Bool, "Preview"

    # **Required.**
    # The name of the project to apply the action to.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    member recipe_step : AWS::DataBrew::RecipeStep, "RecipeStep"

    # The index from which to preview a step. This index is used to preview
    # the result of steps that have already been applied, so that the
    # resulting view frame is from earlier in the view frame stack.
    member step_index : ::Int32, "StepIndex"

    # A unique identifier for an interactive session that's currently open
    # and ready for work. The action will be performed on this session.
    member client_session_id : ::String, "ClientSessionId"

    member view_frame : AWS::DataBrew::ViewFrame, "ViewFrame"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " preview="
      @preview.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", recipe_step="
      @recipe_step.inspect(io)
      io << ", step_index="
      @step_index.inspect(io)
      io << ", client_session_id="
      io << "[REDACTED]"
      io << ", view_frame="
      @view_frame.inspect(io)
      io << ">"
    end
  end

  class SendProjectSessionActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project that was affected by the action.
    member name : ::String, "Name", required: true

    # A message indicating the result of performing the action.
    member result : ::String, "Result"

    # A unique identifier for the action that was performed.
    member action_id : ::Int32, "ActionId"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A service quota is exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::SessionStatus, SessionStatus,
    {Assigned, "ASSIGNED", ""},
    {Failed, "FAILED", ""},
    {Initializing, "INITIALIZING", ""},
    {Provisioning, "PROVISIONING", ""},
    {Ready, "READY", ""},
    {Recycling, "RECYCLING", ""},
    {Rotating, "ROTATING", ""},
    {Terminated, "TERMINATED", ""},
    {Terminating, "TERMINATING", ""},
    {Updating, "UPDATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::Source, Source,
    {S3, "S3", ""},
    {Datacatalog, "DATA-CATALOG", ""},
    {Database, "DATABASE", ""},
  )

  class StartJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the job to be run.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class StartJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A system-generated identifier for this particular job run.
    member run_id : ::String, "RunId", required: true

    define_shape_methods
  end

  class StartProjectSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the project to act upon.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # A value that, if true, enables you to take control of a session, even
    # if a different client is currently accessing the project.
    member assume_control : ::Bool, "AssumeControl"

    define_shape_methods
  end

  class StartProjectSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project to be acted upon.
    member name : ::String, "Name", required: true

    # A system-generated identifier for the session.
    member client_session_id : ::String, "ClientSessionId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", client_session_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Override of a particular evaluation for a profile job.
  class StatisticOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an evaluation
    member statistic : ::String, "Statistic", required: true

    # **Required.**
    # A map that includes overrides of an evaluation’s parameters.
    member parameters : ::Hash(::String, ::String), "Parameters", required: true

    define_shape_methods
  end

  # Configuration of evaluations for a profile job. This configuration can
  # be used to select evaluations and override the parameters of selected
  # evaluations.
  class StatisticsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of included evaluations. When the list is undefined, all
    # supported evaluations will be included.
    member included_statistics : ::Array(::String), "IncludedStatistics"

    # List of overrides for evaluations.
    member overrides : ::Array(AWS::DataBrew::StatisticOverride), "Overrides"

    define_shape_methods
  end

  class StopJobRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the job to be stopped.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The ID of the job run to be stopped.
    member run_id : ::String, "RunId", ignore_serialize: true, required: true, http: {location: :label, wire: "RunId"}

    define_shape_methods
  end

  class StopJobRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the job run that you stopped.
    member run_id : ::String, "RunId", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DataBrew resource to which tags should be added. The value for
    # this parameter is an Amazon Resource Name (ARN). For DataBrew, you can
    # tag a dataset, a job, a project, or a recipe.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # One or more tags to be assigned to the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The threshold used with a non-aggregate check expression. The
  # non-aggregate check expression will be applied to each row in a specific
  # column. Then the threshold will be used to determine whether the
  # validation succeeds.
  class Threshold
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of a threshold.
    member value : ::Float64, "Value", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # The type of a threshold. Used for comparison of an actual count of
    # rows that satisfy the rule to the threshold value.
    member type_ : (AWS::DataBrew::ThresholdType | ::String), "Type", converter: AWS::DataBrew::Converters::ThresholdType

    # Unit of threshold value. Can be either a COUNT or PERCENTAGE of the
    # full sample size used for validation.
    member unit : (AWS::DataBrew::ThresholdUnit | ::String), "Unit", converter: AWS::DataBrew::Converters::ThresholdUnit

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::ThresholdType, ThresholdType,
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
    {LessThanOrEqual, "LESS_THAN_OR_EQUAL", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {LessThan, "LESS_THAN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::ThresholdUnit, ThresholdUnit,
    {Count, "COUNT", ""},
    {Percentage, "PERCENTAGE", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A DataBrew resource from which you want to remove a tag or tags. The
    # value for this parameter is an Amazon Resource Name (ARN).
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tag keys (names) of one or more tags to be removed.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dataset to be updated.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The file format of a dataset that is created from an Amazon S3 file or
    # folder.
    member format : (AWS::DataBrew::InputFormat | ::String), "Format", converter: AWS::DataBrew::Converters::InputFormat

    member format_options : AWS::DataBrew::FormatOptions, "FormatOptions"

    # **Required.**
    member input : AWS::DataBrew::Input, "Input", required: true

    # A set of options that defines how DataBrew interprets an Amazon S3
    # path of the dataset.
    member path_options : AWS::DataBrew::PathOptions, "PathOptions"

    define_shape_methods
  end

  class UpdateDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dataset that you updated.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class UpdateProfileJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for profile jobs. Used to select columns, do
    # evaluations, and override default parameters of evaluations. When
    # configuration is null, the profile job will run with default settings.
    member configuration : AWS::DataBrew::ProfileConfiguration, "Configuration"

    # The Amazon Resource Name (ARN) of an encryption key that is used to
    # protect the job.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The encryption mode for the job, which can be one of the following:
    #
    # - `SSE-KMS` - Server-side encryption with keys managed by KMS.
    # - `SSE-S3` - Server-side encryption with keys managed by Amazon S3.
    member encryption_mode : (AWS::DataBrew::EncryptionMode | ::String), "EncryptionMode", converter: AWS::DataBrew::Converters::EncryptionMode

    # **Required.**
    # The name of the job to be updated.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # Enables or disables Amazon CloudWatch logging for the job. If logging
    # is enabled, CloudWatch writes one log stream for each job run.
    member log_subscription : (AWS::DataBrew::LogSubscription | ::String), "LogSubscription", converter: AWS::DataBrew::Converters::LogSubscription

    # The maximum number of compute nodes that DataBrew can use when the job
    # processes data.
    member max_capacity : ::Int32, "MaxCapacity"

    # The maximum number of times to retry the job after a job run fails.
    member max_retries : ::Int32, "MaxRetries"

    # **Required.**
    member output_location : AWS::DataBrew::S3Location, "OutputLocation", required: true

    # List of validation configurations that are applied to the profile job.
    member validation_configurations : ::Array(AWS::DataBrew::ValidationConfiguration), "ValidationConfigurations"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role to be assumed when DataBrew runs the job.
    member role_arn : ::String, "RoleArn", required: true

    # The job's timeout in minutes. A job that attempts to run longer than
    # this timeout period ends with a status of `TIMEOUT`.
    member timeout : ::Int32, "Timeout"

    # Sample configuration for Profile Jobs only. Determines the number of
    # rows on which the Profile job will be executed. If a JobSample value
    # is not provided for profile jobs, the default value will be used. The
    # default value is CUSTOM_ROWS for the mode parameter and 20000 for the
    # size parameter.
    member job_sample : AWS::DataBrew::JobSample, "JobSample"

    define_shape_methods
  end

  class UpdateProfileJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the job that was updated.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class UpdateProjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member sample : AWS::DataBrew::Sample, "Sample"

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role to be assumed for this
    # request.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The name of the project to be updated.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class UpdateProjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the project that you updated.
    member name : ::String, "Name", required: true

    # The date and time that the project was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateRecipeJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of an encryption key that is used to
    # protect the job.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The encryption mode for the job, which can be one of the following:
    #
    # - `SSE-KMS` - Server-side encryption with keys managed by KMS.
    # - `SSE-S3` - Server-side encryption with keys managed by Amazon S3.
    member encryption_mode : (AWS::DataBrew::EncryptionMode | ::String), "EncryptionMode", converter: AWS::DataBrew::Converters::EncryptionMode

    # **Required.**
    # The name of the job to update.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # Enables or disables Amazon CloudWatch logging for the job. If logging
    # is enabled, CloudWatch writes one log stream for each job run.
    member log_subscription : (AWS::DataBrew::LogSubscription | ::String), "LogSubscription", converter: AWS::DataBrew::Converters::LogSubscription

    # The maximum number of nodes that DataBrew can consume when the job
    # processes data.
    member max_capacity : ::Int32, "MaxCapacity"

    # The maximum number of times to retry the job after a job run fails.
    member max_retries : ::Int32, "MaxRetries"

    # One or more artifacts that represent the output from running the job.
    member outputs : ::Array(AWS::DataBrew::Output), "Outputs"

    # One or more artifacts that represent the Glue Data Catalog output from
    # running the job.
    member data_catalog_outputs : ::Array(AWS::DataBrew::DataCatalogOutput), "DataCatalogOutputs"

    # Represents a list of JDBC database output objects which defines the
    # output destination for a DataBrew recipe job to write into.
    member database_outputs : ::Array(AWS::DataBrew::DatabaseOutput), "DatabaseOutputs"

    # **Required.**
    # The Amazon Resource Name (ARN) of the Identity and Access Management
    # (IAM) role to be assumed when DataBrew runs the job.
    member role_arn : ::String, "RoleArn", required: true

    # The job's timeout in minutes. A job that attempts to run longer than
    # this timeout period ends with a status of `TIMEOUT`.
    member timeout : ::Int32, "Timeout"

    define_shape_methods
  end

  class UpdateRecipeJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the job that you updated.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class UpdateRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A description of the recipe.
    member description : ::String, "Description"

    # **Required.**
    # The name of the recipe to be updated.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # One or more steps to be performed by the recipe. Each step consists of
    # an action, and the conditions under which the action should succeed.
    member steps : ::Array(AWS::DataBrew::RecipeStep), "Steps"

    define_shape_methods
  end

  class UpdateRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the recipe that was updated.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class UpdateRulesetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the ruleset to be updated.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # The description of the ruleset.
    member description : ::String, "Description"

    # **Required.**
    # A list of rules that are defined with the ruleset. A rule includes one
    # or more checks to be validated on a DataBrew dataset.
    member rules : ::Array(AWS::DataBrew::Rule), "Rules", required: true

    define_shape_methods
  end

  class UpdateRulesetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the updated ruleset.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class UpdateScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name or names of one or more jobs to be run for this schedule.
    member job_names : ::Array(::String), "JobNames"

    # **Required.**
    # The date or dates and time or times when the jobs are to be run. For
    # more information, see [Cron
    # expressions](https://docs.aws.amazon.com/databrew/latest/dg/jobs.cron.html)
    # in the *Glue DataBrew Developer Guide*.
    member cron_expression : ::String, "CronExpression", required: true

    # **Required.**
    # The name of the schedule to update.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  class UpdateScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schedule that was updated.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Configuration for data quality validation. Used to select the Rulesets
  # and Validation Mode to be used in the profile job. When
  # ValidationConfiguration is null, the profile job will run without data
  # quality validation.
  class ValidationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the ruleset to be validated in the
    # profile job. The TargetArn of the selected ruleset should be the same
    # as the Amazon Resource Name (ARN) of the dataset that is associated
    # with the profile job.
    member ruleset_arn : ::String, "RulesetArn", required: true

    # Mode of data quality validation. Default mode is “CHECK_ALL” which
    # verifies all rules defined in the selected ruleset.
    member validation_mode : (AWS::DataBrew::ValidationMode | ::String), "ValidationMode", converter: AWS::DataBrew::Converters::ValidationMode

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input parameters for this request failed validation.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DataBrew::ValidationMode, ValidationMode,
    {CheckAll, "CHECK_ALL", ""},
  )

  # Represents the data being transformed during an action.
  class ViewFrame
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The starting index for the range of columns to return in the view
    # frame.
    member start_column_index : ::Int32, "StartColumnIndex", required: true

    # The number of columns to include in the view frame, beginning with the
    # `StartColumnIndex` value and ignoring any columns in the
    # `HiddenColumns` list.
    member column_range : ::Int32, "ColumnRange"

    # A list of columns to hide in the view frame.
    member hidden_columns : ::Array(::String), "HiddenColumns"

    # The starting index for the range of rows to return in the view frame.
    member start_row_index : ::Int32, "StartRowIndex"

    # The number of rows to include in the view frame, beginning with the
    # `StartRowIndex` value.
    member row_range : ::Int32, "RowRange"

    # Controls if analytics computation is enabled or disabled. Enabled by
    # default.
    member analytics : (AWS::DataBrew::AnalyticsMode | ::String), "Analytics", converter: AWS::DataBrew::Converters::AnalyticsMode

    define_shape_methods
  end
end
