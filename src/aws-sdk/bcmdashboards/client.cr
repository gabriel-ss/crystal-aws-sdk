require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::BCMDashboards
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSBCMDashboardsService", "bcm-dashboards", "1.0", config, sdk_id: "BCM Dashboards")
    end

    # Creates a new dashboard that can contain multiple widgets displaying
    # cost and usage data. You can add custom widgets or use predefined
    # widgets, arranging them in your preferred layout.
    json_operation create_dashboard, "CreateDashboard", ::AWS::BCMDashboards::CreateDashboardRequest, ::AWS::BCMDashboards::CreateDashboardResponse,
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new scheduled report for a dashboard. A scheduled report
    # automatically generates and delivers dashboard snapshots on a
    # recurring schedule. Reports are delivered within 15 minutes of the
    # scheduled delivery time.
    json_operation create_scheduled_report, "CreateScheduledReport", ::AWS::BCMDashboards::CreateScheduledReportRequest, ::AWS::BCMDashboards::CreateScheduledReportResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a specified dashboard. This action cannot be undone.
    json_operation delete_dashboard, "DeleteDashboard", ::AWS::BCMDashboards::DeleteDashboardRequest, ::AWS::BCMDashboards::DeleteDashboardResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a specified scheduled report. This is an irreversible
    # operation.
    json_operation delete_scheduled_report, "DeleteScheduledReport", ::AWS::BCMDashboards::DeleteScheduledReportRequest, ::AWS::BCMDashboards::DeleteScheduledReportResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Triggers an immediate execution of a scheduled report, outside of its
    # regular schedule. The scheduled report must be in `ENABLED` state.
    # Calling this operation on a `DISABLED` scheduled report returns a
    # `ValidationException`.
    #
    # **Note:**
    #
    # If a `clientToken` is provided, the service uses it for idempotency.
    # Requests with the same client token will not trigger a new execution
    # within the same minute.
    json_operation execute_scheduled_report, "ExecuteScheduledReport", ::AWS::BCMDashboards::ExecuteScheduledReportRequest, ::AWS::BCMDashboards::ExecuteScheduledReportResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves the configuration and metadata of a specified dashboard,
    # including its widgets and layout settings.
    json_operation get_dashboard, "GetDashboard", ::AWS::BCMDashboards::GetDashboardRequest, ::AWS::BCMDashboards::GetDashboardResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the resource-based policy attached to a dashboard, showing
    # sharing configurations and permissions.
    json_operation get_resource_policy, "GetResourcePolicy", ::AWS::BCMDashboards::GetResourcePolicyRequest, ::AWS::BCMDashboards::GetResourcePolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the configuration and metadata of a specified scheduled
    # report.
    json_operation get_scheduled_report, "GetScheduledReport", ::AWS::BCMDashboards::GetScheduledReportRequest, ::AWS::BCMDashboards::GetScheduledReportResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of all dashboards in your account.
    json_operation list_dashboards, "ListDashboards", ::AWS::BCMDashboards::ListDashboardsRequest, ::AWS::BCMDashboards::ListDashboardsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of scheduled reports in your account.
    json_operation list_scheduled_reports, "ListScheduledReports", ::AWS::BCMDashboards::ListScheduledReportsRequest, ::AWS::BCMDashboards::ListScheduledReportsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a list of all tags associated with a specified dashboard
    # resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::BCMDashboards::ListTagsForResourceRequest, ::AWS::BCMDashboards::ListTagsForResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds or updates tags for a specified dashboard resource.
    json_operation tag_resource, "TagResource", ::AWS::BCMDashboards::TagResourceRequest, ::AWS::BCMDashboards::TagResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes specified tags from a dashboard resource.
    json_operation untag_resource, "UntagResource", ::AWS::BCMDashboards::UntagResourceRequest, ::AWS::BCMDashboards::UntagResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing dashboard's properties, including its name,
    # description, and widget configurations.
    json_operation update_dashboard, "UpdateDashboard", ::AWS::BCMDashboards::UpdateDashboardRequest, ::AWS::BCMDashboards::UpdateDashboardResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing scheduled report's properties, including its name,
    # description, schedule configuration, and widget settings. Only the
    # parameters included in the request are updated; all other properties
    # remain unchanged.
    json_operation update_scheduled_report, "UpdateScheduledReport", ::AWS::BCMDashboards::UpdateScheduledReportRequest, ::AWS::BCMDashboards::UpdateScheduledReportResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_dashboards_pages(input : ListDashboardsRequest) : ::Iterator(ListDashboardsResponse)
      Paginators::ListDashboards.new(self, input)
    end

    define_kwargs_overload(:list_dashboards_pages, ListDashboardsRequest, ::Iterator(ListDashboardsResponse))

    def list_dashboards_each_item(input : ListDashboardsRequest) : ::Iterator(DashboardReference)
      list_dashboards_pages(input).flat_map do |page|
        page.dashboards || ::Array(DashboardReference?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_dashboards_each_item, ListDashboardsRequest, ::Iterator(DashboardReference))

    def list_scheduled_reports_pages(input : ListScheduledReportsRequest) : ::Iterator(ListScheduledReportsResponse)
      Paginators::ListScheduledReports.new(self, input)
    end

    define_kwargs_overload(:list_scheduled_reports_pages, ListScheduledReportsRequest, ::Iterator(ListScheduledReportsResponse))

    def list_scheduled_reports_each_item(input : ListScheduledReportsRequest) : ::Iterator(ScheduledReportSummary)
      list_scheduled_reports_pages(input).flat_map do |page|
        page.scheduled_reports || ::Array(ScheduledReportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_scheduled_reports_each_item, ListScheduledReportsRequest, ::Iterator(ScheduledReportSummary))
    OPERATIONS = {
      {name: :create_dashboard, input: CreateDashboardRequest, output: CreateDashboardResponse, kind: :request},
      {name: :create_scheduled_report, input: CreateScheduledReportRequest, output: CreateScheduledReportResponse, kind: :request},
      {name: :delete_dashboard, input: DeleteDashboardRequest, output: DeleteDashboardResponse, kind: :request},
      {name: :delete_scheduled_report, input: DeleteScheduledReportRequest, output: DeleteScheduledReportResponse, kind: :request},
      {name: :execute_scheduled_report, input: ExecuteScheduledReportRequest, output: ExecuteScheduledReportResponse, kind: :request},
      {name: :get_dashboard, input: GetDashboardRequest, output: GetDashboardResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_scheduled_report, input: GetScheduledReportRequest, output: GetScheduledReportResponse, kind: :request},
      {name: :list_dashboards, input: ListDashboardsRequest, output: ListDashboardsResponse, kind: :request},
      {name: :list_scheduled_reports, input: ListScheduledReportsRequest, output: ListScheduledReportsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_dashboard, input: UpdateDashboardRequest, output: UpdateDashboardResponse, kind: :request},
      {name: :update_scheduled_report, input: UpdateScheduledReportRequest, output: UpdateScheduledReportResponse, kind: :request},
    }
  end
end
