require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::KinesisAnalyticsV2
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("KinesisAnalytics_20180523", "kinesisanalytics", "1.1", config, sdk_id: "Kinesis Analytics V2")
    end

    # Adds an Amazon CloudWatch log stream to monitor application
    # configuration errors.
    json_operation add_application_cloud_watch_logging_option, "AddApplicationCloudWatchLoggingOption", ::AWS::KinesisAnalyticsV2::AddApplicationCloudWatchLoggingOptionRequest, ::AWS::KinesisAnalyticsV2::AddApplicationCloudWatchLoggingOptionResponse,
      errors: [ConcurrentModificationException, InvalidApplicationConfigurationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Adds a streaming source to your SQL-based Kinesis Data Analytics
    # application.
    #
    # You can add a streaming source when you create an application, or you
    # can use this operation to add a streaming source after you create an
    # application. For more information, see CreateApplication.
    #
    # Any configuration update, including adding a streaming source using
    # this operation, results in a new version of the application. You can
    # use the DescribeApplication operation to find the current application
    # version.
    json_operation add_application_input, "AddApplicationInput", ::AWS::KinesisAnalyticsV2::AddApplicationInputRequest, ::AWS::KinesisAnalyticsV2::AddApplicationInputResponse,
      errors: [CodeValidationException, ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Adds an InputProcessingConfiguration to a SQL-based Kinesis Data
    # Analytics application. An input processor pre-processes records on the
    # input stream before the application's SQL code executes. Currently,
    # the only input processor available is [Amazon
    # Lambda](https://docs.aws.amazon.com/lambda/).
    json_operation add_application_input_processing_configuration, "AddApplicationInputProcessingConfiguration", ::AWS::KinesisAnalyticsV2::AddApplicationInputProcessingConfigurationRequest, ::AWS::KinesisAnalyticsV2::AddApplicationInputProcessingConfigurationResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Adds an external destination to your SQL-based Kinesis Data Analytics
    # application.
    #
    # If you want Kinesis Data Analytics to deliver data from an
    # in-application stream within your application to an external
    # destination (such as an Kinesis data stream, a Kinesis Data Firehose
    # delivery stream, or an Amazon Lambda function), you add the relevant
    # configuration to your application using this operation. You can
    # configure one or more outputs for your application. Each output
    # configuration maps an in-application stream and an external
    # destination.
    #
    # You can use one of the output configurations to deliver data from your
    # in-application error stream to an external destination so that you can
    # analyze the errors.
    #
    # Any configuration update, including adding a streaming source using
    # this operation, results in a new version of the application. You can
    # use the DescribeApplication operation to find the current application
    # version.
    json_operation add_application_output, "AddApplicationOutput", ::AWS::KinesisAnalyticsV2::AddApplicationOutputRequest, ::AWS::KinesisAnalyticsV2::AddApplicationOutputResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Adds a reference data source to an existing SQL-based Kinesis Data
    # Analytics application.
    #
    # Kinesis Data Analytics reads reference data (that is, an Amazon S3
    # object) and creates an in-application table within your application.
    # In the request, you provide the source (S3 bucket name and object key
    # name), name of the in-application table to create, and the necessary
    # mapping information that describes how data in an Amazon S3 object
    # maps to columns in the resulting in-application table.
    json_operation add_application_reference_data_source, "AddApplicationReferenceDataSource", ::AWS::KinesisAnalyticsV2::AddApplicationReferenceDataSourceRequest, ::AWS::KinesisAnalyticsV2::AddApplicationReferenceDataSourceResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Adds a Virtual Private Cloud (VPC) configuration to the application.
    # Applications can use VPCs to store and access resources securely.
    #
    # Note the following about VPC configurations for Managed Service for
    # Apache Flink applications:
    #
    # - VPC configurations are not supported for SQL applications.
    # - When a VPC is added to a Managed Service for Apache Flink
    #   application, the application can no longer be accessed from the
    #   Internet directly. To enable Internet access to the application, add
    #   an Internet gateway to your VPC.
    json_operation add_application_vpc_configuration, "AddApplicationVpcConfiguration", ::AWS::KinesisAnalyticsV2::AddApplicationVpcConfigurationRequest, ::AWS::KinesisAnalyticsV2::AddApplicationVpcConfigurationResponse,
      errors: [ConcurrentModificationException, InvalidApplicationConfigurationException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException]

    # Creates a Managed Service for Apache Flink application. For
    # information about creating a Managed Service for Apache Flink
    # application, see [Creating an
    # Application](https://docs.aws.amazon.com/kinesisanalytics/latest/java/getting-started.html).
    json_operation create_application, "CreateApplication", ::AWS::KinesisAnalyticsV2::CreateApplicationRequest, ::AWS::KinesisAnalyticsV2::CreateApplicationResponse,
      errors: [CodeValidationException, ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, LimitExceededException, ResourceInUseException, TooManyTagsException, UnsupportedOperationException]

    # Creates and returns a URL that you can use to connect to an
    # application's extension.
    #
    # The IAM role or user used to call this API defines the permissions to
    # access the extension. After the presigned URL is created, no
    # additional permission is required to access this URL. IAM
    # authorization policies for this API are also enforced for every HTTP
    # request that attempts to connect to the extension.
    #
    # You control the amount of time that the URL will be valid using the
    # `SessionExpirationDurationInSeconds` parameter. If you do not provide
    # this parameter, the returned URL is valid for twelve hours.
    #
    # **Note:**
    #
    # The URL that you get from a call to CreateApplicationPresignedUrl must
    # be used within 3 minutes to be valid. If you first try to use the URL
    # after the 3-minute limit expires, the service returns an HTTP 403
    # Forbidden error.
    json_operation create_application_presigned_url, "CreateApplicationPresignedUrl", ::AWS::KinesisAnalyticsV2::CreateApplicationPresignedUrlRequest, ::AWS::KinesisAnalyticsV2::CreateApplicationPresignedUrlResponse,
      errors: [InvalidArgumentException, ResourceInUseException, ResourceNotFoundException]

    # Creates a snapshot of the application's state data.
    json_operation create_application_snapshot, "CreateApplicationSnapshot", ::AWS::KinesisAnalyticsV2::CreateApplicationSnapshotRequest, ::AWS::KinesisAnalyticsV2::CreateApplicationSnapshotResponse,
      errors: [InvalidApplicationConfigurationException, InvalidArgumentException, InvalidRequestException, LimitExceededException, ResourceInUseException, ResourceNotFoundException, UnsupportedOperationException]

    # Creates an enhanced snapshot of the state data of a running Managed
    # Service for Apache Flink application. The application must be in the
    # `RUNNING` status, use Apache Flink version 1.20 or later, and use the
    # `ENHANCED_SNAPSHOTS` snapshot mode.
    #
    # This operation is asynchronous. The response returns the snapshot ARN
    # with the `CREATING` status. To check the status of the snapshot, use
    # `DescribeSnapshot`. To track the progress of the operation, use
    # `DescribeSnapshotOperation`.
    #
    # An application can have only one `CreateSnapshot` operation in
    # progress at a time. For information about limits, see [Managed Service
    # for Apache Flink
    # Quotas](https://docs.aws.amazon.com/managed-flink/latest/java/limits.html).
    # For more information about snapshots, see [Enhanced
    # Snapshots](https://docs.aws.amazon.com/managed-flink/latest/java/how-snapshots.html).
    json_operation create_snapshot, "CreateSnapshot", ::AWS::KinesisAnalyticsV2::CreateSnapshotRequest, ::AWS::KinesisAnalyticsV2::CreateSnapshotResponse,
      errors: [ConcurrentModificationException, InvalidApplicationConfigurationException, InvalidArgumentException, LimitExceededException, ResourceInUseException, TooManyTagsException, UnsupportedOperationException]

    # Deletes the specified application. Managed Service for Apache Flink
    # halts application execution and deletes the application.
    json_operation delete_application, "DeleteApplication", ::AWS::KinesisAnalyticsV2::DeleteApplicationRequest, ::AWS::KinesisAnalyticsV2::DeleteApplicationResponse,
      errors: [ConcurrentModificationException, InvalidApplicationConfigurationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an Amazon CloudWatch log stream from an SQL-based Kinesis Data
    # Analytics application.
    json_operation delete_application_cloud_watch_logging_option, "DeleteApplicationCloudWatchLoggingOption", ::AWS::KinesisAnalyticsV2::DeleteApplicationCloudWatchLoggingOptionRequest, ::AWS::KinesisAnalyticsV2::DeleteApplicationCloudWatchLoggingOptionResponse,
      errors: [ConcurrentModificationException, InvalidApplicationConfigurationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an InputProcessingConfiguration from an input.
    json_operation delete_application_input_processing_configuration, "DeleteApplicationInputProcessingConfiguration", ::AWS::KinesisAnalyticsV2::DeleteApplicationInputProcessingConfigurationRequest, ::AWS::KinesisAnalyticsV2::DeleteApplicationInputProcessingConfigurationResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Deletes the output destination configuration from your SQL-based
    # Kinesis Data Analytics application's configuration. Kinesis Data
    # Analytics will no longer write data from the corresponding
    # in-application stream to the external output destination.
    json_operation delete_application_output, "DeleteApplicationOutput", ::AWS::KinesisAnalyticsV2::DeleteApplicationOutputRequest, ::AWS::KinesisAnalyticsV2::DeleteApplicationOutputResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a reference data source configuration from the specified
    # SQL-based Kinesis Data Analytics application's configuration.
    #
    # If the application is running, Kinesis Data Analytics immediately
    # removes the in-application table that you created using the
    # AddApplicationReferenceDataSource operation.
    json_operation delete_application_reference_data_source, "DeleteApplicationReferenceDataSource", ::AWS::KinesisAnalyticsV2::DeleteApplicationReferenceDataSourceRequest, ::AWS::KinesisAnalyticsV2::DeleteApplicationReferenceDataSourceResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a snapshot of application state.
    json_operation delete_application_snapshot, "DeleteApplicationSnapshot", ::AWS::KinesisAnalyticsV2::DeleteApplicationSnapshotRequest, ::AWS::KinesisAnalyticsV2::DeleteApplicationSnapshotResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, UnsupportedOperationException]

    # Removes a VPC configuration from a Managed Service for Apache Flink
    # application.
    json_operation delete_application_vpc_configuration, "DeleteApplicationVpcConfiguration", ::AWS::KinesisAnalyticsV2::DeleteApplicationVpcConfigurationRequest, ::AWS::KinesisAnalyticsV2::DeleteApplicationVpcConfigurationResponse,
      errors: [ConcurrentModificationException, InvalidApplicationConfigurationException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException]

    # Deletes an enhanced snapshot. Snapshots are not scoped to an
    # application, so you can delete a snapshot independently of the
    # application that it was created from.
    #
    # This operation is asynchronous. The response returns the snapshot ARN
    # with the `DELETING` status. To track the progress of the operation,
    # use `DescribeSnapshotOperation`.
    #
    # You can delete a snapshot in the `READY` or `FAILED` status. If a
    # snapshot operation, such as an export, uses the snapshot, Managed
    # Service for Apache Flink waits for that operation to finish before it
    # deletes the snapshot. For a snapshot in any other status,
    # `ResourceInUseException` is returned.
    json_operation delete_snapshot, "DeleteSnapshot", ::AWS::KinesisAnalyticsV2::DeleteSnapshotRequest, ::AWS::KinesisAnalyticsV2::DeleteSnapshotResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException, UnsupportedOperationException]

    # Returns information about a specific Managed Service for Apache Flink
    # application.
    #
    # If you want to retrieve a list of all applications in your account,
    # use the ListApplications operation.
    json_operation describe_application, "DescribeApplication", ::AWS::KinesisAnalyticsV2::DescribeApplicationRequest, ::AWS::KinesisAnalyticsV2::DescribeApplicationResponse,
      errors: [InvalidArgumentException, InvalidRequestException, ResourceNotFoundException]

    # Provides a detailed description of a specified application operation.
    # To see a list of all the operations of an application, invoke the
    # ListApplicationOperations operation.
    #
    # **Note:**
    #
    # This operation is supported only for Managed Service for Apache Flink.
    json_operation describe_application_operation, "DescribeApplicationOperation", ::AWS::KinesisAnalyticsV2::DescribeApplicationOperationRequest, ::AWS::KinesisAnalyticsV2::DescribeApplicationOperationResponse,
      errors: [InvalidArgumentException, ResourceNotFoundException, UnsupportedOperationException]

    # Returns information about a snapshot of application state data.
    json_operation describe_application_snapshot, "DescribeApplicationSnapshot", ::AWS::KinesisAnalyticsV2::DescribeApplicationSnapshotRequest, ::AWS::KinesisAnalyticsV2::DescribeApplicationSnapshotResponse,
      errors: [InvalidArgumentException, ResourceNotFoundException, UnsupportedOperationException]

    # Provides a detailed description of a specified version of the
    # application. To see a list of all the versions of an application,
    # invoke the ListApplicationVersions operation.
    #
    # **Note:**
    #
    # This operation is supported only for Managed Service for Apache Flink.
    json_operation describe_application_version, "DescribeApplicationVersion", ::AWS::KinesisAnalyticsV2::DescribeApplicationVersionRequest, ::AWS::KinesisAnalyticsV2::DescribeApplicationVersionResponse,
      errors: [InvalidArgumentException, ResourceNotFoundException, UnsupportedOperationException]

    # Returns information about an enhanced snapshot. To see a list of the
    # snapshots in your account, use `ListSnapshots`.
    json_operation describe_snapshot, "DescribeSnapshot", ::AWS::KinesisAnalyticsV2::DescribeSnapshotRequest, ::AWS::KinesisAnalyticsV2::DescribeSnapshotResponse,
      errors: [InvalidArgumentException, ResourceNotFoundException, UnsupportedOperationException]

    # Provides a detailed description of a specified operation that was
    # performed on an enhanced snapshot. To see a list of the operations of
    # a snapshot, use `ListSnapshotOperations`.
    #
    # Snapshot operations are available for 90 days after they are created.
    json_operation describe_snapshot_operation, "DescribeSnapshotOperation", ::AWS::KinesisAnalyticsV2::DescribeSnapshotOperationRequest, ::AWS::KinesisAnalyticsV2::DescribeSnapshotOperationResponse,
      errors: [InvalidArgumentException, ResourceNotFoundException, UnsupportedOperationException]

    # Infers a schema for a SQL-based Kinesis Data Analytics application by
    # evaluating sample records on the specified streaming source (Kinesis
    # data stream or Kinesis Data Firehose delivery stream) or Amazon S3
    # object. In the response, the operation returns the inferred schema and
    # also the sample records that the operation used to infer the schema.
    #
    # You can use the inferred schema when configuring a streaming source
    # for your application. When you create an application using the Kinesis
    # Data Analytics console, the console uses this operation to infer a
    # schema and show it in the console user interface.
    json_operation discover_input_schema, "DiscoverInputSchema", ::AWS::KinesisAnalyticsV2::DiscoverInputSchemaRequest, ::AWS::KinesisAnalyticsV2::DiscoverInputSchemaResponse,
      errors: [InvalidArgumentException, InvalidRequestException, ResourceProvisionedThroughputExceededException, ServiceUnavailableException, UnableToDetectSchemaException, UnsupportedOperationException]

    # Exports the data of an enhanced snapshot to an Amazon S3 location.
    # Managed Service for Apache Flink assumes the IAM role that you specify
    # in `ExportDestinationConfiguration` to write the snapshot data. The
    # snapshot must be in the `READY` status.
    #
    # This operation is asynchronous. To track the progress of the export,
    # use `DescribeSnapshotOperation`.
    #
    # A snapshot can have only one export in progress at a time. If an
    # export of the snapshot is already in progress,
    # `LimitExceededException` is returned.
    #
    # For more information, see [Import and
    # export](https://docs.aws.amazon.com/managed-flink/latest/java/snapshots-import-export.html).
    json_operation export_snapshot, "ExportSnapshot", ::AWS::KinesisAnalyticsV2::ExportSnapshotRequest, ::AWS::KinesisAnalyticsV2::ExportSnapshotResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, LimitExceededException, ResourceInUseException, ResourceNotFoundException, UnsupportedOperationException]

    # Imports an Apache Flink savepoint from an Amazon S3 location as an
    # enhanced snapshot. Managed Service for Apache Flink assumes the IAM
    # role that you specify in `ImportSourceConfiguration` to read the
    # savepoint data.
    #
    # This operation is asynchronous. The response returns the snapshot ARN
    # with the `CREATING` status. To track the progress of the import, use
    # `DescribeSnapshotOperation`.
    #
    # For more information, see [Import and
    # export](https://docs.aws.amazon.com/managed-flink/latest/java/snapshots-import-export.html).
    json_operation import_snapshot, "ImportSnapshot", ::AWS::KinesisAnalyticsV2::ImportSnapshotRequest, ::AWS::KinesisAnalyticsV2::ImportSnapshotResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, LimitExceededException, ResourceInUseException, TooManyTagsException, UnsupportedOperationException]

    # Lists all the operations performed for the specified application such
    # as UpdateApplication, StartApplication etc. The response also includes
    # a summary of the operation.
    #
    # To get the complete description of a specific operation, invoke the
    # DescribeApplicationOperation operation.
    #
    # **Note:**
    #
    # This operation is supported only for Managed Service for Apache Flink.
    json_operation list_application_operations, "ListApplicationOperations", ::AWS::KinesisAnalyticsV2::ListApplicationOperationsRequest, ::AWS::KinesisAnalyticsV2::ListApplicationOperationsResponse,
      errors: [InvalidArgumentException, ResourceNotFoundException, UnsupportedOperationException]

    # Returns a list of Managed Service for Apache Flink applications in
    # your account. For each application, the response includes the
    # application name, Amazon Resource Name (ARN), and status.
    #
    # If you want detailed information about a specific application, use
    # DescribeApplication.
    json_operation list_applications, "ListApplications", ::AWS::KinesisAnalyticsV2::ListApplicationsRequest, ::AWS::KinesisAnalyticsV2::ListApplicationsResponse,
      errors: [InvalidRequestException]

    # Lists information about the current application snapshots.
    json_operation list_application_snapshots, "ListApplicationSnapshots", ::AWS::KinesisAnalyticsV2::ListApplicationSnapshotsRequest, ::AWS::KinesisAnalyticsV2::ListApplicationSnapshotsResponse,
      errors: [InvalidArgumentException, UnsupportedOperationException]

    # Lists all the versions for the specified application, including
    # versions that were rolled back. The response also includes a summary
    # of the configuration associated with each version.
    #
    # To get the complete description of a specific application version,
    # invoke the DescribeApplicationVersion operation.
    #
    # **Note:**
    #
    # This operation is supported only for Managed Service for Apache Flink.
    json_operation list_application_versions, "ListApplicationVersions", ::AWS::KinesisAnalyticsV2::ListApplicationVersionsRequest, ::AWS::KinesisAnalyticsV2::ListApplicationVersionsResponse,
      errors: [InvalidArgumentException, ResourceNotFoundException, UnsupportedOperationException]

    # Lists the operations that were performed on the specified enhanced
    # snapshot, such as `CreateSnapshot`, `ImportSnapshot`, and
    # `ExportSnapshot`. The response includes a summary of each operation.
    #
    # You can specify only one of the `SnapshotOperation` or
    # `SnapshotOperationStatus` filters in a request. If you specify both,
    # `InvalidArgumentException` is returned.
    #
    # To get the complete description of a specific operation, use
    # `DescribeSnapshotOperation`. Snapshot operations are available for 90
    # days after they are created.
    json_operation list_snapshot_operations, "ListSnapshotOperations", ::AWS::KinesisAnalyticsV2::ListSnapshotOperationsRequest, ::AWS::KinesisAnalyticsV2::ListSnapshotOperationsResponse,
      errors: [InvalidArgumentException, ResourceNotFoundException, UnsupportedOperationException]

    # Lists the enhanced snapshots in your account. Snapshots are not scoped
    # to an application. To list the snapshots that were created from a
    # specific application, use the `SourceApplicationName` parameter.
    #
    # You can specify only one of the following filters in a request:
    # `SourceApplicationName`, `SnapshotInitiator`,
    # `SnapshotInitiatorOperation`, or `SnapshotStatus`. If you specify more
    # than one filter, `InvalidArgumentException` is returned.
    #
    # The results are sorted in descending order of snapshot creation
    # timestamp. To get detailed information about a specific snapshot, use
    # `DescribeSnapshot`.
    json_operation list_snapshots, "ListSnapshots", ::AWS::KinesisAnalyticsV2::ListSnapshotsRequest, ::AWS::KinesisAnalyticsV2::ListSnapshotsResponse,
      errors: [InvalidArgumentException, UnsupportedOperationException]

    # Retrieves the list of key-value tags assigned to the application. For
    # more information, see [Using
    # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/java/how-tagging.html).
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::KinesisAnalyticsV2::ListTagsForResourceRequest, ::AWS::KinesisAnalyticsV2::ListTagsForResourceResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, ResourceNotFoundException]

    # Reverts the application to the previous running version. You can roll
    # back an application if you suspect it is stuck in a transient status
    # or in the running status.
    #
    # You can roll back an application only if it is in the `UPDATING`,
    # `AUTOSCALING`, or `RUNNING` statuses.
    #
    # When you rollback an application, it loads state data from the last
    # successful snapshot. If the application has no snapshots, Managed
    # Service for Apache Flink rejects the rollback request.
    json_operation rollback_application, "RollbackApplication", ::AWS::KinesisAnalyticsV2::RollbackApplicationRequest, ::AWS::KinesisAnalyticsV2::RollbackApplicationResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, UnsupportedOperationException]

    # Starts the specified Managed Service for Apache Flink application.
    # After creating an application, you must exclusively call this
    # operation to start your application.
    json_operation start_application, "StartApplication", ::AWS::KinesisAnalyticsV2::StartApplicationRequest, ::AWS::KinesisAnalyticsV2::StartApplicationResponse,
      errors: [InvalidApplicationConfigurationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException, UnsupportedOperationException]

    # Stops the application from processing data. You can stop an
    # application only if it is in the running status, unless you set the
    # `Force` parameter to `true`.
    #
    # You can use the DescribeApplication operation to find the application
    # status.
    #
    # Managed Service for Apache Flink takes a snapshot when the application
    # is stopped, unless `Force` is set to `true`.
    json_operation stop_application, "StopApplication", ::AWS::KinesisAnalyticsV2::StopApplicationRequest, ::AWS::KinesisAnalyticsV2::StopApplicationResponse,
      errors: [ConcurrentModificationException, InvalidApplicationConfigurationException, InvalidArgumentException, InvalidRequestException, ResourceInUseException, ResourceNotFoundException]

    # Adds one or more key-value tags to a Managed Service for Apache Flink
    # application. Note that the maximum number of application tags includes
    # system tags. The maximum number of user-defined application tags is
    # 50. For more information, see [Using
    # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/java/how-tagging.html).
    json_operation tag_resource, "TagResource", ::AWS::KinesisAnalyticsV2::TagResourceRequest, ::AWS::KinesisAnalyticsV2::TagResourceResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Removes one or more tags from a Managed Service for Apache Flink
    # application. For more information, see [Using
    # Tagging](https://docs.aws.amazon.com/kinesisanalytics/latest/java/how-tagging.html).
    json_operation untag_resource, "UntagResource", ::AWS::KinesisAnalyticsV2::UntagResourceRequest, ::AWS::KinesisAnalyticsV2::UntagResourceResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException, TooManyTagsException]

    # Updates an existing Managed Service for Apache Flink application.
    # Using this operation, you can update application code, input
    # configuration, and output configuration.
    #
    # Managed Service for Apache Flink updates the `ApplicationVersionId`
    # each time you update your application.
    json_operation update_application, "UpdateApplication", ::AWS::KinesisAnalyticsV2::UpdateApplicationRequest, ::AWS::KinesisAnalyticsV2::UpdateApplicationResponse,
      errors: [CodeValidationException, ConcurrentModificationException, InvalidApplicationConfigurationException, InvalidArgumentException, InvalidRequestException, LimitExceededException, ResourceInUseException, ResourceNotFoundException, UnsupportedOperationException]

    # Updates the maintenance configuration of the Managed Service for
    # Apache Flink application.
    #
    # You can invoke this operation on an application that is in one of the
    # two following states: `READY` or `RUNNING`. If you invoke it when the
    # application is in a state other than these two states, it throws a
    # `ResourceInUseException`. The service makes use of the updated
    # configuration the next time it schedules maintenance for the
    # application. If you invoke this operation after the service schedules
    # maintenance, the service will apply the configuration update the next
    # time it schedules maintenance for the application. This means that you
    # might not see the maintenance configuration update applied to the
    # maintenance process that follows a successful invocation of this
    # operation, but to the following maintenance process instead.
    #
    # To see the current maintenance configuration of your application,
    # invoke the DescribeApplication operation.
    #
    # For information about application maintenance, see [Managed Service
    # for Apache Flink for Apache Flink
    # Maintenance](https://docs.aws.amazon.com/kinesisanalytics/latest/java/maintenance.html).
    #
    # **Note:**
    #
    # This operation is supported only for Managed Service for Apache Flink.
    json_operation update_application_maintenance_configuration, "UpdateApplicationMaintenanceConfiguration", ::AWS::KinesisAnalyticsV2::UpdateApplicationMaintenanceConfigurationRequest, ::AWS::KinesisAnalyticsV2::UpdateApplicationMaintenanceConfigurationResponse,
      errors: [ConcurrentModificationException, InvalidArgumentException, ResourceInUseException, ResourceNotFoundException, UnsupportedOperationException]

    def list_application_operations_pages(input : ListApplicationOperationsRequest) : ::Iterator(ListApplicationOperationsResponse)
      Paginators::ListApplicationOperations.new(self, input)
    end

    define_kwargs_overload(:list_application_operations_pages, ListApplicationOperationsRequest, ::Iterator(ListApplicationOperationsResponse))

    def list_application_operations_each_item(input : ListApplicationOperationsRequest) : ::Iterator(ApplicationOperationInfo)
      list_application_operations_pages(input).flat_map do |page|
        page.application_operation_info_list || ::Array(ApplicationOperationInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_operations_each_item, ListApplicationOperationsRequest, ::Iterator(ApplicationOperationInfo))

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.application_summaries || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_application_snapshots_pages(input : ListApplicationSnapshotsRequest) : ::Iterator(ListApplicationSnapshotsResponse)
      Paginators::ListApplicationSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_application_snapshots_pages, ListApplicationSnapshotsRequest, ::Iterator(ListApplicationSnapshotsResponse))

    def list_application_snapshots_each_item(input : ListApplicationSnapshotsRequest) : ::Iterator(SnapshotDetails)
      list_application_snapshots_pages(input).flat_map do |page|
        page.snapshot_summaries || ::Array(SnapshotDetails?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_snapshots_each_item, ListApplicationSnapshotsRequest, ::Iterator(SnapshotDetails))

    def list_application_versions_pages(input : ListApplicationVersionsRequest) : ::Iterator(ListApplicationVersionsResponse)
      Paginators::ListApplicationVersions.new(self, input)
    end

    define_kwargs_overload(:list_application_versions_pages, ListApplicationVersionsRequest, ::Iterator(ListApplicationVersionsResponse))

    def list_application_versions_each_item(input : ListApplicationVersionsRequest) : ::Iterator(ApplicationVersionSummary)
      list_application_versions_pages(input).flat_map do |page|
        page.application_version_summaries || ::Array(ApplicationVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_application_versions_each_item, ListApplicationVersionsRequest, ::Iterator(ApplicationVersionSummary))

    def list_snapshot_operations_pages(input : ListSnapshotOperationsRequest) : ::Iterator(ListSnapshotOperationsResponse)
      Paginators::ListSnapshotOperations.new(self, input)
    end

    define_kwargs_overload(:list_snapshot_operations_pages, ListSnapshotOperationsRequest, ::Iterator(ListSnapshotOperationsResponse))

    def list_snapshot_operations_each_item(input : ListSnapshotOperationsRequest) : ::Iterator(SnapshotOperationInfo)
      list_snapshot_operations_pages(input).flat_map do |page|
        page.snapshot_operation_info_list || ::Array(SnapshotOperationInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_snapshot_operations_each_item, ListSnapshotOperationsRequest, ::Iterator(SnapshotOperationInfo))

    def list_snapshots_pages(input : ListSnapshotsRequest) : ::Iterator(ListSnapshotsResponse)
      Paginators::ListSnapshots.new(self, input)
    end

    define_kwargs_overload(:list_snapshots_pages, ListSnapshotsRequest, ::Iterator(ListSnapshotsResponse))

    def list_snapshots_each_item(input : ListSnapshotsRequest) : ::Iterator(SnapshotInfo)
      list_snapshots_pages(input).flat_map do |page|
        page.snapshot_info_list || ::Array(SnapshotInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_snapshots_each_item, ListSnapshotsRequest, ::Iterator(SnapshotInfo))
    OPERATIONS = {
      {name: :add_application_cloud_watch_logging_option, input: AddApplicationCloudWatchLoggingOptionRequest, output: AddApplicationCloudWatchLoggingOptionResponse, kind: :request},
      {name: :add_application_input, input: AddApplicationInputRequest, output: AddApplicationInputResponse, kind: :request},
      {name: :add_application_input_processing_configuration, input: AddApplicationInputProcessingConfigurationRequest, output: AddApplicationInputProcessingConfigurationResponse, kind: :request},
      {name: :add_application_output, input: AddApplicationOutputRequest, output: AddApplicationOutputResponse, kind: :request},
      {name: :add_application_reference_data_source, input: AddApplicationReferenceDataSourceRequest, output: AddApplicationReferenceDataSourceResponse, kind: :request},
      {name: :add_application_vpc_configuration, input: AddApplicationVpcConfigurationRequest, output: AddApplicationVpcConfigurationResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :create_application_presigned_url, input: CreateApplicationPresignedUrlRequest, output: CreateApplicationPresignedUrlResponse, kind: :request},
      {name: :create_application_snapshot, input: CreateApplicationSnapshotRequest, output: CreateApplicationSnapshotResponse, kind: :request},
      {name: :create_snapshot, input: CreateSnapshotRequest, output: CreateSnapshotResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :delete_application_cloud_watch_logging_option, input: DeleteApplicationCloudWatchLoggingOptionRequest, output: DeleteApplicationCloudWatchLoggingOptionResponse, kind: :request},
      {name: :delete_application_input_processing_configuration, input: DeleteApplicationInputProcessingConfigurationRequest, output: DeleteApplicationInputProcessingConfigurationResponse, kind: :request},
      {name: :delete_application_output, input: DeleteApplicationOutputRequest, output: DeleteApplicationOutputResponse, kind: :request},
      {name: :delete_application_reference_data_source, input: DeleteApplicationReferenceDataSourceRequest, output: DeleteApplicationReferenceDataSourceResponse, kind: :request},
      {name: :delete_application_snapshot, input: DeleteApplicationSnapshotRequest, output: DeleteApplicationSnapshotResponse, kind: :request},
      {name: :delete_application_vpc_configuration, input: DeleteApplicationVpcConfigurationRequest, output: DeleteApplicationVpcConfigurationResponse, kind: :request},
      {name: :delete_snapshot, input: DeleteSnapshotRequest, output: DeleteSnapshotResponse, kind: :request},
      {name: :describe_application, input: DescribeApplicationRequest, output: DescribeApplicationResponse, kind: :request},
      {name: :describe_application_operation, input: DescribeApplicationOperationRequest, output: DescribeApplicationOperationResponse, kind: :request},
      {name: :describe_application_snapshot, input: DescribeApplicationSnapshotRequest, output: DescribeApplicationSnapshotResponse, kind: :request},
      {name: :describe_application_version, input: DescribeApplicationVersionRequest, output: DescribeApplicationVersionResponse, kind: :request},
      {name: :describe_snapshot, input: DescribeSnapshotRequest, output: DescribeSnapshotResponse, kind: :request},
      {name: :describe_snapshot_operation, input: DescribeSnapshotOperationRequest, output: DescribeSnapshotOperationResponse, kind: :request},
      {name: :discover_input_schema, input: DiscoverInputSchemaRequest, output: DiscoverInputSchemaResponse, kind: :request},
      {name: :export_snapshot, input: ExportSnapshotRequest, output: ExportSnapshotResponse, kind: :request},
      {name: :import_snapshot, input: ImportSnapshotRequest, output: ImportSnapshotResponse, kind: :request},
      {name: :list_application_operations, input: ListApplicationOperationsRequest, output: ListApplicationOperationsResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :list_application_snapshots, input: ListApplicationSnapshotsRequest, output: ListApplicationSnapshotsResponse, kind: :request},
      {name: :list_application_versions, input: ListApplicationVersionsRequest, output: ListApplicationVersionsResponse, kind: :request},
      {name: :list_snapshot_operations, input: ListSnapshotOperationsRequest, output: ListSnapshotOperationsResponse, kind: :request},
      {name: :list_snapshots, input: ListSnapshotsRequest, output: ListSnapshotsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :rollback_application, input: RollbackApplicationRequest, output: RollbackApplicationResponse, kind: :request},
      {name: :start_application, input: StartApplicationRequest, output: StartApplicationResponse, kind: :request},
      {name: :stop_application, input: StopApplicationRequest, output: StopApplicationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: UpdateApplicationResponse, kind: :request},
      {name: :update_application_maintenance_configuration, input: UpdateApplicationMaintenanceConfigurationRequest, output: UpdateApplicationMaintenanceConfigurationResponse, kind: :request},
    }
  end
end
