require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CostandUsageReportService
  # The region of the S3 bucket that Amazon Web Services delivers the report
  # into.
  ::AWS::Core.define_aws_enum(::AWS::CostandUsageReportService::AWSRegion, AWSRegion,
    {CapeTown, "af-south-1", ""},
    {HongKong, "ap-east-1", ""},
    {Mumbai, "ap-south-1", ""},
    {Hyderabad, "ap-south-2", ""},
    {Singapore, "ap-southeast-1", ""},
    {Sydney, "ap-southeast-2", ""},
    {Jakarta, "ap-southeast-3", ""},
    {Tokyo, "ap-northeast-1", ""},
    {Seoul, "ap-northeast-2", ""},
    {Osaka, "ap-northeast-3", ""},
    {CanadaCentral, "ca-central-1", ""},
    {Frankfurt, "eu-central-1", ""},
    {Zurich, "eu-central-2", ""},
    {Ireland, "eu-west-1", ""},
    {London, "eu-west-2", ""},
    {Paris, "eu-west-3", ""},
    {Stockholm, "eu-north-1", ""},
    {Milano, "eu-south-1", ""},
    {Spain, "eu-south-2", ""},
    {Uae, "me-central-1", ""},
    {Bahrain, "me-south-1", ""},
    {SaoPaulo, "sa-east-1", ""},
    {UsStandard, "us-east-1", ""},
    {Ohio, "us-east-2", ""},
    {NorthernCalifornia, "us-west-1", ""},
    {Oregon, "us-west-2", ""},
    {Beijing, "cn-north-1", ""},
    {Ningxia, "cn-northwest-1", ""},
  )

  # The types of manifest that you want Amazon Web Services to create for
  # this report.
  ::AWS::Core.define_aws_enum(::AWS::CostandUsageReportService::AdditionalArtifact, AdditionalArtifact,
    {Redshift, "REDSHIFT", ""},
    {Quicksight, "QUICKSIGHT", ""},
    {Athena, "ATHENA", ""},
  )

  # The compression format that Amazon Web Services uses for the report.
  ::AWS::Core.define_aws_enum(::AWS::CostandUsageReportService::CompressionFormat, CompressionFormat,
    {Zip, "ZIP", ""},
    {Gzip, "GZIP", ""},
    {Parquet, "Parquet", ""},
  )

  # Deletes the specified report.
  class DeleteReportDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the report that you want to delete. The name must be
    # unique, is case sensitive, and can't include spaces.
    member report_name : ::String, "ReportName", required: true

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200
  # response.
  class DeleteReportDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member response_message : ::String, "ResponseMessage"

    define_shape_methods
  end

  # Requests a Amazon Web Services Cost and Usage Report list owned by the
  # account.
  class DescribeReportDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member max_results : ::Int32, "MaxResults"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200
  # response.
  class DescribeReportDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Web Services Cost and Usage Report list owned by the
    # account.
    member report_definitions : ::Array(AWS::CostandUsageReportService::ReportDefinition), "ReportDefinitions"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct DuplicateReportNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A report with the specified name already exists in the account. Specify
  # a different report name.
  class DuplicateReportNameException < ServiceError
    json_error DuplicateReportNameExceptionPayload, message: message, message_key: "Message"
  end

  struct InternalErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error on the server occurred during the processing of your request.
  # Try again later.
  class InternalErrorException < ServiceError
    json_error InternalErrorExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CostandUsageReportService::LastStatus, LastStatus,
    {Success, "SUCCESS", ""},
    {ErrorPermissions, "ERROR_PERMISSIONS", ""},
    {ErrorNoBucket, "ERROR_NO_BUCKET", ""},
  )

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The report name of the report definition that tags are to be returned
    # for.
    member report_name : ::String, "ReportName", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags assigned to the report definition resource.
    member tags : ::Array(AWS::CostandUsageReportService::Tag), "Tags"

    define_shape_methods
  end

  class ModifyReportDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member report_name : ::String, "ReportName", required: true

    # **Required.**
    member report_definition : AWS::CostandUsageReportService::ReportDefinition, "ReportDefinition", required: true

    define_shape_methods
  end

  class ModifyReportDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Creates a Cost and Usage Report.
  class PutReportDefinitionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents the output of the PutReportDefinition operation. The
    # content consists of the detailed metadata and data file information.
    member report_definition : AWS::CostandUsageReportService::ReportDefinition, "ReportDefinition", required: true

    # The tags to be assigned to the report definition resource.
    member tags : ::Array(AWS::CostandUsageReportService::Tag), "Tags"

    define_shape_methods
  end

  # If the action is successful, the service sends back an HTTP 200 response
  # with an empty HTTP body.
  class PutReportDefinitionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The definition of Amazon Web Services Cost and Usage Report. You can
  # specify the report name, time unit, report format, compression format,
  # S3 bucket, additional artifacts, and schema elements in the definition.
  class ReportDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member report_name : ::String, "ReportName", required: true

    # **Required.**
    member time_unit : (AWS::CostandUsageReportService::TimeUnit | ::String), "TimeUnit", converter: AWS::CostandUsageReportService::Converters::TimeUnit, required: true

    # **Required.**
    member format : (AWS::CostandUsageReportService::ReportFormat | ::String), "Format", converter: AWS::CostandUsageReportService::Converters::ReportFormat, required: true

    # **Required.**
    member compression : (AWS::CostandUsageReportService::CompressionFormat | ::String), "Compression", converter: AWS::CostandUsageReportService::Converters::CompressionFormat, required: true

    # **Required.**
    # A list of strings that indicate additional content that Amazon Web
    # Services includes in the report, such as individual resource IDs.
    member additional_schema_elements : ::Array((AWS::CostandUsageReportService::SchemaElement | ::String)), "AdditionalSchemaElements", converter: ::JSON::ArrayConverter(AWS::CostandUsageReportService::Converters::SchemaElement), required: true

    # **Required.**
    member s3_bucket : ::String, "S3Bucket", required: true

    # **Required.**
    member s3_prefix : ::String, "S3Prefix", required: true

    # **Required.**
    member s3_region : (AWS::CostandUsageReportService::AWSRegion | ::String), "S3Region", converter: AWS::CostandUsageReportService::Converters::AWSRegion, required: true

    # A list of manifests that you want Amazon Web Services to create for
    # this report.
    member additional_artifacts : ::Array((AWS::CostandUsageReportService::AdditionalArtifact | ::String)), "AdditionalArtifacts", converter: ::JSON::ArrayConverter(AWS::CostandUsageReportService::Converters::AdditionalArtifact)

    # Whether you want Amazon Web Services to update your reports after they
    # have been finalized if Amazon Web Services detects charges related to
    # previous months. These charges can include refunds, credits, or
    # support fees.
    member refresh_closed_reports : ::Bool, "RefreshClosedReports"

    # Whether you want Amazon Web Services to overwrite the previous version
    # of each report or to deliver the report in addition to the previous
    # versions.
    member report_versioning : (AWS::CostandUsageReportService::ReportVersioning | ::String), "ReportVersioning", converter: AWS::CostandUsageReportService::Converters::ReportVersioning

    # The Amazon resource name of the billing view. The `BillingViewArn` is
    # needed to create Amazon Web Services Cost and Usage Report for each
    # billing group maintained in the Amazon Web Services Billing Conductor
    # service. The `BillingViewArn` for a billing group can be constructed
    # as:
    # `arn:aws:billing::payer-account-id:billingview/billing-group-primary-account-id`
    member billing_view_arn : ::String, "BillingViewArn"

    # The status of the report.
    member report_status : AWS::CostandUsageReportService::ReportStatus, "ReportStatus"

    define_shape_methods
  end

  # The format that Amazon Web Services saves the report in.
  ::AWS::Core.define_aws_enum(::AWS::CostandUsageReportService::ReportFormat, ReportFormat,
    {Csv, "textORcsv", ""},
    {Parquet, "Parquet", ""},
  )

  struct ReportLimitReachedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This account already has five reports defined. To define a new report,
  # you must delete an existing report.
  class ReportLimitReachedException < ServiceError
    json_error ReportLimitReachedExceptionPayload, message: message, message_key: "Message"
  end

  # A two element dictionary with a `lastDelivery` and `lastStatus` key
  # whose values describe the date and status of the last delivered report
  # for a particular report definition.
  class ReportStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A timestamp that gives the date of a report delivery.
    member last_delivery : ::String, "lastDelivery"

    # An enum that gives the status of a report delivery.
    member last_status : (AWS::CostandUsageReportService::LastStatus | ::String), "lastStatus", converter: AWS::CostandUsageReportService::Converters::LastStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostandUsageReportService::ReportVersioning, ReportVersioning,
    {CreateNewReport, "CREATE_NEW_REPORT", ""},
    {OverwriteReport, "OVERWRITE_REPORT", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified report (`ReportName`) in the request doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Whether or not Amazon Web Services includes resource IDs in the report.
  ::AWS::Core.define_aws_enum(::AWS::CostandUsageReportService::SchemaElement, SchemaElement,
    {Resources, "RESOURCES", ""},
    {SplitCostAllocationData, "SPLIT_COST_ALLOCATION_DATA", ""},
    {ManualDiscountCompatibility, "MANUAL_DISCOUNT_COMPATIBILITY", ""},
  )

  # Describes a tag. A tag is a key-value pair. You can add up to 50 tags to
  # a report definition.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the tag. Tag keys are case sensitive. Each report
    # definition can only have up to one tag with the same key. If you try
    # to add an existing tag with the same key, the existing tag value will
    # be updated to the new value.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag. Tag values are case-sensitive. This can be an
    # empty string.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The report name of the report definition that tags are to be
    # associated with.
    member report_name : ::String, "ReportName", required: true

    # **Required.**
    # The tags to be assigned to the report definition resource.
    member tags : ::Array(AWS::CostandUsageReportService::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The length of time covered by the report.
  ::AWS::Core.define_aws_enum(::AWS::CostandUsageReportService::TimeUnit, TimeUnit,
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
    {Monthly, "MONTHLY", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The report name of the report definition that tags are to be
    # disassociated from.
    member report_name : ::String, "ReportName", required: true

    # **Required.**
    # The tags to be disassociated from the report definition resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
