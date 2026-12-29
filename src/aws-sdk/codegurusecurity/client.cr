require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CodeGuruSecurity
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "codeguru-security", sdk_id: "CodeGuru Security")
    end

    private RETRYABLE_ERRORS_BATCHGETFINDINGS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETFINDINGS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESCAN                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESCAN                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEUPLOADURL             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEUPLOADURL            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCOUNTCONFIGURATION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCOUNTCONFIGURATION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFINDINGS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFINDINGS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMETRICSSUMMARY           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMETRICSSUMMARY          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSCAN                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSCAN                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFINDINGSMETRICS         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFINDINGSMETRICS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSCANS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSCANS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEACCOUNTCONFIGURATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEACCOUNTCONFIGURATION = ::Set(::String){"ThrottlingException"}
    # Returns a list of requested findings from standard scans.
    rest_operation batch_get_findings, "BatchGetFindings", ::AWS::CodeGuruSecurity::BatchGetFindingsRequest, ::AWS::CodeGuruSecurity::BatchGetFindingsResponse, "POST", "/batchGetFindings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETFINDINGS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETFINDINGS}

    # Use to create a scan using code uploaded to an Amazon S3 bucket.
    rest_operation create_scan, "CreateScan", ::AWS::CodeGuruSecurity::CreateScanRequest, ::AWS::CodeGuruSecurity::CreateScanResponse, "POST", "/scans",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESCAN, throttling_error_codes: THROTTLING_ERRORS_CREATESCAN},
      idempotency_token: true

    # Generates a pre-signed URL, request headers used to upload a code
    # resource, and code artifact identifier for the uploaded resource.
    #
    # You can upload your code resource to the URL with the request headers
    # using any HTTP client.
    rest_operation create_upload_url, "CreateUploadUrl", ::AWS::CodeGuruSecurity::CreateUploadUrlRequest, ::AWS::CodeGuruSecurity::CreateUploadUrlResponse, "POST", "/uploadUrl",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEUPLOADURL, throttling_error_codes: THROTTLING_ERRORS_CREATEUPLOADURL}

    # Use to get the encryption configuration for an account.
    rest_operation get_account_configuration, "GetAccountConfiguration", ::AWS::CodeGuruSecurity::GetAccountConfigurationRequest, ::AWS::CodeGuruSecurity::GetAccountConfigurationResponse, "GET", "/accountConfiguration/get",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCOUNTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETACCOUNTCONFIGURATION}

    # Returns a list of all findings generated by a particular scan.
    rest_operation get_findings, "GetFindings", ::AWS::CodeGuruSecurity::GetFindingsRequest, ::AWS::CodeGuruSecurity::GetFindingsResponse, "GET", "/findings/{scanName}", path_shape: "GetFindingsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINDINGS, throttling_error_codes: THROTTLING_ERRORS_GETFINDINGS}

    # Returns a summary of metrics for an account from a specified date,
    # including number of open findings, the categories with most findings,
    # the scans with most open findings, and scans with most open critical
    # findings.
    rest_operation get_metrics_summary, "GetMetricsSummary", ::AWS::CodeGuruSecurity::GetMetricsSummaryRequest, ::AWS::CodeGuruSecurity::GetMetricsSummaryResponse, "GET", "/metrics/summary",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMETRICSSUMMARY, throttling_error_codes: THROTTLING_ERRORS_GETMETRICSSUMMARY}

    # Returns details about a scan, including whether or not a scan has
    # completed.
    rest_operation get_scan, "GetScan", ::AWS::CodeGuruSecurity::GetScanRequest, ::AWS::CodeGuruSecurity::GetScanResponse, "GET", "/scans/{scanName}", path_shape: "GetScanRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSCAN, throttling_error_codes: THROTTLING_ERRORS_GETSCAN}

    # Returns metrics about all findings in an account within a specified
    # time range.
    rest_operation list_findings_metrics, "ListFindingsMetrics", ::AWS::CodeGuruSecurity::ListFindingsMetricsRequest, ::AWS::CodeGuruSecurity::ListFindingsMetricsResponse, "GET", "/metrics/findings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFINDINGSMETRICS, throttling_error_codes: THROTTLING_ERRORS_LISTFINDINGSMETRICS}

    # Returns a list of all scans in an account. Does not return `EXPRESS`
    # scans.
    rest_operation list_scans, "ListScans", ::AWS::CodeGuruSecurity::ListScansRequest, ::AWS::CodeGuruSecurity::ListScansResponse, "GET", "/scans",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSCANS, throttling_error_codes: THROTTLING_ERRORS_LISTSCANS}

    # Returns a list of all tags associated with a scan.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodeGuruSecurity::ListTagsForResourceRequest, ::AWS::CodeGuruSecurity::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Use to add one or more tags to an existing scan.
    rest_operation tag_resource, "TagResource", ::AWS::CodeGuruSecurity::TagResourceRequest, ::AWS::CodeGuruSecurity::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Use to remove one or more tags from an existing scan.
    rest_operation untag_resource, "UntagResource", ::AWS::CodeGuruSecurity::UntagResourceRequest, ::AWS::CodeGuruSecurity::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Use to update the encryption configuration for an account.
    rest_operation update_account_configuration, "UpdateAccountConfiguration", ::AWS::CodeGuruSecurity::UpdateAccountConfigurationRequest, ::AWS::CodeGuruSecurity::UpdateAccountConfigurationResponse, "PUT", "/updateAccountConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEACCOUNTCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEACCOUNTCONFIGURATION}

    def get_findings_pages(input : GetFindingsRequest) : ::Iterator(GetFindingsResponse)
      Paginators::GetFindings.new(self, input)
    end

    define_kwargs_overload(:get_findings_pages, GetFindingsRequest, ::Iterator(GetFindingsResponse))

    def get_findings_each_item(input : GetFindingsRequest) : ::Iterator(Finding)
      get_findings_pages(input).flat_map do |page|
        page.findings || ::Array(Finding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_findings_each_item, GetFindingsRequest, ::Iterator(Finding))

    def list_findings_metrics_pages(input : ListFindingsMetricsRequest) : ::Iterator(ListFindingsMetricsResponse)
      Paginators::ListFindingsMetrics.new(self, input)
    end

    define_kwargs_overload(:list_findings_metrics_pages, ListFindingsMetricsRequest, ::Iterator(ListFindingsMetricsResponse))

    def list_findings_metrics_each_item(input : ListFindingsMetricsRequest) : ::Iterator(AccountFindingsMetric)
      list_findings_metrics_pages(input).flat_map do |page|
        page.findings_metrics || ::Array(AccountFindingsMetric?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_metrics_each_item, ListFindingsMetricsRequest, ::Iterator(AccountFindingsMetric))

    def list_scans_pages(input : ListScansRequest) : ::Iterator(ListScansResponse)
      Paginators::ListScans.new(self, input)
    end

    define_kwargs_overload(:list_scans_pages, ListScansRequest, ::Iterator(ListScansResponse))

    def list_scans_each_item(input : ListScansRequest) : ::Iterator(ScanSummary)
      list_scans_pages(input).flat_map do |page|
        page.summaries || ::Array(ScanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scans_each_item, ListScansRequest, ::Iterator(ScanSummary))
    OPERATIONS = {
      {name: :batch_get_findings, input: BatchGetFindingsRequest, output: BatchGetFindingsResponse, kind: :request},
      {name: :create_scan, input: CreateScanRequest, output: CreateScanResponse, kind: :request},
      {name: :create_upload_url, input: CreateUploadUrlRequest, output: CreateUploadUrlResponse, kind: :request},
      {name: :get_account_configuration, input: GetAccountConfigurationRequest, output: GetAccountConfigurationResponse, kind: :request},
      {name: :get_findings, input: GetFindingsRequest, output: GetFindingsResponse, kind: :request},
      {name: :get_metrics_summary, input: GetMetricsSummaryRequest, output: GetMetricsSummaryResponse, kind: :request},
      {name: :get_scan, input: GetScanRequest, output: GetScanResponse, kind: :request},
      {name: :list_findings_metrics, input: ListFindingsMetricsRequest, output: ListFindingsMetricsResponse, kind: :request},
      {name: :list_scans, input: ListScansRequest, output: ListScansResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_account_configuration, input: UpdateAccountConfigurationRequest, output: UpdateAccountConfigurationResponse, kind: :request},
    }
  end
end
