require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SimpleDBv2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("sdb", config, sdk_id: "SimpleDBv2")
    end

    # Returns information for an existing domain export.
    rest_operation get_export, "GetExport", ::AWS::SimpleDBv2::GetExportRequest, ::AWS::SimpleDBv2::GetExportResponse, "POST", "/v2/GetExport",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidParameterValueException, NoSuchExportException]

    # Lists all exports that were created. The results are paginated and can
    # be filtered by domain name.
    rest_operation list_exports, "ListExports", ::AWS::SimpleDBv2::ListExportsRequest, ::AWS::SimpleDBv2::ListExportsResponse, "POST", "/v2/ListExports",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, InvalidParameterValueException, NoSuchDomainException]

    # Initiates the export of a SimpleDB domain to an S3 bucket.
    rest_operation start_domain_export, "StartDomainExport", ::AWS::SimpleDBv2::StartDomainExportRequest, ::AWS::SimpleDBv2::StartDomainExportResponse, "POST", "/v2/StartDomainExport",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InvalidParameterCombinationException, InvalidParameterValueException, NoSuchDomainException, NumberExportsLimitExceeded],
      idempotency_token: true

    def list_exports_pages(input : ListExportsRequest) : ::Iterator(ListExportsResponse)
      Paginators::ListExports.new(self, input)
    end

    define_kwargs_overload(:list_exports_pages, ListExportsRequest, ::Iterator(ListExportsResponse))

    def list_exports_each_item(input : ListExportsRequest) : ::Iterator(ExportSummary)
      list_exports_pages(input).flat_map do |page|
        page.export_summaries || ::Array(ExportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_exports_each_item, ListExportsRequest, ::Iterator(ExportSummary))

    def wait_until_export_succeeded(input : GetExportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetExportResponse
      AWS::Waiters.poll(
        waiter_name: "ExportSucceeded",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetExportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_export(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_status).try { |__v| __v.to_s == "SUCCEEDED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.export_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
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
      end.as(GetExportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_export_succeeded, GetExportRequest, GetExportResponse)
    OPERATIONS = {
      {name: :get_export, input: GetExportRequest, output: GetExportResponse, kind: :request},
      {name: :list_exports, input: ListExportsRequest, output: ListExportsResponse, kind: :request},
      {name: :start_domain_export, input: StartDomainExportRequest, output: StartDomainExportResponse, kind: :request},
    }
  end
end
