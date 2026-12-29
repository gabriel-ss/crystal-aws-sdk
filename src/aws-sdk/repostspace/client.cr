require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Repostspace
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "repostspace", sdk_id: "repostspace")
    end

    private RETRYABLE_ERRORS_BATCHADDCHANNELROLETOACCESSORS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHADDCHANNELROLETOACCESSORS      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHADDROLE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHADDROLE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHREMOVECHANNELROLEFROMACCESSORS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHREMOVECHANNELROLEFROMACCESSORS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHREMOVEROLE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHREMOVEROLE                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECHANNEL                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECHANNEL                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESPACE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESPACE                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESPACE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESPACE                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DEREGISTERADMIN                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DEREGISTERADMIN                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCHANNEL                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCHANNEL                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSPACE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSPACE                            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHANNELS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCHANNELS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSPACES                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSPACES                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REGISTERADMIN                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REGISTERADMIN                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDINVITES                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDINVITES                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECHANNEL                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECHANNEL                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATESPACE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATESPACE                         = ::Set(::String){"ThrottlingException"}
    # Add role to multiple users or groups in a private re:Post channel.
    rest_operation batch_add_channel_role_to_accessors, "BatchAddChannelRoleToAccessors", ::AWS::Repostspace::BatchAddChannelRoleToAccessorsRequest, ::AWS::Repostspace::BatchAddChannelRoleToAccessorsResponse, "POST", "/spaces/{spaceId}/channels/{channelId}/roles", path_shape: "BatchAddChannelRoleToAccessorsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHADDCHANNELROLETOACCESSORS, throttling_error_codes: THROTTLING_ERRORS_BATCHADDCHANNELROLETOACCESSORS}

    # Add a role to multiple users or groups in a private re:Post.
    rest_operation batch_add_role, "BatchAddRole", ::AWS::Repostspace::BatchAddRoleRequest, ::AWS::Repostspace::BatchAddRoleResponse, "POST", "/spaces/{spaceId}/roles", path_shape: "BatchAddRoleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHADDROLE, throttling_error_codes: THROTTLING_ERRORS_BATCHADDROLE}

    # Remove a role from multiple users or groups in a private re:Post
    # channel.
    rest_operation batch_remove_channel_role_from_accessors, "BatchRemoveChannelRoleFromAccessors", ::AWS::Repostspace::BatchRemoveChannelRoleFromAccessorsRequest, ::AWS::Repostspace::BatchRemoveChannelRoleFromAccessorsResponse, "PATCH", "/spaces/{spaceId}/channels/{channelId}/roles", path_shape: "BatchRemoveChannelRoleFromAccessorsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHREMOVECHANNELROLEFROMACCESSORS, throttling_error_codes: THROTTLING_ERRORS_BATCHREMOVECHANNELROLEFROMACCESSORS}

    # Remove a role from multiple users or groups in a private re:Post.
    rest_operation batch_remove_role, "BatchRemoveRole", ::AWS::Repostspace::BatchRemoveRoleRequest, ::AWS::Repostspace::BatchRemoveRoleResponse, "PATCH", "/spaces/{spaceId}/roles", path_shape: "BatchRemoveRoleInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHREMOVEROLE, throttling_error_codes: THROTTLING_ERRORS_BATCHREMOVEROLE}

    # Creates a channel in an AWS re:Post Private private re:Post.
    rest_operation create_channel, "CreateChannel", ::AWS::Repostspace::CreateChannelRequest, ::AWS::Repostspace::CreateChannelResponse, "POST", "/spaces/{spaceId}/channels", path_shape: "CreateChannelInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECHANNEL, throttling_error_codes: THROTTLING_ERRORS_CREATECHANNEL}

    # Creates an AWS re:Post Private private re:Post.
    rest_operation create_space, "CreateSpace", ::AWS::Repostspace::CreateSpaceRequest, ::AWS::Repostspace::CreateSpaceResponse, "POST", "/spaces",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESPACE, throttling_error_codes: THROTTLING_ERRORS_CREATESPACE}

    # Deletes an AWS re:Post Private private re:Post.
    rest_operation delete_space, "DeleteSpace", ::AWS::Repostspace::DeleteSpaceRequest, nil, "DELETE", "/spaces/{spaceId}", return_type: Nil, path_shape: "DeleteSpaceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESPACE, throttling_error_codes: THROTTLING_ERRORS_DELETESPACE}

    # Removes the user or group from the list of administrators of the
    # private re:Post.
    rest_operation deregister_admin, "DeregisterAdmin", ::AWS::Repostspace::DeregisterAdminRequest, nil, "DELETE", "/spaces/{spaceId}/admins/{adminId}", return_type: Nil, path_shape: "DeregisterAdminInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEREGISTERADMIN, throttling_error_codes: THROTTLING_ERRORS_DEREGISTERADMIN}

    # Displays information about a channel in a private re:Post.
    rest_operation get_channel, "GetChannel", ::AWS::Repostspace::GetChannelRequest, ::AWS::Repostspace::GetChannelResponse, "GET", "/spaces/{spaceId}/channels/{channelId}", path_shape: "GetChannelInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCHANNEL, throttling_error_codes: THROTTLING_ERRORS_GETCHANNEL}

    # Displays information about the AWS re:Post Private private re:Post.
    rest_operation get_space, "GetSpace", ::AWS::Repostspace::GetSpaceRequest, ::AWS::Repostspace::GetSpaceResponse, "GET", "/spaces/{spaceId}", path_shape: "GetSpaceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETSPACE, throttling_error_codes: THROTTLING_ERRORS_GETSPACE}

    # Returns the list of channel within a private re:Post with some
    # information about each channel.
    rest_operation list_channels, "ListChannels", ::AWS::Repostspace::ListChannelsRequest, ::AWS::Repostspace::ListChannelsResponse, "GET", "/spaces/{spaceId}/channels", path_shape: "ListChannelsInput",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCHANNELS, throttling_error_codes: THROTTLING_ERRORS_LISTCHANNELS}

    # Returns a list of AWS re:Post Private private re:Posts in the account
    # with some information about each private re:Post.
    rest_operation list_spaces, "ListSpaces", ::AWS::Repostspace::ListSpacesRequest, ::AWS::Repostspace::ListSpacesResponse, "GET", "/spaces",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTSPACES, throttling_error_codes: THROTTLING_ERRORS_LISTSPACES}

    # Returns the tags that are associated with the AWS re:Post Private
    # resource specified by the resourceArn. The only resource that can be
    # tagged is a private re:Post.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Repostspace::ListTagsForResourceRequest, ::AWS::Repostspace::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds a user or group to the list of administrators of the private
    # re:Post.
    rest_operation register_admin, "RegisterAdmin", ::AWS::Repostspace::RegisterAdminRequest, nil, "POST", "/spaces/{spaceId}/admins/{adminId}", return_type: Nil, path_shape: "RegisterAdminInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REGISTERADMIN, throttling_error_codes: THROTTLING_ERRORS_REGISTERADMIN}

    # Sends an invitation email to selected users and groups.
    rest_operation send_invites, "SendInvites", ::AWS::Repostspace::SendInvitesRequest, nil, "POST", "/spaces/{spaceId}/invite", return_type: Nil, path_shape: "SendInvitesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDINVITES, throttling_error_codes: THROTTLING_ERRORS_SENDINVITES}

    # Associates tags with an AWS re:Post Private resource. Currently, the
    # only resource that can be tagged is the private re:Post. If you
    # specify a new tag key for the resource, the tag is appended to the
    # list of tags that are associated with the resource. If you specify a
    # tag key that’s already associated with the resource, the new tag
    # value that you specify replaces the previous value for that tag.
    rest_operation tag_resource, "TagResource", ::AWS::Repostspace::TagResourceRequest, ::AWS::Repostspace::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes the association of the tag with the AWS re:Post Private
    # resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Repostspace::UntagResourceRequest, ::AWS::Repostspace::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Modifies an existing channel.
    rest_operation update_channel, "UpdateChannel", ::AWS::Repostspace::UpdateChannelRequest, ::AWS::Repostspace::UpdateChannelResponse, "PUT", "/spaces/{spaceId}/channels/{channelId}", path_shape: "UpdateChannelInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECHANNEL, throttling_error_codes: THROTTLING_ERRORS_UPDATECHANNEL}

    # Modifies an existing AWS re:Post Private private re:Post.
    rest_operation update_space, "UpdateSpace", ::AWS::Repostspace::UpdateSpaceRequest, nil, "PUT", "/spaces/{spaceId}", return_type: Nil, path_shape: "UpdateSpaceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATESPACE, throttling_error_codes: THROTTLING_ERRORS_UPDATESPACE}

    def list_channels_pages(input : ListChannelsRequest) : ::Iterator(ListChannelsResponse)
      Paginators::ListChannels.new(self, input)
    end

    define_kwargs_overload(:list_channels_pages, ListChannelsRequest, ::Iterator(ListChannelsResponse))

    def list_channels_each_item(input : ListChannelsRequest) : ::Iterator(ChannelData)
      list_channels_pages(input).flat_map do |page|
        page.channels || ::Array(ChannelData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_each_item, ListChannelsRequest, ::Iterator(ChannelData))

    def list_spaces_pages(input : ListSpacesRequest) : ::Iterator(ListSpacesResponse)
      Paginators::ListSpaces.new(self, input)
    end

    define_kwargs_overload(:list_spaces_pages, ListSpacesRequest, ::Iterator(ListSpacesResponse))

    def list_spaces_each_item(input : ListSpacesRequest) : ::Iterator(SpaceData)
      list_spaces_pages(input).flat_map do |page|
        page.spaces || ::Array(SpaceData?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_spaces_each_item, ListSpacesRequest, ::Iterator(SpaceData))

    def wait_until_channel_created(input : GetChannelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetChannelResponse
      AWS::Waiters.poll(
        waiter_name: "ChannelCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetChannelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_channel(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.channel_status).try { |__v| __v.to_s == "CREATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.channel_status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.channel_status).try { |__v| __v.to_s == "CREATING" }))))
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
      end.as(GetChannelResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_created, GetChannelRequest, GetChannelResponse)

    def wait_until_channel_deleted(input : GetChannelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetChannelResponse?
      AWS::Waiters.poll(
        waiter_name: "ChannelDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetChannelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_channel(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.channel_status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.channel_status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.channel_status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetChannelResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_channel_deleted, GetChannelRequest, GetChannelResponse?)

    def wait_until_space_created(input : GetSpaceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSpaceResponse
      AWS::Waiters.poll(
        waiter_name: "SpaceCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 300.seconds,
        max_delay: 7200.seconds,
      ) do
        __output : GetSpaceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_space(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATING" }))))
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
      end.as(GetSpaceResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_space_created, GetSpaceRequest, GetSpaceResponse)

    def wait_until_space_deleted(input : GetSpaceRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetSpaceResponse?
      AWS::Waiters.poll(
        waiter_name: "SpaceDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 300.seconds,
        max_delay: 7200.seconds,
      ) do
        __output : GetSpaceResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_space(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetSpaceResponse?)
    end

    define_kwargs_overload_for_waiter(:wait_until_space_deleted, GetSpaceRequest, GetSpaceResponse?)
    OPERATIONS = {
      {name: :batch_add_channel_role_to_accessors, input: BatchAddChannelRoleToAccessorsRequest, output: BatchAddChannelRoleToAccessorsResponse, kind: :request},
      {name: :batch_add_role, input: BatchAddRoleRequest, output: BatchAddRoleResponse, kind: :request},
      {name: :batch_remove_channel_role_from_accessors, input: BatchRemoveChannelRoleFromAccessorsRequest, output: BatchRemoveChannelRoleFromAccessorsResponse, kind: :request},
      {name: :batch_remove_role, input: BatchRemoveRoleRequest, output: BatchRemoveRoleResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :create_space, input: CreateSpaceRequest, output: CreateSpaceResponse, kind: :request},
      {name: :delete_space, input: DeleteSpaceRequest, output: Nil, kind: :request},
      {name: :deregister_admin, input: DeregisterAdminRequest, output: Nil, kind: :request},
      {name: :get_channel, input: GetChannelRequest, output: GetChannelResponse, kind: :request},
      {name: :get_space, input: GetSpaceRequest, output: GetSpaceResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :list_spaces, input: ListSpacesRequest, output: ListSpacesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :register_admin, input: RegisterAdminRequest, output: Nil, kind: :request},
      {name: :send_invites, input: SendInvitesRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :update_space, input: UpdateSpaceRequest, output: Nil, kind: :request},
    }
  end
end
