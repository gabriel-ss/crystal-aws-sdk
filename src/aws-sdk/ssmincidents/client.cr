require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SSMIncidents
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "ssm-incidents", sdk_id: "SSM Incidents")
    end

    # Retrieves details about all specified findings for an incident,
    # including descriptive details about each finding. A finding represents
    # a recent application environment change made by an CodeDeploy
    # deployment or an CloudFormation stack creation or update that can be
    # investigated as a potential cause of the incident.
    rest_operation batch_get_incident_findings, "BatchGetIncidentFindings", ::AWS::SSMIncidents::BatchGetIncidentFindingsRequest, ::AWS::SSMIncidents::BatchGetIncidentFindingsResponse, "POST", "/batchGetIncidentFindings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # A replication set replicates and encrypts your data to the provided
    # Regions with the provided KMS key.
    rest_operation create_replication_set, "CreateReplicationSet", ::AWS::SSMIncidents::CreateReplicationSetRequest, ::AWS::SSMIncidents::CreateReplicationSetResponse, "POST", "/createReplicationSet",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a response plan that automates the initial response to
    # incidents. A response plan engages contacts, starts chat channel
    # collaboration, and initiates runbooks at the beginning of an incident.
    rest_operation create_response_plan, "CreateResponsePlan", ::AWS::SSMIncidents::CreateResponsePlanRequest, ::AWS::SSMIncidents::CreateResponsePlanResponse, "POST", "/createResponsePlan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a custom timeline event on the incident details page of an
    # incident record. Incident Manager automatically creates timeline
    # events that mark key moments during an incident. You can create custom
    # timeline events to mark important events that Incident Manager can
    # detect automatically.
    rest_operation create_timeline_event, "CreateTimelineEvent", ::AWS::SSMIncidents::CreateTimelineEventRequest, ::AWS::SSMIncidents::CreateTimelineEventResponse, "POST", "/createTimelineEvent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete an incident record from Incident Manager.
    rest_operation delete_incident_record, "DeleteIncidentRecord", ::AWS::SSMIncidents::DeleteIncidentRecordRequest, ::AWS::SSMIncidents::DeleteIncidentRecordResponse, "POST", "/deleteIncidentRecord",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes all Regions in your replication set. Deleting the replication
    # set deletes all Incident Manager data.
    rest_operation delete_replication_set, "DeleteReplicationSet", ::AWS::SSMIncidents::DeleteReplicationSetRequest, ::AWS::SSMIncidents::DeleteReplicationSetResponse, "POST", "/deleteReplicationSet",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the resource policy that Resource Access Manager uses to share
    # your Incident Manager resource.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::SSMIncidents::DeleteResourcePolicyRequest, ::AWS::SSMIncidents::DeleteResourcePolicyResponse, "POST", "/deleteResourcePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified response plan. Deleting a response plan stops
    # all linked CloudWatch alarms and EventBridge events from creating an
    # incident with this response plan.
    rest_operation delete_response_plan, "DeleteResponsePlan", ::AWS::SSMIncidents::DeleteResponsePlanRequest, ::AWS::SSMIncidents::DeleteResponsePlanResponse, "POST", "/deleteResponsePlan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Deletes a timeline event from an incident.
    rest_operation delete_timeline_event, "DeleteTimelineEvent", ::AWS::SSMIncidents::DeleteTimelineEventRequest, ::AWS::SSMIncidents::DeleteTimelineEventResponse, "POST", "/deleteTimelineEvent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the details for the specified incident record.
    rest_operation get_incident_record, "GetIncidentRecord", ::AWS::SSMIncidents::GetIncidentRecordRequest, ::AWS::SSMIncidents::GetIncidentRecordResponse, "GET", "/getIncidentRecord",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieve your Incident Manager replication set.
    rest_operation get_replication_set, "GetReplicationSet", ::AWS::SSMIncidents::GetReplicationSetRequest, ::AWS::SSMIncidents::GetReplicationSetResponse, "GET", "/getReplicationSet",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the resource policies attached to the specified response
    # plan.
    rest_operation get_resource_policies, "GetResourcePolicies", ::AWS::SSMIncidents::GetResourcePoliciesRequest, ::AWS::SSMIncidents::GetResourcePoliciesResponse, "POST", "/getResourcePolicies",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the details of the specified response plan.
    rest_operation get_response_plan, "GetResponsePlan", ::AWS::SSMIncidents::GetResponsePlanRequest, ::AWS::SSMIncidents::GetResponsePlanResponse, "GET", "/getResponsePlan",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a timeline event based on its ID and incident record.
    rest_operation get_timeline_event, "GetTimelineEvent", ::AWS::SSMIncidents::GetTimelineEventRequest, ::AWS::SSMIncidents::GetTimelineEventResponse, "GET", "/getTimelineEvent",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of the IDs of findings, plus their last modified
    # times, that have been identified for a specified incident. A finding
    # represents a recent application environment change made by an
    # CloudFormation stack creation or update or an CodeDeploy deployment
    # that can be investigated as a potential cause of the incident.
    rest_operation list_incident_findings, "ListIncidentFindings", ::AWS::SSMIncidents::ListIncidentFindingsRequest, ::AWS::SSMIncidents::ListIncidentFindingsResponse, "POST", "/listIncidentFindings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all incident records in your account. Use this command to
    # retrieve the Amazon Resource Name (ARN) of the incident record you
    # want to update.
    rest_operation list_incident_records, "ListIncidentRecords", ::AWS::SSMIncidents::ListIncidentRecordsRequest, ::AWS::SSMIncidents::ListIncidentRecordsResponse, "POST", "/listIncidentRecords",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List all related items for an incident record.
    rest_operation list_related_items, "ListRelatedItems", ::AWS::SSMIncidents::ListRelatedItemsRequest, ::AWS::SSMIncidents::ListRelatedItemsResponse, "POST", "/listRelatedItems",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists details about the replication set configured in your account.
    rest_operation list_replication_sets, "ListReplicationSets", ::AWS::SSMIncidents::ListReplicationSetsRequest, ::AWS::SSMIncidents::ListReplicationSetsResponse, "POST", "/listReplicationSets",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all response plans in your account.
    rest_operation list_response_plans, "ListResponsePlans", ::AWS::SSMIncidents::ListResponsePlansRequest, ::AWS::SSMIncidents::ListResponsePlansResponse, "POST", "/listResponsePlans",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the tags that are attached to the specified response plan or
    # incident.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SSMIncidents::ListTagsForResourceRequest, ::AWS::SSMIncidents::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists timeline events for the specified incident record.
    rest_operation list_timeline_events, "ListTimelineEvents", ::AWS::SSMIncidents::ListTimelineEventsRequest, ::AWS::SSMIncidents::ListTimelineEventsResponse, "POST", "/listTimelineEvents",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Adds a resource policy to the specified response plan. The resource
    # policy is used to share the response plan using Resource Access
    # Manager (RAM). For more information about cross-account sharing, see
    # [Cross-Region and cross-account incident
    # management](https://docs.aws.amazon.com/incident-manager/latest/userguide/incident-manager-cross-account-cross-region.html).
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::SSMIncidents::PutResourcePolicyRequest, ::AWS::SSMIncidents::PutResourcePolicyResponse, "POST", "/putResourcePolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Used to start an incident from CloudWatch alarms, EventBridge events,
    # or manually.
    rest_operation start_incident, "StartIncident", ::AWS::SSMIncidents::StartIncidentRequest, ::AWS::SSMIncidents::StartIncidentResponse, "POST", "/startIncident",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds a tag to a response plan.
    rest_operation tag_resource, "TagResource", ::AWS::SSMIncidents::TagResourceRequest, ::AWS::SSMIncidents::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes a tag from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SSMIncidents::UntagResourceRequest, ::AWS::SSMIncidents::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update deletion protection to either allow or deny deletion of the
    # final Region in a replication set.
    rest_operation update_deletion_protection, "UpdateDeletionProtection", ::AWS::SSMIncidents::UpdateDeletionProtectionRequest, ::AWS::SSMIncidents::UpdateDeletionProtectionResponse, "POST", "/updateDeletionProtection",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Update the details of an incident record. You can use this operation
    # to update an incident record from the defined chat channel. For more
    # information about using actions in chat channels, see [Interacting
    # through
    # chat](https://docs.aws.amazon.com/incident-manager/latest/userguide/chat.html#chat-interact).
    rest_operation update_incident_record, "UpdateIncidentRecord", ::AWS::SSMIncidents::UpdateIncidentRecordRequest, ::AWS::SSMIncidents::UpdateIncidentRecordResponse, "POST", "/updateIncidentRecord",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Add or remove related items from the related items tab of an incident
    # record.
    rest_operation update_related_items, "UpdateRelatedItems", ::AWS::SSMIncidents::UpdateRelatedItemsRequest, ::AWS::SSMIncidents::UpdateRelatedItemsResponse, "POST", "/updateRelatedItems",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Add or delete Regions from your replication set.
    rest_operation update_replication_set, "UpdateReplicationSet", ::AWS::SSMIncidents::UpdateReplicationSetRequest, ::AWS::SSMIncidents::UpdateReplicationSetResponse, "POST", "/updateReplicationSet",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates the specified response plan.
    rest_operation update_response_plan, "UpdateResponsePlan", ::AWS::SSMIncidents::UpdateResponsePlanRequest, ::AWS::SSMIncidents::UpdateResponsePlanResponse, "POST", "/updateResponsePlan",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Updates a timeline event. You can update events of type `Custom
    # Event`.
    rest_operation update_timeline_event, "UpdateTimelineEvent", ::AWS::SSMIncidents::UpdateTimelineEventRequest, ::AWS::SSMIncidents::UpdateTimelineEventResponse, "POST", "/updateTimelineEvent",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    def get_resource_policies_pages(input : GetResourcePoliciesRequest) : ::Iterator(GetResourcePoliciesResponse)
      Paginators::GetResourcePolicies.new(self, input)
    end

    define_kwargs_overload(:get_resource_policies_pages, GetResourcePoliciesRequest, ::Iterator(GetResourcePoliciesResponse))

    def get_resource_policies_each_item(input : GetResourcePoliciesRequest) : ::Iterator(ResourcePolicy)
      get_resource_policies_pages(input).flat_map do |page|
        page.resource_policies || ::Array(ResourcePolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_resource_policies_each_item, GetResourcePoliciesRequest, ::Iterator(ResourcePolicy))

    def list_incident_findings_pages(input : ListIncidentFindingsRequest) : ::Iterator(ListIncidentFindingsResponse)
      Paginators::ListIncidentFindings.new(self, input)
    end

    define_kwargs_overload(:list_incident_findings_pages, ListIncidentFindingsRequest, ::Iterator(ListIncidentFindingsResponse))

    def list_incident_findings_each_item(input : ListIncidentFindingsRequest) : ::Iterator(FindingSummary)
      list_incident_findings_pages(input).flat_map do |page|
        page.findings || ::Array(FindingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_incident_findings_each_item, ListIncidentFindingsRequest, ::Iterator(FindingSummary))

    def list_incident_records_pages(input : ListIncidentRecordsRequest) : ::Iterator(ListIncidentRecordsResponse)
      Paginators::ListIncidentRecords.new(self, input)
    end

    define_kwargs_overload(:list_incident_records_pages, ListIncidentRecordsRequest, ::Iterator(ListIncidentRecordsResponse))

    def list_incident_records_each_item(input : ListIncidentRecordsRequest) : ::Iterator(IncidentRecordSummary)
      list_incident_records_pages(input).flat_map do |page|
        page.incident_record_summaries || ::Array(IncidentRecordSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_incident_records_each_item, ListIncidentRecordsRequest, ::Iterator(IncidentRecordSummary))

    def list_related_items_pages(input : ListRelatedItemsRequest) : ::Iterator(ListRelatedItemsResponse)
      Paginators::ListRelatedItems.new(self, input)
    end

    define_kwargs_overload(:list_related_items_pages, ListRelatedItemsRequest, ::Iterator(ListRelatedItemsResponse))

    def list_related_items_each_item(input : ListRelatedItemsRequest) : ::Iterator(RelatedItem)
      list_related_items_pages(input).flat_map do |page|
        page.related_items || ::Array(RelatedItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_related_items_each_item, ListRelatedItemsRequest, ::Iterator(RelatedItem))

    def list_replication_sets_pages(input : ListReplicationSetsRequest) : ::Iterator(ListReplicationSetsResponse)
      Paginators::ListReplicationSets.new(self, input)
    end

    define_kwargs_overload(:list_replication_sets_pages, ListReplicationSetsRequest, ::Iterator(ListReplicationSetsResponse))

    def list_replication_sets_each_item(input : ListReplicationSetsRequest) : ::Iterator(::String)
      list_replication_sets_pages(input).flat_map do |page|
        page.replication_set_arns || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_replication_sets_each_item, ListReplicationSetsRequest, ::Iterator(::String))

    def list_response_plans_pages(input : ListResponsePlansRequest) : ::Iterator(ListResponsePlansResponse)
      Paginators::ListResponsePlans.new(self, input)
    end

    define_kwargs_overload(:list_response_plans_pages, ListResponsePlansRequest, ::Iterator(ListResponsePlansResponse))

    def list_response_plans_each_item(input : ListResponsePlansRequest) : ::Iterator(ResponsePlanSummary)
      list_response_plans_pages(input).flat_map do |page|
        page.response_plan_summaries || ::Array(ResponsePlanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_response_plans_each_item, ListResponsePlansRequest, ::Iterator(ResponsePlanSummary))

    def list_timeline_events_pages(input : ListTimelineEventsRequest) : ::Iterator(ListTimelineEventsResponse)
      Paginators::ListTimelineEvents.new(self, input)
    end

    define_kwargs_overload(:list_timeline_events_pages, ListTimelineEventsRequest, ::Iterator(ListTimelineEventsResponse))

    def list_timeline_events_each_item(input : ListTimelineEventsRequest) : ::Iterator(EventSummary)
      list_timeline_events_pages(input).flat_map do |page|
        page.event_summaries || ::Array(EventSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_timeline_events_each_item, ListTimelineEventsRequest, ::Iterator(EventSummary))

    # Wait for a replication set to become ACTIVE
    def wait_until_wait_for_replication_set_active(input : GetReplicationSetRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetReplicationSetResponse
      AWS::Waiters.poll(
        waiter_name: "WaitForReplicationSetActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 30.seconds,
      ) do
        __output : GetReplicationSetResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_replication_set(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.replication_set).try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.replication_set).try(&.status).try { |__v| __v.to_s == "CREATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.replication_set).try(&.status).try { |__v| __v.to_s == "UPDATING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.replication_set).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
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
      end.as(GetReplicationSetResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_wait_for_replication_set_active, GetReplicationSetRequest, GetReplicationSetResponse)

    # Wait for a replication set to be deleted
    def wait_until_wait_for_replication_set_deleted(input : GetReplicationSetRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "WaitForReplicationSetDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 30.seconds,
      ) do
        __output : GetReplicationSetResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_replication_set(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.replication_set).try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.replication_set).try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_wait_for_replication_set_deleted, GetReplicationSetRequest, ::Nil)
    OPERATIONS = {
      {name: :batch_get_incident_findings, input: BatchGetIncidentFindingsRequest, output: BatchGetIncidentFindingsResponse, kind: :request},
      {name: :create_replication_set, input: CreateReplicationSetRequest, output: CreateReplicationSetResponse, kind: :request},
      {name: :create_response_plan, input: CreateResponsePlanRequest, output: CreateResponsePlanResponse, kind: :request},
      {name: :create_timeline_event, input: CreateTimelineEventRequest, output: CreateTimelineEventResponse, kind: :request},
      {name: :delete_incident_record, input: DeleteIncidentRecordRequest, output: DeleteIncidentRecordResponse, kind: :request},
      {name: :delete_replication_set, input: DeleteReplicationSetRequest, output: DeleteReplicationSetResponse, kind: :request},
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: DeleteResourcePolicyResponse, kind: :request},
      {name: :delete_response_plan, input: DeleteResponsePlanRequest, output: DeleteResponsePlanResponse, kind: :request},
      {name: :delete_timeline_event, input: DeleteTimelineEventRequest, output: DeleteTimelineEventResponse, kind: :request},
      {name: :get_incident_record, input: GetIncidentRecordRequest, output: GetIncidentRecordResponse, kind: :request},
      {name: :get_replication_set, input: GetReplicationSetRequest, output: GetReplicationSetResponse, kind: :request},
      {name: :get_resource_policies, input: GetResourcePoliciesRequest, output: GetResourcePoliciesResponse, kind: :request},
      {name: :get_response_plan, input: GetResponsePlanRequest, output: GetResponsePlanResponse, kind: :request},
      {name: :get_timeline_event, input: GetTimelineEventRequest, output: GetTimelineEventResponse, kind: :request},
      {name: :list_incident_findings, input: ListIncidentFindingsRequest, output: ListIncidentFindingsResponse, kind: :request},
      {name: :list_incident_records, input: ListIncidentRecordsRequest, output: ListIncidentRecordsResponse, kind: :request},
      {name: :list_related_items, input: ListRelatedItemsRequest, output: ListRelatedItemsResponse, kind: :request},
      {name: :list_replication_sets, input: ListReplicationSetsRequest, output: ListReplicationSetsResponse, kind: :request},
      {name: :list_response_plans, input: ListResponsePlansRequest, output: ListResponsePlansResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_timeline_events, input: ListTimelineEventsRequest, output: ListTimelineEventsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :start_incident, input: StartIncidentRequest, output: StartIncidentResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_deletion_protection, input: UpdateDeletionProtectionRequest, output: UpdateDeletionProtectionResponse, kind: :request},
      {name: :update_incident_record, input: UpdateIncidentRecordRequest, output: UpdateIncidentRecordResponse, kind: :request},
      {name: :update_related_items, input: UpdateRelatedItemsRequest, output: UpdateRelatedItemsResponse, kind: :request},
      {name: :update_replication_set, input: UpdateReplicationSetRequest, output: UpdateReplicationSetResponse, kind: :request},
      {name: :update_response_plan, input: UpdateResponsePlanRequest, output: UpdateResponsePlanResponse, kind: :request},
      {name: :update_timeline_event, input: UpdateTimelineEventRequest, output: UpdateTimelineEventResponse, kind: :request},
    }
  end
end
