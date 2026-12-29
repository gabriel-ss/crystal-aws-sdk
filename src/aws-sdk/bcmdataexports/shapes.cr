require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BCMDataExports
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Includes basic information for a data column such as its description,
  # name, and type.
  class Column
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The column name.
    member name : ::String, "Name"

    # The kind of data a column stores.
    member type_ : ::String, "Type"

    # The description for a column.
    member description : ::String, "Description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::CompressionOption, CompressionOption,
    {Gzip, "GZIP", ""},
    {Parquet, "PARQUET", ""},
    {Zip, "ZIP", ""},
  )

  class CreateExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the export, including data query, name, description,
    # and destination configuration.
    member export : AWS::BCMDataExports::Export, "Export", required: true

    # An optional list of tags to associate with the specified export. Each
    # tag consists of a key and a value, and each key must be unique for the
    # resource.
    member resource_tags : ::Array(AWS::BCMDataExports::ResourceTag), "ResourceTags"

    define_shape_methods
  end

  class CreateExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn"

    define_shape_methods
  end

  # The SQL query of column selections and row filters from the data table
  # you want.
  class DataQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The query statement.
    member query_statement : ::String, "QueryStatement", required: true

    # The table configuration.
    member table_configurations : ::Hash(::String, ::Hash(::String, ::String)), "TableConfigurations"

    define_shape_methods
  end

  class DeleteExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn", required: true

    define_shape_methods
  end

  class DeleteExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn"

    define_shape_methods
  end

  # The destinations used for data exports.
  class DestinationConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object that describes the destination of the data exports file.
    member s3_destination : AWS::BCMDataExports::S3Destination, "S3Destination", required: true

    define_shape_methods
  end

  # The reference for the data export update.
  class ExecutionReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID for this specific execution.
    member execution_id : ::String, "ExecutionId", required: true

    # **Required.**
    # The status of this specific execution.
    member execution_status : AWS::BCMDataExports::ExecutionStatus, "ExecutionStatus", required: true

    define_shape_methods
  end

  # The status of the execution.
  class ExecutionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code for the status of the execution.
    member status_code : (AWS::BCMDataExports::ExecutionStatusCode | ::String), "StatusCode", converter: AWS::BCMDataExports::Converters::ExecutionStatusCode

    # The reason for the failed status.
    member status_reason : (AWS::BCMDataExports::ExecutionStatusReason | ::String), "StatusReason", converter: AWS::BCMDataExports::Converters::ExecutionStatusReason

    # The time when the execution was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The time when the execution was completed.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    # The time when the execution was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::ExecutionStatusCode, ExecutionStatusCode,
    {InitiationInProcess, "INITIATION_IN_PROCESS", ""},
    {QueryQueued, "QUERY_QUEUED", ""},
    {QueryInProcess, "QUERY_IN_PROCESS", ""},
    {QueryFailure, "QUERY_FAILURE", ""},
    {DeliveryInProcess, "DELIVERY_IN_PROCESS", ""},
    {DeliverySuccess, "DELIVERY_SUCCESS", ""},
    {DeliveryFailure, "DELIVERY_FAILURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::ExecutionStatusReason, ExecutionStatusReason,
    {InsufficientPermission, "INSUFFICIENT_PERMISSION", ""},
    {BillOwnerChanged, "BILL_OWNER_CHANGED", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  # The details that are available for an export.
  class Export
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of this specific data export.
    member name : ::String, "Name", required: true

    # **Required.**
    # The data query for this specific data export.
    member data_query : AWS::BCMDataExports::DataQuery, "DataQuery", required: true

    # **Required.**
    # The destination configuration for this specific data export.
    member destination_configurations : AWS::BCMDataExports::DestinationConfigurations, "DestinationConfigurations", required: true

    # **Required.**
    # The cadence for Amazon Web Services to update the export in your S3
    # bucket.
    member refresh_cadence : AWS::BCMDataExports::RefreshCadence, "RefreshCadence", required: true

    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn"

    # The description for this specific data export.
    member description : ::String, "Description"

    define_shape_methods
  end

  # The reference details for a given export.
  class ExportReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn", required: true

    # **Required.**
    # The name of this specific data export.
    member export_name : ::String, "ExportName", required: true

    # **Required.**
    # The status of this specific data export.
    member export_status : AWS::BCMDataExports::ExportStatus, "ExportStatus", required: true

    define_shape_methods
  end

  # The status of the data export.
  class ExportStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code for the request.
    member status_code : (AWS::BCMDataExports::ExportStatusCode | ::String), "StatusCode", converter: AWS::BCMDataExports::Converters::ExportStatusCode

    # The description for the status code.
    member status_reason : (AWS::BCMDataExports::ExecutionStatusReason | ::String), "StatusReason", converter: AWS::BCMDataExports::Converters::ExecutionStatusReason

    # The timestamp of when the export was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when the export was updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when the export was last generated.
    member last_refreshed_at : ::Time, "LastRefreshedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::ExportStatusCode, ExportStatusCode,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::FormatOption, FormatOption,
    {TextOrCsv, "TEXT_OR_CSV", ""},
    {Parquet, "PARQUET", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::FrequencyOption, FrequencyOption,
    {Synchronous, "SYNCHRONOUS", ""},
  )

  class GetExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Export object that generated
    # this specific execution.
    member export_arn : ::String, "ExportArn", required: true

    # **Required.**
    # The ID for this specific execution.
    member execution_id : ::String, "ExecutionId", required: true

    define_shape_methods
  end

  class GetExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for this specific execution.
    member execution_id : ::String, "ExecutionId"

    # The export data for this specific execution. This export data is a
    # snapshot from when the execution was generated. The data could be
    # different from the current export data if the export was updated since
    # the execution was generated.
    member export : AWS::BCMDataExports::Export, "Export"

    # The status of this specific execution.
    member execution_status : AWS::BCMDataExports::ExecutionStatus, "ExecutionStatus"

    define_shape_methods
  end

  class GetExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn", required: true

    define_shape_methods
  end

  class GetExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data for this specific export.
    member export : AWS::BCMDataExports::Export, "Export"

    # The status of this specific export.
    member export_status : AWS::BCMDataExports::ExportStatus, "ExportStatus"

    define_shape_methods
  end

  class GetTableRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the table.
    member table_name : ::String, "TableName", required: true

    # TableProperties are additional configurations you can provide to
    # change the data and schema of a table. Each table can have different
    # TableProperties. Tables are not required to have any TableProperties.
    # Each table property has a default value that it assumes if not
    # specified.
    member table_properties : ::Hash(::String, ::String), "TableProperties"

    define_shape_methods
  end

  class GetTableResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the table.
    member table_name : ::String, "TableName"

    # The table description.
    member description : ::String, "Description"

    # TableProperties are additional configurations you can provide to
    # change the data and schema of a table. Each table can have different
    # TableProperties. Tables are not required to have any TableProperties.
    # Each table property has a default value that it assumes if not
    # specified.
    member table_properties : ::Hash(::String, ::String), "TableProperties"

    # The schema of the table.
    member schema : ::Array(AWS::BCMDataExports::Column), "Schema"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # An error on the server occurred during the processing of your request.
  # Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn", required: true

    # The maximum number of objects that are returned for the request.
    member max_results : ::Int32, "MaxResults"

    # The token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of executions.
    member executions : ::Array(AWS::BCMDataExports::ExecutionReference), "Executions"

    # The token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of objects that are returned for the request.
    member max_results : ::Int32, "MaxResults"

    # The token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListExportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the exports, including name and export status.
    member exports : ::Array(AWS::BCMDataExports::ExportReference), "Exports"

    # The token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of objects that are returned for the request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tables.
    member tables : ::Array(AWS::BCMDataExports::Table), "Tables"

    # The token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # The maximum number of objects that are returned for the request.
    member max_results : ::Int32, "MaxResults"

    # The token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An optional list of tags to associate with the specified export. Each
    # tag consists of a key and a value, and each key must be unique for the
    # resource.
    member resource_tags : ::Array(AWS::BCMDataExports::ResourceTag), "ResourceTags"

    # The token to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::OverwriteOption, OverwriteOption,
    {CreateNewReport, "CREATE_NEW_REPORT", ""},
    {OverwriteReport, "OVERWRITE_REPORT", ""},
  )

  # The cadence for Amazon Web Services to update the data export in your S3
  # bucket.
  class RefreshCadence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The frequency that data exports are updated. The export refreshes each
    # time the source data updates, up to three times daily.
    member frequency : (AWS::BCMDataExports::FrequencyOption | ::String), "Frequency", converter: AWS::BCMDataExports::Converters::FrequencyOption, required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The identifier of the resource that was not found.
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # The type of the resource that was not found.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The specified Amazon Resource Name (ARN) in the request doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The tag structure that contains a tag key and value.
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key that's associated with the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value that's associated with the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Describes the destination Amazon Simple Storage Service (Amazon S3)
  # bucket name and object keys of a data exports file.
  class S3Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Amazon S3 bucket used as the destination of a data
    # export file.
    member s3_bucket : ::String, "S3Bucket", required: true

    # **Required.**
    # The S3 path prefix you want prepended to the name of your data export.
    member s3_prefix : ::String, "S3Prefix", required: true

    # **Required.**
    # The S3 bucket Region.
    member s3_region : ::String, "S3Region", required: true

    # **Required.**
    # The output configuration for the data export.
    member s3_output_configurations : AWS::BCMDataExports::S3OutputConfigurations, "S3OutputConfigurations", required: true

    # The Amazon Web Services account ID that owns the S3 bucket used as the
    # destination for the data export.
    member s3_bucket_owner : ::String, "S3BucketOwner"

    define_shape_methods
  end

  # The compression type, file format, and overwrite preference for the data
  # export.
  class S3OutputConfigurations
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The output type for the data export.
    member output_type : (AWS::BCMDataExports::S3OutputType | ::String), "OutputType", converter: AWS::BCMDataExports::Converters::S3OutputType, required: true

    # **Required.**
    # The file format for the data export.
    member format : (AWS::BCMDataExports::FormatOption | ::String), "Format", converter: AWS::BCMDataExports::Converters::FormatOption, required: true

    # **Required.**
    # The compression type for the data export.
    member compression : (AWS::BCMDataExports::CompressionOption | ::String), "Compression", converter: AWS::BCMDataExports::Converters::CompressionOption, required: true

    # **Required.**
    # The rule to follow when generating a version of the data export file.
    # You have the choice to overwrite the previous version or to be
    # delivered in addition to the previous versions. Overwriting exports
    # can save on Amazon S3 storage costs. Creating new export versions
    # allows you to track the changes in cost and usage data over time.
    member overwrite : (AWS::BCMDataExports::OverwriteOption | ::String), "Overwrite", converter: AWS::BCMDataExports::Converters::OverwriteOption, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::S3OutputType, S3OutputType,
    {Custom, "CUSTOM", ""},
    {Athena, "ATHENA", ""},
    {Redshift, "REDSHIFT", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The quota code that was exceeded.
    member quota_code : ::String, "QuotaCode"

    # **Required.**
    # The service code that exceeded quota. It will always be
    # “AWSBillingAndCostManagementDataExports”.
    member service_code : ::String, "ServiceCode"

    # The identifier of the resource that exceeded quota.
    member resource_id : ::String, "ResourceId"

    # The type of the resource that exceeded quota.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # You've reached the limit on the number of resources you can create, or
  # exceeded the size of an individual resource.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The details for the data export table.
  class Table
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the table.
    member table_name : ::String, "TableName"

    # The description for the table.
    member description : ::String, "Description"

    # The properties for the table.
    member table_properties : ::Array(AWS::BCMDataExports::TablePropertyDescription), "TableProperties"

    define_shape_methods
  end

  # The properties for the data export table.
  class TablePropertyDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the table.
    member name : ::String, "Name"

    # The valid values for the table.
    member valid_values : ::Array(::String), "ValidValues"

    # The default value for the table.
    member default_value : ::String, "DefaultValue"

    # The description for the table.
    member description : ::String, "Description"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tags to associate with the resource. Each tag consists of a key
    # and a value, and each key must be unique for the resource.
    member resource_tags : ::Array(AWS::BCMDataExports::ResourceTag), "ResourceTags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The quota code that exceeded the throttling limit.
    member quota_code : ::String, "QuotaCode"

    # The service code that exceeded the throttling limit. It will always be
    # “AWSBillingAndCostManagementDataExports”.
    member service_code : ::String, "ServiceCode"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The tag keys that are associated with the resource ARN.
    member resource_tag_keys : ::Array(::String), "ResourceTagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn", required: true

    # **Required.**
    # The name and query details for the export.
    member export : AWS::BCMDataExports::Export, "Export", required: true

    define_shape_methods
  end

  class UpdateExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for this export.
    member export_arn : ::String, "ExportArn"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The reason for the validation exception.
    member reason : (AWS::BCMDataExports::ValidationExceptionReason | ::String), "Reason", converter: AWS::BCMDataExports::Converters::ValidationExceptionReason

    # The list of fields that are invalid.
    member fields : ::Array(AWS::BCMDataExports::ValidationExceptionField), "Fields"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # The input failed to meet the constraints specified by the Amazon Web
  # Services service in a specified field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name where the invalid entry was detected.
    member name : ::String, "Name", required: true

    # **Required.**
    # A message with the reason for the validation exception error.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMDataExports::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
