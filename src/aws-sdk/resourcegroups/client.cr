require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ResourceGroups
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("resource-groups", config, sdk_id: "Resource Groups")
    end

    # Cancels the specified tag-sync task.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:CancelTagSyncTask` on the application group
    # - `resource-groups:DeleteGroup`
    rest_operation cancel_tag_sync_task, "CancelTagSyncTask", ::AWS::ResourceGroups::CancelTagSyncTaskRequest, nil, "POST", "/cancel-tag-sync-task", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException, UnauthorizedException]

    # Creates a resource group with the specified name and description. You
    # can optionally include either a resource query or a service
    # configuration. For more information about constructing a resource
    # query, see [Build queries and groups in Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/userguide/getting_started-query.html)
    # in the *Resource Groups User Guide*. For more information about
    # service-linked groups and service configurations, see [Service
    # configurations for Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:CreateGroup`
    rest_operation create_group, "CreateGroup", ::AWS::ResourceGroups::CreateGroupRequest, ::AWS::ResourceGroups::CreateGroupResponse, "POST", "/groups",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Deletes the specified resource group. Deleting a resource group does
    # not delete any resources that are members of the group; it only
    # deletes the group structure.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:DeleteGroup`
    rest_operation delete_group, "DeleteGroup", ::AWS::ResourceGroups::DeleteGroupRequest, ::AWS::ResourceGroups::DeleteGroupResponse, "POST", "/delete-group",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Retrieves the current status of optional features in Resource Groups.
    rest_operation get_account_settings, "GetAccountSettings", nil, ::AWS::ResourceGroups::GetAccountSettingsResponse, "POST", "/get-account-settings",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Returns information about a specified resource group.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:GetGroup`
    rest_operation get_group, "GetGroup", ::AWS::ResourceGroups::GetGroupRequest, ::AWS::ResourceGroups::GetGroupResponse, "POST", "/get-group",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Retrieves the service configuration associated with the specified
    # resource group. For details about the service configuration syntax,
    # see [Service configurations for Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/APIReference/about-slg.html).
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:GetGroupConfiguration`
    rest_operation get_group_configuration, "GetGroupConfiguration", ::AWS::ResourceGroups::GetGroupConfigurationRequest, ::AWS::ResourceGroups::GetGroupConfigurationResponse, "POST", "/get-group-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Retrieves the resource query associated with the specified resource
    # group. For more information about resource queries, see [Create a
    # tag-based group in Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/userguide/gettingstarted-query.html#gettingstarted-query-cli-tag).
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:GetGroupQuery`
    rest_operation get_group_query, "GetGroupQuery", ::AWS::ResourceGroups::GetGroupQueryRequest, ::AWS::ResourceGroups::GetGroupQueryResponse, "POST", "/get-group-query",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Returns a list of tags that are associated with a resource group,
    # specified by an Amazon resource name (ARN).
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:GetTags`
    rest_operation get_tags, "GetTags", ::AWS::ResourceGroups::GetTagsRequest, ::AWS::ResourceGroups::GetTagsResponse, "GET", "/resources/{Arn}/tags", path_shape: "GetTagsInput",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Returns information about a specified tag-sync task.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:GetTagSyncTask` on the application group
    rest_operation get_tag_sync_task, "GetTagSyncTask", ::AWS::ResourceGroups::GetTagSyncTaskRequest, ::AWS::ResourceGroups::GetTagSyncTaskResponse, "POST", "/get-tag-sync-task",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Adds the specified resources to the specified group.
    #
    # **Important:**
    #
    # You can only use this operation with the following groups:
    #
    # - `AWS::EC2::HostManagement`
    # - `AWS::EC2::CapacityReservationPool`
    # - `AWS::ResourceGroups::ApplicationGroup`
    #
    # Other resource group types and resource types are not currently
    # supported by this operation.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:GroupResources`
    rest_operation group_resources, "GroupResources", ::AWS::ResourceGroups::GroupResourcesRequest, ::AWS::ResourceGroups::GroupResourcesResponse, "POST", "/group-resources",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Returns the status of the last grouping or ungrouping action for each
    # resource in the specified application group.
    rest_operation list_grouping_statuses, "ListGroupingStatuses", ::AWS::ResourceGroups::ListGroupingStatusesRequest, ::AWS::ResourceGroups::ListGroupingStatusesResponse, "POST", "/list-grouping-statuses",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Returns a list of Amazon resource names (ARNs) of the resources that
    # are members of a specified resource group.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:ListGroupResources`
    # - `cloudformation:DescribeStacks`
    # - `cloudformation:ListStackResources`
    # - `tag:GetResources`
    rest_operation list_group_resources, "ListGroupResources", ::AWS::ResourceGroups::ListGroupResourcesRequest, ::AWS::ResourceGroups::ListGroupResourcesResponse, "POST", "/list-group-resources",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Returns a list of existing Resource Groups in your account.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:ListGroups`
    rest_operation list_groups, "ListGroups", ::AWS::ResourceGroups::ListGroupsRequest, ::AWS::ResourceGroups::ListGroupsResponse, "POST", "/groups-list",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Returns a list of tag-sync tasks.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:ListTagSyncTasks` with the group passed in the
    #   filters as the resource or * if using no filters
    rest_operation list_tag_sync_tasks, "ListTagSyncTasks", ::AWS::ResourceGroups::ListTagSyncTasksRequest, ::AWS::ResourceGroups::ListTagSyncTasksResponse, "POST", "/list-tag-sync-tasks",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException, UnauthorizedException]

    # Attaches a service configuration to the specified group. This occurs
    # asynchronously, and can take time to complete. You can use
    # GetGroupConfiguration to check the status of the update.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:PutGroupConfiguration`
    rest_operation put_group_configuration, "PutGroupConfiguration", ::AWS::ResourceGroups::PutGroupConfigurationRequest, ::AWS::ResourceGroups::PutGroupConfigurationResponse, "POST", "/put-group-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Returns a list of Amazon Web Services resource identifiers that
    # matches the specified query. The query uses the same format as a
    # resource query in a CreateGroup or UpdateGroupQuery operation.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:SearchResources`
    # - `cloudformation:DescribeStacks`
    # - `cloudformation:ListStackResources`
    # - `tag:GetResources`
    rest_operation search_resources, "SearchResources", ::AWS::ResourceGroups::SearchResourcesRequest, ::AWS::ResourceGroups::SearchResourcesResponse, "POST", "/resources/search",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException, UnauthorizedException]

    # Creates a new tag-sync task to onboard and sync resources tagged with
    # a specific tag key-value pair to an application. To start a tag-sync
    # task, you need a [resource tagging
    # role](https://docs.aws.amazon.com/servicecatalog/latest/arguide/app-tag-sync.html#tag-sync-role).
    # The resource tagging role grants permissions to tag and untag
    # applications resources and must include a trust policy that allows
    # Resource Groups to assume the role and perform resource tagging tasks
    # on your behalf.
    #
    # For instructions on creating a tag-sync task, see [Create a tag-sync
    # using the Resource Groups
    # API](https://docs.aws.amazon.com/servicecatalog/latest/arguide/app-tag-sync.html#create-tag-sync)
    # in the *Amazon Web Services Service Catalog AppRegistry Administrator
    # Guide*.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:StartTagSyncTask` on the application group
    # - `resource-groups:CreateGroup`
    # - `iam:PassRole` on the role provided in the request
    rest_operation start_tag_sync_task, "StartTagSyncTask", ::AWS::ResourceGroups::StartTagSyncTaskRequest, ::AWS::ResourceGroups::StartTagSyncTaskResponse, "POST", "/start-tag-sync-task",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException, UnauthorizedException]

    # Adds tags to a resource group with the specified Amazon resource name
    # (ARN). Existing tags on a resource group are not changed if they are
    # not specified in the request parameters.
    #
    # **Important:**
    #
    # Do not store personally identifiable information (PII) or other
    # confidential or sensitive information in tags. We use tags to provide
    # you with billing and administration services. Tags are not intended to
    # be used for private or sensitive data.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:Tag`
    rest_operation tag, "Tag", ::AWS::ResourceGroups::TagRequest, ::AWS::ResourceGroups::TagResponse, "PUT", "/resources/{Arn}/tags", path_shape: "TagInput",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Removes the specified resources from the specified group. This
    # operation works only with static groups that you populated using the
    # GroupResources operation. It doesn't work with any resource groups
    # that are automatically populated by tag-based or CloudFormation
    # stack-based queries.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:UngroupResources`
    rest_operation ungroup_resources, "UngroupResources", ::AWS::ResourceGroups::UngroupResourcesRequest, ::AWS::ResourceGroups::UngroupResourcesResponse, "POST", "/ungroup-resources",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Deletes tags from a specified resource group.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:Untag`
    rest_operation untag, "Untag", ::AWS::ResourceGroups::UntagRequest, ::AWS::ResourceGroups::UntagResponse, "PATCH", "/resources/{Arn}/tags", path_shape: "UntagInput",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Turns on or turns off optional features in Resource Groups.
    #
    # The preceding example shows that the request to turn on group
    # lifecycle events is `IN_PROGRESS`. You can call the GetAccountSettings
    # operation to check for completion by looking for
    # `GroupLifecycleEventsStatus` to change to `ACTIVE`.
    rest_operation update_account_settings, "UpdateAccountSettings", ::AWS::ResourceGroups::UpdateAccountSettingsRequest, ::AWS::ResourceGroups::UpdateAccountSettingsResponse, "POST", "/update-account-settings",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Updates the description for an existing group. You cannot update the
    # name of a resource group.
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:UpdateGroup`
    rest_operation update_group, "UpdateGroup", ::AWS::ResourceGroups::UpdateGroupRequest, ::AWS::ResourceGroups::UpdateGroupResponse, "POST", "/update-group",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    # Updates the resource query of a group. For more information about
    # resource queries, see [Create a tag-based group in Resource
    # Groups](https://docs.aws.amazon.com/ARG/latest/userguide/gettingstarted-query.html#gettingstarted-query-cli-tag).
    #
    # **Minimum permissions**
    #
    # To run this command, you must have the following permissions:
    #
    # - `resource-groups:UpdateGroupQuery`
    rest_operation update_group_query, "UpdateGroupQuery", ::AWS::ResourceGroups::UpdateGroupQueryRequest, ::AWS::ResourceGroups::UpdateGroupQueryResponse, "POST", "/update-group-query",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, TooManyRequestsException]

    def list_grouping_statuses_pages(input : ListGroupingStatusesRequest) : ::Iterator(ListGroupingStatusesResponse)
      Paginators::ListGroupingStatuses.new(self, input)
    end

    define_kwargs_overload(:list_grouping_statuses_pages, ListGroupingStatusesRequest, ::Iterator(ListGroupingStatusesResponse))

    def list_grouping_statuses_each_item(input : ListGroupingStatusesRequest) : ::Iterator(GroupingStatusesItem)
      list_grouping_statuses_pages(input).flat_map do |page|
        page.grouping_statuses || ::Array(GroupingStatusesItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_grouping_statuses_each_item, ListGroupingStatusesRequest, ::Iterator(GroupingStatusesItem))

    def list_group_resources_pages(input : ListGroupResourcesRequest) : ::Iterator(ListGroupResourcesResponse)
      Paginators::ListGroupResources.new(self, input)
    end

    define_kwargs_overload(:list_group_resources_pages, ListGroupResourcesRequest, ::Iterator(ListGroupResourcesResponse))

    def list_group_resources_each_item(input : ListGroupResourcesRequest) : ::Iterator(ResourceIdentifier)
      list_group_resources_pages(input).flat_map do |page|
        page.resource_identifiers || ::Array(ResourceIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_group_resources_each_item, ListGroupResourcesRequest, ::Iterator(ResourceIdentifier))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(GroupIdentifier)
      list_groups_pages(input).flat_map do |page|
        page.group_identifiers || ::Array(GroupIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(GroupIdentifier))

    def list_tag_sync_tasks_pages(input : ListTagSyncTasksRequest) : ::Iterator(ListTagSyncTasksResponse)
      Paginators::ListTagSyncTasks.new(self, input)
    end

    define_kwargs_overload(:list_tag_sync_tasks_pages, ListTagSyncTasksRequest, ::Iterator(ListTagSyncTasksResponse))

    def list_tag_sync_tasks_each_item(input : ListTagSyncTasksRequest) : ::Iterator(TagSyncTaskItem)
      list_tag_sync_tasks_pages(input).flat_map do |page|
        page.tag_sync_tasks || ::Array(TagSyncTaskItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tag_sync_tasks_each_item, ListTagSyncTasksRequest, ::Iterator(TagSyncTaskItem))

    def search_resources_pages(input : SearchResourcesRequest) : ::Iterator(SearchResourcesResponse)
      Paginators::SearchResources.new(self, input)
    end

    define_kwargs_overload(:search_resources_pages, SearchResourcesRequest, ::Iterator(SearchResourcesResponse))

    def search_resources_each_item(input : SearchResourcesRequest) : ::Iterator(ResourceIdentifier)
      search_resources_pages(input).flat_map do |page|
        page.resource_identifiers || ::Array(ResourceIdentifier?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_resources_each_item, SearchResourcesRequest, ::Iterator(ResourceIdentifier))
    OPERATIONS = {
      {name: :cancel_tag_sync_task, input: CancelTagSyncTaskRequest, output: Nil, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :get_account_settings, input: ::Nil, output: GetAccountSettingsResponse, kind: :unit_input},
      {name: :get_group, input: GetGroupRequest, output: GetGroupResponse, kind: :request},
      {name: :get_group_configuration, input: GetGroupConfigurationRequest, output: GetGroupConfigurationResponse, kind: :request},
      {name: :get_group_query, input: GetGroupQueryRequest, output: GetGroupQueryResponse, kind: :request},
      {name: :get_tags, input: GetTagsRequest, output: GetTagsResponse, kind: :request},
      {name: :get_tag_sync_task, input: GetTagSyncTaskRequest, output: GetTagSyncTaskResponse, kind: :request},
      {name: :group_resources, input: GroupResourcesRequest, output: GroupResourcesResponse, kind: :request},
      {name: :list_grouping_statuses, input: ListGroupingStatusesRequest, output: ListGroupingStatusesResponse, kind: :request},
      {name: :list_group_resources, input: ListGroupResourcesRequest, output: ListGroupResourcesResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_tag_sync_tasks, input: ListTagSyncTasksRequest, output: ListTagSyncTasksResponse, kind: :request},
      {name: :put_group_configuration, input: PutGroupConfigurationRequest, output: PutGroupConfigurationResponse, kind: :request},
      {name: :search_resources, input: SearchResourcesRequest, output: SearchResourcesResponse, kind: :request},
      {name: :start_tag_sync_task, input: StartTagSyncTaskRequest, output: StartTagSyncTaskResponse, kind: :request},
      {name: :tag, input: TagRequest, output: TagResponse, kind: :request},
      {name: :ungroup_resources, input: UngroupResourcesRequest, output: UngroupResourcesResponse, kind: :request},
      {name: :untag, input: UntagRequest, output: UntagResponse, kind: :request},
      {name: :update_account_settings, input: UpdateAccountSettingsRequest, output: UpdateAccountSettingsResponse, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: UpdateGroupResponse, kind: :request},
      {name: :update_group_query, input: UpdateGroupQueryRequest, output: UpdateGroupQueryResponse, kind: :request},
    }
  end
end
