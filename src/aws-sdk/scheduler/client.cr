require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Scheduler
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "scheduler", sdk_id: "Scheduler")
    end

    # Lists the tags associated with the Scheduler resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Scheduler::ListTagsForResourceRequest, ::AWS::Scheduler::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Assigns one or more tags (key-value pairs) to the specified
    # EventBridge Scheduler resource. You can only assign tags to schedule
    # groups.
    rest_operation tag_resource, "TagResource", ::AWS::Scheduler::TagResourceRequest, ::AWS::Scheduler::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes one or more tags from the specified EventBridge Scheduler
    # schedule group.
    rest_operation untag_resource, "UntagResource", ::AWS::Scheduler::UntagResourceRequest, ::AWS::Scheduler::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the specified schedule.
    rest_operation get_schedule, "GetSchedule", ::AWS::Scheduler::GetScheduleRequest, ::AWS::Scheduler::GetScheduleResponse, "GET", "/schedules/{Name}", path_shape: "GetScheduleInput",
      errors: [InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates the specified schedule. When you call `UpdateSchedule`,
    # EventBridge Scheduler uses all values, including empty values,
    # specified in the request and overrides the existing schedule. This is
    # by design. This means that if you do not set an optional field in your
    # request, that field will be set to its system-default value after the
    # update.
    #
    # Before calling this operation, we recommend that you call the
    # `GetSchedule` API operation and make a note of all optional parameters
    # for your `UpdateSchedule` call.
    rest_operation update_schedule, "UpdateSchedule", ::AWS::Scheduler::UpdateScheduleRequest, ::AWS::Scheduler::UpdateScheduleResponse, "PUT", "/schedules/{Name}", path_shape: "UpdateScheduleInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes the specified schedule.
    rest_operation delete_schedule, "DeleteSchedule", ::AWS::Scheduler::DeleteScheduleRequest, ::AWS::Scheduler::DeleteScheduleResponse, "DELETE", "/schedules/{Name}", path_shape: "DeleteScheduleInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates the specified schedule.
    rest_operation create_schedule, "CreateSchedule", ::AWS::Scheduler::CreateScheduleRequest, ::AWS::Scheduler::CreateScheduleResponse, "POST", "/schedules/{Name}", path_shape: "CreateScheduleInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Returns a paginated list of your EventBridge Scheduler schedules.
    rest_operation list_schedules, "ListSchedules", ::AWS::Scheduler::ListSchedulesRequest, ::AWS::Scheduler::ListSchedulesResponse, "GET", "/schedules",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the specified schedule group.
    rest_operation get_schedule_group, "GetScheduleGroup", ::AWS::Scheduler::GetScheduleGroupRequest, ::AWS::Scheduler::GetScheduleGroupResponse, "GET", "/schedule-groups/{Name}", path_shape: "GetScheduleGroupInput",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the specified schedule group. Deleting a schedule group
    # results in EventBridge Scheduler deleting all schedules associated
    # with the group. When you delete a group, it remains in a `DELETING`
    # state until all of its associated schedules are deleted. Schedules
    # associated with the group that are set to run while the schedule group
    # is in the process of being deleted might continue to invoke their
    # targets until the schedule group and its associated schedules are
    # deleted.
    #
    # **Note:**
    #
    # This operation is eventually consistent.
    rest_operation delete_schedule_group, "DeleteScheduleGroup", ::AWS::Scheduler::DeleteScheduleGroupRequest, ::AWS::Scheduler::DeleteScheduleGroupResponse, "DELETE", "/schedule-groups/{Name}", path_shape: "DeleteScheduleGroupInput",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates the specified schedule group.
    rest_operation create_schedule_group, "CreateScheduleGroup", ::AWS::Scheduler::CreateScheduleGroupRequest, ::AWS::Scheduler::CreateScheduleGroupResponse, "POST", "/schedule-groups/{Name}", path_shape: "CreateScheduleGroupInput",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Returns a paginated list of your schedule groups.
    rest_operation list_schedule_groups, "ListScheduleGroups", ::AWS::Scheduler::ListScheduleGroupsRequest, ::AWS::Scheduler::ListScheduleGroupsResponse, "GET", "/schedule-groups",
      errors: [InternalServerException, ThrottlingException, ValidationException]

    def list_schedules_pages(input : ListSchedulesRequest) : ::Iterator(ListSchedulesResponse)
      Paginators::ListSchedules.new(self, input)
    end

    define_kwargs_overload(:list_schedules_pages, ListSchedulesRequest, ::Iterator(ListSchedulesResponse))

    def list_schedules_each_item(input : ListSchedulesRequest) : ::Iterator(ScheduleSummary)
      list_schedules_pages(input).flat_map do |page|
        page.schedules || ::Array(ScheduleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schedules_each_item, ListSchedulesRequest, ::Iterator(ScheduleSummary))

    def list_schedule_groups_pages(input : ListScheduleGroupsRequest) : ::Iterator(ListScheduleGroupsResponse)
      Paginators::ListScheduleGroups.new(self, input)
    end

    define_kwargs_overload(:list_schedule_groups_pages, ListScheduleGroupsRequest, ::Iterator(ListScheduleGroupsResponse))

    def list_schedule_groups_each_item(input : ListScheduleGroupsRequest) : ::Iterator(ScheduleGroupSummary)
      list_schedule_groups_pages(input).flat_map do |page|
        page.schedule_groups || ::Array(ScheduleGroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_schedule_groups_each_item, ListScheduleGroupsRequest, ::Iterator(ScheduleGroupSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :get_schedule, input: GetScheduleRequest, output: GetScheduleResponse, kind: :request},
      {name: :update_schedule, input: UpdateScheduleRequest, output: UpdateScheduleResponse, kind: :request},
      {name: :delete_schedule, input: DeleteScheduleRequest, output: DeleteScheduleResponse, kind: :request},
      {name: :create_schedule, input: CreateScheduleRequest, output: CreateScheduleResponse, kind: :request},
      {name: :list_schedules, input: ListSchedulesRequest, output: ListSchedulesResponse, kind: :request},
      {name: :get_schedule_group, input: GetScheduleGroupRequest, output: GetScheduleGroupResponse, kind: :request},
      {name: :delete_schedule_group, input: DeleteScheduleGroupRequest, output: DeleteScheduleGroupResponse, kind: :request},
      {name: :create_schedule_group, input: CreateScheduleGroupRequest, output: CreateScheduleGroupResponse, kind: :request},
      {name: :list_schedule_groups, input: ListScheduleGroupsRequest, output: ListScheduleGroupsResponse, kind: :request},
    }
  end
end
