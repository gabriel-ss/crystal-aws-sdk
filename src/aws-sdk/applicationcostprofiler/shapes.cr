require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ApplicationCostProfiler
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class DeleteReportDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. ID of the report to delete.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :label, wire: "reportId"}

    define_shape_methods
  end

  class DeleteReportDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the report that was deleted.
    member report_id : ::String, "reportId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationCostProfiler::Format, Format,
    {Csv, "CSV", ""},
    {Parquet, "PARQUET", ""},
  )

  class GetReportDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the report to retrieve.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :label, wire: "reportId"}

    define_shape_methods
  end

  class GetReportDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the report retrieved.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # Description of the report.
    member report_description : ::String, "reportDescription", required: true

    # **Required.**
    # Cadence used to generate the report.
    member report_frequency : (AWS::ApplicationCostProfiler::ReportFrequency | ::String), "reportFrequency", converter: AWS::ApplicationCostProfiler::Converters::ReportFrequency, required: true

    # **Required.**
    # Format of the generated report.
    member format : (AWS::ApplicationCostProfiler::Format | ::String), "format", converter: AWS::ApplicationCostProfiler::Converters::Format, required: true

    # **Required.**
    # Amazon Simple Storage Service (Amazon S3) location where the report is
    # uploaded.
    member destination_s3_location : AWS::ApplicationCostProfiler::S3Location, "destinationS3Location", required: true

    # **Required.**
    # Timestamp (milliseconds) when this report definition was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp (milliseconds) when this report definition was last updated.
    member last_updated : ::Time, "lastUpdated", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class ImportApplicationUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon S3 location to import application usage data from.
    member source_s3_location : AWS::ApplicationCostProfiler::SourceS3Location, "sourceS3Location", required: true

    define_shape_methods
  end

  class ImportApplicationUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the import request.
    member import_id : ::String, "importId", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListReportDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token value from a previous call to access the next page of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListReportDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retrieved reports.
    member report_definitions : ::Array(AWS::ApplicationCostProfiler::ReportDefinition), "reportDefinitions"

    # The value of the next token, if it exists. Null if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class PutReportDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. ID of the report. You can choose any valid string matching
    # the pattern for the ID.
    member report_id : ::String, "reportId", required: true

    # **Required.**
    # Required. Description of the report.
    member report_description : ::String, "reportDescription", required: true

    # **Required.**
    # Required. The cadence to generate the report.
    member report_frequency : (AWS::ApplicationCostProfiler::ReportFrequency | ::String), "reportFrequency", converter: AWS::ApplicationCostProfiler::Converters::ReportFrequency, required: true

    # **Required.**
    # Required. The format to use for the generated report.
    member format : (AWS::ApplicationCostProfiler::Format | ::String), "format", converter: AWS::ApplicationCostProfiler::Converters::Format, required: true

    # **Required.**
    # Required. Amazon Simple Storage Service (Amazon S3) location where
    # Application Cost Profiler uploads the report.
    member destination_s3_location : AWS::ApplicationCostProfiler::S3Location, "destinationS3Location", required: true

    define_shape_methods
  end

  class PutReportDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the report.
    member report_id : ::String, "reportId"

    define_shape_methods
  end

  # The configuration of a report in AWS Application Cost Profiler.
  class ReportDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the report.
    member report_id : ::String, "reportId"

    # Description of the report
    member report_description : ::String, "reportDescription"

    # The cadence at which the report is generated.
    member report_frequency : (AWS::ApplicationCostProfiler::ReportFrequency | ::String), "reportFrequency", converter: AWS::ApplicationCostProfiler::Converters::ReportFrequency

    # The format used for the generated reports.
    member format : (AWS::ApplicationCostProfiler::Format | ::String), "format", converter: AWS::ApplicationCostProfiler::Converters::Format

    # The location in Amazon Simple Storage Service (Amazon S3) the reports
    # should be saved to.
    member destination_s3_location : AWS::ApplicationCostProfiler::S3Location, "destinationS3Location"

    # Timestamp (milliseconds) when this report definition was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Timestamp (milliseconds) when this report definition was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ApplicationCostProfiler::ReportFrequency, ReportFrequency,
    {Monthly, "MONTHLY", ""},
    {Daily, "DAILY", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ApplicationCostProfiler::S3BucketRegion, S3BucketRegion,
    {ApEast1, "ap-east-1", ""},
    {MeSouth1, "me-south-1", ""},
    {EuSouth1, "eu-south-1", ""},
    {AfSouth1, "af-south-1", ""},
  )

  # Represents the Amazon Simple Storage Service (Amazon S3) location where
  # AWS Application Cost Profiler reports are generated and then written to.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the S3 bucket.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # Prefix for the location to write to.
    member prefix : ::String, "prefix", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request exceeds one or more of the service quotas.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Represents the Amazon Simple Storage Service (Amazon S3) location where
  # usage data is read from.
  class SourceS3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the bucket.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # Key of the object.
    member key : ::String, "key", required: true

    # Region of the bucket. Only required for Regions that are disabled by
    # default. For more infomration about Regions that are disabled by
    # default, see [Enabling a
    # Region](https://docs.aws.amazon.com/general/latest/gr/rande-manage.html#rande-manage-enable)
    # in the *AWS General Reference guide*.
    member region : (AWS::ApplicationCostProfiler::S3BucketRegion | ::String), "region", converter: AWS::ApplicationCostProfiler::Converters::S3BucketRegion

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The calls to AWS Application Cost Profiler API are throttled. The
  # request was denied.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UpdateReportDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required. ID of the report to update.
    member report_id : ::String, "reportId", ignore_serialize: true, required: true, http: {location: :label, wire: "reportId"}

    # **Required.**
    # Required. Description of the report.
    member report_description : ::String, "reportDescription", required: true

    # **Required.**
    # Required. The cadence to generate the report.
    member report_frequency : (AWS::ApplicationCostProfiler::ReportFrequency | ::String), "reportFrequency", converter: AWS::ApplicationCostProfiler::Converters::ReportFrequency, required: true

    # **Required.**
    # Required. The format to use for the generated report.
    member format : (AWS::ApplicationCostProfiler::Format | ::String), "format", converter: AWS::ApplicationCostProfiler::Converters::Format, required: true

    # **Required.**
    # Required. Amazon Simple Storage Service (Amazon S3) location where
    # Application Cost Profiler uploads the report.
    member destination_s3_location : AWS::ApplicationCostProfiler::S3Location, "destinationS3Location", required: true

    define_shape_methods
  end

  class UpdateReportDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the report.
    member report_id : ::String, "reportId"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints for the API.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
