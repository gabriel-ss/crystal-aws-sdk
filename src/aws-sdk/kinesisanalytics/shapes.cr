require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KinesisAnalytics
  class AddApplicationCloudWatchLoggingOptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Kinesis Analytics application name.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The version ID of the Kinesis Analytics application.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # Provides the CloudWatch log stream Amazon Resource Name (ARN) and the
    # IAM role ARN. Note: To write application messages to CloudWatch, the
    # IAM role that is used must have the `PutLogEvents` policy action
    # enabled.
    member cloud_watch_logging_option : AWS::KinesisAnalytics::CloudWatchLoggingOption, "CloudWatchLoggingOption", required: true

    define_shape_methods
  end

  class AddApplicationCloudWatchLoggingOptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AddApplicationInputProcessingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the application to which you want to add the input processing
    # configuration.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Version of the application to which you want to add the input
    # processing configuration. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get the current application version. If the version
    # specified is not the current version, the
    # `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The ID of the input configuration to add the input processing
    # configuration to. You can get a list of the input IDs for an
    # application using the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation.
    member input_id : ::String, "InputId", required: true

    # **Required.**
    # The
    # [InputProcessingConfiguration](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputProcessingConfiguration.html)
    # to add to the application.
    member input_processing_configuration : AWS::KinesisAnalytics::InputProcessingConfiguration, "InputProcessingConfiguration", required: true

    define_shape_methods
  end

  class AddApplicationInputProcessingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AddApplicationInputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of your existing Amazon Kinesis Analytics application to which
    # you want to add the streaming source.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Current version of your Amazon Kinesis Analytics application. You can
    # use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to find the current application version.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The
    # [Input](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_Input.html)
    # to add.
    member input : AWS::KinesisAnalytics::Input, "Input", required: true

    define_shape_methods
  end

  class AddApplicationInputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AddApplicationOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the application to which you want to add the output
    # configuration.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Version of the application to which you want to add the output
    # configuration. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get the current application version. If the version
    # specified is not the current version, the
    # `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # An array of objects, each describing one output configuration. In the
    # output configuration, you specify the name of an in-application
    # stream, a destination (that is, an Amazon Kinesis stream, an Amazon
    # Kinesis Firehose delivery stream, or an AWS Lambda function), and
    # record the formation to use when writing to the destination.
    member output : AWS::KinesisAnalytics::Output, "Output", required: true

    define_shape_methods
  end

  class AddApplicationOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AddApplicationReferenceDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Version of the application for which you are adding the reference data
    # source. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get the current application version. If the version
    # specified is not the current version, the
    # `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The reference data source can be an object in your Amazon S3 bucket.
    # Amazon Kinesis Analytics reads the object and copies the data into the
    # in-application table that is created. You provide an S3 bucket, object
    # key name, and the resulting in-application table that is created. You
    # must also provide an IAM role with the necessary permissions that
    # Amazon Kinesis Analytics can assume to read the object from your S3
    # bucket on your behalf.
    member reference_data_source : AWS::KinesisAnalytics::ReferenceDataSource, "ReferenceDataSource", required: true

    define_shape_methods
  end

  class AddApplicationReferenceDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # **Note:**
  #
  # This documentation is for version 1 of the Amazon Kinesis Data Analytics
  # API, which only supports SQL applications. Version 2 of the API supports
  # SQL and Java applications. For more information about version 2, see
  # [Amazon Kinesis Data Analytics API V2
  # Documentation](/kinesisanalytics/latest/apiv2/Welcome.html).
  #
  # Provides a description of the application, including the application
  # Amazon Resource Name (ARN), status, latest version, and input and output
  # configuration.
  class ApplicationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # ARN of the application.
    member application_arn : ::String, "ApplicationARN", required: true

    # **Required.**
    # Status of the application.
    member application_status : (AWS::KinesisAnalytics::ApplicationStatus | ::String), "ApplicationStatus", converter: AWS::KinesisAnalytics::Converters::ApplicationStatus, required: true

    # **Required.**
    # Provides the current application version.
    member application_version_id : ::Int64, "ApplicationVersionId", required: true

    # Description of the application.
    member application_description : ::String, "ApplicationDescription"

    # Time stamp when the application version was created.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Time stamp when the application was last updated.
    member last_update_timestamp : ::Time, "LastUpdateTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Describes the application input configuration. For more information,
    # see [Configuring Application
    # Input](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-input.html).
    member input_descriptions : ::Array(AWS::KinesisAnalytics::InputDescription), "InputDescriptions"

    # Describes the application output configuration. For more information,
    # see [Configuring Application
    # Output](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-output.html).
    member output_descriptions : ::Array(AWS::KinesisAnalytics::OutputDescription), "OutputDescriptions"

    # Describes reference data sources configured for the application.
    #
    # For more information, see [Configuring Application
    # Input](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-input.html).
    member reference_data_source_descriptions : ::Array(AWS::KinesisAnalytics::ReferenceDataSourceDescription), "ReferenceDataSourceDescriptions"

    # Describes the CloudWatch log streams that are configured to receive
    # application messages. For more information about using CloudWatch log
    # streams with Amazon Kinesis Analytics applications, see [Working with
    # Amazon CloudWatch
    # Logs](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/cloudwatch-logs.html).
    member cloud_watch_logging_option_descriptions : ::Array(AWS::KinesisAnalytics::CloudWatchLoggingOptionDescription), "CloudWatchLoggingOptionDescriptions"

    # Returns the application code that you provided to perform data
    # analysis on any of the in-application streams in your application.
    member application_code : ::String, "ApplicationCode"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalytics::ApplicationStatus, ApplicationStatus,
    {Deleting, "DELETING", ""},
    {Starting, "STARTING", ""},
    {Stopping, "STOPPING", ""},
    {Ready, "READY", ""},
    {Running, "RUNNING", ""},
    {Updating, "UPDATING", ""},
  )

  # **Note:**
  #
  # This documentation is for version 1 of the Amazon Kinesis Data Analytics
  # API, which only supports SQL applications. Version 2 of the API supports
  # SQL and Java applications. For more information about version 2, see
  # [Amazon Kinesis Data Analytics API V2
  # Documentation](/kinesisanalytics/latest/apiv2/Welcome.html).
  #
  # Provides application summary information, including the application
  # Amazon Resource Name (ARN), name, and status.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # ARN of the application.
    member application_arn : ::String, "ApplicationARN", required: true

    # **Required.**
    # Status of the application.
    member application_status : (AWS::KinesisAnalytics::ApplicationStatus | ::String), "ApplicationStatus", converter: AWS::KinesisAnalytics::Converters::ApplicationStatus, required: true

    define_shape_methods
  end

  # Describes updates to apply to an existing Amazon Kinesis Analytics
  # application.
  class ApplicationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes application input configuration updates.
    member input_updates : ::Array(AWS::KinesisAnalytics::InputUpdate), "InputUpdates"

    # Describes application code updates.
    member application_code_update : ::String, "ApplicationCodeUpdate"

    # Describes application output configuration updates.
    member output_updates : ::Array(AWS::KinesisAnalytics::OutputUpdate), "OutputUpdates"

    # Describes application reference data source updates.
    member reference_data_source_updates : ::Array(AWS::KinesisAnalytics::ReferenceDataSourceUpdate), "ReferenceDataSourceUpdates"

    # Describes application CloudWatch logging option updates.
    member cloud_watch_logging_option_updates : ::Array(AWS::KinesisAnalytics::CloudWatchLoggingOptionUpdate), "CloudWatchLoggingOptionUpdates"

    define_shape_methods
  end

  # Provides additional mapping information when the record format uses
  # delimiters, such as CSV. For example, the following sample records use
  # CSV format, where the records use the *'\n'* as the row delimiter and a
  # comma (",") as the column delimiter:
  #
  # `"name1", "address1"`
  #
  # `"name2", "address2"`
  class CSVMappingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Row delimiter. For example, in a CSV format, *'\n'* is the typical row
    # delimiter.
    member record_row_delimiter : ::String, "RecordRowDelimiter", required: true

    # **Required.**
    # Column delimiter. For example, in a CSV format, a comma (",") is the
    # typical column delimiter.
    member record_column_delimiter : ::String, "RecordColumnDelimiter", required: true

    define_shape_methods
  end

  # Provides a description of CloudWatch logging options, including the log
  # stream Amazon Resource Name (ARN) and the role ARN.
  class CloudWatchLoggingOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the CloudWatch log to receive application messages.
    member log_stream_arn : ::String, "LogStreamARN", required: true

    # **Required.**
    # IAM ARN of the role to use to send application messages. Note: To
    # write application messages to CloudWatch, the IAM role that is used
    # must have the `PutLogEvents` policy action enabled.
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  # Description of the CloudWatch logging option.
  class CloudWatchLoggingOptionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the CloudWatch log to receive application messages.
    member log_stream_arn : ::String, "LogStreamARN", required: true

    # **Required.**
    # IAM ARN of the role to use to send application messages. Note: To
    # write application messages to CloudWatch, the IAM role used must have
    # the `PutLogEvents` policy action enabled.
    member role_arn : ::String, "RoleARN", required: true

    # ID of the CloudWatch logging option description.
    member cloud_watch_logging_option_id : ::String, "CloudWatchLoggingOptionId"

    define_shape_methods
  end

  # Describes CloudWatch logging option updates.
  class CloudWatchLoggingOptionUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the CloudWatch logging option to update
    member cloud_watch_logging_option_id : ::String, "CloudWatchLoggingOptionId", required: true

    # ARN of the CloudWatch log to receive application messages.
    member log_stream_arn_update : ::String, "LogStreamARNUpdate"

    # IAM ARN of the role to use to send application messages. Note: To
    # write application messages to CloudWatch, the IAM role used must have
    # the `PutLogEvents` policy action enabled.
    member role_arn_update : ::String, "RoleARNUpdate"

    define_shape_methods
  end

  struct CodeValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Test
    member message : ::String, "message"

    define_shape_methods
  end

  # User-provided application code (query) is invalid. This can be a simple
  # syntax error.
  class CodeValidationException < ServiceError
    json_error CodeValidationExceptionPayload, message: message, message_key: "message"
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Exception thrown as a result of concurrent modification to an
  # application. For example, two individuals attempting to edit the same
  # application at the same time.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  # TBD
  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of your Amazon Kinesis Analytics application (for example,
    # `sample-app`).
    member application_name : ::String, "ApplicationName", required: true

    # Summary description of the application.
    member application_description : ::String, "ApplicationDescription"

    # Use this parameter to configure the application input.
    #
    # You can configure your application to receive input from a single
    # streaming source. In this configuration, you map this streaming source
    # to an in-application stream that is created. Your application code can
    # then query the in-application stream like a table (you can think of it
    # as a constantly updating table).
    #
    # For the streaming source, you provide its Amazon Resource Name (ARN)
    # and format of data on the stream (for example, JSON, CSV, etc.). You
    # also must provide an IAM role that Amazon Kinesis Analytics can assume
    # to read this stream on your behalf.
    #
    # To create the in-application stream, you need to specify a schema to
    # transform your data into a schematized version used in SQL. In the
    # schema, you provide the necessary mapping of the data elements in the
    # streaming source to record columns in the in-app stream.
    member inputs : ::Array(AWS::KinesisAnalytics::Input), "Inputs"

    # You can configure application output to write data from any of the
    # in-application streams to up to three destinations.
    #
    # These destinations can be Amazon Kinesis streams, Amazon Kinesis
    # Firehose delivery streams, AWS Lambda destinations, or any combination
    # of the three.
    #
    # In the configuration, you specify the in-application stream name, the
    # destination stream or Lambda function Amazon Resource Name (ARN), and
    # the format to use when writing data. You must also provide an IAM role
    # that Amazon Kinesis Analytics can assume to write to the destination
    # stream or Lambda function on your behalf.
    #
    # In the output configuration, you also provide the output stream or
    # Lambda function ARN. For stream destinations, you provide the format
    # of data in the stream (for example, JSON, CSV). You also must provide
    # an IAM role that Amazon Kinesis Analytics can assume to write to the
    # stream or Lambda function on your behalf.
    member outputs : ::Array(AWS::KinesisAnalytics::Output), "Outputs"

    # Use this parameter to configure a CloudWatch log stream to monitor
    # application configuration errors. For more information, see [Working
    # with Amazon CloudWatch
    # Logs](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/cloudwatch-logs.html).
    member cloud_watch_logging_options : ::Array(AWS::KinesisAnalytics::CloudWatchLoggingOption), "CloudWatchLoggingOptions"

    # One or more SQL statements that read input data, transform it, and
    # generate output. For example, you can write a SQL statement that reads
    # data from one in-application stream, generates a running average of
    # the number of advertisement clicks by vendor, and insert resulting
    # rows in another in-application stream using pumps. For more
    # information about the typical pattern, see [Application
    # Code](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-app-code.html).
    #
    # You can provide such series of SQL statements, where output of one
    # statement can be used as the input for the next statement. You store
    # intermediate results by creating in-application streams and pumps.
    #
    # Note that the application code must create the streams with names
    # specified in the `Outputs`. For example, if your `Outputs` defines
    # output streams named `ExampleOutputStream1` and
    # `ExampleOutputStream2`, then your application code must create these
    # streams.
    member application_code : ::String, "ApplicationCode"

    # A list of one or more tags to assign to the application. A tag is a
    # key-value pair that identifies an application. Note that the maximum
    # number of application tags includes system tags. The maximum number of
    # user-defined application tags is 50. For more information, see [Using
    # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-tagging.html).
    member tags : ::Array(AWS::KinesisAnalytics::Tag), "Tags"

    define_shape_methods
  end

  # TBD
  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # In response to your `CreateApplication` request, Amazon Kinesis
    # Analytics returns a response with a summary of the application it
    # created, including the application Amazon Resource Name (ARN), name,
    # and status.
    member application_summary : AWS::KinesisAnalytics::ApplicationSummary, "ApplicationSummary", required: true

    define_shape_methods
  end

  class DeleteApplicationCloudWatchLoggingOptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Kinesis Analytics application name.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The version ID of the Kinesis Analytics application.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The `CloudWatchLoggingOptionId` of the CloudWatch logging option to
    # delete. You can get the `CloudWatchLoggingOptionId` by using the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation.
    member cloud_watch_logging_option_id : ::String, "CloudWatchLoggingOptionId", required: true

    define_shape_methods
  end

  class DeleteApplicationCloudWatchLoggingOptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationInputProcessingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Kinesis Analytics application name.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The version ID of the Kinesis Analytics application.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The ID of the input configuration from which to delete the input
    # processing configuration. You can get a list of the input IDs for an
    # application by using the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation.
    member input_id : ::String, "InputId", required: true

    define_shape_methods
  end

  class DeleteApplicationInputProcessingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationOutputRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Kinesis Analytics application name.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Amazon Kinesis Analytics application version. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get the current application version. If the version
    # specified is not the current version, the
    # `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # The ID of the configuration to delete. Each output configuration that
    # is added to the application, either when the application is created or
    # later using the
    # [AddApplicationOutput](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_AddApplicationOutput.html)
    # operation, has a unique ID. You need to provide the ID to uniquely
    # identify the output configuration that you want to delete from the
    # application configuration. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get the specific `OutputId`.
    member output_id : ::String, "OutputId", required: true

    define_shape_methods
  end

  class DeleteApplicationOutputResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationReferenceDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of an existing application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Version of the application. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get the current application version. If the version
    # specified is not the current version, the
    # `ConcurrentModificationException` is returned.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # ID of the reference data source. When you add a reference data source
    # to your application using the
    # [AddApplicationReferenceDataSource](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_AddApplicationReferenceDataSource.html),
    # Amazon Kinesis Analytics assigns an ID. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get the reference ID.
    member reference_id : ::String, "ReferenceId", required: true

    define_shape_methods
  end

  class DeleteApplicationReferenceDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the Amazon Kinesis Analytics application to delete.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # You can use the `DescribeApplication` operation to get this value.
    member create_timestamp : ::Time, "CreateTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the application.
    member application_name : ::String, "ApplicationName", required: true

    define_shape_methods
  end

  class DescribeApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides a description of the application, such as the application
    # Amazon Resource Name (ARN), status, latest version, and input and
    # output configuration details.
    member application_detail : AWS::KinesisAnalytics::ApplicationDetail, "ApplicationDetail", required: true

    define_shape_methods
  end

  # Describes the data format when records are written to the destination.
  # For more information, see [Configuring Application
  # Output](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-output.html).
  class DestinationSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the format of the records on the output stream.
    member record_format_type : (AWS::KinesisAnalytics::RecordFormatType | ::String), "RecordFormatType", converter: AWS::KinesisAnalytics::Converters::RecordFormatType, required: true

    define_shape_methods
  end

  class DiscoverInputSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the streaming source.
    member resource_arn : ::String, "ResourceARN"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream on your behalf.
    member role_arn : ::String, "RoleARN"

    # Point at which you want Amazon Kinesis Analytics to start reading
    # records from the specified streaming source discovery purposes.
    member input_starting_position_configuration : AWS::KinesisAnalytics::InputStartingPositionConfiguration, "InputStartingPositionConfiguration"

    # Specify this parameter to discover a schema from data in an Amazon S3
    # object.
    member s3_configuration : AWS::KinesisAnalytics::S3Configuration, "S3Configuration"

    # The
    # [InputProcessingConfiguration](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputProcessingConfiguration.html)
    # to use to preprocess the records before discovering the schema of the
    # records.
    member input_processing_configuration : AWS::KinesisAnalytics::InputProcessingConfiguration, "InputProcessingConfiguration"

    define_shape_methods
  end

  class DiscoverInputSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Schema inferred from the streaming source. It identifies the format of
    # the data in the streaming source and how each data element maps to
    # corresponding columns in the in-application stream that you can
    # create.
    member input_schema : AWS::KinesisAnalytics::SourceSchema, "InputSchema"

    # An array of elements, where each element corresponds to a row in a
    # stream record (a stream record can have more than one row).
    member parsed_input_records : ::Array(::Array(::String)), "ParsedInputRecords"

    # Stream data that was modified by the processor specified in the
    # `InputProcessingConfiguration` parameter.
    member processed_input_records : ::Array(::String), "ProcessedInputRecords"

    # Raw stream data that was sampled to infer the schema.
    member raw_input_records : ::Array(::String), "RawInputRecords"

    define_shape_methods
  end

  # When you configure the application input, you specify the streaming
  # source, the in-application stream name that is created, and the mapping
  # between the two. For more information, see [Configuring Application
  # Input](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-input.html).
  class Input
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name prefix to use when creating an in-application stream. Suppose
    # that you specify a prefix "MyInApplicationStream." Amazon Kinesis
    # Analytics then creates one or more (as per the `InputParallelism`
    # count you specified) in-application streams with names
    # "MyInApplicationStream_001," "MyInApplicationStream_002," and so on.
    member name_prefix : ::String, "NamePrefix", required: true

    # **Required.**
    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns in the in-application
    # stream that is being created.
    #
    # Also used to describe the format of the reference data source.
    member input_schema : AWS::KinesisAnalytics::SourceSchema, "InputSchema", required: true

    # The
    # [InputProcessingConfiguration](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputProcessingConfiguration.html)
    # for the input. An input processor transforms records as they are
    # received from the stream, before the application's SQL code executes.
    # Currently, the only input processing configuration available is
    # [InputLambdaProcessor](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputLambdaProcessor.html).
    member input_processing_configuration : AWS::KinesisAnalytics::InputProcessingConfiguration, "InputProcessingConfiguration"

    # If the streaming source is an Amazon Kinesis stream, identifies the
    # stream's Amazon Resource Name (ARN) and an IAM role that enables
    # Amazon Kinesis Analytics to access the stream on your behalf.
    #
    # Note: Either `KinesisStreamsInput` or `KinesisFirehoseInput` is
    # required.
    member kinesis_streams_input : AWS::KinesisAnalytics::KinesisStreamsInput, "KinesisStreamsInput"

    # If the streaming source is an Amazon Kinesis Firehose delivery stream,
    # identifies the delivery stream's ARN and an IAM role that enables
    # Amazon Kinesis Analytics to access the stream on your behalf.
    #
    # Note: Either `KinesisStreamsInput` or `KinesisFirehoseInput` is
    # required.
    member kinesis_firehose_input : AWS::KinesisAnalytics::KinesisFirehoseInput, "KinesisFirehoseInput"

    # Describes the number of in-application streams to create.
    #
    # Data from your source is routed to these in-application input streams.
    #
    # (see [Configuring Application
    # Input](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-input.html).
    member input_parallelism : AWS::KinesisAnalytics::InputParallelism, "InputParallelism"

    define_shape_methods
  end

  # When you start your application, you provide this configuration, which
  # identifies the input source and the point in the input source at which
  # you want the application to start processing records.
  class InputConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Input source ID. You can get this ID by calling the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation.
    member id : ::String, "Id", required: true

    # **Required.**
    # Point at which you want the application to start processing records
    # from the streaming source.
    member input_starting_position_configuration : AWS::KinesisAnalytics::InputStartingPositionConfiguration, "InputStartingPositionConfiguration", required: true

    define_shape_methods
  end

  # Describes the application input configuration. For more information, see
  # [Configuring Application
  # Input](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-input.html).
  class InputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Input ID associated with the application input. This is the ID that
    # Amazon Kinesis Analytics assigns to each input configuration you add
    # to your application.
    member input_id : ::String, "InputId"

    # In-application name prefix.
    member name_prefix : ::String, "NamePrefix"

    # Returns the in-application stream names that are mapped to the stream
    # source.
    member in_app_stream_names : ::Array(::String), "InAppStreamNames"

    # The description of the preprocessor that executes on records in this
    # input before the application's code is run.
    member input_processing_configuration_description : AWS::KinesisAnalytics::InputProcessingConfigurationDescription, "InputProcessingConfigurationDescription"

    # If an Amazon Kinesis stream is configured as streaming source,
    # provides Amazon Kinesis stream's Amazon Resource Name (ARN) and an IAM
    # role that enables Amazon Kinesis Analytics to access the stream on
    # your behalf.
    member kinesis_streams_input_description : AWS::KinesisAnalytics::KinesisStreamsInputDescription, "KinesisStreamsInputDescription"

    # If an Amazon Kinesis Firehose delivery stream is configured as a
    # streaming source, provides the delivery stream's ARN and an IAM role
    # that enables Amazon Kinesis Analytics to access the stream on your
    # behalf.
    member kinesis_firehose_input_description : AWS::KinesisAnalytics::KinesisFirehoseInputDescription, "KinesisFirehoseInputDescription"

    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns in the in-application
    # stream that is being created.
    member input_schema : AWS::KinesisAnalytics::SourceSchema, "InputSchema"

    # Describes the configured parallelism (number of in-application streams
    # mapped to the streaming source).
    member input_parallelism : AWS::KinesisAnalytics::InputParallelism, "InputParallelism"

    # Point at which the application is configured to read from the input
    # stream.
    member input_starting_position_configuration : AWS::KinesisAnalytics::InputStartingPositionConfiguration, "InputStartingPositionConfiguration"

    define_shape_methods
  end

  # An object that contains the Amazon Resource Name (ARN) of the [AWS
  # Lambda](https://docs.aws.amazon.com/lambda/) function that is used to
  # preprocess records in the stream, and the ARN of the IAM role that is
  # used to access the AWS Lambda function.
  class InputLambdaProcessor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the [AWS Lambda](https://docs.aws.amazon.com/lambda/)
    # function that operates on records in the stream.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: AWS
    # Lambda](/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The ARN of the IAM role that is used to access the AWS Lambda
    # function.
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  # An object that contains the Amazon Resource Name (ARN) of the [AWS
  # Lambda](https://docs.aws.amazon.com/lambda/) function that is used to
  # preprocess records in the stream, and the ARN of the IAM role that is
  # used to access the AWS Lambda expression.
  class InputLambdaProcessorDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the [AWS Lambda](https://docs.aws.amazon.com/lambda/)
    # function that is used to preprocess the records in the stream.
    member resource_arn : ::String, "ResourceARN"

    # The ARN of the IAM role that is used to access the AWS Lambda
    # function.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # Represents an update to the
  # [InputLambdaProcessor](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputLambdaProcessor.html)
  # that is used to preprocess the records in the stream.
  class InputLambdaProcessorUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the new [AWS
    # Lambda](https://docs.aws.amazon.com/lambda/) function that is used to
    # preprocess the records in the stream.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: AWS
    # Lambda](/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn_update : ::String, "ResourceARNUpdate"

    # The ARN of the new IAM role that is used to access the AWS Lambda
    # function.
    member role_arn_update : ::String, "RoleARNUpdate"

    define_shape_methods
  end

  # Describes the number of in-application streams to create for a given
  # streaming source. For information about parallelism, see [Configuring
  # Application
  # Input](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-input.html).
  class InputParallelism
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number of in-application streams to create. For more information, see
    # [Limits](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/limits.html).
    member count : ::Int32, "Count"

    define_shape_methods
  end

  # Provides updates to the parallelism count.
  class InputParallelismUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number of in-application streams to create for the specified streaming
    # source.
    member count_update : ::Int32, "CountUpdate"

    define_shape_methods
  end

  # Provides a description of a processor that is used to preprocess the
  # records in the stream before being processed by your application code.
  # Currently, the only input processor available is [AWS
  # Lambda](https://docs.aws.amazon.com/lambda/).
  class InputProcessingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The
    # [InputLambdaProcessor](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputLambdaProcessor.html)
    # that is used to preprocess the records in the stream before being
    # processed by your application code.
    member input_lambda_processor : AWS::KinesisAnalytics::InputLambdaProcessor, "InputLambdaProcessor", required: true

    define_shape_methods
  end

  # Provides configuration information about an input processor. Currently,
  # the only input processor available is [AWS
  # Lambda](https://docs.aws.amazon.com/lambda/).
  class InputProcessingConfigurationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides configuration information about the associated
    # [InputLambdaProcessorDescription](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputLambdaProcessorDescription.html).
    member input_lambda_processor_description : AWS::KinesisAnalytics::InputLambdaProcessorDescription, "InputLambdaProcessorDescription"

    define_shape_methods
  end

  # Describes updates to an
  # [InputProcessingConfiguration](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputProcessingConfiguration.html).
  class InputProcessingConfigurationUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides update information for an
    # [InputLambdaProcessor](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_InputLambdaProcessor.html).
    member input_lambda_processor_update : AWS::KinesisAnalytics::InputLambdaProcessorUpdate, "InputLambdaProcessorUpdate", required: true

    define_shape_methods
  end

  # Describes updates for the application's input schema.
  class InputSchemaUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the format of the records on the streaming source.
    member record_format_update : AWS::KinesisAnalytics::RecordFormat, "RecordFormatUpdate"

    # Specifies the encoding of the records in the streaming source. For
    # example, UTF-8.
    member record_encoding_update : ::String, "RecordEncodingUpdate"

    # A list of `RecordColumn` objects. Each object describes the mapping of
    # the streaming source element to the corresponding column in the
    # in-application stream.
    member record_column_updates : ::Array(AWS::KinesisAnalytics::RecordColumn), "RecordColumnUpdates"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalytics::InputStartingPosition, InputStartingPosition,
    {Now, "NOW", ""},
    {TrimHorizon, "TRIM_HORIZON", ""},
    {LastStoppedPoint, "LAST_STOPPED_POINT", ""},
  )

  # Describes the point at which the application reads from the streaming
  # source.
  class InputStartingPositionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The starting position on the stream.
    #
    # - `NOW` - Start reading just after the most recent record in the
    #   stream, start at the request time stamp that the customer issued.
    # - `TRIM_HORIZON` - Start reading at the last untrimmed record in the
    #   stream, which is the oldest record available in the stream. This
    #   option is not available for an Amazon Kinesis Firehose delivery
    #   stream.
    # - `LAST_STOPPED_POINT` - Resume reading from where the application
    #   last stopped reading.
    member input_starting_position : (AWS::KinesisAnalytics::InputStartingPosition | ::String), "InputStartingPosition", converter: AWS::KinesisAnalytics::Converters::InputStartingPosition

    define_shape_methods
  end

  # Describes updates to a specific input configuration (identified by the
  # `InputId` of an application).
  class InputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Input ID of the application input to be updated.
    member input_id : ::String, "InputId", required: true

    # Name prefix for in-application streams that Amazon Kinesis Analytics
    # creates for the specific streaming source.
    member name_prefix_update : ::String, "NamePrefixUpdate"

    # Describes updates for an input processing configuration.
    member input_processing_configuration_update : AWS::KinesisAnalytics::InputProcessingConfigurationUpdate, "InputProcessingConfigurationUpdate"

    # If an Amazon Kinesis stream is the streaming source to be updated,
    # provides an updated stream Amazon Resource Name (ARN) and IAM role
    # ARN.
    member kinesis_streams_input_update : AWS::KinesisAnalytics::KinesisStreamsInputUpdate, "KinesisStreamsInputUpdate"

    # If an Amazon Kinesis Firehose delivery stream is the streaming source
    # to be updated, provides an updated stream ARN and IAM role ARN.
    member kinesis_firehose_input_update : AWS::KinesisAnalytics::KinesisFirehoseInputUpdate, "KinesisFirehoseInputUpdate"

    # Describes the data format on the streaming source, and how record
    # elements on the streaming source map to columns of the in-application
    # stream that is created.
    member input_schema_update : AWS::KinesisAnalytics::InputSchemaUpdate, "InputSchemaUpdate"

    # Describes the parallelism updates (the number in-application streams
    # Amazon Kinesis Analytics creates for the specific streaming source).
    member input_parallelism_update : AWS::KinesisAnalytics::InputParallelismUpdate, "InputParallelismUpdate"

    define_shape_methods
  end

  struct InvalidApplicationConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # test
    member message : ::String, "message"

    define_shape_methods
  end

  # User-provided application configuration is not valid.
  class InvalidApplicationConfigurationException < ServiceError
    json_error InvalidApplicationConfigurationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Specified input parameter value is invalid.
  class InvalidArgumentException < ServiceError
    json_error InvalidArgumentExceptionPayload, message: message, message_key: "message"
  end

  # Provides additional mapping information when JSON is the record format
  # on the streaming source.
  class JSONMappingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Path to the top-level parent that contains the records.
    member record_row_path : ::String, "RecordRowPath", required: true

    define_shape_methods
  end

  # Identifies an Amazon Kinesis Firehose delivery stream as the streaming
  # source. You provide the delivery stream's Amazon Resource Name (ARN) and
  # an IAM role ARN that enables Amazon Kinesis Analytics to access the
  # stream on your behalf.
  class KinesisFirehoseInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the input delivery stream.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream on your behalf. You need to make sure that the role has the
    # necessary permissions to access the stream.
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  # Describes the Amazon Kinesis Firehose delivery stream that is configured
  # as the streaming source in the application input configuration.
  class KinesisFirehoseInputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Amazon Kinesis Firehose delivery
    # stream.
    member resource_arn : ::String, "ResourceARN"

    # ARN of the IAM role that Amazon Kinesis Analytics assumes to access
    # the stream.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # When updating application input configuration, provides information
  # about an Amazon Kinesis Firehose delivery stream as the streaming
  # source.
  class KinesisFirehoseInputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the input Amazon Kinesis Firehose
    # delivery stream to read.
    member resource_arn_update : ::String, "ResourceARNUpdate"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream on your behalf. You need to grant the necessary permissions
    # to this role.
    member role_arn_update : ::String, "RoleARNUpdate"

    define_shape_methods
  end

  # When configuring application output, identifies an Amazon Kinesis
  # Firehose delivery stream as the destination. You provide the stream
  # Amazon Resource Name (ARN) and an IAM role that enables Amazon Kinesis
  # Analytics to write to the stream on your behalf.
  class KinesisFirehoseOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the destination Amazon Kinesis Firehose delivery stream to
    # write to.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # ARN of the IAM role that Amazon Kinesis Analytics can assume to write
    # to the destination stream on your behalf. You need to grant the
    # necessary permissions to this role.
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  # For an application output, describes the Amazon Kinesis Firehose
  # delivery stream configured as its destination.
  class KinesisFirehoseOutputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Amazon Kinesis Firehose delivery
    # stream.
    member resource_arn : ::String, "ResourceARN"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # When updating an output configuration using the
  # [UpdateApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_UpdateApplication.html)
  # operation, provides information about an Amazon Kinesis Firehose
  # delivery stream configured as the destination.
  class KinesisFirehoseOutputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Amazon Kinesis Firehose delivery
    # stream to write to.
    member resource_arn_update : ::String, "ResourceARNUpdate"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream on your behalf. You need to grant the necessary permissions
    # to this role.
    member role_arn_update : ::String, "RoleARNUpdate"

    define_shape_methods
  end

  # Identifies an Amazon Kinesis stream as the streaming source. You provide
  # the stream's Amazon Resource Name (ARN) and an IAM role ARN that enables
  # Amazon Kinesis Analytics to access the stream on your behalf.
  class KinesisStreamsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the input Amazon Kinesis stream to read.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream on your behalf. You need to grant the necessary permissions
    # to this role.
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  # Describes the Amazon Kinesis stream that is configured as the streaming
  # source in the application input configuration.
  class KinesisStreamsInputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Amazon Kinesis stream.
    member resource_arn : ::String, "ResourceARN"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # When updating application input configuration, provides information
  # about an Amazon Kinesis stream as the streaming source.
  class KinesisStreamsInputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the input Amazon Kinesis stream to read.
    member resource_arn_update : ::String, "ResourceARNUpdate"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream on your behalf. You need to grant the necessary permissions
    # to this role.
    member role_arn_update : ::String, "RoleARNUpdate"

    define_shape_methods
  end

  # When configuring application output, identifies an Amazon Kinesis stream
  # as the destination. You provide the stream Amazon Resource Name (ARN)
  # and also an IAM role ARN that Amazon Kinesis Analytics can use to write
  # to the stream on your behalf.
  class KinesisStreamsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the destination Amazon Kinesis stream to write to.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # ARN of the IAM role that Amazon Kinesis Analytics can assume to write
    # to the destination stream on your behalf. You need to grant the
    # necessary permissions to this role.
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  # For an application output, describes the Amazon Kinesis stream
  # configured as its destination.
  class KinesisStreamsOutputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Amazon Kinesis stream.
    member resource_arn : ::String, "ResourceARN"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # When updating an output configuration using the
  # [UpdateApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_UpdateApplication.html)
  # operation, provides information about an Amazon Kinesis stream
  # configured as the destination.
  class KinesisStreamsOutputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Amazon Kinesis stream where you want
    # to write the output.
    member resource_arn_update : ::String, "ResourceARNUpdate"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to access
    # the stream on your behalf. You need to grant the necessary permissions
    # to this role.
    member role_arn_update : ::String, "RoleARNUpdate"

    define_shape_methods
  end

  # When configuring application output, identifies an AWS Lambda function
  # as the destination. You provide the function Amazon Resource Name (ARN)
  # and also an IAM role ARN that Amazon Kinesis Analytics can use to write
  # to the function on your behalf.
  class LambdaOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the destination Lambda function to write
    # to.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: AWS
    # Lambda](/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # ARN of the IAM role that Amazon Kinesis Analytics can assume to write
    # to the destination function on your behalf. You need to grant the
    # necessary permissions to this role.
    member role_arn : ::String, "RoleARN", required: true

    define_shape_methods
  end

  # For an application output, describes the AWS Lambda function configured
  # as its destination.
  class LambdaOutputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the destination Lambda function.
    member resource_arn : ::String, "ResourceARN"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to write
    # to the destination function.
    member role_arn : ::String, "RoleARN"

    define_shape_methods
  end

  # When updating an output configuration using the
  # [UpdateApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_UpdateApplication.html)
  # operation, provides information about an AWS Lambda function configured
  # as the destination.
  class LambdaOutputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the destination Lambda function.
    #
    # **Note:**
    #
    # To specify an earlier version of the Lambda function than the latest,
    # include the Lambda function version in the Lambda function ARN. For
    # more information about Lambda ARNs, see [Example ARNs: AWS
    # Lambda](/general/latest/gr/aws-arns-and-namespaces.html#arn-syntax-lambda)
    member resource_arn_update : ::String, "ResourceARNUpdate"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to write
    # to the destination function on your behalf. You need to grant the
    # necessary permissions to this role.
    member role_arn_update : ::String, "RoleARNUpdate"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Exceeded the number of applications allowed.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Maximum number of applications to list.
    member limit : ::Int32, "Limit"

    # Name of the application to start the list with. When using pagination
    # to retrieve the list, you don't need to specify this parameter in the
    # first request. However, in subsequent requests, you add the last
    # application name from the previous response to get the next page of
    # applications.
    member exclusive_start_application_name : ::String, "ExclusiveStartApplicationName"

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of `ApplicationSummary` objects.
    member application_summaries : ::Array(AWS::KinesisAnalytics::ApplicationSummary), "ApplicationSummaries", required: true

    # **Required.**
    # Returns true if there are more applications to retrieve.
    member has_more_applications : ::Bool, "HasMoreApplications", required: true

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application for which to retrieve tags.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key-value tags assigned to the application.
    member tags : ::Array(AWS::KinesisAnalytics::Tag), "Tags"

    define_shape_methods
  end

  # When configuring application input at the time of creating or updating
  # an application, provides additional mapping information specific to the
  # record format (such as JSON, CSV, or record fields delimited by some
  # delimiter) on the streaming source.
  class MappingParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides additional mapping information when JSON is the record format
    # on the streaming source.
    member json_mapping_parameters : AWS::KinesisAnalytics::JSONMappingParameters, "JSONMappingParameters"

    # Provides additional mapping information when the record format uses
    # delimiters (for example, CSV).
    member csv_mapping_parameters : AWS::KinesisAnalytics::CSVMappingParameters, "CSVMappingParameters"

    define_shape_methods
  end

  # Describes application output configuration in which you identify an
  # in-application stream and a destination where you want the
  # in-application stream data to be written. The destination can be an
  # Amazon Kinesis stream or an Amazon Kinesis Firehose delivery stream.
  #
  # For limits on how many destinations an application can write and other
  # limitations, see
  # [Limits](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/limits.html).
  class Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the in-application stream.
    member name : ::String, "Name", required: true

    # **Required.**
    # Describes the data format when records are written to the destination.
    # For more information, see [Configuring Application
    # Output](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-output.html).
    member destination_schema : AWS::KinesisAnalytics::DestinationSchema, "DestinationSchema", required: true

    # Identifies an Amazon Kinesis stream as the destination.
    member kinesis_streams_output : AWS::KinesisAnalytics::KinesisStreamsOutput, "KinesisStreamsOutput"

    # Identifies an Amazon Kinesis Firehose delivery stream as the
    # destination.
    member kinesis_firehose_output : AWS::KinesisAnalytics::KinesisFirehoseOutput, "KinesisFirehoseOutput"

    # Identifies an AWS Lambda function as the destination.
    member lambda_output : AWS::KinesisAnalytics::LambdaOutput, "LambdaOutput"

    define_shape_methods
  end

  # Describes the application output configuration, which includes the
  # in-application stream name and the destination where the stream data is
  # written. The destination can be an Amazon Kinesis stream or an Amazon
  # Kinesis Firehose delivery stream.
  class OutputDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the output configuration.
    member output_id : ::String, "OutputId"

    # Name of the in-application stream configured as output.
    member name : ::String, "Name"

    # Describes Amazon Kinesis stream configured as the destination where
    # output is written.
    member kinesis_streams_output_description : AWS::KinesisAnalytics::KinesisStreamsOutputDescription, "KinesisStreamsOutputDescription"

    # Describes the Amazon Kinesis Firehose delivery stream configured as
    # the destination where output is written.
    member kinesis_firehose_output_description : AWS::KinesisAnalytics::KinesisFirehoseOutputDescription, "KinesisFirehoseOutputDescription"

    # Describes the AWS Lambda function configured as the destination where
    # output is written.
    member lambda_output_description : AWS::KinesisAnalytics::LambdaOutputDescription, "LambdaOutputDescription"

    # Data format used for writing data to the destination.
    member destination_schema : AWS::KinesisAnalytics::DestinationSchema, "DestinationSchema"

    define_shape_methods
  end

  # Describes updates to the output configuration identified by the
  # `OutputId`.
  class OutputUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifies the specific output configuration that you want to update.
    member output_id : ::String, "OutputId", required: true

    # If you want to specify a different in-application stream for this
    # output configuration, use this field to specify the new in-application
    # stream name.
    member name_update : ::String, "NameUpdate"

    # Describes an Amazon Kinesis stream as the destination for the output.
    member kinesis_streams_output_update : AWS::KinesisAnalytics::KinesisStreamsOutputUpdate, "KinesisStreamsOutputUpdate"

    # Describes an Amazon Kinesis Firehose delivery stream as the
    # destination for the output.
    member kinesis_firehose_output_update : AWS::KinesisAnalytics::KinesisFirehoseOutputUpdate, "KinesisFirehoseOutputUpdate"

    # Describes an AWS Lambda function as the destination for the output.
    member lambda_output_update : AWS::KinesisAnalytics::LambdaOutputUpdate, "LambdaOutputUpdate"

    # Describes the data format when records are written to the destination.
    # For more information, see [Configuring Application
    # Output](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-it-works-output.html).
    member destination_schema_update : AWS::KinesisAnalytics::DestinationSchema, "DestinationSchemaUpdate"

    define_shape_methods
  end

  # Describes the mapping of each data element in the streaming source to
  # the corresponding column in the in-application stream.
  #
  # Also used to describe the format of the reference data source.
  class RecordColumn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the column created in the in-application input stream or
    # reference table.
    member name : ::String, "Name", required: true

    # **Required.**
    # Type of column created in the in-application input stream or reference
    # table.
    member sql_type : ::String, "SqlType", required: true

    # Reference to the data element in the streaming input or the reference
    # data source. This element is required if the
    # [RecordFormatType](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_RecordFormat.html#analytics-Type-RecordFormat-RecordFormatTypel)
    # is `JSON`.
    member mapping : ::String, "Mapping"

    define_shape_methods
  end

  # Describes the record format and relevant mapping information that should
  # be applied to schematize the records on the stream.
  class RecordFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of record format.
    member record_format_type : (AWS::KinesisAnalytics::RecordFormatType | ::String), "RecordFormatType", converter: AWS::KinesisAnalytics::Converters::RecordFormatType, required: true

    # When configuring application input at the time of creating or updating
    # an application, provides additional mapping information specific to
    # the record format (such as JSON, CSV, or record fields delimited by
    # some delimiter) on the streaming source.
    member mapping_parameters : AWS::KinesisAnalytics::MappingParameters, "MappingParameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KinesisAnalytics::RecordFormatType, RecordFormatType,
    {Json, "JSON", ""},
    {Csv, "CSV", ""},
  )

  # Describes the reference data source by providing the source information
  # (S3 bucket name and object key name), the resulting in-application table
  # name that is created, and the necessary schema to map the data elements
  # in the Amazon S3 object to the in-application table.
  class ReferenceDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the in-application table to create.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns created in the
    # in-application stream.
    member reference_schema : AWS::KinesisAnalytics::SourceSchema, "ReferenceSchema", required: true

    # Identifies the S3 bucket and object that contains the reference data.
    # Also identifies the IAM role Amazon Kinesis Analytics can assume to
    # read this object on your behalf.
    #
    # An Amazon Kinesis Analytics application loads reference data only
    # once. If the data changes, you call the `UpdateApplication` operation
    # to trigger reloading of data into your application.
    member s3_reference_data_source : AWS::KinesisAnalytics::S3ReferenceDataSource, "S3ReferenceDataSource"

    define_shape_methods
  end

  # Describes the reference data source configured for an application.
  class ReferenceDataSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the reference data source. This is the ID that Amazon Kinesis
    # Analytics assigns when you add the reference data source to your
    # application using the
    # [AddApplicationReferenceDataSource](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_AddApplicationReferenceDataSource.html)
    # operation.
    member reference_id : ::String, "ReferenceId", required: true

    # **Required.**
    # The in-application table name created by the specific reference data
    # source configuration.
    member table_name : ::String, "TableName", required: true

    # **Required.**
    # Provides the S3 bucket name, the object key name that contains the
    # reference data. It also provides the Amazon Resource Name (ARN) of the
    # IAM role that Amazon Kinesis Analytics can assume to read the Amazon
    # S3 object and populate the in-application reference table.
    member s3_reference_data_source_description : AWS::KinesisAnalytics::S3ReferenceDataSourceDescription, "S3ReferenceDataSourceDescription", required: true

    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns created in the
    # in-application stream.
    member reference_schema : AWS::KinesisAnalytics::SourceSchema, "ReferenceSchema"

    define_shape_methods
  end

  # When you update a reference data source configuration for an
  # application, this object provides all the updated values (such as the
  # source bucket name and object key name), the in-application table name
  # that is created, and updated mapping information that maps the data in
  # the Amazon S3 object to the in-application reference table that is
  # created.
  class ReferenceDataSourceUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the reference data source being updated. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get this value.
    member reference_id : ::String, "ReferenceId", required: true

    # In-application table name that is created by this update.
    member table_name_update : ::String, "TableNameUpdate"

    # Describes the S3 bucket name, object key name, and IAM role that
    # Amazon Kinesis Analytics can assume to read the Amazon S3 object on
    # your behalf and populate the in-application reference table.
    member s3_reference_data_source_update : AWS::KinesisAnalytics::S3ReferenceDataSourceUpdate, "S3ReferenceDataSourceUpdate"

    # Describes the format of the data in the streaming source, and how each
    # data element maps to corresponding columns created in the
    # in-application stream.
    member reference_schema_update : AWS::KinesisAnalytics::SourceSchema, "ReferenceSchemaUpdate"

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Application is not available for this operation.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Specified application can't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceProvisionedThroughputExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Discovery failed to get a record from the streaming source because of
  # the Amazon Kinesis Streams ProvisionedThroughputExceededException. For
  # more information, see
  # [GetRecords](https://docs.aws.amazon.com/kinesis/latest/APIReference/API_GetRecords.html)
  # in the Amazon Kinesis Streams API Reference.
  class ResourceProvisionedThroughputExceededException < ServiceError
    json_error ResourceProvisionedThroughputExceededExceptionPayload, message: message, message_key: "message"
  end

  # Provides a description of an Amazon S3 data source, including the Amazon
  # Resource Name (ARN) of the S3 bucket, the ARN of the IAM role that is
  # used to access the bucket, and the name of the Amazon S3 object that
  # contains the data.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # IAM ARN of the role used to access the data.
    member role_arn : ::String, "RoleARN", required: true

    # **Required.**
    # ARN of the S3 bucket that contains the data.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # The name of the object that contains the data.
    member file_key : ::String, "FileKey", required: true

    define_shape_methods
  end

  # Identifies the S3 bucket and object that contains the reference data.
  # Also identifies the IAM role Amazon Kinesis Analytics can assume to read
  # this object on your behalf.
  #
  # An Amazon Kinesis Analytics application loads reference data only once.
  # If the data changes, you call the
  # [UpdateApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_UpdateApplication.html)
  # operation to trigger reloading of data into your application.
  class S3ReferenceDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # Object key name containing reference data.
    member file_key : ::String, "FileKey", required: true

    # **Required.**
    # ARN of the IAM role that the service can assume to read data on your
    # behalf. This role must have permission for the `s3:GetObject` action
    # on the object and trust policy that allows Amazon Kinesis Analytics
    # service principal to assume this role.
    member reference_role_arn : ::String, "ReferenceRoleARN", required: true

    define_shape_methods
  end

  # Provides the bucket name and object key name that stores the reference
  # data.
  class S3ReferenceDataSourceDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn : ::String, "BucketARN", required: true

    # **Required.**
    # Amazon S3 object key name.
    member file_key : ::String, "FileKey", required: true

    # **Required.**
    # ARN of the IAM role that Amazon Kinesis Analytics can assume to read
    # the Amazon S3 object on your behalf to populate the in-application
    # reference table.
    member reference_role_arn : ::String, "ReferenceRoleARN", required: true

    define_shape_methods
  end

  # Describes the S3 bucket name, object key name, and IAM role that Amazon
  # Kinesis Analytics can assume to read the Amazon S3 object on your behalf
  # and populate the in-application reference table.
  class S3ReferenceDataSourceUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the S3 bucket.
    member bucket_arn_update : ::String, "BucketARNUpdate"

    # Object key name.
    member file_key_update : ::String, "FileKeyUpdate"

    # ARN of the IAM role that Amazon Kinesis Analytics can assume to read
    # the Amazon S3 object and populate the in-application.
    member reference_role_arn_update : ::String, "ReferenceRoleARNUpdate"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service is unavailable. Back off and retry the operation.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Describes the format of the data in the streaming source, and how each
  # data element maps to corresponding columns created in the in-application
  # stream.
  class SourceSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the format of the records on the streaming source.
    member record_format : AWS::KinesisAnalytics::RecordFormat, "RecordFormat", required: true

    # **Required.**
    # A list of `RecordColumn` objects.
    member record_columns : ::Array(AWS::KinesisAnalytics::RecordColumn), "RecordColumns", required: true

    # Specifies the encoding of the records in the streaming source. For
    # example, UTF-8.
    member record_encoding : ::String, "RecordEncoding"

    define_shape_methods
  end

  class StartApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the application.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # Identifies the specific input, by ID, that the application starts
    # consuming. Amazon Kinesis Analytics starts reading the streaming
    # source associated with the input. You can also specify where in the
    # streaming source you want Amazon Kinesis Analytics to start reading.
    member input_configurations : ::Array(AWS::KinesisAnalytics::InputConfiguration), "InputConfigurations", required: true

    define_shape_methods
  end

  class StartApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the running application to stop.
    member application_name : ::String, "ApplicationName", required: true

    define_shape_methods
  end

  class StopApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A key-value pair (the value is optional) that you can define and assign
  # to AWS resources. If you specify a tag that already exists, the tag
  # value is replaced with the value that you specify in the request. Note
  # that the maximum number of application tags includes system tags. The
  # maximum number of user-defined application tags is 50. For more
  # information, see [Using
  # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/how-tagging.html).
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the key-value tag.
    member key : ::String, "Key", required: true

    # The value of the key-value tag. The value is optional.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application to assign the tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The key-value tags to assign to the application.
    member tags : ::Array(AWS::KinesisAnalytics::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Application created with too many tags, or too many tags added to an
  # application. Note that the maximum number of application tags includes
  # system tags. The maximum number of user-defined application tags is 50.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  struct UnableToDetectSchemaExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member raw_input_records : ::Array(::String), "RawInputRecords"

    member processed_input_records : ::Array(::String), "ProcessedInputRecords"

    define_shape_methods
  end

  # Data format is not valid. Amazon Kinesis Analytics is not able to detect
  # schema for the given streaming source.
  class UnableToDetectSchemaException < ServiceError
    json_error UnableToDetectSchemaExceptionPayload, message: message, message_key: "message"
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was rejected because a specified parameter is not supported
  # or a specified resource is not valid for this operation.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the Kinesis Analytics application from which to remove the
    # tags.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of keys of tags to remove from the specified application.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the Amazon Kinesis Analytics application to update.
    member application_name : ::String, "ApplicationName", required: true

    # **Required.**
    # The current application version ID. You can use the
    # [DescribeApplication](https://docs.aws.amazon.com/kinesisanalytics/latest/dev/API_DescribeApplication.html)
    # operation to get this value.
    member current_application_version_id : ::Int64, "CurrentApplicationVersionId", required: true

    # **Required.**
    # Describes application updates.
    member application_update : AWS::KinesisAnalytics::ApplicationUpdate, "ApplicationUpdate", required: true

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end
end
