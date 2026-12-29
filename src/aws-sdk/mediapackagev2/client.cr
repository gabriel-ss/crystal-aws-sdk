require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaPackageV2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("mediapackagev2", config, sdk_id: "MediaPackageV2")
    end

    # Lists the tags assigned to a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MediaPackageV2::ListTagsForResourceRequest, ::AWS::MediaPackageV2::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [ValidationException]

    # Assigns one of more tags (key-value pairs) to the specified
    # MediaPackage resource.
    #
    # Tags can help you organize and categorize your resources. You can also
    # use them to scope user permissions, by granting a user permission to
    # access or change only resources with certain tag values. You can use
    # the TagResource operation with a resource that already has tags. If
    # you specify a new tag key for the resource, this tag is appended to
    # the list of tags associated with the resource. If you specify a tag
    # key that is already associated with the resource, the new tag value
    # that you specify replaces the previous value for that tag.
    rest_operation tag_resource, "TagResource", ::AWS::MediaPackageV2::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ValidationException]

    # Removes one or more tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::MediaPackageV2::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [ValidationException]

    # Retrieves the specified channel group that's configured in AWS
    # Elemental MediaPackage.
    rest_operation get_channel_group, "GetChannelGroup", ::AWS::MediaPackageV2::GetChannelGroupRequest, ::AWS::MediaPackageV2::GetChannelGroupResponse, "GET", "/channelGroup/{ChannelGroupName}", path_shape: "GetChannelGroupRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the specified channel group. You can edit the description on a
    # channel group for easier identification later from the AWS Elemental
    # MediaPackage console. You can't edit the name of the channel group.
    #
    # Any edits you make that impact the video output may not be reflected
    # for a few minutes.
    rest_operation update_channel_group, "UpdateChannelGroup", ::AWS::MediaPackageV2::UpdateChannelGroupRequest, ::AWS::MediaPackageV2::UpdateChannelGroupResponse, "PUT", "/channelGroup/{ChannelGroupName}", path_shape: "UpdateChannelGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete a channel group. You must delete the channel group's channels
    # and origin endpoints before you can delete the channel group. If you
    # delete a channel group, you'll lose access to the egress domain and
    # will have to create a new channel group to replace it.
    rest_operation delete_channel_group, "DeleteChannelGroup", ::AWS::MediaPackageV2::DeleteChannelGroupRequest, ::AWS::MediaPackageV2::DeleteChannelGroupResponse, "DELETE", "/channelGroup/{ChannelGroupName}", path_shape: "DeleteChannelGroupRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Create a channel group to group your channels and origin endpoints. A
    # channel group is the top-level resource that consists of channels and
    # origin endpoints that are associated with it and that provides
    # predictable URLs for stream delivery. All channels and origin
    # endpoints within the channel group are guaranteed to share the DNS.
    # You can create only one channel group with each request.
    rest_operation create_channel_group, "CreateChannelGroup", ::AWS::MediaPackageV2::CreateChannelGroupRequest, ::AWS::MediaPackageV2::CreateChannelGroupResponse, "POST", "/channelGroup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves all channel groups that are configured in Elemental
    # MediaPackage.
    rest_operation list_channel_groups, "ListChannelGroups", ::AWS::MediaPackageV2::ListChannelGroupsRequest, ::AWS::MediaPackageV2::ListChannelGroupsResponse, "GET", "/channelGroup",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves the specified channel that's configured in AWS Elemental
    # MediaPackage.
    rest_operation get_channel, "GetChannel", ::AWS::MediaPackageV2::GetChannelRequest, ::AWS::MediaPackageV2::GetChannelResponse, "GET", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/", path_shape: "GetChannelRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the specified channel. You can edit if MediaPackage sends
    # ingest or egress access logs to the CloudWatch log group, if content
    # will be encrypted, the description on a channel, and your channel's
    # policy settings. You can't edit the name of the channel or CloudFront
    # distribution details.
    #
    # Any edits you make that impact the video output may not be reflected
    # for a few minutes.
    rest_operation update_channel, "UpdateChannel", ::AWS::MediaPackageV2::UpdateChannelRequest, ::AWS::MediaPackageV2::UpdateChannelResponse, "PUT", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/", path_shape: "UpdateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete a channel to stop AWS Elemental MediaPackage from receiving
    # further content. You must delete the channel's origin endpoints before
    # you can delete the channel.
    rest_operation delete_channel, "DeleteChannel", ::AWS::MediaPackageV2::DeleteChannelRequest, ::AWS::MediaPackageV2::DeleteChannelResponse, "DELETE", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/", path_shape: "DeleteChannelRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Create a channel to start receiving content streams. The channel
    # represents the input to MediaPackage for incoming live content from an
    # encoder such as AWS Elemental MediaLive. The channel receives content,
    # and after packaging it, outputs it through an origin endpoint to
    # downstream devices (such as video players or CDNs) that request the
    # content. You can create only one channel with each request. We
    # recommend that you spread out channels between channel groups, such as
    # putting redundant channels in the same AWS Region in different channel
    # groups.
    rest_operation create_channel, "CreateChannel", ::AWS::MediaPackageV2::CreateChannelRequest, ::AWS::MediaPackageV2::CreateChannelResponse, "POST", "/channelGroup/{ChannelGroupName}/channel", path_shape: "CreateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves all channels in a specific channel group that are configured
    # in AWS Elemental MediaPackage.
    rest_operation list_channels, "ListChannels", ::AWS::MediaPackageV2::ListChannelsRequest, ::AWS::MediaPackageV2::ListChannelsResponse, "GET", "/channelGroup/{ChannelGroupName}/channel", path_shape: "ListChannelsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Resetting the channel can help to clear errors from misconfigurations
    # in the encoder. A reset refreshes the ingest stream and removes
    # previous content.
    #
    # Be sure to stop the encoder before you reset the channel, and wait at
    # least 30 seconds before you restart the encoder.
    rest_operation reset_channel_state, "ResetChannelState", ::AWS::MediaPackageV2::ResetChannelStateRequest, ::AWS::MediaPackageV2::ResetChannelStateResponse, "POST", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/reset", path_shape: "ResetChannelStateRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the specified channel policy that's configured in AWS
    # Elemental MediaPackage. With policies, you can specify who has access
    # to AWS resources and what actions they can perform on those resources.
    rest_operation get_channel_policy, "GetChannelPolicy", ::AWS::MediaPackageV2::GetChannelPolicyRequest, ::AWS::MediaPackageV2::GetChannelPolicyResponse, "GET", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/policy", path_shape: "GetChannelPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete a channel policy.
    rest_operation delete_channel_policy, "DeleteChannelPolicy", ::AWS::MediaPackageV2::DeleteChannelPolicyRequest, ::AWS::MediaPackageV2::DeleteChannelPolicyResponse, "DELETE", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/policy", path_shape: "DeleteChannelPolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Attaches an IAM policy to the specified channel. With policies, you
    # can specify who has access to AWS resources and what actions they can
    # perform on those resources. You can attach only one policy with each
    # request.
    rest_operation put_channel_policy, "PutChannelPolicy", ::AWS::MediaPackageV2::PutChannelPolicyRequest, ::AWS::MediaPackageV2::PutChannelPolicyResponse, "PUT", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/policy", path_shape: "PutChannelPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the specified origin endpoint that's configured in AWS
    # Elemental MediaPackage to obtain its playback URL and to view the
    # packaging settings that it's currently using.
    rest_operation get_origin_endpoint, "GetOriginEndpoint", ::AWS::MediaPackageV2::GetOriginEndpointRequest, ::AWS::MediaPackageV2::GetOriginEndpointResponse, "GET", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}", path_shape: "GetOriginEndpointRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update the specified origin endpoint. Edit the packaging preferences
    # on an endpoint to optimize the viewing experience. You can't edit the
    # name of the endpoint.
    #
    # Any edits you make that impact the video output may not be reflected
    # for a few minutes.
    rest_operation update_origin_endpoint, "UpdateOriginEndpoint", ::AWS::MediaPackageV2::UpdateOriginEndpointRequest, ::AWS::MediaPackageV2::UpdateOriginEndpointResponse, "PUT", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}", path_shape: "UpdateOriginEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Origin endpoints can serve content until they're deleted. Delete the
    # endpoint if it should no longer respond to playback requests. You must
    # delete all endpoints from a channel before you can delete the channel.
    rest_operation delete_origin_endpoint, "DeleteOriginEndpoint", ::AWS::MediaPackageV2::DeleteOriginEndpointRequest, ::AWS::MediaPackageV2::DeleteOriginEndpointResponse, "DELETE", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}", path_shape: "DeleteOriginEndpointRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # The endpoint is attached to a channel, and represents the output of
    # the live content. You can associate multiple endpoints to a single
    # channel. Each endpoint gives players and downstream CDNs (such as
    # Amazon CloudFront) access to the content for playback. Content can't
    # be served from a channel until it has an endpoint. You can create only
    # one endpoint with each request.
    rest_operation create_origin_endpoint, "CreateOriginEndpoint", ::AWS::MediaPackageV2::CreateOriginEndpointRequest, ::AWS::MediaPackageV2::CreateOriginEndpointResponse, "POST", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint", path_shape: "CreateOriginEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves all origin endpoints in a specific channel that are
    # configured in AWS Elemental MediaPackage.
    rest_operation list_origin_endpoints, "ListOriginEndpoints", ::AWS::MediaPackageV2::ListOriginEndpointsRequest, ::AWS::MediaPackageV2::ListOriginEndpointsResponse, "GET", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint", path_shape: "ListOriginEndpointsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Resetting the origin endpoint can help to resolve unexpected behavior
    # and other content packaging issues. It also helps to preserve special
    # events when you don't want the previous content to be available for
    # viewing. A reset clears out all previous content from the origin
    # endpoint.
    #
    # MediaPackage might return old content from this endpoint in the first
    # 30 seconds after the endpoint reset. For best results, when possible,
    # wait 30 seconds from endpoint reset to send playback requests to this
    # endpoint.
    rest_operation reset_origin_endpoint_state, "ResetOriginEndpointState", ::AWS::MediaPackageV2::ResetOriginEndpointStateRequest, ::AWS::MediaPackageV2::ResetOriginEndpointStateResponse, "POST", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}/reset", path_shape: "ResetOriginEndpointStateRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the specified origin endpoint policy that's configured in
    # AWS Elemental MediaPackage.
    rest_operation get_origin_endpoint_policy, "GetOriginEndpointPolicy", ::AWS::MediaPackageV2::GetOriginEndpointPolicyRequest, ::AWS::MediaPackageV2::GetOriginEndpointPolicyResponse, "GET", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}/policy", path_shape: "GetOriginEndpointPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Delete an origin endpoint policy.
    rest_operation delete_origin_endpoint_policy, "DeleteOriginEndpointPolicy", ::AWS::MediaPackageV2::DeleteOriginEndpointPolicyRequest, ::AWS::MediaPackageV2::DeleteOriginEndpointPolicyResponse, "DELETE", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}/policy", path_shape: "DeleteOriginEndpointPolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Attaches an IAM policy to the specified origin endpoint. You can
    # attach only one policy with each request.
    rest_operation put_origin_endpoint_policy, "PutOriginEndpointPolicy", ::AWS::MediaPackageV2::PutOriginEndpointPolicyRequest, ::AWS::MediaPackageV2::PutOriginEndpointPolicyResponse, "POST", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}/policy", path_shape: "PutOriginEndpointPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new harvest job to export content from a MediaPackage v2
    # channel to an S3 bucket.
    rest_operation create_harvest_job, "CreateHarvestJob", ::AWS::MediaPackageV2::CreateHarvestJobRequest, ::AWS::MediaPackageV2::CreateHarvestJobResponse, "POST", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}/harvestJob", path_shape: "CreateHarvestJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Retrieves the details of a specific harvest job.
    rest_operation get_harvest_job, "GetHarvestJob", ::AWS::MediaPackageV2::GetHarvestJobRequest, ::AWS::MediaPackageV2::GetHarvestJobResponse, "GET", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}/harvestJob/{HarvestJobName}", path_shape: "GetHarvestJobRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancels an in-progress harvest job.
    rest_operation cancel_harvest_job, "CancelHarvestJob", ::AWS::MediaPackageV2::CancelHarvestJobRequest, ::AWS::MediaPackageV2::CancelHarvestJobResponse, "PUT", "/channelGroup/{ChannelGroupName}/channel/{ChannelName}/originEndpoint/{OriginEndpointName}/harvestJob/{HarvestJobName}", path_shape: "CancelHarvestJobRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of harvest jobs that match the specified criteria.
    rest_operation list_harvest_jobs, "ListHarvestJobs", ::AWS::MediaPackageV2::ListHarvestJobsRequest, ::AWS::MediaPackageV2::ListHarvestJobsResponse, "GET", "/channelGroup/{ChannelGroupName}/harvestJob", path_shape: "ListHarvestJobsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_channel_groups_pages(input : ListChannelGroupsRequest) : ::Iterator(ListChannelGroupsResponse)
      Paginators::ListChannelGroups.new(self, input)
    end

    define_kwargs_overload(:list_channel_groups_pages, ListChannelGroupsRequest, ::Iterator(ListChannelGroupsResponse))

    def list_channel_groups_each_item(input : ListChannelGroupsRequest) : ::Iterator(ChannelGroupListConfiguration)
      list_channel_groups_pages(input).flat_map do |page|
        page.items || ::Array(ChannelGroupListConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_groups_each_item, ListChannelGroupsRequest, ::Iterator(ChannelGroupListConfiguration))

    def list_channels_pages(input : ListChannelsRequest) : ::Iterator(ListChannelsResponse)
      Paginators::ListChannels.new(self, input)
    end

    define_kwargs_overload(:list_channels_pages, ListChannelsRequest, ::Iterator(ListChannelsResponse))

    def list_channels_each_item(input : ListChannelsRequest) : ::Iterator(ChannelListConfiguration)
      list_channels_pages(input).flat_map do |page|
        page.items || ::Array(ChannelListConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_each_item, ListChannelsRequest, ::Iterator(ChannelListConfiguration))

    def list_origin_endpoints_pages(input : ListOriginEndpointsRequest) : ::Iterator(ListOriginEndpointsResponse)
      Paginators::ListOriginEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_origin_endpoints_pages, ListOriginEndpointsRequest, ::Iterator(ListOriginEndpointsResponse))

    def list_origin_endpoints_each_item(input : ListOriginEndpointsRequest) : ::Iterator(OriginEndpointListConfiguration)
      list_origin_endpoints_pages(input).flat_map do |page|
        page.items || ::Array(OriginEndpointListConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_origin_endpoints_each_item, ListOriginEndpointsRequest, ::Iterator(OriginEndpointListConfiguration))

    def list_harvest_jobs_pages(input : ListHarvestJobsRequest) : ::Iterator(ListHarvestJobsResponse)
      Paginators::ListHarvestJobs.new(self, input)
    end

    define_kwargs_overload(:list_harvest_jobs_pages, ListHarvestJobsRequest, ::Iterator(ListHarvestJobsResponse))

    def list_harvest_jobs_each_item(input : ListHarvestJobsRequest) : ::Iterator(HarvestJob)
      list_harvest_jobs_pages(input).flat_map do |page|
        page.items || ::Array(HarvestJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_harvest_jobs_each_item, ListHarvestJobsRequest, ::Iterator(HarvestJob))

    def wait_until_harvest_job_finished(input : GetHarvestJobRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetHarvestJobResponse
      AWS::Waiters.poll(
        waiter_name: "HarvestJobFinished",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetHarvestJobResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_harvest_job(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CANCELLED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "QUEUED" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "IN_PROGRESS" }))))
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
      end.as(GetHarvestJobResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_harvest_job_finished, GetHarvestJobRequest, GetHarvestJobResponse)
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :get_channel_group, input: GetChannelGroupRequest, output: GetChannelGroupResponse, kind: :request},
      {name: :update_channel_group, input: UpdateChannelGroupRequest, output: UpdateChannelGroupResponse, kind: :request},
      {name: :delete_channel_group, input: DeleteChannelGroupRequest, output: DeleteChannelGroupResponse, kind: :request},
      {name: :create_channel_group, input: CreateChannelGroupRequest, output: CreateChannelGroupResponse, kind: :request},
      {name: :list_channel_groups, input: ListChannelGroupsRequest, output: ListChannelGroupsResponse, kind: :request},
      {name: :get_channel, input: GetChannelRequest, output: GetChannelResponse, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :delete_channel, input: DeleteChannelRequest, output: DeleteChannelResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :reset_channel_state, input: ResetChannelStateRequest, output: ResetChannelStateResponse, kind: :request},
      {name: :get_channel_policy, input: GetChannelPolicyRequest, output: GetChannelPolicyResponse, kind: :request},
      {name: :delete_channel_policy, input: DeleteChannelPolicyRequest, output: DeleteChannelPolicyResponse, kind: :request},
      {name: :put_channel_policy, input: PutChannelPolicyRequest, output: PutChannelPolicyResponse, kind: :request},
      {name: :get_origin_endpoint, input: GetOriginEndpointRequest, output: GetOriginEndpointResponse, kind: :request},
      {name: :update_origin_endpoint, input: UpdateOriginEndpointRequest, output: UpdateOriginEndpointResponse, kind: :request},
      {name: :delete_origin_endpoint, input: DeleteOriginEndpointRequest, output: DeleteOriginEndpointResponse, kind: :request},
      {name: :create_origin_endpoint, input: CreateOriginEndpointRequest, output: CreateOriginEndpointResponse, kind: :request},
      {name: :list_origin_endpoints, input: ListOriginEndpointsRequest, output: ListOriginEndpointsResponse, kind: :request},
      {name: :reset_origin_endpoint_state, input: ResetOriginEndpointStateRequest, output: ResetOriginEndpointStateResponse, kind: :request},
      {name: :get_origin_endpoint_policy, input: GetOriginEndpointPolicyRequest, output: GetOriginEndpointPolicyResponse, kind: :request},
      {name: :delete_origin_endpoint_policy, input: DeleteOriginEndpointPolicyRequest, output: DeleteOriginEndpointPolicyResponse, kind: :request},
      {name: :put_origin_endpoint_policy, input: PutOriginEndpointPolicyRequest, output: PutOriginEndpointPolicyResponse, kind: :request},
      {name: :create_harvest_job, input: CreateHarvestJobRequest, output: CreateHarvestJobResponse, kind: :request},
      {name: :get_harvest_job, input: GetHarvestJobRequest, output: GetHarvestJobResponse, kind: :request},
      {name: :cancel_harvest_job, input: CancelHarvestJobRequest, output: CancelHarvestJobResponse, kind: :request},
      {name: :list_harvest_jobs, input: ListHarvestJobsRequest, output: ListHarvestJobsResponse, kind: :request},
    }
  end
end
