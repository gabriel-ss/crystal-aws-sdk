require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Artifact
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "artifact", sdk_id: "Artifact")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCOUNTSETTINGS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCOUNTSETTINGS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTACCOUNTSETTINGS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTACCOUNTSETTINGS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECOMPLIANCEINQUIRY       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECOMPLIANCEINQUIRY      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_EXPORTCOMPLIANCEINQUIRY       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_EXPORTCOMPLIANCEINQUIRY      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCOMPLIANCEINQUIRYMETADATA  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCOMPLIANCEINQUIRYMETADATA = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOMPLIANCEINQUIRIES       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOMPLIANCEINQUIRIES      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOMPLIANCEINQUIRYQUERIES  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOMPLIANCEINQUIRYQUERIES = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTCOMPLIANCEINQUIRYFEEDBACK  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTCOMPLIANCEINQUIRYFEEDBACK = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCUSTOMERAGREEMENTS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCUSTOMERAGREEMENTS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREPORTMETADATA             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREPORTMETADATA            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREPORTS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREPORTS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETREPORT                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETREPORT                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTERMFORREPORT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTERMFORREPORT             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTREPORTVERSIONS            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTREPORTVERSIONS           = ::Set(::String){"ThrottlingException"}
    # List tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Artifact::ListTagsForResourceRequest, ::AWS::Artifact::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Add tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Artifact::TagResourceRequest, ::AWS::Artifact::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Remove tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Artifact::UntagResourceRequest, ::AWS::Artifact::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Get the account settings for Artifact.
    rest_operation get_account_settings, "GetAccountSettings", ::AWS::Artifact::GetAccountSettingsRequest, ::AWS::Artifact::GetAccountSettingsResponse, "GET", "/v1/account-settings/get",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCOUNTSETTINGS, throttling_error_codes: THROTTLING_ERRORS_GETACCOUNTSETTINGS}

    # Put the account settings for Artifact.
    rest_operation put_account_settings, "PutAccountSettings", ::AWS::Artifact::PutAccountSettingsRequest, ::AWS::Artifact::PutAccountSettingsResponse, "PUT", "/v1/account-settings/put",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTACCOUNTSETTINGS, throttling_error_codes: THROTTLING_ERRORS_PUTACCOUNTSETTINGS}

    # Create a new compliance inquiry.
    rest_operation create_compliance_inquiry, "CreateComplianceInquiry", ::AWS::Artifact::CreateComplianceInquiryRequest, ::AWS::Artifact::CreateComplianceInquiryResponse, "POST", "/v1/compliance-inquiry/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECOMPLIANCEINQUIRY, throttling_error_codes: THROTTLING_ERRORS_CREATECOMPLIANCEINQUIRY},
      idempotency_token: true

    # Export a compliance inquiry report.
    rest_operation export_compliance_inquiry, "ExportComplianceInquiry", ::AWS::Artifact::ExportComplianceInquiryRequest, ::AWS::Artifact::ExportComplianceInquiryResponse, "POST", "/v1/compliance-inquiry/export",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_EXPORTCOMPLIANCEINQUIRY, throttling_error_codes: THROTTLING_ERRORS_EXPORTCOMPLIANCEINQUIRY}

    # Get the metadata for a single compliance inquiry.
    rest_operation get_compliance_inquiry_metadata, "GetComplianceInquiryMetadata", ::AWS::Artifact::GetComplianceInquiryMetadataRequest, ::AWS::Artifact::GetComplianceInquiryMetadataResponse, "GET", "/v1/compliance-inquiry/getMetadata",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCOMPLIANCEINQUIRYMETADATA, throttling_error_codes: THROTTLING_ERRORS_GETCOMPLIANCEINQUIRYMETADATA}

    # List available compliance inquiries.
    rest_operation list_compliance_inquiries, "ListComplianceInquiries", ::AWS::Artifact::ListComplianceInquiriesRequest, ::AWS::Artifact::ListComplianceInquiriesResponse, "GET", "/v1/compliance-inquiry/list",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCOMPLIANCEINQUIRIES, throttling_error_codes: THROTTLING_ERRORS_LISTCOMPLIANCEINQUIRIES}

    # List queries within a compliance inquiry.
    rest_operation list_compliance_inquiry_queries, "ListComplianceInquiryQueries", ::AWS::Artifact::ListComplianceInquiryQueriesRequest, ::AWS::Artifact::ListComplianceInquiryQueriesResponse, "GET", "/v1/compliance-inquiry/listQueries",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCOMPLIANCEINQUIRYQUERIES, throttling_error_codes: THROTTLING_ERRORS_LISTCOMPLIANCEINQUIRYQUERIES}

    # Submits feedback on a compliance inquiry response.
    rest_operation put_compliance_inquiry_feedback, "PutComplianceInquiryFeedback", ::AWS::Artifact::PutComplianceInquiryFeedbackRequest, ::AWS::Artifact::PutComplianceInquiryFeedbackResponse, "PUT", "/v1/compliance-inquiry/putFeedback",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTCOMPLIANCEINQUIRYFEEDBACK, throttling_error_codes: THROTTLING_ERRORS_PUTCOMPLIANCEINQUIRYFEEDBACK},
      idempotency_token: true

    # List active customer-agreements applicable to calling identity.
    rest_operation list_customer_agreements, "ListCustomerAgreements", ::AWS::Artifact::ListCustomerAgreementsRequest, ::AWS::Artifact::ListCustomerAgreementsResponse, "GET", "/v1/customer-agreement/list",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCUSTOMERAGREEMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTCUSTOMERAGREEMENTS}

    # Get the metadata for a single report.
    rest_operation get_report_metadata, "GetReportMetadata", ::AWS::Artifact::GetReportMetadataRequest, ::AWS::Artifact::GetReportMetadataResponse, "GET", "/v1/report/getMetadata",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREPORTMETADATA, throttling_error_codes: THROTTLING_ERRORS_GETREPORTMETADATA}

    # List available reports.
    rest_operation list_reports, "ListReports", ::AWS::Artifact::ListReportsRequest, ::AWS::Artifact::ListReportsResponse, "GET", "/v1/report/list",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREPORTS, throttling_error_codes: THROTTLING_ERRORS_LISTREPORTS}

    # Get the content for a single report.
    rest_operation get_report, "GetReport", ::AWS::Artifact::GetReportRequest, ::AWS::Artifact::GetReportResponse, "GET", "/v1/report/get",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETREPORT, throttling_error_codes: THROTTLING_ERRORS_GETREPORT}

    # Get the Term content associated with a single report.
    rest_operation get_term_for_report, "GetTermForReport", ::AWS::Artifact::GetTermForReportRequest, ::AWS::Artifact::GetTermForReportResponse, "GET", "/v1/report/getTermForReport",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTERMFORREPORT, throttling_error_codes: THROTTLING_ERRORS_GETTERMFORREPORT}

    # List available report versions for a given report.
    rest_operation list_report_versions, "ListReportVersions", ::AWS::Artifact::ListReportVersionsRequest, ::AWS::Artifact::ListReportVersionsResponse, "GET", "/v1/report/listVersions",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTREPORTVERSIONS, throttling_error_codes: THROTTLING_ERRORS_LISTREPORTVERSIONS}

    def list_compliance_inquiries_pages(input : ListComplianceInquiriesRequest) : ::Iterator(ListComplianceInquiriesResponse)
      Paginators::ListComplianceInquiries.new(self, input)
    end

    define_kwargs_overload(:list_compliance_inquiries_pages, ListComplianceInquiriesRequest, ::Iterator(ListComplianceInquiriesResponse))

    def list_compliance_inquiries_each_item(input : ListComplianceInquiriesRequest) : ::Iterator(InquirySummary)
      list_compliance_inquiries_pages(input).flat_map do |page|
        page.compliance_inquiries || ::Array(InquirySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compliance_inquiries_each_item, ListComplianceInquiriesRequest, ::Iterator(InquirySummary))

    def list_compliance_inquiry_queries_pages(input : ListComplianceInquiryQueriesRequest) : ::Iterator(ListComplianceInquiryQueriesResponse)
      Paginators::ListComplianceInquiryQueries.new(self, input)
    end

    define_kwargs_overload(:list_compliance_inquiry_queries_pages, ListComplianceInquiryQueriesRequest, ::Iterator(ListComplianceInquiryQueriesResponse))

    def list_compliance_inquiry_queries_each_item(input : ListComplianceInquiryQueriesRequest) : ::Iterator(QuerySummary)
      list_compliance_inquiry_queries_pages(input).flat_map do |page|
        page.queries || ::Array(QuerySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_compliance_inquiry_queries_each_item, ListComplianceInquiryQueriesRequest, ::Iterator(QuerySummary))

    def list_customer_agreements_pages(input : ListCustomerAgreementsRequest) : ::Iterator(ListCustomerAgreementsResponse)
      Paginators::ListCustomerAgreements.new(self, input)
    end

    define_kwargs_overload(:list_customer_agreements_pages, ListCustomerAgreementsRequest, ::Iterator(ListCustomerAgreementsResponse))

    def list_customer_agreements_each_item(input : ListCustomerAgreementsRequest) : ::Iterator(CustomerAgreementSummary)
      list_customer_agreements_pages(input).flat_map do |page|
        page.customer_agreements || ::Array(CustomerAgreementSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_customer_agreements_each_item, ListCustomerAgreementsRequest, ::Iterator(CustomerAgreementSummary))

    def list_reports_pages(input : ListReportsRequest) : ::Iterator(ListReportsResponse)
      Paginators::ListReports.new(self, input)
    end

    define_kwargs_overload(:list_reports_pages, ListReportsRequest, ::Iterator(ListReportsResponse))

    def list_reports_each_item(input : ListReportsRequest) : ::Iterator(ReportSummary)
      list_reports_pages(input).flat_map do |page|
        page.reports || ::Array(ReportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reports_each_item, ListReportsRequest, ::Iterator(ReportSummary))

    def list_report_versions_pages(input : ListReportVersionsRequest) : ::Iterator(ListReportVersionsResponse)
      Paginators::ListReportVersions.new(self, input)
    end

    define_kwargs_overload(:list_report_versions_pages, ListReportVersionsRequest, ::Iterator(ListReportVersionsResponse))

    def list_report_versions_each_item(input : ListReportVersionsRequest) : ::Iterator(ReportSummary)
      list_report_versions_pages(input).flat_map do |page|
        page.reports || ::Array(ReportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_report_versions_each_item, ListReportVersionsRequest, ::Iterator(ReportSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_account_settings, input: GetAccountSettingsRequest, output: GetAccountSettingsResponse, kind: :request},
      {name: :put_account_settings, input: PutAccountSettingsRequest, output: PutAccountSettingsResponse, kind: :request},
      {name: :create_compliance_inquiry, input: CreateComplianceInquiryRequest, output: CreateComplianceInquiryResponse, kind: :request},
      {name: :export_compliance_inquiry, input: ExportComplianceInquiryRequest, output: ExportComplianceInquiryResponse, kind: :request},
      {name: :get_compliance_inquiry_metadata, input: GetComplianceInquiryMetadataRequest, output: GetComplianceInquiryMetadataResponse, kind: :request},
      {name: :list_compliance_inquiries, input: ListComplianceInquiriesRequest, output: ListComplianceInquiriesResponse, kind: :request},
      {name: :list_compliance_inquiry_queries, input: ListComplianceInquiryQueriesRequest, output: ListComplianceInquiryQueriesResponse, kind: :request},
      {name: :put_compliance_inquiry_feedback, input: PutComplianceInquiryFeedbackRequest, output: PutComplianceInquiryFeedbackResponse, kind: :request},
      {name: :list_customer_agreements, input: ListCustomerAgreementsRequest, output: ListCustomerAgreementsResponse, kind: :request},
      {name: :get_report_metadata, input: GetReportMetadataRequest, output: GetReportMetadataResponse, kind: :request},
      {name: :list_reports, input: ListReportsRequest, output: ListReportsResponse, kind: :request},
      {name: :get_report, input: GetReportRequest, output: GetReportResponse, kind: :request},
      {name: :get_term_for_report, input: GetTermForReportRequest, output: GetTermForReportResponse, kind: :request},
      {name: :list_report_versions, input: ListReportVersionsRequest, output: ListReportVersionsResponse, kind: :request},
    }
  end
end
