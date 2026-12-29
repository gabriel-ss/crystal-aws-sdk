require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ARCRegionswitch
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("ArcRegionSwitch", "arc-region-switch", config, sdk_id: "ARC Region switch")
    end

    private RETRYABLE_ERRORS_UPDATEPLAN = ::Set(::String){"RetryableConflictException"}
    # Approves a step in a plan execution that requires manual approval.
    # When you create a plan, you can include approval steps that require
    # manual intervention before the execution can proceed. This operation
    # allows you to provide that approval.
    #
    # You must specify the plan ARN, execution ID, step name, and approval
    # status. You can also provide an optional comment explaining the
    # approval decision.
    cbor_operation approve_plan_execution_step, "ApprovePlanExecutionStep", ::AWS::ARCRegionswitch::ApprovePlanExecutionStepRequest, ::AWS::ARCRegionswitch::ApprovePlanExecutionStepResponse,
      errors: [AccessDeniedException, ResourceNotFoundException]

    # Cancels an in-progress plan execution. This operation stops the
    # execution of the plan and prevents any further steps from being
    # processed.
    #
    # You must specify the plan ARN and execution ID. You can also provide
    # an optional comment explaining why the execution was canceled.
    cbor_operation cancel_plan_execution, "CancelPlanExecution", ::AWS::ARCRegionswitch::CancelPlanExecutionRequest, ::AWS::ARCRegionswitch::CancelPlanExecutionResponse,
      errors: [AccessDeniedException, ResourceNotFoundException]

    # Retrieves the evaluation status of a Region switch plan. The
    # evaluation status provides information about the last time the plan
    # was evaluated and any warnings or issues detected.
    cbor_operation get_plan_evaluation_status, "GetPlanEvaluationStatus", ::AWS::ARCRegionswitch::GetPlanEvaluationStatusRequest, ::AWS::ARCRegionswitch::GetPlanEvaluationStatusResponse,
      errors: [AccessDeniedException, ResourceNotFoundException]

    # Retrieves detailed information about a specific plan execution. You
    # must specify the plan ARN and execution ID.
    cbor_operation get_plan_execution, "GetPlanExecution", ::AWS::ARCRegionswitch::GetPlanExecutionRequest, ::AWS::ARCRegionswitch::GetPlanExecutionResponse,
      errors: [AccessDeniedException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a Region switch plan in a specific Amazon
    # Web Services Region. This operation is useful for getting
    # Region-specific information about a plan.
    cbor_operation get_plan_in_region, "GetPlanInRegion", ::AWS::ARCRegionswitch::GetPlanInRegionRequest, ::AWS::ARCRegionswitch::GetPlanInRegionResponse,
      errors: [AccessDeniedException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Lists the events that occurred during a plan execution. These events
    # provide a detailed timeline of the execution process.
    cbor_operation list_plan_execution_events, "ListPlanExecutionEvents", ::AWS::ARCRegionswitch::ListPlanExecutionEventsRequest, ::AWS::ARCRegionswitch::ListPlanExecutionEventsResponse,
      errors: [AccessDeniedException, ResourceNotFoundException]

    # Lists the executions of a Region switch plan. This operation returns
    # information about both current and historical executions.
    cbor_operation list_plan_executions, "ListPlanExecutions", ::AWS::ARCRegionswitch::ListPlanExecutionsRequest, ::AWS::ARCRegionswitch::ListPlanExecutionsResponse,
      errors: [AccessDeniedException, ResourceNotFoundException]

    # Lists all Region switch plans in your Amazon Web Services account that
    # are available in the current Amazon Web Services Region.
    cbor_operation list_plans_in_region, "ListPlansInRegion", ::AWS::ARCRegionswitch::ListPlansInRegionRequest, ::AWS::ARCRegionswitch::ListPlansInRegionResponse,
      errors: [AccessDeniedException]

    # List the Amazon Route 53 health checks.
    cbor_operation list_route53_health_checks, "ListRoute53HealthChecks", ::AWS::ARCRegionswitch::ListRoute53HealthChecksRequest, ::AWS::ARCRegionswitch::ListRoute53HealthChecksResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InternalServerException, ResourceNotFoundException],
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    # List the Amazon Route 53 health checks in a specific Amazon Web
    # Services Region.
    cbor_operation list_route53_health_checks_in_region, "ListRoute53HealthChecksInRegion", ::AWS::ARCRegionswitch::ListRoute53HealthChecksInRegionRequest, ::AWS::ARCRegionswitch::ListRoute53HealthChecksInRegionResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InternalServerException, ResourceNotFoundException]

    # Lists the service quota warnings for the plans that you can access.
    # Region switch creates a warning when the applied quota value in one
    # Region of a plan is lower than the value required for the matching
    # resource in another Region or account in the plan.
    #
    # Returns the warnings for the plans that you own and for plans that are
    # shared with your account through Resource Access Manager (RAM). To
    # return warnings for specific plans, provide a list of plan Amazon
    # Resource Names (ARNs). Region switch ignores any plan ARN that you
    # can't access. If you don't provide any plan ARNs, Region switch
    # returns the warnings for all of your accessible plans.
    cbor_operation list_service_quota_warnings, "ListServiceQuotaWarnings", ::AWS::ARCRegionswitch::ListServiceQuotaWarningsRequest, ::AWS::ARCRegionswitch::ListServiceQuotaWarningsResponse,
      errors: [AccessDeniedException, InternalServerException]

    # Starts the execution of a Region switch plan. You can execute a plan
    # in either `graceful` or `ungraceful` mode.
    #
    # Specifing `ungraceful` mode either changes the behavior of the
    # execution blocks in a workflow or skips specific execution blocks.
    cbor_operation start_plan_execution, "StartPlanExecution", ::AWS::ARCRegionswitch::StartPlanExecutionRequest, ::AWS::ARCRegionswitch::StartPlanExecutionResponse,
      errors: [AccessDeniedException, ConflictException, IllegalArgumentException, IllegalStateException, ResourceNotFoundException],
      idempotency_token: true

    # Updates an in-progress plan execution. This operation allows you to
    # modify certain aspects of the execution, such as adding a comment or
    # changing the action.
    cbor_operation update_plan_execution, "UpdatePlanExecution", ::AWS::ARCRegionswitch::UpdatePlanExecutionRequest, ::AWS::ARCRegionswitch::UpdatePlanExecutionResponse,
      errors: [AccessDeniedException, IllegalStateException, ResourceNotFoundException]

    # Updates a specific step in an in-progress plan execution. This
    # operation allows you to modify the step's comment or action.
    cbor_operation update_plan_execution_step, "UpdatePlanExecutionStep", ::AWS::ARCRegionswitch::UpdatePlanExecutionStepRequest, ::AWS::ARCRegionswitch::UpdatePlanExecutionStepResponse,
      errors: [AccessDeniedException, ResourceNotFoundException]

    # Creates a new Region switch plan. A plan defines the steps required to
    # shift traffic from one Amazon Web Services Region to another.
    #
    # You must specify a name for the plan, the primary Region, and at least
    # one additional Region. You can also provide a description, execution
    # role, recovery time objective, associated alarms, triggers, and
    # workflows that define the steps to execute during a Region switch.
    cbor_operation create_plan, "CreatePlan", ::AWS::ARCRegionswitch::CreatePlanRequest, ::AWS::ARCRegionswitch::CreatePlanResponse,
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    # Retrieves detailed information about a Region switch plan. You must
    # specify the ARN of the plan.
    cbor_operation get_plan, "GetPlan", ::AWS::ARCRegionswitch::GetPlanRequest, ::AWS::ARCRegionswitch::GetPlanResponse,
      errors: [ResourceNotFoundException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    # Updates an existing Region switch plan. You can modify the plan's
    # description, workflows, execution role, recovery time objective,
    # associated alarms, and triggers.
    cbor_operation update_plan, "UpdatePlan", ::AWS::ARCRegionswitch::UpdatePlanRequest, ::AWS::ARCRegionswitch::UpdatePlanResponse,
      errors: [ResourceNotFoundException, RetryableConflictException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEPLAN},
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    # Deletes a Region switch plan. You must specify the ARN of the plan to
    # delete.
    #
    # You cannot delete a plan that has an active execution in progress.
    cbor_operation delete_plan, "DeletePlan", ::AWS::ARCRegionswitch::DeletePlanRequest, ::AWS::ARCRegionswitch::DeletePlanResponse,
      errors: [IllegalStateException, ResourceNotFoundException],
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    # Lists all Region switch plans in your Amazon Web Services account.
    cbor_operation list_plans, "ListPlans", ::AWS::ARCRegionswitch::ListPlansRequest, ::AWS::ARCRegionswitch::ListPlansResponse,
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    # Lists the tags attached to a Region switch resource.
    cbor_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ARCRegionswitch::ListTagsForResourceRequest, ::AWS::ARCRegionswitch::ListTagsForResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException],
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    # Adds or updates tags for a Region switch resource. You can assign
    # metadata to your resources in the form of tags, which are key-value
    # pairs.
    cbor_operation tag_resource, "TagResource", ::AWS::ARCRegionswitch::TagResourceRequest, ::AWS::ARCRegionswitch::TagResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException],
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    # Removes tags from a Region switch resource.
    cbor_operation untag_resource, "UntagResource", ::AWS::ARCRegionswitch::UntagResourceRequest, ::AWS::ARCRegionswitch::UntagResourceResponse,
      errors: [InternalServerException, ResourceNotFoundException],
      static_endpoint_params: ::AWS::ARCRegionswitch::Client::EndpointParams.new(use_control_plane_endpoint: true)

    def get_plan_evaluation_status_pages(input : GetPlanEvaluationStatusRequest) : ::Iterator(GetPlanEvaluationStatusResponse)
      Paginators::GetPlanEvaluationStatus.new(self, input)
    end

    define_kwargs_overload(:get_plan_evaluation_status_pages, GetPlanEvaluationStatusRequest, ::Iterator(GetPlanEvaluationStatusResponse))

    def get_plan_evaluation_status_each_item(input : GetPlanEvaluationStatusRequest) : ::Iterator(ResourceWarning)
      get_plan_evaluation_status_pages(input).flat_map do |page|
        page.warnings || ::Array(ResourceWarning?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_plan_evaluation_status_each_item, GetPlanEvaluationStatusRequest, ::Iterator(ResourceWarning))

    def get_plan_execution_pages(input : GetPlanExecutionRequest) : ::Iterator(GetPlanExecutionResponse)
      Paginators::GetPlanExecution.new(self, input)
    end

    define_kwargs_overload(:get_plan_execution_pages, GetPlanExecutionRequest, ::Iterator(GetPlanExecutionResponse))

    def get_plan_execution_each_item(input : GetPlanExecutionRequest) : ::Iterator(StepState)
      get_plan_execution_pages(input).flat_map do |page|
        page.step_states || ::Array(StepState?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_plan_execution_each_item, GetPlanExecutionRequest, ::Iterator(StepState))

    def list_plan_execution_events_pages(input : ListPlanExecutionEventsRequest) : ::Iterator(ListPlanExecutionEventsResponse)
      Paginators::ListPlanExecutionEvents.new(self, input)
    end

    define_kwargs_overload(:list_plan_execution_events_pages, ListPlanExecutionEventsRequest, ::Iterator(ListPlanExecutionEventsResponse))

    def list_plan_execution_events_each_item(input : ListPlanExecutionEventsRequest) : ::Iterator(ExecutionEvent)
      list_plan_execution_events_pages(input).flat_map do |page|
        page.items || ::Array(ExecutionEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plan_execution_events_each_item, ListPlanExecutionEventsRequest, ::Iterator(ExecutionEvent))

    def list_plan_executions_pages(input : ListPlanExecutionsRequest) : ::Iterator(ListPlanExecutionsResponse)
      Paginators::ListPlanExecutions.new(self, input)
    end

    define_kwargs_overload(:list_plan_executions_pages, ListPlanExecutionsRequest, ::Iterator(ListPlanExecutionsResponse))

    def list_plan_executions_each_item(input : ListPlanExecutionsRequest) : ::Iterator(AbbreviatedExecution)
      list_plan_executions_pages(input).flat_map do |page|
        page.items || ::Array(AbbreviatedExecution?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plan_executions_each_item, ListPlanExecutionsRequest, ::Iterator(AbbreviatedExecution))

    def list_plans_in_region_pages(input : ListPlansInRegionRequest) : ::Iterator(ListPlansInRegionResponse)
      Paginators::ListPlansInRegion.new(self, input)
    end

    define_kwargs_overload(:list_plans_in_region_pages, ListPlansInRegionRequest, ::Iterator(ListPlansInRegionResponse))

    def list_plans_in_region_each_item(input : ListPlansInRegionRequest) : ::Iterator(AbbreviatedPlan)
      list_plans_in_region_pages(input).flat_map do |page|
        page.plans || ::Array(AbbreviatedPlan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plans_in_region_each_item, ListPlansInRegionRequest, ::Iterator(AbbreviatedPlan))

    def list_route53_health_checks_pages(input : ListRoute53HealthChecksRequest) : ::Iterator(ListRoute53HealthChecksResponse)
      Paginators::ListRoute53HealthChecks.new(self, input)
    end

    define_kwargs_overload(:list_route53_health_checks_pages, ListRoute53HealthChecksRequest, ::Iterator(ListRoute53HealthChecksResponse))

    def list_route53_health_checks_each_item(input : ListRoute53HealthChecksRequest) : ::Iterator(Route53HealthCheck)
      list_route53_health_checks_pages(input).flat_map do |page|
        page.health_checks || ::Array(Route53HealthCheck?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_route53_health_checks_each_item, ListRoute53HealthChecksRequest, ::Iterator(Route53HealthCheck))

    def list_route53_health_checks_in_region_pages(input : ListRoute53HealthChecksInRegionRequest) : ::Iterator(ListRoute53HealthChecksInRegionResponse)
      Paginators::ListRoute53HealthChecksInRegion.new(self, input)
    end

    define_kwargs_overload(:list_route53_health_checks_in_region_pages, ListRoute53HealthChecksInRegionRequest, ::Iterator(ListRoute53HealthChecksInRegionResponse))

    def list_route53_health_checks_in_region_each_item(input : ListRoute53HealthChecksInRegionRequest) : ::Iterator(Route53HealthCheck)
      list_route53_health_checks_in_region_pages(input).flat_map do |page|
        page.health_checks || ::Array(Route53HealthCheck?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_route53_health_checks_in_region_each_item, ListRoute53HealthChecksInRegionRequest, ::Iterator(Route53HealthCheck))

    def list_service_quota_warnings_pages(input : ListServiceQuotaWarningsRequest) : ::Iterator(ListServiceQuotaWarningsResponse)
      Paginators::ListServiceQuotaWarnings.new(self, input)
    end

    define_kwargs_overload(:list_service_quota_warnings_pages, ListServiceQuotaWarningsRequest, ::Iterator(ListServiceQuotaWarningsResponse))

    def list_service_quota_warnings_each_item(input : ListServiceQuotaWarningsRequest) : ::Iterator(ServiceQuotaWarningSummary)
      list_service_quota_warnings_pages(input).flat_map do |page|
        page.service_quota_warning_summaries || ::Array(ServiceQuotaWarningSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_quota_warnings_each_item, ListServiceQuotaWarningsRequest, ::Iterator(ServiceQuotaWarningSummary))

    def list_plans_pages(input : ListPlansRequest) : ::Iterator(ListPlansResponse)
      Paginators::ListPlans.new(self, input)
    end

    define_kwargs_overload(:list_plans_pages, ListPlansRequest, ::Iterator(ListPlansResponse))

    def list_plans_each_item(input : ListPlansRequest) : ::Iterator(AbbreviatedPlan)
      list_plans_pages(input).flat_map do |page|
        page.plans || ::Array(AbbreviatedPlan?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_plans_each_item, ListPlansRequest, ::Iterator(AbbreviatedPlan))

    def wait_until_plan_evaluation_status_passed(input : GetPlanEvaluationStatusRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetPlanEvaluationStatusResponse
      AWS::Waiters.poll(
        waiter_name: "PlanEvaluationStatusPassed",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPlanEvaluationStatusResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_plan_evaluation_status(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.evaluation_state).try { |__v| __v.to_s == "passed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.evaluation_state).try { |__v| __v.to_s == "actionRequired" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.evaluation_state).try { |__v| __v.to_s == "pendingEvaluation" }))))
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
      end.as(GetPlanEvaluationStatusResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_plan_evaluation_status_passed, GetPlanEvaluationStatusRequest, GetPlanEvaluationStatusResponse)

    def wait_until_plan_execution_completed(input : GetPlanExecutionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetPlanExecutionResponse
      AWS::Waiters.poll(
        waiter_name: "PlanExecutionCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetPlanExecutionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_plan_execution(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.execution_state).try { |__v| __v.to_s == "completed" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.execution_state).try { |__v| __v.to_s == "completedWithExceptions" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.execution_state).try { |__v| __v.to_s == "failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.execution_state).try { |__v| __v.to_s == "canceled" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.execution_state).try { |__v| __v.to_s == "planExecutionTimedOut" }))))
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
      end.as(GetPlanExecutionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_plan_execution_completed, GetPlanExecutionRequest, GetPlanExecutionResponse)
    OPERATIONS = {
      {name: :approve_plan_execution_step, input: ApprovePlanExecutionStepRequest, output: ApprovePlanExecutionStepResponse, kind: :request},
      {name: :cancel_plan_execution, input: CancelPlanExecutionRequest, output: CancelPlanExecutionResponse, kind: :request},
      {name: :get_plan_evaluation_status, input: GetPlanEvaluationStatusRequest, output: GetPlanEvaluationStatusResponse, kind: :request},
      {name: :get_plan_execution, input: GetPlanExecutionRequest, output: GetPlanExecutionResponse, kind: :request},
      {name: :get_plan_in_region, input: GetPlanInRegionRequest, output: GetPlanInRegionResponse, kind: :request},
      {name: :list_plan_execution_events, input: ListPlanExecutionEventsRequest, output: ListPlanExecutionEventsResponse, kind: :request},
      {name: :list_plan_executions, input: ListPlanExecutionsRequest, output: ListPlanExecutionsResponse, kind: :request},
      {name: :list_plans_in_region, input: ListPlansInRegionRequest, output: ListPlansInRegionResponse, kind: :request},
      {name: :list_route53_health_checks, input: ListRoute53HealthChecksRequest, output: ListRoute53HealthChecksResponse, kind: :request},
      {name: :list_route53_health_checks_in_region, input: ListRoute53HealthChecksInRegionRequest, output: ListRoute53HealthChecksInRegionResponse, kind: :request},
      {name: :list_service_quota_warnings, input: ListServiceQuotaWarningsRequest, output: ListServiceQuotaWarningsResponse, kind: :request},
      {name: :start_plan_execution, input: StartPlanExecutionRequest, output: StartPlanExecutionResponse, kind: :request},
      {name: :update_plan_execution, input: UpdatePlanExecutionRequest, output: UpdatePlanExecutionResponse, kind: :request},
      {name: :update_plan_execution_step, input: UpdatePlanExecutionStepRequest, output: UpdatePlanExecutionStepResponse, kind: :request},
      {name: :create_plan, input: CreatePlanRequest, output: CreatePlanResponse, kind: :request},
      {name: :get_plan, input: GetPlanRequest, output: GetPlanResponse, kind: :request},
      {name: :update_plan, input: UpdatePlanRequest, output: UpdatePlanResponse, kind: :request},
      {name: :delete_plan, input: DeletePlanRequest, output: DeletePlanResponse, kind: :request},
      {name: :list_plans, input: ListPlansRequest, output: ListPlansResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
