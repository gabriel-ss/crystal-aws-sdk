require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ChimeSDKMessaging
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("messaging-chime", config, signing_name: "chime", sdk_id: "Chime SDK Messaging")
    end

    # Associates a channel flow with a channel. Once associated, all
    # messages to that channel go through channel flow processors. To stop
    # processing, use the `DisassociateChannelFlow` API.
    #
    # **Note:**
    #
    # Only administrators or channel moderators can associate a channel
    # flow. The `x-amz-chime-bearer` request header is mandatory. Use the
    # ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the API
    # call as the value in the header.
    rest_operation associate_channel_flow, "AssociateChannelFlow", ::AWS::ChimeSDKMessaging::AssociateChannelFlowRequest, nil, "PUT", "/channels/{ChannelArn}/channel-flow", return_type: Nil, path_shape: "AssociateChannelFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Adds a specified number of users and bots to a channel.
    rest_operation batch_create_channel_membership, "BatchCreateChannelMembership", ::AWS::ChimeSDKMessaging::BatchCreateChannelMembershipRequest, ::AWS::ChimeSDKMessaging::BatchCreateChannelMembershipResponse, "POST", "/channels/{ChannelArn}/memberships?operation=batch-create", path_shape: "BatchCreateChannelMembershipRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Calls back Amazon Chime SDK messaging with a processing response
    # message. This should be invoked from the processor Lambda. This is a
    # developer API.
    #
    # You can return one of the following processing responses:
    #
    # - Update message content or metadata
    # - Deny a message
    # - Make no changes to the message
    rest_operation channel_flow_callback, "ChannelFlowCallback", ::AWS::ChimeSDKMessaging::ChannelFlowCallbackRequest, ::AWS::ChimeSDKMessaging::ChannelFlowCallbackResponse, "POST", "/channels/{ChannelArn}?operation=channel-flow-callback", path_shape: "ChannelFlowCallbackRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Creates a channel to which you can add users and send messages.
    #
    # **Restriction**: You can't change a channel's privacy.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation create_channel, "CreateChannel", ::AWS::ChimeSDKMessaging::CreateChannelRequest, ::AWS::ChimeSDKMessaging::CreateChannelResponse, "POST", "/channels",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Permanently bans a member from a channel. Moderators can't add banned
    # members to a channel. To undo a ban, you first have to
    # `DeleteChannelBan`, and then `CreateChannelMembership`. Bans are
    # cleaned up when you delete users or channels.
    #
    # If you ban a user who is already part of a channel, that user is
    # automatically kicked from the channel.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation create_channel_ban, "CreateChannelBan", ::AWS::ChimeSDKMessaging::CreateChannelBanRequest, ::AWS::ChimeSDKMessaging::CreateChannelBanResponse, "POST", "/channels/{ChannelArn}/bans", path_shape: "CreateChannelBanRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates a channel flow, a container for processors. Processors are AWS
    # Lambda functions that perform actions on chat messages, such as
    # stripping out profanity. You can associate channel flows with
    # channels, and the processors in the channel flow then take action on
    # all messages sent to that channel. This is a developer API.
    #
    # Channel flows process the following items:
    #
    # - New and updated messages
    # - Persistent and non-persistent messages
    # - The Standard message type
    #
    # **Note:**
    #
    # Channel flows don't process Control or System messages. For more
    # information about the message types provided by Chime SDK messaging,
    # refer to [Message
    # types](https://docs.aws.amazon.com/chime-sdk/latest/dg/using-the-messaging-sdk.html#msg-types)
    # in the *Amazon Chime developer guide*.
    rest_operation create_channel_flow, "CreateChannelFlow", ::AWS::ChimeSDKMessaging::CreateChannelFlowRequest, ::AWS::ChimeSDKMessaging::CreateChannelFlowResponse, "POST", "/channel-flows",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Adds a member to a channel. The `InvitedBy` field in
    # `ChannelMembership` is derived from the request header. A channel
    # member can:
    #
    # - List messages
    # - Send messages
    # - Receive messages
    # - Edit their own messages
    # - Leave the channel
    #
    # Privacy settings impact this action as follows:
    #
    # - Public Channels: You do not need to be a member to list messages,
    #   but you must be a member to send messages.
    # - Private Channels: You must be a member to list or send messages.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUserArn` or `AppInstanceBot` that makes the API call
    # as the value in the header.
    rest_operation create_channel_membership, "CreateChannelMembership", ::AWS::ChimeSDKMessaging::CreateChannelMembershipRequest, ::AWS::ChimeSDKMessaging::CreateChannelMembershipResponse, "POST", "/channels/{ChannelArn}/memberships", path_shape: "CreateChannelMembershipRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates a new `ChannelModerator`. A channel moderator can:
    #
    # - Add and remove other members of the channel.
    # - Add and remove other moderators of the channel.
    # - Add and remove user bans for the channel.
    # - Redact messages in the channel.
    # - List messages in the channel.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot`of the user that makes the
    # API call as the value in the header.
    rest_operation create_channel_moderator, "CreateChannelModerator", ::AWS::ChimeSDKMessaging::CreateChannelModeratorRequest, ::AWS::ChimeSDKMessaging::CreateChannelModeratorResponse, "POST", "/channels/{ChannelArn}/moderators", path_shape: "CreateChannelModeratorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Immediately makes a channel and its memberships inaccessible and marks
    # them for deletion. This is an irreversible process.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUserArn` or `AppInstanceBot` that makes the API call
    # as the value in the header.
    rest_operation delete_channel, "DeleteChannel", ::AWS::ChimeSDKMessaging::DeleteChannelRequest, nil, "DELETE", "/channels/{ChannelArn}", return_type: Nil, path_shape: "DeleteChannelRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Removes a member from a channel's ban list.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation delete_channel_ban, "DeleteChannelBan", ::AWS::ChimeSDKMessaging::DeleteChannelBanRequest, nil, "DELETE", "/channels/{ChannelArn}/bans/{MemberArn}", return_type: Nil, path_shape: "DeleteChannelBanRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes a channel flow, an irreversible process. This is a developer
    # API.
    #
    # **Note:**
    #
    # This API works only when the channel flow is not associated with any
    # channel. To get a list of all channels that a channel flow is
    # associated with, use the `ListChannelsAssociatedWithChannelFlow` API.
    # Use the `DisassociateChannelFlow` API to disassociate a channel flow
    # from all channels.
    rest_operation delete_channel_flow, "DeleteChannelFlow", ::AWS::ChimeSDKMessaging::DeleteChannelFlowRequest, nil, "DELETE", "/channel-flows/{ChannelFlowArn}", return_type: Nil, path_shape: "DeleteChannelFlowRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Removes a member from a channel.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the
    # `AppInstanceUserArn` of the user that makes the API call as the value
    # in the header.
    rest_operation delete_channel_membership, "DeleteChannelMembership", ::AWS::ChimeSDKMessaging::DeleteChannelMembershipRequest, nil, "DELETE", "/channels/{ChannelArn}/memberships/{MemberArn}", return_type: Nil, path_shape: "DeleteChannelMembershipRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes a channel message. Only admins can perform this action.
    # Deletion makes messages inaccessible immediately. A background process
    # deletes any revisions created by `UpdateChannelMessage`.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation delete_channel_message, "DeleteChannelMessage", ::AWS::ChimeSDKMessaging::DeleteChannelMessageRequest, nil, "DELETE", "/channels/{ChannelArn}/messages/{MessageId}", return_type: Nil, path_shape: "DeleteChannelMessageRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes a channel moderator.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation delete_channel_moderator, "DeleteChannelModerator", ::AWS::ChimeSDKMessaging::DeleteChannelModeratorRequest, nil, "DELETE", "/channels/{ChannelArn}/moderators/{ChannelModeratorArn}", return_type: Nil, path_shape: "DeleteChannelModeratorRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes the streaming configurations for an `AppInstance`. For more
    # information, see [Streaming messaging
    # data](https://docs.aws.amazon.com/chime-sdk/latest/dg/streaming-export.html)
    # in the *Amazon Chime SDK Developer Guide*.
    rest_operation delete_messaging_streaming_configurations, "DeleteMessagingStreamingConfigurations", ::AWS::ChimeSDKMessaging::DeleteMessagingStreamingConfigurationsRequest, nil, "DELETE", "/app-instances/{AppInstanceArn}/streaming-configurations", return_type: Nil, path_shape: "DeleteMessagingStreamingConfigurationsRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Returns the full details of a channel in an Amazon Chime
    # `AppInstance`.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation describe_channel, "DescribeChannel", ::AWS::ChimeSDKMessaging::DescribeChannelRequest, ::AWS::ChimeSDKMessaging::DescribeChannelResponse, "GET", "/channels/{ChannelArn}", path_shape: "DescribeChannelRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the full details of a channel ban.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation describe_channel_ban, "DescribeChannelBan", ::AWS::ChimeSDKMessaging::DescribeChannelBanRequest, ::AWS::ChimeSDKMessaging::DescribeChannelBanResponse, "GET", "/channels/{ChannelArn}/bans/{MemberArn}", path_shape: "DescribeChannelBanRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the full details of a channel flow in an Amazon Chime
    # `AppInstance`. This is a developer API.
    rest_operation describe_channel_flow, "DescribeChannelFlow", ::AWS::ChimeSDKMessaging::DescribeChannelFlowRequest, ::AWS::ChimeSDKMessaging::DescribeChannelFlowResponse, "GET", "/channel-flows/{ChannelFlowArn}", path_shape: "DescribeChannelFlowRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the full details of a user's channel membership.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation describe_channel_membership, "DescribeChannelMembership", ::AWS::ChimeSDKMessaging::DescribeChannelMembershipRequest, ::AWS::ChimeSDKMessaging::DescribeChannelMembershipResponse, "GET", "/channels/{ChannelArn}/memberships/{MemberArn}", path_shape: "DescribeChannelMembershipRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the details of a channel based on the membership of the
    # specified `AppInstanceUser` or `AppInstanceBot`.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation describe_channel_membership_for_app_instance_user, "DescribeChannelMembershipForAppInstanceUser", ::AWS::ChimeSDKMessaging::DescribeChannelMembershipForAppInstanceUserRequest, ::AWS::ChimeSDKMessaging::DescribeChannelMembershipForAppInstanceUserResponse, "GET", "/channels/{ChannelArn}?scope=app-instance-user-membership", path_shape: "DescribeChannelMembershipForAppInstanceUserRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the full details of a channel moderated by the specified
    # `AppInstanceUser` or `AppInstanceBot`.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation describe_channel_moderated_by_app_instance_user, "DescribeChannelModeratedByAppInstanceUser", ::AWS::ChimeSDKMessaging::DescribeChannelModeratedByAppInstanceUserRequest, ::AWS::ChimeSDKMessaging::DescribeChannelModeratedByAppInstanceUserResponse, "GET", "/channels/{ChannelArn}?scope=app-instance-user-moderated-channel", path_shape: "DescribeChannelModeratedByAppInstanceUserRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns the full details of a single ChannelModerator.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the
    # `AppInstanceUserArn` of the user that makes the API call as the value
    # in the header.
    rest_operation describe_channel_moderator, "DescribeChannelModerator", ::AWS::ChimeSDKMessaging::DescribeChannelModeratorRequest, ::AWS::ChimeSDKMessaging::DescribeChannelModeratorResponse, "GET", "/channels/{ChannelArn}/moderators/{ChannelModeratorArn}", path_shape: "DescribeChannelModeratorRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Disassociates a channel flow from all its channels. Once
    # disassociated, all messages to that channel stop going through the
    # channel flow processor.
    #
    # **Note:**
    #
    # Only administrators or channel moderators can disassociate a channel
    # flow.
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation disassociate_channel_flow, "DisassociateChannelFlow", ::AWS::ChimeSDKMessaging::DisassociateChannelFlowRequest, nil, "DELETE", "/channels/{ChannelArn}/channel-flow/{ChannelFlowArn}", return_type: Nil, path_shape: "DisassociateChannelFlowRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Gets the membership preferences of an `AppInstanceUser` or
    # `AppInstanceBot` for the specified channel. A user or a bot must be a
    # member of the channel and own the membership in order to retrieve
    # membership preferences. Users or bots in the `AppInstanceAdmin` and
    # channel moderator roles can't retrieve preferences for other users or
    # bots. Banned users or bots can't retrieve membership preferences for
    # the channel from which they are banned.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation get_channel_membership_preferences, "GetChannelMembershipPreferences", ::AWS::ChimeSDKMessaging::GetChannelMembershipPreferencesRequest, ::AWS::ChimeSDKMessaging::GetChannelMembershipPreferencesResponse, "GET", "/channels/{ChannelArn}/memberships/{MemberArn}/preferences", path_shape: "GetChannelMembershipPreferencesRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets the full details of a channel message.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation get_channel_message, "GetChannelMessage", ::AWS::ChimeSDKMessaging::GetChannelMessageRequest, ::AWS::ChimeSDKMessaging::GetChannelMessageResponse, "GET", "/channels/{ChannelArn}/messages/{MessageId}", path_shape: "GetChannelMessageRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets message status for a specified `messageId`. Use this API to
    # determine the intermediate status of messages going through channel
    # flow processing. The API provides an alternative to retrieving message
    # status if the event was not received because a client wasn't connected
    # to a websocket.
    #
    # Messages can have any one of these statuses.
    #
    # SENT
    #
    # Message processed successfully
    #
    # PENDING
    #
    # Ongoing processing
    #
    # FAILED
    #
    # Processing failed
    #
    # DENIED
    #
    # Message denied by the processor
    #
    # **Note:**
    #
    # - This API does not return statuses for denied messages, because we
    #   don't store them once the processor denies them.
    # - Only the message sender can invoke this API.
    # - The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    #   the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    #   the value in the header.
    rest_operation get_channel_message_status, "GetChannelMessageStatus", ::AWS::ChimeSDKMessaging::GetChannelMessageStatusRequest, ::AWS::ChimeSDKMessaging::GetChannelMessageStatusResponse, "GET", "/channels/{ChannelArn}/messages/{MessageId}?scope=message-status", path_shape: "GetChannelMessageStatusRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # The details of the endpoint for the messaging session.
    rest_operation get_messaging_session_endpoint, "GetMessagingSessionEndpoint", ::AWS::ChimeSDKMessaging::GetMessagingSessionEndpointRequest, ::AWS::ChimeSDKMessaging::GetMessagingSessionEndpointResponse, "GET", "/endpoints/messaging-session",
      errors: [ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves the data streaming configuration for an `AppInstance`. For
    # more information, see [Streaming messaging
    # data](https://docs.aws.amazon.com/chime-sdk/latest/dg/streaming-export.html)
    # in the *Amazon Chime SDK Developer Guide*.
    rest_operation get_messaging_streaming_configurations, "GetMessagingStreamingConfigurations", ::AWS::ChimeSDKMessaging::GetMessagingStreamingConfigurationsRequest, ::AWS::ChimeSDKMessaging::GetMessagingStreamingConfigurationsResponse, "GET", "/app-instances/{AppInstanceArn}/streaming-configurations", path_shape: "GetMessagingStreamingConfigurationsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists all the users and bots banned from a particular channel.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation list_channel_bans, "ListChannelBans", ::AWS::ChimeSDKMessaging::ListChannelBansRequest, ::AWS::ChimeSDKMessaging::ListChannelBansResponse, "GET", "/channels/{ChannelArn}/bans", path_shape: "ListChannelBansRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns a paginated lists of all the channel flows created under a
    # single Chime. This is a developer API.
    rest_operation list_channel_flows, "ListChannelFlows", ::AWS::ChimeSDKMessaging::ListChannelFlowsRequest, ::AWS::ChimeSDKMessaging::ListChannelFlowsResponse, "GET", "/channel-flows",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all channel memberships in a channel.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    #
    # If you want to list the channels to which a specific app instance user
    # belongs, see the
    # [ListChannelMembershipsForAppInstanceUser](https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_messaging-chime_ListChannelMembershipsForAppInstanceUser.html)
    # API.
    rest_operation list_channel_memberships, "ListChannelMemberships", ::AWS::ChimeSDKMessaging::ListChannelMembershipsRequest, ::AWS::ChimeSDKMessaging::ListChannelMembershipsResponse, "GET", "/channels/{ChannelArn}/memberships", path_shape: "ListChannelMembershipsRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all channels that an `AppInstanceUser` or `AppInstanceBot` is a
    # part of. Only an `AppInstanceAdmin` can call the API with a user ARN
    # that is not their own.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation list_channel_memberships_for_app_instance_user, "ListChannelMembershipsForAppInstanceUser", ::AWS::ChimeSDKMessaging::ListChannelMembershipsForAppInstanceUserRequest, ::AWS::ChimeSDKMessaging::ListChannelMembershipsForAppInstanceUserResponse, "GET", "/channels?scope=app-instance-user-memberships",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # List all the messages in a channel. Returns a paginated list of
    # `ChannelMessages`. By default, sorted by creation timestamp in
    # descending order.
    #
    # **Note:**
    #
    # Redacted messages appear in the results as empty, since they are only
    # redacted, not deleted. Deleted messages do not appear in the results.
    # This action always returns the latest version of an edited message.
    #
    # Also, the `x-amz-chime-bearer` request header is mandatory. Use the
    # ARN of the `AppInstanceUser` or `AppInstanceBot` that makes the API
    # call as the value in the header.
    rest_operation list_channel_messages, "ListChannelMessages", ::AWS::ChimeSDKMessaging::ListChannelMessagesRequest, ::AWS::ChimeSDKMessaging::ListChannelMessagesResponse, "GET", "/channels/{ChannelArn}/messages", path_shape: "ListChannelMessagesRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all the moderators for a channel.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation list_channel_moderators, "ListChannelModerators", ::AWS::ChimeSDKMessaging::ListChannelModeratorsRequest, ::AWS::ChimeSDKMessaging::ListChannelModeratorsResponse, "GET", "/channels/{ChannelArn}/moderators", path_shape: "ListChannelModeratorsRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all Channels created under a single Chime App as a paginated
    # list. You can specify filters to narrow results.
    #
    # **Functionality & restrictions**
    #
    # - Use privacy = `PUBLIC` to retrieve all public channels in the
    #   account.
    # - Only an `AppInstanceAdmin` can set privacy = `PRIVATE` to list the
    #   private channels in an account.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation list_channels, "ListChannels", ::AWS::ChimeSDKMessaging::ListChannelsRequest, ::AWS::ChimeSDKMessaging::ListChannelsResponse, "GET", "/channels",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all channels associated with a specified channel flow. You can
    # associate a channel flow with multiple channels, but you can only
    # associate a channel with one channel flow. This is a developer API.
    rest_operation list_channels_associated_with_channel_flow, "ListChannelsAssociatedWithChannelFlow", ::AWS::ChimeSDKMessaging::ListChannelsAssociatedWithChannelFlowRequest, ::AWS::ChimeSDKMessaging::ListChannelsAssociatedWithChannelFlowResponse, "GET", "/channels?scope=channel-flow-associations",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # A list of the channels moderated by an `AppInstanceUser`.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation list_channels_moderated_by_app_instance_user, "ListChannelsModeratedByAppInstanceUser", ::AWS::ChimeSDKMessaging::ListChannelsModeratedByAppInstanceUserRequest, ::AWS::ChimeSDKMessaging::ListChannelsModeratedByAppInstanceUserResponse, "GET", "/channels?scope=app-instance-user-moderated-channels",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists all the SubChannels in an elastic channel when given a channel
    # ID. Available only to the app instance admins and channel moderators
    # of elastic channels.
    rest_operation list_sub_channels, "ListSubChannels", ::AWS::ChimeSDKMessaging::ListSubChannelsRequest, ::AWS::ChimeSDKMessaging::ListSubChannelsResponse, "GET", "/channels/{ChannelArn}/subchannels", path_shape: "ListSubChannelsRequest",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the tags applied to an Amazon Chime SDK messaging resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ChimeSDKMessaging::ListTagsForResourceRequest, ::AWS::ChimeSDKMessaging::ListTagsForResourceResponse, "GET", "/tags",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Sets the number of days before the channel is automatically deleted.
    #
    # **Note:**
    #
    # - A background process deletes expired channels within 6 hours of
    #   expiration. Actual deletion times may vary.
    # - Expired channels that have not yet been deleted appear as active,
    #   and you can update their expiration settings. The system honors the
    #   new settings.
    # - The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    #   the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    #   the value in the header.
    rest_operation put_channel_expiration_settings, "PutChannelExpirationSettings", ::AWS::ChimeSDKMessaging::PutChannelExpirationSettingsRequest, ::AWS::ChimeSDKMessaging::PutChannelExpirationSettingsResponse, "PUT", "/channels/{ChannelArn}/expiration-settings", path_shape: "PutChannelExpirationSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Sets the membership preferences of an `AppInstanceUser` or
    # `AppInstanceBot` for the specified channel. The user or bot must be a
    # member of the channel. Only the user or bot who owns the membership
    # can set preferences. Users or bots in the `AppInstanceAdmin` and
    # channel moderator roles can't set preferences for other users. Banned
    # users or bots can't set membership preferences for the channel from
    # which they are banned.
    #
    # **Note:**
    #
    # The x-amz-chime-bearer request header is mandatory. Use the ARN of an
    # `AppInstanceUser` or `AppInstanceBot` that makes the API call as the
    # value in the header.
    rest_operation put_channel_membership_preferences, "PutChannelMembershipPreferences", ::AWS::ChimeSDKMessaging::PutChannelMembershipPreferencesRequest, ::AWS::ChimeSDKMessaging::PutChannelMembershipPreferencesResponse, "PUT", "/channels/{ChannelArn}/memberships/{MemberArn}/preferences", path_shape: "PutChannelMembershipPreferencesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Sets the data streaming configuration for an `AppInstance`. For more
    # information, see [Streaming messaging
    # data](https://docs.aws.amazon.com/chime-sdk/latest/dg/streaming-export.html)
    # in the *Amazon Chime SDK Developer Guide*.
    rest_operation put_messaging_streaming_configurations, "PutMessagingStreamingConfigurations", ::AWS::ChimeSDKMessaging::PutMessagingStreamingConfigurationsRequest, ::AWS::ChimeSDKMessaging::PutMessagingStreamingConfigurationsResponse, "PUT", "/app-instances/{AppInstanceArn}/streaming-configurations", path_shape: "PutMessagingStreamingConfigurationsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Redacts message content and metadata. The message exists in the back
    # end, but the action returns null content, and the state shows as
    # redacted.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation redact_channel_message, "RedactChannelMessage", ::AWS::ChimeSDKMessaging::RedactChannelMessageRequest, ::AWS::ChimeSDKMessaging::RedactChannelMessageResponse, "POST", "/channels/{ChannelArn}/messages/{MessageId}?operation=redact", path_shape: "RedactChannelMessageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Allows the `ChimeBearer` to search channels by channel members. Users
    # or bots can search across the channels that they belong to. Users in
    # the `AppInstanceAdmin` role can search across all channels.
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    #
    # **Note:**
    #
    # This operation isn't supported for `AppInstanceUsers` with a large
    # number of memberships.
    rest_operation search_channels, "SearchChannels", ::AWS::ChimeSDKMessaging::SearchChannelsRequest, ::AWS::ChimeSDKMessaging::SearchChannelsResponse, "POST", "/channels?operation=search",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Sends a message to a particular channel that the member is a part of.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    #
    # Also, `STANDARD` messages can be up to 4KB in size and contain
    # metadata. Metadata is arbitrary, and you can use it in a variety of
    # ways, such as containing a link to an attachment.
    #
    # `CONTROL` messages are limited to 30 bytes and do not contain
    # metadata.
    rest_operation send_channel_message, "SendChannelMessage", ::AWS::ChimeSDKMessaging::SendChannelMessageRequest, ::AWS::ChimeSDKMessaging::SendChannelMessageResponse, "POST", "/channels/{ChannelArn}/messages", path_shape: "SendChannelMessageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Applies the specified tags to the specified Amazon Chime SDK messaging
    # resource.
    rest_operation tag_resource, "TagResource", ::AWS::ChimeSDKMessaging::TagResourceRequest, nil, "POST", "/tags?operation=tag-resource", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Removes the specified tags from the specified Amazon Chime SDK
    # messaging resource.
    rest_operation untag_resource, "UntagResource", ::AWS::ChimeSDKMessaging::UntagResourceRequest, nil, "POST", "/tags?operation=untag-resource", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Update a channel's attributes.
    #
    # **Restriction**: You can't change a channel's privacy.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation update_channel, "UpdateChannel", ::AWS::ChimeSDKMessaging::UpdateChannelRequest, ::AWS::ChimeSDKMessaging::UpdateChannelResponse, "PUT", "/channels/{ChannelArn}", path_shape: "UpdateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates channel flow attributes. This is a developer API.
    rest_operation update_channel_flow, "UpdateChannelFlow", ::AWS::ChimeSDKMessaging::UpdateChannelFlowRequest, ::AWS::ChimeSDKMessaging::UpdateChannelFlowResponse, "PUT", "/channel-flows/{ChannelFlowArn}", path_shape: "UpdateChannelFlowRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the content of a message.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation update_channel_message, "UpdateChannelMessage", ::AWS::ChimeSDKMessaging::UpdateChannelMessageRequest, ::AWS::ChimeSDKMessaging::UpdateChannelMessageResponse, "PUT", "/channels/{ChannelArn}/messages/{MessageId}", path_shape: "UpdateChannelMessageRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # The details of the time when a user last read messages in a channel.
    #
    # **Note:**
    #
    # The `x-amz-chime-bearer` request header is mandatory. Use the ARN of
    # the `AppInstanceUser` or `AppInstanceBot` that makes the API call as
    # the value in the header.
    rest_operation update_channel_read_marker, "UpdateChannelReadMarker", ::AWS::ChimeSDKMessaging::UpdateChannelReadMarkerRequest, ::AWS::ChimeSDKMessaging::UpdateChannelReadMarkerResponse, "PUT", "/channels/{ChannelArn}/readMarker", path_shape: "UpdateChannelReadMarkerRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    def list_channel_bans_pages(input : ListChannelBansRequest) : ::Iterator(ListChannelBansResponse)
      Paginators::ListChannelBans.new(self, input)
    end

    define_kwargs_overload(:list_channel_bans_pages, ListChannelBansRequest, ::Iterator(ListChannelBansResponse))

    def list_channel_bans_each_item(input : ListChannelBansRequest) : ::Iterator(ChannelBanSummary)
      list_channel_bans_pages(input).flat_map do |page|
        page.channel_bans || ::Array(ChannelBanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_bans_each_item, ListChannelBansRequest, ::Iterator(ChannelBanSummary))

    def list_channel_flows_pages(input : ListChannelFlowsRequest) : ::Iterator(ListChannelFlowsResponse)
      Paginators::ListChannelFlows.new(self, input)
    end

    define_kwargs_overload(:list_channel_flows_pages, ListChannelFlowsRequest, ::Iterator(ListChannelFlowsResponse))

    def list_channel_flows_each_item(input : ListChannelFlowsRequest) : ::Iterator(ChannelFlowSummary)
      list_channel_flows_pages(input).flat_map do |page|
        page.channel_flows || ::Array(ChannelFlowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_flows_each_item, ListChannelFlowsRequest, ::Iterator(ChannelFlowSummary))

    def list_channel_memberships_pages(input : ListChannelMembershipsRequest) : ::Iterator(ListChannelMembershipsResponse)
      Paginators::ListChannelMemberships.new(self, input)
    end

    define_kwargs_overload(:list_channel_memberships_pages, ListChannelMembershipsRequest, ::Iterator(ListChannelMembershipsResponse))

    def list_channel_memberships_each_item(input : ListChannelMembershipsRequest) : ::Iterator(ChannelMembershipSummary)
      list_channel_memberships_pages(input).flat_map do |page|
        page.channel_memberships || ::Array(ChannelMembershipSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_memberships_each_item, ListChannelMembershipsRequest, ::Iterator(ChannelMembershipSummary))

    def list_channel_memberships_for_app_instance_user_pages(input : ListChannelMembershipsForAppInstanceUserRequest) : ::Iterator(ListChannelMembershipsForAppInstanceUserResponse)
      Paginators::ListChannelMembershipsForAppInstanceUser.new(self, input)
    end

    define_kwargs_overload(:list_channel_memberships_for_app_instance_user_pages, ListChannelMembershipsForAppInstanceUserRequest, ::Iterator(ListChannelMembershipsForAppInstanceUserResponse))

    def list_channel_memberships_for_app_instance_user_each_item(input : ListChannelMembershipsForAppInstanceUserRequest) : ::Iterator(ChannelMembershipForAppInstanceUserSummary)
      list_channel_memberships_for_app_instance_user_pages(input).flat_map do |page|
        page.channel_memberships || ::Array(ChannelMembershipForAppInstanceUserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_memberships_for_app_instance_user_each_item, ListChannelMembershipsForAppInstanceUserRequest, ::Iterator(ChannelMembershipForAppInstanceUserSummary))

    def list_channel_messages_pages(input : ListChannelMessagesRequest) : ::Iterator(ListChannelMessagesResponse)
      Paginators::ListChannelMessages.new(self, input)
    end

    define_kwargs_overload(:list_channel_messages_pages, ListChannelMessagesRequest, ::Iterator(ListChannelMessagesResponse))

    def list_channel_messages_each_item(input : ListChannelMessagesRequest) : ::Iterator(ChannelMessageSummary)
      list_channel_messages_pages(input).flat_map do |page|
        page.channel_messages || ::Array(ChannelMessageSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_messages_each_item, ListChannelMessagesRequest, ::Iterator(ChannelMessageSummary))

    def list_channel_moderators_pages(input : ListChannelModeratorsRequest) : ::Iterator(ListChannelModeratorsResponse)
      Paginators::ListChannelModerators.new(self, input)
    end

    define_kwargs_overload(:list_channel_moderators_pages, ListChannelModeratorsRequest, ::Iterator(ListChannelModeratorsResponse))

    def list_channel_moderators_each_item(input : ListChannelModeratorsRequest) : ::Iterator(ChannelModeratorSummary)
      list_channel_moderators_pages(input).flat_map do |page|
        page.channel_moderators || ::Array(ChannelModeratorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channel_moderators_each_item, ListChannelModeratorsRequest, ::Iterator(ChannelModeratorSummary))

    def list_channels_pages(input : ListChannelsRequest) : ::Iterator(ListChannelsResponse)
      Paginators::ListChannels.new(self, input)
    end

    define_kwargs_overload(:list_channels_pages, ListChannelsRequest, ::Iterator(ListChannelsResponse))

    def list_channels_each_item(input : ListChannelsRequest) : ::Iterator(ChannelSummary)
      list_channels_pages(input).flat_map do |page|
        page.channels || ::Array(ChannelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_each_item, ListChannelsRequest, ::Iterator(ChannelSummary))

    def list_channels_associated_with_channel_flow_pages(input : ListChannelsAssociatedWithChannelFlowRequest) : ::Iterator(ListChannelsAssociatedWithChannelFlowResponse)
      Paginators::ListChannelsAssociatedWithChannelFlow.new(self, input)
    end

    define_kwargs_overload(:list_channels_associated_with_channel_flow_pages, ListChannelsAssociatedWithChannelFlowRequest, ::Iterator(ListChannelsAssociatedWithChannelFlowResponse))

    def list_channels_associated_with_channel_flow_each_item(input : ListChannelsAssociatedWithChannelFlowRequest) : ::Iterator(ChannelAssociatedWithFlowSummary)
      list_channels_associated_with_channel_flow_pages(input).flat_map do |page|
        page.channels || ::Array(ChannelAssociatedWithFlowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_associated_with_channel_flow_each_item, ListChannelsAssociatedWithChannelFlowRequest, ::Iterator(ChannelAssociatedWithFlowSummary))

    def list_channels_moderated_by_app_instance_user_pages(input : ListChannelsModeratedByAppInstanceUserRequest) : ::Iterator(ListChannelsModeratedByAppInstanceUserResponse)
      Paginators::ListChannelsModeratedByAppInstanceUser.new(self, input)
    end

    define_kwargs_overload(:list_channels_moderated_by_app_instance_user_pages, ListChannelsModeratedByAppInstanceUserRequest, ::Iterator(ListChannelsModeratedByAppInstanceUserResponse))

    def list_channels_moderated_by_app_instance_user_each_item(input : ListChannelsModeratedByAppInstanceUserRequest) : ::Iterator(ChannelModeratedByAppInstanceUserSummary)
      list_channels_moderated_by_app_instance_user_pages(input).flat_map do |page|
        page.channels || ::Array(ChannelModeratedByAppInstanceUserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_moderated_by_app_instance_user_each_item, ListChannelsModeratedByAppInstanceUserRequest, ::Iterator(ChannelModeratedByAppInstanceUserSummary))

    def list_sub_channels_pages(input : ListSubChannelsRequest) : ::Iterator(ListSubChannelsResponse)
      Paginators::ListSubChannels.new(self, input)
    end

    define_kwargs_overload(:list_sub_channels_pages, ListSubChannelsRequest, ::Iterator(ListSubChannelsResponse))

    def list_sub_channels_each_item(input : ListSubChannelsRequest) : ::Iterator(SubChannelSummary)
      list_sub_channels_pages(input).flat_map do |page|
        page.sub_channels || ::Array(SubChannelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sub_channels_each_item, ListSubChannelsRequest, ::Iterator(SubChannelSummary))

    def search_channels_pages(input : SearchChannelsRequest) : ::Iterator(SearchChannelsResponse)
      Paginators::SearchChannels.new(self, input)
    end

    define_kwargs_overload(:search_channels_pages, SearchChannelsRequest, ::Iterator(SearchChannelsResponse))

    def search_channels_each_item(input : SearchChannelsRequest) : ::Iterator(ChannelSummary)
      search_channels_pages(input).flat_map do |page|
        page.channels || ::Array(ChannelSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_channels_each_item, SearchChannelsRequest, ::Iterator(ChannelSummary))
    OPERATIONS = {
      {name: :associate_channel_flow, input: AssociateChannelFlowRequest, output: Nil, kind: :request},
      {name: :batch_create_channel_membership, input: BatchCreateChannelMembershipRequest, output: BatchCreateChannelMembershipResponse, kind: :request},
      {name: :channel_flow_callback, input: ChannelFlowCallbackRequest, output: ChannelFlowCallbackResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :create_channel_ban, input: CreateChannelBanRequest, output: CreateChannelBanResponse, kind: :request},
      {name: :create_channel_flow, input: CreateChannelFlowRequest, output: CreateChannelFlowResponse, kind: :request},
      {name: :create_channel_membership, input: CreateChannelMembershipRequest, output: CreateChannelMembershipResponse, kind: :request},
      {name: :create_channel_moderator, input: CreateChannelModeratorRequest, output: CreateChannelModeratorResponse, kind: :request},
      {name: :delete_channel, input: DeleteChannelRequest, output: Nil, kind: :request},
      {name: :delete_channel_ban, input: DeleteChannelBanRequest, output: Nil, kind: :request},
      {name: :delete_channel_flow, input: DeleteChannelFlowRequest, output: Nil, kind: :request},
      {name: :delete_channel_membership, input: DeleteChannelMembershipRequest, output: Nil, kind: :request},
      {name: :delete_channel_message, input: DeleteChannelMessageRequest, output: Nil, kind: :request},
      {name: :delete_channel_moderator, input: DeleteChannelModeratorRequest, output: Nil, kind: :request},
      {name: :delete_messaging_streaming_configurations, input: DeleteMessagingStreamingConfigurationsRequest, output: Nil, kind: :request},
      {name: :describe_channel, input: DescribeChannelRequest, output: DescribeChannelResponse, kind: :request},
      {name: :describe_channel_ban, input: DescribeChannelBanRequest, output: DescribeChannelBanResponse, kind: :request},
      {name: :describe_channel_flow, input: DescribeChannelFlowRequest, output: DescribeChannelFlowResponse, kind: :request},
      {name: :describe_channel_membership, input: DescribeChannelMembershipRequest, output: DescribeChannelMembershipResponse, kind: :request},
      {name: :describe_channel_membership_for_app_instance_user, input: DescribeChannelMembershipForAppInstanceUserRequest, output: DescribeChannelMembershipForAppInstanceUserResponse, kind: :request},
      {name: :describe_channel_moderated_by_app_instance_user, input: DescribeChannelModeratedByAppInstanceUserRequest, output: DescribeChannelModeratedByAppInstanceUserResponse, kind: :request},
      {name: :describe_channel_moderator, input: DescribeChannelModeratorRequest, output: DescribeChannelModeratorResponse, kind: :request},
      {name: :disassociate_channel_flow, input: DisassociateChannelFlowRequest, output: Nil, kind: :request},
      {name: :get_channel_membership_preferences, input: GetChannelMembershipPreferencesRequest, output: GetChannelMembershipPreferencesResponse, kind: :request},
      {name: :get_channel_message, input: GetChannelMessageRequest, output: GetChannelMessageResponse, kind: :request},
      {name: :get_channel_message_status, input: GetChannelMessageStatusRequest, output: GetChannelMessageStatusResponse, kind: :request},
      {name: :get_messaging_session_endpoint, input: GetMessagingSessionEndpointRequest, output: GetMessagingSessionEndpointResponse, kind: :request},
      {name: :get_messaging_streaming_configurations, input: GetMessagingStreamingConfigurationsRequest, output: GetMessagingStreamingConfigurationsResponse, kind: :request},
      {name: :list_channel_bans, input: ListChannelBansRequest, output: ListChannelBansResponse, kind: :request},
      {name: :list_channel_flows, input: ListChannelFlowsRequest, output: ListChannelFlowsResponse, kind: :request},
      {name: :list_channel_memberships, input: ListChannelMembershipsRequest, output: ListChannelMembershipsResponse, kind: :request},
      {name: :list_channel_memberships_for_app_instance_user, input: ListChannelMembershipsForAppInstanceUserRequest, output: ListChannelMembershipsForAppInstanceUserResponse, kind: :request},
      {name: :list_channel_messages, input: ListChannelMessagesRequest, output: ListChannelMessagesResponse, kind: :request},
      {name: :list_channel_moderators, input: ListChannelModeratorsRequest, output: ListChannelModeratorsResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :list_channels_associated_with_channel_flow, input: ListChannelsAssociatedWithChannelFlowRequest, output: ListChannelsAssociatedWithChannelFlowResponse, kind: :request},
      {name: :list_channels_moderated_by_app_instance_user, input: ListChannelsModeratedByAppInstanceUserRequest, output: ListChannelsModeratedByAppInstanceUserResponse, kind: :request},
      {name: :list_sub_channels, input: ListSubChannelsRequest, output: ListSubChannelsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_channel_expiration_settings, input: PutChannelExpirationSettingsRequest, output: PutChannelExpirationSettingsResponse, kind: :request},
      {name: :put_channel_membership_preferences, input: PutChannelMembershipPreferencesRequest, output: PutChannelMembershipPreferencesResponse, kind: :request},
      {name: :put_messaging_streaming_configurations, input: PutMessagingStreamingConfigurationsRequest, output: PutMessagingStreamingConfigurationsResponse, kind: :request},
      {name: :redact_channel_message, input: RedactChannelMessageRequest, output: RedactChannelMessageResponse, kind: :request},
      {name: :search_channels, input: SearchChannelsRequest, output: SearchChannelsResponse, kind: :request},
      {name: :send_channel_message, input: SendChannelMessageRequest, output: SendChannelMessageResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :update_channel_flow, input: UpdateChannelFlowRequest, output: UpdateChannelFlowResponse, kind: :request},
      {name: :update_channel_message, input: UpdateChannelMessageRequest, output: UpdateChannelMessageResponse, kind: :request},
      {name: :update_channel_read_marker, input: UpdateChannelReadMarkerRequest, output: UpdateChannelReadMarkerResponse, kind: :request},
    }
  end
end
