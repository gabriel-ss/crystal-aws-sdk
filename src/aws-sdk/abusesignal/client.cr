require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AbuseSignal
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("abuse", config, sdk_id: "Abuse Signal")
    end

    private RETRYABLE_ERRORS_CREATEABUSEREPORT        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEABUSEREPORT       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETABUSEREPORTSTATUS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETABUSEREPORTSTATUS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTABUSEREPORTSTATUSES  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTABUSEREPORTSTATUSES = ::Set(::String){"ThrottlingException"}
    # Submits a structured report. Amazon Web Services validates it and
    # returns a report ID. A successful response confirms that Amazon Web
    # Services received your report. It doesn't mean that Amazon Web
    # Services has reached an outcome. Use GetAbuseReportStatus with the
    # report ID to check the report's status and outcome.
    #
    # This operation is idempotent within a time window. If you provide a
    # `clientToken`, duplicate requests within 24 hours return the existing
    # report ID. If you omit it, the service generates a token scoped to 5
    # minutes.
    #
    # **Important:**
    #
    # **Cross-Region data residency:** By submitting a report, you instruct
    # Amazon Web Services to store it in all supported Regions (`us-east-1`,
    # `us-west-2`, and `eu-west-2`), including across the United States and
    # Europe. If data must remain in a single Region, do not include it in
    # the report.
    rest_operation create_abuse_report, "CreateAbuseReport", ::AWS::AbuseSignal::CreateAbuseReportRequest, ::AWS::AbuseSignal::CreateAbuseReportResponse, "POST", "/v1/abuse",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, SubmissionRequirementException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEABUSEREPORT, throttling_error_codes: THROTTLING_ERRORS_CREATEABUSEREPORT}

    # Retrieves the current processing status of a previously submitted
    # abuse report, including the status, submission timestamp, and
    # last-update time.
    #
    # You can poll this operation to track the report's status. `PROCESSING`
    # confirms that Amazon Web Services received your report and is
    # processing it. `COMPLETED` means Amazon Web Services finished
    # resolving the report, and the response includes a `reasonCode`. The
    # time to reach `COMPLETED` may vary and can take up to several days
    # depending on the scope and complexity of the suspected abuse.
    #
    # **Note:**
    #
    # `COMPLETED` is the only terminal status. To wait for a report, use the
    # `ReportProcessing` waiter, which succeeds when the report reaches
    # `PROCESSING` or `COMPLETED`. If you poll this operation yourself, wait
    # 1–5 seconds between calls.
    rest_operation get_abuse_report_status, "GetAbuseReportStatus", ::AWS::AbuseSignal::GetAbuseReportStatusRequest, ::AWS::AbuseSignal::GetAbuseReportStatusResponse, "GET", "/v1/abuse/{reportId}", path_shape: "GetAbuseReportStatusRequest",
      errors: [ResourceNotFoundException, AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETABUSEREPORTSTATUS, throttling_error_codes: THROTTLING_ERRORS_GETABUSEREPORTSTATUS}

    # Lists abuse report statuses for the calling account, ordered by
    # submission time, with optional filtering and pagination.
    #
    # Use the `correlationId` parameter to filter results by the
    # reporter-provided correlation ID that was specified during report
    # submission.
    #
    # Results are paginated. Use `nextToken` to retrieve additional results.
    rest_operation list_abuse_report_statuses, "ListAbuseReportStatuses", ::AWS::AbuseSignal::ListAbuseReportStatusesRequest, ::AWS::AbuseSignal::ListAbuseReportStatusesResponse, "GET", "/v1/abusestatuses",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTABUSEREPORTSTATUSES, throttling_error_codes: THROTTLING_ERRORS_LISTABUSEREPORTSTATUSES}

    def list_abuse_report_statuses_pages(input : ListAbuseReportStatusesRequest) : ::Iterator(ListAbuseReportStatusesResponse)
      Paginators::ListAbuseReportStatuses.new(self, input)
    end

    define_kwargs_overload(:list_abuse_report_statuses_pages, ListAbuseReportStatusesRequest, ::Iterator(ListAbuseReportStatusesResponse))

    def list_abuse_report_statuses_each_item(input : ListAbuseReportStatusesRequest) : ::Iterator(ReportStatusListItem)
      list_abuse_report_statuses_pages(input).flat_map do |page|
        page.reports || ::Array(ReportStatusListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_abuse_report_statuses_each_item, ListAbuseReportStatusesRequest, ::Iterator(ReportStatusListItem))

    # Wait until an abuse report has at least reached PROCESSING.
    #
    # A report advances QUEUED -> PROCESSING -> COMPLETED. A report can go
    # from QUEUED all the way to COMPLETED in well under a second, so a
    # poller that only accepts PROCESSING can miss the transient PROCESSING
    # window entirely and then poll forever. COMPLETED therefore also
    # satisfies this waiter: it implies the report already passed through
    # PROCESSING.
    def wait_until_report_processing(input : GetAbuseReportStatusRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetAbuseReportStatusResponse
      AWS::Waiters.poll(
        waiter_name: "ReportProcessing",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 5.seconds,
      ) do
        __output : GetAbuseReportStatusResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_abuse_report_status(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "PROCESSING" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetAbuseReportStatusResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_report_processing, GetAbuseReportStatusRequest, GetAbuseReportStatusResponse)
    OPERATIONS = {
      {name: :create_abuse_report, input: CreateAbuseReportRequest, output: CreateAbuseReportResponse, kind: :request},
      {name: :get_abuse_report_status, input: GetAbuseReportStatusRequest, output: GetAbuseReportStatusResponse, kind: :request},
      {name: :list_abuse_report_statuses, input: ListAbuseReportStatusesRequest, output: ListAbuseReportStatusesResponse, kind: :request},
    }
  end
end
