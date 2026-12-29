require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeGuruSecurity
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the error.
    member error_code : ::String, "errorCode"

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # The identifier for the resource you don't have access to.
    member resource_id : ::String, "resourceId"

    # The type of resource you don't have access to.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # A summary of findings metrics for an account on a specified date.
  class AccountFindingsMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date from which the findings metrics were retrieved.
    member date : ::Time, "date", converter: AWS::JSON::EpochSecondsConverter

    # The number of new findings of each severity on the specified date.
    member new_findings : AWS::CodeGuruSecurity::FindingMetricsValuePerSeverity, "newFindings"

    # The number of closed findings of each severity on the specified date.
    member closed_findings : AWS::CodeGuruSecurity::FindingMetricsValuePerSeverity, "closedFindings"

    # The number of open findings of each severity as of the specified date.
    member open_findings : AWS::CodeGuruSecurity::FindingMetricsValuePerSeverity, "openFindings"

    # The average time in days it takes to close findings of each severity
    # as of a specified date.
    member mean_time_to_close : AWS::CodeGuruSecurity::FindingMetricsValuePerSeverity, "meanTimeToClose"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruSecurity::AnalysisType, AnalysisType,
    {Security, "Security", ""},
    {All, "All", ""},
  )

  # Contains information about the error that caused a finding to fail to be
  # retrieved.
  class BatchGetFindingsError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scan that generated the finding.
    member scan_name : ::String, "scanName", required: true

    # **Required.**
    # The finding ID of the finding that was not fetched.
    member finding_id : ::String, "findingId", required: true

    # **Required.**
    # A code associated with the type of error.
    member error_code : (AWS::CodeGuruSecurity::ErrorCode | ::String), "errorCode", converter: AWS::CodeGuruSecurity::Converters::ErrorCode, required: true

    # **Required.**
    # Describes the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of finding identifiers. Each identifier consists of a
    # `scanName` and a `findingId`. You retrieve the `findingId` when you
    # call `GetFindings`.
    member finding_identifiers : ::Array(AWS::CodeGuruSecurity::FindingIdentifier), "findingIdentifiers", required: true

    define_shape_methods
  end

  class BatchGetFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of all findings which were successfully fetched.
    member findings : ::Array(AWS::CodeGuruSecurity::Finding), "findings", required: true

    # **Required.**
    # A list of errors for individual findings which were not fetched. Each
    # BatchGetFindingsError contains the `scanName`, `findingId`,
    # `errorCode` and error `message`.
    member failed_findings : ::Array(AWS::CodeGuruSecurity::BatchGetFindingsError), "failedFindings", required: true

    define_shape_methods
  end

  # Information about a finding category with open findings.
  class CategoryWithFindingNum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the finding category. A finding category is determined by
    # the detector that detected the finding.
    member category_name : ::String, "categoryName"

    # The number of open findings in the category.
    member finding_number : ::Int32, "findingNumber"

    define_shape_methods
  end

  # The line of code where a finding was detected.
  class CodeLine
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code line number.
    member number : ::Int32, "number"

    # The code that contains a vulnerability.
    member content : ::String, "content"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the error.
    member error_code : ::String, "errorCode"

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # **Required.**
    # The identifier for the service resource associated with the request.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource associated with the request.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The idempotency token for the request. Amazon CodeGuru Security uses
    # this value to prevent the accidental creation of duplicate scans if
    # there are failures and retries.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The identifier for the resource object to be scanned.
    member resource_id : AWS::CodeGuruSecurity::ResourceId::Type, "resourceId", converter: AWS::CodeGuruSecurity::ResourceId, required: true

    # **Required.**
    # The unique name that CodeGuru Security uses to track revisions across
    # multiple scans of the same resource. Only allowed for a `STANDARD`
    # scan type.
    member scan_name : ::String, "scanName", required: true

    # The type of scan, either `Standard` or `Express`. Defaults to
    # `Standard` type if missing.
    #
    # `Express` scans run on limited resources and use a limited set of
    # detectors to analyze your code in near-real time. `Standard` scans
    # have standard resource limits and use the full set of detectors to
    # analyze your code.
    member scan_type : (AWS::CodeGuruSecurity::ScanType | ::String), "scanType", converter: AWS::CodeGuruSecurity::Converters::ScanType

    # The type of analysis you want CodeGuru Security to perform in the
    # scan, either `Security` or `All`. The `Security` type only generates
    # findings related to security. The `All` type generates both security
    # findings and quality findings. Defaults to `Security` type if missing.
    member analysis_type : (AWS::CodeGuruSecurity::AnalysisType | ::String), "analysisType", converter: AWS::CodeGuruSecurity::Converters::AnalysisType

    # An array of key-value pairs used to tag a scan. A tag is a custom
    # attribute label with two parts:
    #
    # - A tag key. For example, `CostCenter`, `Environment`, or `Secret`.
    #   Tag keys are case sensitive.
    # - An optional tag value field. For example, `111122223333`,
    #   `Production`, or a team name. Omitting the tag value is the same as
    #   using an empty string. Tag values are case sensitive.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scan.
    member scan_name : ::String, "scanName", required: true

    # **Required.**
    # UUID that identifies the individual scan run.
    member run_id : ::String, "runId", required: true

    # **Required.**
    # The identifier for the resource object that contains resources that
    # were scanned.
    member resource_id : AWS::CodeGuruSecurity::ResourceId::Type, "resourceId", converter: AWS::CodeGuruSecurity::ResourceId, required: true

    # **Required.**
    # The current state of the scan. Returns either `InProgress`,
    # `Successful`, or `Failed`.
    member scan_state : (AWS::CodeGuruSecurity::ScanState | ::String), "scanState", converter: AWS::CodeGuruSecurity::Converters::ScanState, required: true

    # The ARN for the scan name.
    member scan_name_arn : ::String, "scanNameArn"

    define_shape_methods
  end

  class CreateUploadUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the scan that will use the uploaded resource. CodeGuru
    # Security uses the unique scan name to track revisions across multiple
    # scans of the same resource. Use this `scanName` when you call
    # `CreateScan` on the code resource you upload to this URL.
    member scan_name : ::String, "scanName", required: true

    define_shape_methods
  end

  class CreateUploadUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A pre-signed S3 URL. You can upload the code file you want to scan
    # with the required `requestHeaders` using any HTTP client.
    member s3_url : ::String, "s3Url", required: true

    # **Required.**
    # A set of key-value pairs that contain the required headers when
    # uploading your resource.
    member request_headers : ::Hash(::String, ::String), "requestHeaders", required: true

    # **Required.**
    # The identifier for the uploaded code resource. Pass this to
    # `CreateScan` to use the uploaded resources.
    member code_artifact_id : ::String, "codeArtifactId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3_url="
      io << "[REDACTED]"
      io << ", request_headers="
      io << "[REDACTED]"
      io << ", code_artifact_id="
      @code_artifact_id.inspect(io)
      io << ">"
    end
  end

  # Information about the encryption configuration for an account. Required
  # to call `UpdateAccountConfiguration`.
  class EncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The KMS key ARN that is used for encryption. If an AWS-managed key is
    # used for encryption, returns empty.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruSecurity::ErrorCode, ErrorCode,
    {DuplicateIdentifier, "DUPLICATE_IDENTIFIER", ""},
    {ItemDoesNotExist, "ITEM_DOES_NOT_EXIST", ""},
    {InternalError, "INTERNAL_ERROR", ""},
    {InvalidFindingId, "INVALID_FINDING_ID", ""},
    {InvalidScanName, "INVALID_SCAN_NAME", ""},
  )

  # Information about the location of security vulnerabilities that Amazon
  # CodeGuru Security detected in your code.
  class FilePath
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the file.
    member name : ::String, "name"

    # The path to the resource with the security vulnerability.
    member path : ::String, "path"

    # The first line number of the code snippet where the security
    # vulnerability appears in your code.
    member start_line : ::Int32, "startLine"

    # The last line number of the code snippet where the security
    # vulnerability appears in your code.
    member end_line : ::Int32, "endLine"

    # A list of `CodeLine` objects that describe where the security
    # vulnerability appears in your code.
    member code_snippet : ::Array(AWS::CodeGuruSecurity::CodeLine), "codeSnippet"

    define_shape_methods
  end

  # Information about a finding that was detected in your code.
  class Finding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time when the finding was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # A description of the finding.
    member description : ::String, "description"

    # The identifier for the component that generated a finding such as
    # AmazonCodeGuruSecurity.
    member generator_id : ::String, "generatorId"

    # The identifier for a finding.
    member id : ::String, "id"

    # The time when the finding was last updated. Findings are updated when
    # you remediate them or when the finding code location changes.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The type of finding.
    member type_ : ::String, "type"

    # The status of the finding. A finding status can be open or closed.
    member status : (AWS::CodeGuruSecurity::Status | ::String), "status", converter: AWS::CodeGuruSecurity::Converters::Status

    # The resource where Amazon CodeGuru Security detected a finding.
    member resource : AWS::CodeGuruSecurity::Resource, "resource"

    # An object that describes the detected security vulnerability.
    member vulnerability : AWS::CodeGuruSecurity::Vulnerability, "vulnerability"

    # The severity of the finding. Severity can be critical, high, medium,
    # low, or informational. For information on severity levels, see
    # [Finding
    # severity](https://docs.aws.amazon.com/codeguru/latest/security-ug/findings-overview.html#severity-distribution)
    # in the *Amazon CodeGuru Security User Guide*.
    member severity : (AWS::CodeGuruSecurity::Severity | ::String), "severity", converter: AWS::CodeGuruSecurity::Converters::Severity

    # An object that contains the details about how to remediate a finding.
    member remediation : AWS::CodeGuruSecurity::Remediation, "remediation"

    # The title of the finding.
    member title : ::String, "title"

    # One or more tags or categorizations that are associated with a
    # detector. These tags are defined by type, programming language, or
    # other classification such as maintainability or consistency.
    member detector_tags : ::Array(::String), "detectorTags"

    # The identifier for the detector that detected the finding in your
    # code. A detector is a defined rule based on industry standards and AWS
    # best practices.
    member detector_id : ::String, "detectorId"

    # The name of the detector that identified the security vulnerability in
    # your code.
    member detector_name : ::String, "detectorName"

    # The identifier for the rule that generated the finding.
    member rule_id : ::String, "ruleId"

    define_shape_methods
  end

  # An object that contains information about a finding and the scan that
  # generated it.
  class FindingIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the scan that generated the finding.
    member scan_name : ::String, "scanName", required: true

    # **Required.**
    # The identifier for a finding.
    member finding_id : ::String, "findingId", required: true

    define_shape_methods
  end

  # A numeric value corresponding to the severity of a finding, such as the
  # number of open findings or the average time it takes to close findings
  # of a given severity.
  class FindingMetricsValuePerSeverity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A numeric value corresponding to an informational finding.
    member info : ::Float64, "info", converter: AWS::JSON::Float64Converter

    # A numeric value corresponding to a low severity finding.
    member low : ::Float64, "low", converter: AWS::JSON::Float64Converter

    # A numeric value corresponding to a medium severity finding.
    member medium : ::Float64, "medium", converter: AWS::JSON::Float64Converter

    # A numeric value corresponding to a high severity finding.
    member high : ::Float64, "high", converter: AWS::JSON::Float64Converter

    # A numeric value corresponding to a critical finding.
    member critical : ::Float64, "critical", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class GetAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An `EncryptionConfig` object that contains the KMS key ARN that is
    # used for encryption. By default, CodeGuru Security uses an AWS-managed
    # key for encryption. To specify your own key, call
    # `UpdateAccountConfiguration`. If you do not specify a customer-managed
    # key, returns empty.
    member encryption_config : AWS::CodeGuruSecurity::EncryptionConfig, "encryptionConfig", required: true

    define_shape_methods
  end

  class GetFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the scan you want to retrieve findings from.
    member scan_name : ::String, "scanName", ignore_serialize: true, required: true, http: {location: :label, wire: "scanName"}

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the `nextToken` value returned from
    # the previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in the response. Use this
    # parameter when paginating results. If additional results exist beyond
    # the number you specify, the `nextToken` element is returned in the
    # response. Use `nextToken` in a subsequent request to retrieve
    # additional results. If not specified, returns 1000 results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The status of the findings you want to get. Pass either `Open`,
    # `Closed`, or `All`.
    member status : (AWS::CodeGuruSecurity::Status | ::String), "status", converter: AWS::CodeGuruSecurity::Converters::Status, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class GetFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of findings generated by the specified scan.
    member findings : ::Array(AWS::CodeGuruSecurity::Finding), "findings"

    # A pagination token. You can use this in future calls to `GetFindings`
    # to continue listing results after the current page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetMetricsSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date you want to retrieve summary metrics from, rounded to the
    # nearest day. The date must be within the past two years.
    member date : ::Time, "date", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "date"}

    define_shape_methods
  end

  class GetMetricsSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The summary metrics from the specified date.
    member metrics_summary : AWS::CodeGuruSecurity::MetricsSummary, "metricsSummary"

    define_shape_methods
  end

  class GetScanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the scan you want to view details about.
    member scan_name : ::String, "scanName", ignore_serialize: true, required: true, http: {location: :label, wire: "scanName"}

    # UUID that identifies the individual scan run you want to view details
    # about. You retrieve this when you call the `CreateScan` operation.
    # Defaults to the latest scan run if missing.
    member run_id : ::String, "runId", ignore_serialize: true, http: {location: :query, wire: "runId"}

    define_shape_methods
  end

  class GetScanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the scan.
    member scan_name : ::String, "scanName", required: true

    # **Required.**
    # UUID that identifies the individual scan run.
    member run_id : ::String, "runId", required: true

    # **Required.**
    # The current state of the scan. Returns either `InProgress`,
    # `Successful`, or `Failed`.
    member scan_state : (AWS::CodeGuruSecurity::ScanState | ::String), "scanState", converter: AWS::CodeGuruSecurity::Converters::ScanState, required: true

    # **Required.**
    # The time the scan was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of analysis CodeGuru Security performed in the scan, either
    # `Security` or `All`. The `Security` type only generates findings
    # related to security. The `All` type generates both security findings
    # and quality findings.
    member analysis_type : (AWS::CodeGuruSecurity::AnalysisType | ::String), "analysisType", converter: AWS::CodeGuruSecurity::Converters::AnalysisType, required: true

    # The time when the scan was last updated. Only available for `STANDARD`
    # scan types.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of times a scan has been re-run on a revised resource.
    member number_of_revisions : ::Int64, "numberOfRevisions"

    # The ARN for the scan name.
    member scan_name_arn : ::String, "scanNameArn"

    # Details about the error that causes a scan to fail to be retrieved.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The internal error encountered by the server.
    member error : ::String, "error"

    # Description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The server encountered an internal error and is unable to complete the
  # request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListFindingsMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the `nextToken` value returned from
    # the previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in the response. Use this
    # parameter when paginating results. If additional results exist beyond
    # the number you specify, the `nextToken` element is returned in the
    # response. Use `nextToken` in a subsequent request to retrieve
    # additional results. If not specified, returns 1000 results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The start date of the interval which you want to retrieve metrics
    # from. Rounds to the nearest day.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startDate"}

    # **Required.**
    # The end date of the interval which you want to retrieve metrics from.
    # Round to the nearest day.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endDate"}

    define_shape_methods
  end

  class ListFindingsMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `AccountFindingsMetric` objects retrieved from the specified
    # time interval.
    member findings_metrics : ::Array(AWS::CodeGuruSecurity::AccountFindingsMetric), "findingsMetrics"

    # A pagination token. You can use this in future calls to
    # `ListFindingMetrics` to continue listing results after the current
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A token to use for paginating results that are returned in the
    # response. Set the value of this parameter to null for the first
    # request. For subsequent calls, use the `nextToken` value returned from
    # the previous request to continue listing results after the first page.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in the response. Use this
    # parameter when paginating results. If additional results exist beyond
    # the number you specify, the `nextToken` element is returned in the
    # response. Use `nextToken` in a subsequent request to retrieve
    # additional results. If not specified, returns 100 results.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListScansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `ScanSummary` objects with information about all scans in an
    # account.
    member summaries : ::Array(AWS::CodeGuruSecurity::ScanSummary), "summaries"

    # A pagination token. You can use this in future calls to `ListScans` to
    # continue listing results after the current page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `ScanName` object. You can retrieve this ARN by calling
    # `CreateScan`, `ListScans`, or `GetScan`.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key-value pairs used to tag an existing scan. A tag is a
    # custom attribute label with two parts:
    #
    # - A tag key. For example, `CostCenter`, `Environment`, or `Secret`.
    #   Tag keys are case sensitive.
    # - An optional tag value field. For example, `111122223333`,
    #   `Production`, or a team name. Omitting the tag value is the same as
    #   using an empty string. Tag values are case sensitive.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A summary of metrics for an account as of a specified date.
  class MetricsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date from which the metrics summary information was retrieved.
    member date : ::Time, "date", converter: AWS::JSON::EpochSecondsConverter

    # The number of open findings of each severity.
    member open_findings : AWS::CodeGuruSecurity::FindingMetricsValuePerSeverity, "openFindings"

    # A list of `CategoryWithFindingNum` objects for the top 5 finding
    # categories with the most findings.
    member categories_with_most_findings : ::Array(AWS::CodeGuruSecurity::CategoryWithFindingNum), "categoriesWithMostFindings"

    # A list of `ScanNameWithFindingNum` objects for the top 3 scans with
    # the most number of open findings.
    member scans_with_most_open_findings : ::Array(AWS::CodeGuruSecurity::ScanNameWithFindingNum), "scansWithMostOpenFindings"

    # A list of `ScanNameWithFindingNum` objects for the top 3 scans with
    # the most number of open critical findings.
    member scans_with_most_open_critical_findings : ::Array(AWS::CodeGuruSecurity::ScanNameWithFindingNum), "scansWithMostOpenCriticalFindings"

    define_shape_methods
  end

  # Information about the recommended course of action to remediate a
  # finding.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommended course of action to remediate the finding.
    member text : ::String, "text"

    # The URL address to the recommendation for remediating the finding.
    member url : ::String, "url"

    define_shape_methods
  end

  # Information about how to remediate a finding.
  class Remediation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about the recommended course of
    # action to remediate a finding.
    member recommendation : AWS::CodeGuruSecurity::Recommendation, "recommendation"

    # A list of `SuggestedFix` objects. Each object contains information
    # about a suggested code fix to remediate the finding.
    member suggested_fixes : ::Array(AWS::CodeGuruSecurity::SuggestedFix), "suggestedFixes"

    define_shape_methods
  end

  # Information about a resource that contains a finding.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The `scanName` of the scan that was run on the resource.
    member id : ::String, "id"

    # The identifier for a section of the resource.
    member sub_resource_id : ::String, "subResourceId"

    define_shape_methods
  end

  # The identifier for a resource object that contains resources to scan.
  # Specifying a codeArtifactId is required to create a scan.
  module ResourceId
    module Readers
      define_variant_readers(
        {as_code_artifact_id, Variants::CodeArtifactId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifier for the code file uploaded to the resource object.
      # Returned by `CreateUploadUrl` when you upload resources to be scanned.
      class CodeArtifactId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_code_artifact_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CodeArtifactId | Unknown

    define_variant_factories(
      {code_artifact_id, CodeArtifactId, ::String},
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
                 when "codeArtifactId" then Variants::CodeArtifactId.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceId",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceId",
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
              in Variants::CodeArtifactId then "codeArtifactId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CodeGuruSecurity::ResourceId::Unknown"))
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
        pull.read_array { arr << ::AWS::CodeGuruSecurity::ResourceId.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CodeGuruSecurity::ResourceId.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CodeGuruSecurity::ResourceId.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CodeGuruSecurity::ResourceId.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the error.
    member error_code : ::String, "errorCode"

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # **Required.**
    # The identifier for the resource that was not found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource that was not found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource specified in the request was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Information about the number of findings generated by a scan.
  class ScanNameWithFindingNum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the scan.
    member scan_name : ::String, "scanName"

    # The number of findings generated by a scan.
    member finding_number : ::Int32, "findingNumber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruSecurity::ScanState, ScanState,
    {InProgress, "InProgress", ""},
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
  )

  # Information about a scan.
  class ScanSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The state of the scan. A scan can be `In Progress`, `Complete`, or
    # `Failed`.
    member scan_state : (AWS::CodeGuruSecurity::ScanState | ::String), "scanState", converter: AWS::CodeGuruSecurity::Converters::ScanState, required: true

    # **Required.**
    # The time when the scan was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the scan.
    member scan_name : ::String, "scanName", required: true

    # **Required.**
    # The identifier for the scan run.
    member run_id : ::String, "runId", required: true

    # The time the scan was last updated. A scan is updated when it is
    # re-run.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ARN for the scan name.
    member scan_name_arn : ::String, "scanNameArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruSecurity::ScanType, ScanType,
    {Standard, "Standard", ""},
    {Express, "Express", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruSecurity::Severity, Severity,
    {Critical, "Critical", ""},
    {High, "High", ""},
    {Medium, "Medium", ""},
    {Low, "Low", ""},
    {Info, "Info", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruSecurity::Status, Status,
    {Closed, "Closed", ""},
    {Open, "Open", ""},
    {All, "All", ""},
  )

  # Information about the suggested code fix to remediate a finding.
  class SuggestedFix
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the suggested code fix and why it is being suggested.
    member description : ::String, "description"

    # The suggested code fix. If applicable, includes code patch to replace
    # your source code.
    member code : ::String, "code"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `ScanName` object. You can retrieve this ARN by calling
    # `CreateScan`, `ListScans`, or `GetScan`.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # An array of key-value pairs used to tag an existing scan. A tag is a
    # custom attribute label with two parts:
    #
    # - A tag key. For example, `CostCenter`, `Environment`, or `Secret`.
    #   Tag keys are case sensitive.
    # - An optional tag value field. For example, `111122223333`,
    #   `Production`, or a team name. Omitting the tag value is the same as
    #   using an empty string. Tag values are case sensitive.
    member tags : ::Hash(::String, ::String), "tags", required: true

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
    # The identifier for the error.
    member error_code : ::String, "errorCode"

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # The identifier for the originating service.
    member service_code : ::String, "serviceCode"

    # The identifier for the originating quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `ScanName` object. You can retrieve this ARN by calling
    # `CreateScan`, `ListScans`, or `GetScan`.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A list of keys for each tag you want to remove from a scan.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccountConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The customer-managed KMS key ARN you want to use for encryption. If
    # not specified, CodeGuru Security will use an AWS-managed key for
    # encryption. If you previously specified a customer-managed KMS key and
    # want CodeGuru Security to use an AWS-managed key for encryption
    # instead, pass nothing.
    member encryption_config : AWS::CodeGuruSecurity::EncryptionConfig, "encryptionConfig", required: true

    define_shape_methods
  end

  class UpdateAccountConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An `EncryptionConfig` object that contains the KMS key ARN that is
    # used for encryption. If you did not specify a customer-managed KMS key
    # in the request, returns empty.
    member encryption_config : AWS::CodeGuruSecurity::EncryptionConfig, "encryptionConfig", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the error.
    member error_code : ::String, "errorCode"

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # **Required.**
    # The reason the request failed validation.
    member reason : (AWS::CodeGuruSecurity::ValidationExceptionReason | ::String), "reason", converter: AWS::CodeGuruSecurity::Converters::ValidationExceptionReason

    # The field that caused the error, if applicable.
    member field_list : ::Array(AWS::CodeGuruSecurity::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the specified constraints.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about a validation exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the exception.
    member name : ::String, "name", required: true

    # **Required.**
    # Describes the exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeGuruSecurity::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
    {LambdaCodeShaMismatch, "lambdaCodeShaMisMatch", ""},
  )

  # Information about a security vulnerability that Amazon CodeGuru Security
  # detected.
  class Vulnerability
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more URL addresses that contain details about a vulnerability.
    member reference_urls : ::Array(::String), "referenceUrls"

    # One or more vulnerabilities that are related to the vulnerability
    # being described.
    member related_vulnerabilities : ::Array(::String), "relatedVulnerabilities"

    # The identifier for the vulnerability.
    member id : ::String, "id"

    # An object that describes the location of the detected security
    # vulnerability in your code.
    member file_path : AWS::CodeGuruSecurity::FilePath, "filePath"

    # **Deprecated.** This shape is not used.
    #
    # The number of times the vulnerability appears in your code.
    member item_count : ::Int32, "itemCount"

    define_shape_methods
  end
end
