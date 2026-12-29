require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Synthetics
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("synthetics", config, sdk_id: "synthetics")
    end

    # Associates a canary with a group. Using groups can help you with
    # managing and automating your canaries, and you can also view
    # aggregated run results and statistics for all canaries in a group.
    #
    # You must run this operation in the Region where the canary exists.
    rest_operation associate_resource, "AssociateResource", ::AWS::Synthetics::AssociateResourceRequest, ::AWS::Synthetics::AssociateResourceResponse, "PATCH", "/group/{GroupIdentifier}/associate", path_shape: "AssociateResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Creates a canary. Canaries are scripts that monitor your endpoints and
    # APIs from the outside-in. Canaries help you check the availability and
    # latency of your web services and troubleshoot anomalies by
    # investigating load time data, screenshots of the UI, logs, and
    # metrics. You can set up a canary to run continuously or just once.
    #
    # Do not use `CreateCanary` to modify an existing canary. Use
    # [UpdateCanary](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_UpdateCanary.html)
    # instead.
    #
    # To create canaries, you must have the `CloudWatchSyntheticsFullAccess`
    # policy. If you are creating a new IAM role for the canary, you also
    # need the `iam:CreateRole`, `iam:CreatePolicy` and
    # `iam:AttachRolePolicy` permissions. For more information, see
    # [Necessary Roles and
    # Permissions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Roles).
    #
    # Do not include secrets or proprietary information in your canary
    # names. The canary name makes up part of the Amazon Resource Name (ARN)
    # for the canary, and the ARN is included in outbound calls over the
    # internet. For more information, see [Security Considerations for
    # Synthetics
    # Canaries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/servicelens_canaries_security.html).
    rest_operation create_canary, "CreateCanary", ::AWS::Synthetics::CreateCanaryRequest, ::AWS::Synthetics::CreateCanaryResponse, "POST", "/canary",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, RequestEntityTooLargeException, ValidationException]

    # Creates a group which you can use to associate canaries with each
    # other, including cross-Region canaries. Using groups can help you with
    # managing and automating your canaries, and you can also view
    # aggregated run results and statistics for all canaries in a group.
    #
    # Groups are global resources. When you create a group, it is replicated
    # across Amazon Web Services Regions, and you can view it and add
    # canaries to it from any Region. Although the group ARN format reflects
    # the Region name where it was created, a group is not constrained to
    # any Region. This means that you can put canaries from multiple Regions
    # into the same group, and then use that group to view and manage all of
    # those canaries in a single view.
    #
    # Groups are supported in all Regions except the Regions that are
    # disabled by default. For more information about these Regions, see
    # [Enabling a
    # Region](https://docs.aws.amazon.com/general/latest/gr/rande-manage.html#rande-manage-enable).
    #
    # Each group can contain as many as 10 canaries. You can have as many as
    # 20 groups in your account. Any single canary can be a member of up to
    # 10 groups.
    rest_operation create_group, "CreateGroup", ::AWS::Synthetics::CreateGroupRequest, ::AWS::Synthetics::CreateGroupResponse, "POST", "/group",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ValidationException]

    # Permanently deletes the specified canary.
    #
    # If the canary's `ProvisionedResourceCleanup` field is set to
    # `AUTOMATIC` or you specify `DeleteLambda` in this operation as `true`,
    # CloudWatch Synthetics also deletes the Lambda functions and layers
    # that are used by the canary.
    #
    # Other resources used and created by the canary are not automatically
    # deleted. After you delete a canary, you should also delete the
    # following:
    #
    # - The CloudWatch alarms created for this canary. These alarms have a
    #   name of
    #   `Synthetics-Alarm-first-198-characters-of-canary-name-canaryId-alarm
    #   number`
    # - Amazon S3 objects and buckets, such as the canary's artifact
    #   location.
    # - IAM roles created for the canary. If they were created in the
    #   console, these roles have the name
    #   `role/service-role/CloudWatchSyntheticsRole-First-21-Characters-of-CanaryName`
    # - CloudWatch Logs log groups created for the canary. These logs groups
    #   have the name `/aws/lambda/cwsyn-First-21-Characters-of-CanaryName`
    #
    # Before you delete a canary, you might want to use `GetCanary` to
    # display the information about this canary. Make note of the
    # information returned by this operation so that you can delete these
    # resources after you delete the canary.
    rest_operation delete_canary, "DeleteCanary", ::AWS::Synthetics::DeleteCanaryRequest, ::AWS::Synthetics::DeleteCanaryResponse, "DELETE", "/canary/{Name}", path_shape: "DeleteCanaryRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a group. The group doesn't need to be empty to be deleted. If
    # there are canaries in the group, they are not deleted when you delete
    # the group.
    #
    # Groups are a global resource that appear in all Regions, but the
    # request to delete a group must be made from its home Region. You can
    # find the home Region of a group within its ARN.
    rest_operation delete_group, "DeleteGroup", ::AWS::Synthetics::DeleteGroupRequest, ::AWS::Synthetics::DeleteGroupResponse, "DELETE", "/group/{GroupIdentifier}", path_shape: "DeleteGroupRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # This operation returns a list of the canaries in your account, along
    # with full details about each canary.
    #
    # This operation supports resource-level authorization using an IAM
    # policy and the `Names` parameter. If you specify the `Names`
    # parameter, the operation is successful only if you have authorization
    # to view all the canaries that you specify in your request. If you do
    # not have permission to view any of the canaries, the request fails
    # with a 403 response.
    #
    # You are required to use the `Names` parameter if you are logged on to
    # a user or role that has an IAM policy that restricts which canaries
    # that you are allowed to view. For more information, see [Limiting a
    # user to viewing specific
    # canaries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Restricted.html).
    rest_operation describe_canaries, "DescribeCanaries", ::AWS::Synthetics::DescribeCanariesRequest, ::AWS::Synthetics::DescribeCanariesResponse, "POST", "/canaries",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Use this operation to see information from the most recent run of each
    # canary that you have created.
    #
    # This operation supports resource-level authorization using an IAM
    # policy and the `Names` parameter. If you specify the `Names`
    # parameter, the operation is successful only if you have authorization
    # to view all the canaries that you specify in your request. If you do
    # not have permission to view any of the canaries, the request fails
    # with a 403 response.
    #
    # You are required to use the `Names` parameter if you are logged on to
    # a user or role that has an IAM policy that restricts which canaries
    # that you are allowed to view. For more information, see [Limiting a
    # user to viewing specific
    # canaries](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Restricted.html).
    rest_operation describe_canaries_last_run, "DescribeCanariesLastRun", ::AWS::Synthetics::DescribeCanariesLastRunRequest, ::AWS::Synthetics::DescribeCanariesLastRunResponse, "POST", "/canaries/last-run",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Returns a list of Synthetics canary runtime versions. For more
    # information, see [Canary Runtime
    # Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
    rest_operation describe_runtime_versions, "DescribeRuntimeVersions", ::AWS::Synthetics::DescribeRuntimeVersionsRequest, ::AWS::Synthetics::DescribeRuntimeVersionsResponse, "POST", "/runtime-versions",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Removes a canary from a group. You must run this operation in the
    # Region where the canary exists.
    rest_operation disassociate_resource, "DisassociateResource", ::AWS::Synthetics::DisassociateResourceRequest, ::AWS::Synthetics::DisassociateResourceResponse, "PATCH", "/group/{GroupIdentifier}/disassociate", path_shape: "DisassociateResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Retrieves complete information about one canary. You must specify the
    # name of the canary that you want. To get a list of canaries and their
    # names, use
    # [DescribeCanaries](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_DescribeCanaries.html).
    rest_operation get_canary, "GetCanary", ::AWS::Synthetics::GetCanaryRequest, ::AWS::Synthetics::GetCanaryResponse, "GET", "/canary/{Name}", path_shape: "GetCanaryRequest",
      errors: [InternalServerException, ValidationException]

    # Retrieves a list of runs for a specified canary.
    rest_operation get_canary_runs, "GetCanaryRuns", ::AWS::Synthetics::GetCanaryRunsRequest, ::AWS::Synthetics::GetCanaryRunsResponse, "POST", "/canary/{Name}/runs", path_shape: "GetCanaryRunsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns information about one group. Groups are a global resource, so
    # you can use this operation from any Region.
    rest_operation get_group, "GetGroup", ::AWS::Synthetics::GetGroupRequest, ::AWS::Synthetics::GetGroupResponse, "GET", "/group/{GroupIdentifier}", path_shape: "GetGroupRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns a list of the groups that the specified canary is associated
    # with. The canary that you specify must be in the current Region.
    rest_operation list_associated_groups, "ListAssociatedGroups", ::AWS::Synthetics::ListAssociatedGroupsRequest, ::AWS::Synthetics::ListAssociatedGroupsResponse, "POST", "/resource/{ResourceArn}/groups", path_shape: "ListAssociatedGroupsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # This operation returns a list of the ARNs of the canaries that are
    # associated with the specified group.
    rest_operation list_group_resources, "ListGroupResources", ::AWS::Synthetics::ListGroupResourcesRequest, ::AWS::Synthetics::ListGroupResourcesResponse, "POST", "/group/{GroupIdentifier}/resources", path_shape: "ListGroupResourcesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns a list of all groups in the account, displaying their names,
    # unique IDs, and ARNs. The groups from all Regions are returned.
    rest_operation list_groups, "ListGroups", ::AWS::Synthetics::ListGroupsRequest, ::AWS::Synthetics::ListGroupsResponse, "POST", "/groups",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException]

    # Displays the tags associated with a canary or group.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Synthetics::ListTagsForResourceRequest, ::AWS::Synthetics::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, NotFoundException, TooManyRequestsException]

    # Use this operation to run a canary that has already been created. The
    # frequency of the canary runs is determined by the value of the
    # canary's `Schedule`. To see a canary's schedule, use
    # [GetCanary](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_GetCanary.html).
    rest_operation start_canary, "StartCanary", ::AWS::Synthetics::StartCanaryRequest, ::AWS::Synthetics::StartCanaryResponse, "POST", "/canary/{Name}/start", path_shape: "StartCanaryRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Use this operation to start a dry run for a canary that has already
    # been created
    rest_operation start_canary_dry_run, "StartCanaryDryRun", ::AWS::Synthetics::StartCanaryDryRunRequest, ::AWS::Synthetics::StartCanaryDryRunResponse, "POST", "/canary/{Name}/dry-run/start", path_shape: "StartCanaryDryRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Stops the canary to prevent all future runs. If the canary is
    # currently running,the run that is in progress completes on its own,
    # publishes metrics, and uploads artifacts, but it is not recorded in
    # Synthetics as a completed run.
    #
    # You can use `StartCanary` to start it running again with the
    # canary’s current schedule at any point in the future.
    rest_operation stop_canary, "StopCanary", ::AWS::Synthetics::StopCanaryRequest, ::AWS::Synthetics::StopCanaryResponse, "POST", "/canary/{Name}/stop", path_shape: "StopCanaryRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Assigns one or more tags (key-value pairs) to the specified canary or
    # group.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions, by granting a user permission to
    # access or change only resources with certain tag values.
    #
    # Tags don't have any semantic meaning to Amazon Web Services and are
    # interpreted strictly as strings of characters.
    #
    # You can use the `TagResource` action with a resource that already has
    # tags. If you specify a new tag key for the resource, this tag is
    # appended to the list of tags associated with the resource. If you
    # specify a tag key that is already associated with the resource, the
    # new tag value that you specify replaces the previous value for that
    # tag.
    #
    # You can associate as many as 50 tags with a canary or group.
    rest_operation tag_resource, "TagResource", ::AWS::Synthetics::TagResourceRequest, ::AWS::Synthetics::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalFailureException, NotFoundException, TooManyRequestsException]

    # Removes one or more tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Synthetics::UntagResourceRequest, ::AWS::Synthetics::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [BadRequestException, ConflictException, InternalFailureException, NotFoundException, TooManyRequestsException]

    # Updates the configuration of a canary that has already been created.
    #
    # For multibrowser canaries, you can add or remove browsers by updating
    # the browserConfig list in the update call. For example:
    #
    # - To add Firefox to a canary that currently uses Chrome, specify
    #   browserConfigs as [CHROME, FIREFOX]
    # - To remove Firefox and keep only Chrome, specify browserConfigs as
    #   [CHROME]
    #
    # You can't use this operation to update the tags of an existing canary.
    # To change the tags of an existing canary, use
    # [TagResource](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_TagResource.html).
    #
    # **Note:**
    #
    # When you use the `dryRunId` field when updating a canary, the only
    # other field you can provide is the `Schedule`. Adding any other field
    # will thrown an exception.
    rest_operation update_canary, "UpdateCanary", ::AWS::Synthetics::UpdateCanaryRequest, ::AWS::Synthetics::UpdateCanaryResponse, "PATCH", "/canary/{Name}", path_shape: "UpdateCanaryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, RequestEntityTooLargeException, ResourceNotFoundException, ValidationException]

    def describe_canaries_pages(input : DescribeCanariesRequest) : ::Iterator(DescribeCanariesResponse)
      Paginators::DescribeCanaries.new(self, input)
    end

    define_kwargs_overload(:describe_canaries_pages, DescribeCanariesRequest, ::Iterator(DescribeCanariesResponse))

    def describe_canaries_each_item(input : DescribeCanariesRequest) : ::Iterator(Canary)
      describe_canaries_pages(input).flat_map do |page|
        page.canaries || ::Array(Canary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_canaries_each_item, DescribeCanariesRequest, ::Iterator(Canary))

    def describe_canaries_last_run_pages(input : DescribeCanariesLastRunRequest) : ::Iterator(DescribeCanariesLastRunResponse)
      Paginators::DescribeCanariesLastRun.new(self, input)
    end

    define_kwargs_overload(:describe_canaries_last_run_pages, DescribeCanariesLastRunRequest, ::Iterator(DescribeCanariesLastRunResponse))

    def describe_canaries_last_run_each_item(input : DescribeCanariesLastRunRequest) : ::Iterator(CanaryLastRun)
      describe_canaries_last_run_pages(input).flat_map do |page|
        page.canaries_last_run || ::Array(CanaryLastRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_canaries_last_run_each_item, DescribeCanariesLastRunRequest, ::Iterator(CanaryLastRun))

    def describe_runtime_versions_pages(input : DescribeRuntimeVersionsRequest) : ::Iterator(DescribeRuntimeVersionsResponse)
      Paginators::DescribeRuntimeVersions.new(self, input)
    end

    define_kwargs_overload(:describe_runtime_versions_pages, DescribeRuntimeVersionsRequest, ::Iterator(DescribeRuntimeVersionsResponse))

    def describe_runtime_versions_each_item(input : DescribeRuntimeVersionsRequest) : ::Iterator(RuntimeVersion)
      describe_runtime_versions_pages(input).flat_map do |page|
        page.runtime_versions || ::Array(RuntimeVersion?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_runtime_versions_each_item, DescribeRuntimeVersionsRequest, ::Iterator(RuntimeVersion))

    def get_canary_runs_pages(input : GetCanaryRunsRequest) : ::Iterator(GetCanaryRunsResponse)
      Paginators::GetCanaryRuns.new(self, input)
    end

    define_kwargs_overload(:get_canary_runs_pages, GetCanaryRunsRequest, ::Iterator(GetCanaryRunsResponse))

    def get_canary_runs_each_item(input : GetCanaryRunsRequest) : ::Iterator(CanaryRun)
      get_canary_runs_pages(input).flat_map do |page|
        page.canary_runs || ::Array(CanaryRun?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_canary_runs_each_item, GetCanaryRunsRequest, ::Iterator(CanaryRun))

    def list_associated_groups_pages(input : ListAssociatedGroupsRequest) : ::Iterator(ListAssociatedGroupsResponse)
      Paginators::ListAssociatedGroups.new(self, input)
    end

    define_kwargs_overload(:list_associated_groups_pages, ListAssociatedGroupsRequest, ::Iterator(ListAssociatedGroupsResponse))

    def list_associated_groups_each_item(input : ListAssociatedGroupsRequest) : ::Iterator(GroupSummary)
      list_associated_groups_pages(input).flat_map do |page|
        page.groups || ::Array(GroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_groups_each_item, ListAssociatedGroupsRequest, ::Iterator(GroupSummary))

    def list_group_resources_pages(input : ListGroupResourcesRequest) : ::Iterator(ListGroupResourcesResponse)
      Paginators::ListGroupResources.new(self, input)
    end

    define_kwargs_overload(:list_group_resources_pages, ListGroupResourcesRequest, ::Iterator(ListGroupResourcesResponse))

    def list_group_resources_each_item(input : ListGroupResourcesRequest) : ::Iterator(::String)
      list_group_resources_pages(input).flat_map do |page|
        page.resources || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_group_resources_each_item, ListGroupResourcesRequest, ::Iterator(::String))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(GroupSummary)
      list_groups_pages(input).flat_map do |page|
        page.groups || ::Array(GroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(GroupSummary))
    OPERATIONS = {
      {name: :associate_resource, input: AssociateResourceRequest, output: AssociateResourceResponse, kind: :request},
      {name: :create_canary, input: CreateCanaryRequest, output: CreateCanaryResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :delete_canary, input: DeleteCanaryRequest, output: DeleteCanaryResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :describe_canaries, input: DescribeCanariesRequest, output: DescribeCanariesResponse, kind: :request},
      {name: :describe_canaries_last_run, input: DescribeCanariesLastRunRequest, output: DescribeCanariesLastRunResponse, kind: :request},
      {name: :describe_runtime_versions, input: DescribeRuntimeVersionsRequest, output: DescribeRuntimeVersionsResponse, kind: :request},
      {name: :disassociate_resource, input: DisassociateResourceRequest, output: DisassociateResourceResponse, kind: :request},
      {name: :get_canary, input: GetCanaryRequest, output: GetCanaryResponse, kind: :request},
      {name: :get_canary_runs, input: GetCanaryRunsRequest, output: GetCanaryRunsResponse, kind: :request},
      {name: :get_group, input: GetGroupRequest, output: GetGroupResponse, kind: :request},
      {name: :list_associated_groups, input: ListAssociatedGroupsRequest, output: ListAssociatedGroupsResponse, kind: :request},
      {name: :list_group_resources, input: ListGroupResourcesRequest, output: ListGroupResourcesResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_canary, input: StartCanaryRequest, output: StartCanaryResponse, kind: :request},
      {name: :start_canary_dry_run, input: StartCanaryDryRunRequest, output: StartCanaryDryRunResponse, kind: :request},
      {name: :stop_canary, input: StopCanaryRequest, output: StopCanaryResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_canary, input: UpdateCanaryRequest, output: UpdateCanaryResponse, kind: :request},
    }
  end
end
