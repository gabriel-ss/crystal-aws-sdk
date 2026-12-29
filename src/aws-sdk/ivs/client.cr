require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IVS
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "ivs", sdk_id: "ivs")
    end

    # Performs GetChannel on multiple ARNs simultaneously.
    rest_operation batch_get_channel, "BatchGetChannel", ::AWS::IVS::BatchGetChannelRequest, ::AWS::IVS::BatchGetChannelResponse, "POST", "/BatchGetChannel", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ServiceUnavailable, ValidationException],
      traits: {response_contains_sensitive: true}

    # Performs GetStreamKey on multiple ARNs simultaneously.
    rest_operation batch_get_stream_key, "BatchGetStreamKey", ::AWS::IVS::BatchGetStreamKeyRequest, ::AWS::IVS::BatchGetStreamKeyResponse, "POST", "/BatchGetStreamKey", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ServiceUnavailable, ValidationException],
      traits: {response_contains_sensitive: true}

    # Performs StartViewerSessionRevocation on multiple channel ARN and
    # viewer ID pairs simultaneously.
    rest_operation batch_start_viewer_session_revocation, "BatchStartViewerSessionRevocation", ::AWS::IVS::BatchStartViewerSessionRevocationRequest, ::AWS::IVS::BatchStartViewerSessionRevocationResponse, "POST", "/BatchStartViewerSessionRevocation", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ThrottlingException, ValidationException]

    # Creates a new ad configuration to be used for server-side ad
    # insertion.
    rest_operation create_ad_configuration, "CreateAdConfiguration", ::AWS::IVS::CreateAdConfigurationRequest, ::AWS::IVS::CreateAdConfigurationResponse, "POST", "/CreateAdConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new channel and an associated stream key to start streaming.
    rest_operation create_channel, "CreateChannel", ::AWS::IVS::CreateChannelRequest, ::AWS::IVS::CreateChannelResponse, "POST", "/CreateChannel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates a new failover slate configuration.
    rest_operation create_failover_slate_configuration, "CreateFailoverSlateConfiguration", ::AWS::IVS::CreateFailoverSlateConfigurationRequest, ::AWS::IVS::CreateFailoverSlateConfigurationResponse, "POST", "/CreateFailoverSlateConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new playback restriction policy, for constraining playback
    # by countries and/or origins.
    rest_operation create_playback_restriction_policy, "CreatePlaybackRestrictionPolicy", ::AWS::IVS::CreatePlaybackRestrictionPolicyRequest, ::AWS::IVS::CreatePlaybackRestrictionPolicyResponse, "POST", "/CreatePlaybackRestrictionPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates a new recording configuration, used to enable recording to
    # Amazon S3.
    #
    # **Known issue:** In the us-east-1 region, if you use the Amazon Web
    # Services CLI to create a recording configuration, it returns success
    # even if the S3 bucket is in a different region. In this case, the
    # `state` of the recording configuration is `CREATE_FAILED` (instead of
    # `ACTIVE`). (In other regions, the CLI correctly returns failure if the
    # bucket is in a different region.)
    #
    # **Workaround:** Ensure that your S3 bucket is in the same region as
    # the recording configuration. If you create a recording configuration
    # in a different region as your S3 bucket, delete that recording
    # configuration and create a new one with an S3 bucket from the correct
    # region.
    rest_operation create_recording_configuration, "CreateRecordingConfiguration", ::AWS::IVS::CreateRecordingConfigurationRequest, ::AWS::IVS::CreateRecordingConfigurationResponse, "POST", "/CreateRecordingConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, PendingVerification, ServiceQuotaExceededException, ValidationException]

    # Creates a stream key, used to initiate a stream, for the specified
    # channel ARN.
    #
    # Note that CreateChannel creates a stream key. If you subsequently use
    # CreateStreamKey on the same channel, it will fail because a stream key
    # already exists and there is a limit of 1 stream key per channel. To
    # reset the stream key on a channel, use DeleteStreamKey and then
    # CreateStreamKey.
    rest_operation create_stream_key, "CreateStreamKey", ::AWS::IVS::CreateStreamKeyRequest, ::AWS::IVS::CreateStreamKeyResponse, "POST", "/CreateStreamKey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Deletes the specified ad configuration.
    rest_operation delete_ad_configuration, "DeleteAdConfiguration", ::AWS::IVS::DeleteAdConfigurationRequest, nil, "POST", "/DeleteAdConfiguration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes the specified channel and its associated stream keys.
    #
    # If you try to delete a live channel, you will get an error (409
    # ConflictException). To delete a channel that is live, call StopStream,
    # wait for the Amazon EventBridge "Stream End" event (to verify that the
    # stream's state is no longer Live), then call DeleteChannel. (See
    # [Using EventBridge with Amazon
    # IVS](https://docs.aws.amazon.com/ivs/latest/userguide/eventbridge.html).)
    rest_operation delete_channel, "DeleteChannel", ::AWS::IVS::DeleteChannelRequest, nil, "POST", "/DeleteChannel", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Deletes the specified failover slate configuration.
    rest_operation delete_failover_slate_configuration, "DeleteFailoverSlateConfiguration", ::AWS::IVS::DeleteFailoverSlateConfigurationRequest, nil, "POST", "/DeleteFailoverSlateConfiguration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes a specified authorization key pair. This invalidates future
    # viewer tokens generated using the key pair’s `privateKey`. For more
    # information, see [Setting Up Private
    # Channels](https://docs.aws.amazon.com/ivs/latest/userguide/private-channels.html)
    # in the *Amazon IVS User Guide*.
    rest_operation delete_playback_key_pair, "DeletePlaybackKeyPair", ::AWS::IVS::DeletePlaybackKeyPairRequest, ::AWS::IVS::DeletePlaybackKeyPairResponse, "POST", "/DeletePlaybackKeyPair",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Deletes the specified playback restriction policy.
    rest_operation delete_playback_restriction_policy, "DeletePlaybackRestrictionPolicy", ::AWS::IVS::DeletePlaybackRestrictionPolicyRequest, nil, "POST", "/DeletePlaybackRestrictionPolicy", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Deletes the recording configuration for the specified ARN.
    #
    # If you try to delete a recording configuration that is associated with
    # a channel, you will get an error (409 ConflictException). To avoid
    # this, for all channels that reference the recording configuration,
    # first use UpdateChannel to set the `recordingConfigurationArn` field
    # to an empty string, then use DeleteRecordingConfiguration.
    rest_operation delete_recording_configuration, "DeleteRecordingConfiguration", ::AWS::IVS::DeleteRecordingConfigurationRequest, nil, "POST", "/DeleteRecordingConfiguration", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Deletes the stream key for the specified ARN, so it can no longer be
    # used to stream.
    rest_operation delete_stream_key, "DeleteStreamKey", ::AWS::IVS::DeleteStreamKeyRequest, nil, "POST", "/DeleteStreamKey", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Gets the ad configuration represented by the specified ARN.
    rest_operation get_ad_configuration, "GetAdConfiguration", ::AWS::IVS::GetAdConfigurationRequest, ::AWS::IVS::GetAdConfigurationResponse, "POST", "/GetAdConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets the channel configuration for the specified channel ARN. See also
    # BatchGetChannel.
    rest_operation get_channel, "GetChannel", ::AWS::IVS::GetChannelRequest, ::AWS::IVS::GetChannelResponse, "POST", "/GetChannel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets the failover slate configuration for the specified ARN.
    rest_operation get_failover_slate_configuration, "GetFailoverSlateConfiguration", ::AWS::IVS::GetFailoverSlateConfigurationRequest, ::AWS::IVS::GetFailoverSlateConfigurationResponse, "POST", "/GetFailoverSlateConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets a specified playback authorization key pair and returns the `arn`
    # and `fingerprint`. The `privateKey` held by the caller can be used to
    # generate viewer authorization tokens, to grant viewers access to
    # private channels. For more information, see [Setting Up Private
    # Channels](https://docs.aws.amazon.com/ivs/latest/userguide/private-channels.html)
    # in the *Amazon IVS User Guide*.
    rest_operation get_playback_key_pair, "GetPlaybackKeyPair", ::AWS::IVS::GetPlaybackKeyPairRequest, ::AWS::IVS::GetPlaybackKeyPairResponse, "POST", "/GetPlaybackKeyPair",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets the specified playback restriction policy.
    rest_operation get_playback_restriction_policy, "GetPlaybackRestrictionPolicy", ::AWS::IVS::GetPlaybackRestrictionPolicyRequest, ::AWS::IVS::GetPlaybackRestrictionPolicyResponse, "POST", "/GetPlaybackRestrictionPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, PendingVerification, ResourceNotFoundException, ValidationException]

    # Gets the recording configuration for the specified ARN.
    rest_operation get_recording_configuration, "GetRecordingConfiguration", ::AWS::IVS::GetRecordingConfigurationRequest, ::AWS::IVS::GetRecordingConfigurationResponse, "POST", "/GetRecordingConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Gets information about the active (live) stream on a specified
    # channel.
    rest_operation get_stream, "GetStream", ::AWS::IVS::GetStreamRequest, ::AWS::IVS::GetStreamResponse, "POST", "/GetStream",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ChannelNotBroadcasting, ResourceNotFoundException, ValidationException]

    # Gets stream-key information for a specified ARN.
    rest_operation get_stream_key, "GetStreamKey", ::AWS::IVS::GetStreamKeyRequest, ::AWS::IVS::GetStreamKeyResponse, "POST", "/GetStreamKey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Gets metadata on a specified stream.
    rest_operation get_stream_session, "GetStreamSession", ::AWS::IVS::GetStreamSessionRequest, ::AWS::IVS::GetStreamSessionResponse, "POST", "/GetStreamSession",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Imports the public portion of a new key pair and returns its `arn` and
    # `fingerprint`. The `privateKey` can then be used to generate viewer
    # authorization tokens, to grant viewers access to private channels. For
    # more information, see [Setting Up Private
    # Channels](https://docs.aws.amazon.com/ivs/latest/userguide/private-channels.html)
    # in the *Amazon IVS User Guide*.
    rest_operation import_playback_key_pair, "ImportPlaybackKeyPair", ::AWS::IVS::ImportPlaybackKeyPairRequest, ::AWS::IVS::ImportPlaybackKeyPairResponse, "POST", "/ImportPlaybackKeyPair",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ServiceQuotaExceededException, ValidationException]

    # Inserts an ad marker in the playlist for the specified channel and
    # duration using the ad configuration associated with the channel.
    #
    # **Note:** AWS Elemental MediaTailor (EMT), the service that handles ad
    # requests, provides CloudWatch metrics to help you monitor the success
    # or failure of each InsertAdBreak operation. See [Monitoring AWS
    # Elemental MediaTailor with Amazon
    # CloudWatch](https://docs.aws.amazon.com/mediatailor/latest/ug/monitoring-cloudwatch-metrics.html)
    # metrics in the *AWS Elemental MediaTailor User Guide* for details on
    # available metrics.
    rest_operation insert_ad_break, "InsertAdBreak", ::AWS::IVS::InsertAdBreakRequest, ::AWS::IVS::InsertAdBreakResponse, "POST", "/InsertAdBreak",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ChannelNotBroadcasting, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Gets summary information about all ad configurations in your account,
    # in the AWS region where the API request is processed.
    rest_operation list_ad_configurations, "ListAdConfigurations", ::AWS::IVS::ListAdConfigurationsRequest, ::AWS::IVS::ListAdConfigurationsResponse, "POST", "/ListAdConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Gets summary information about all channels in your account, in the
    # Amazon Web Services region where the API request is processed. This
    # list can be filtered to match a specified name or
    # recording-configuration ARN. Filters are mutually exclusive and cannot
    # be used together. If you try to use both filters, you will get an
    # error (409 ConflictException).
    rest_operation list_channels, "ListChannels", ::AWS::IVS::ListChannelsRequest, ::AWS::IVS::ListChannelsResponse, "POST", "/ListChannels",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, ValidationException]

    # Gets summary information about all failover slate configurations in
    # your account, in the Amazon Web Services region where the API request
    # is processed.
    rest_operation list_failover_slate_configurations, "ListFailoverSlateConfigurations", ::AWS::IVS::ListFailoverSlateConfigurationsRequest, ::AWS::IVS::ListFailoverSlateConfigurationsResponse, "POST", "/ListFailoverSlateConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Gets summary information about playback key pairs. For more
    # information, see [Setting Up Private
    # Channels](https://docs.aws.amazon.com/ivs/latest/userguide/private-channels.html)
    # in the *Amazon IVS User Guide*.
    rest_operation list_playback_key_pairs, "ListPlaybackKeyPairs", ::AWS::IVS::ListPlaybackKeyPairsRequest, ::AWS::IVS::ListPlaybackKeyPairsResponse, "POST", "/ListPlaybackKeyPairs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Gets summary information about playback restriction policies.
    rest_operation list_playback_restriction_policies, "ListPlaybackRestrictionPolicies", ::AWS::IVS::ListPlaybackRestrictionPoliciesRequest, ::AWS::IVS::ListPlaybackRestrictionPoliciesResponse, "POST", "/ListPlaybackRestrictionPolicies",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ValidationException]

    # Gets summary information about all recording configurations in your
    # account, in the Amazon Web Services region where the API request is
    # processed.
    rest_operation list_recording_configurations, "ListRecordingConfigurations", ::AWS::IVS::ListRecordingConfigurationsRequest, ::AWS::IVS::ListRecordingConfigurationsResponse, "POST", "/ListRecordingConfigurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException]

    # Gets summary information about stream keys for the specified channel.
    rest_operation list_stream_keys, "ListStreamKeys", ::AWS::IVS::ListStreamKeysRequest, ::AWS::IVS::ListStreamKeysResponse, "POST", "/ListStreamKeys",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets summary information about live streams in your account, in the
    # Amazon Web Services region where the API request is processed.
    rest_operation list_streams, "ListStreams", ::AWS::IVS::ListStreamsRequest, ::AWS::IVS::ListStreamsResponse, "POST", "/ListStreams",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ValidationException]

    # Gets a summary of current and previous streams for a specified channel
    # in your account, in the AWS region where the API request is processed.
    rest_operation list_stream_sessions, "ListStreamSessions", ::AWS::IVS::ListStreamSessionsRequest, ::AWS::IVS::ListStreamSessionsResponse, "POST", "/ListStreamSessions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException]

    # Gets information about Amazon Web Services tags for the specified ARN.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::IVS::ListTagsForResourceRequest, ::AWS::IVS::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Inserts metadata into the active stream of the specified channel. At
    # most 5 requests per second per channel are allowed, each with a
    # maximum 1 KB payload. (If 5 TPS is not sufficient for your needs, we
    # recommend batching your data into a single PutMetadata call.) At most
    # 155 requests per second per account are allowed. Also see [Embedding
    # Metadata within a Video
    # Stream](https://docs.aws.amazon.com/ivs/latest/userguide/metadata.html)
    # in the *Amazon IVS User Guide*.
    rest_operation put_metadata, "PutMetadata", ::AWS::IVS::PutMetadataRequest, nil, "POST", "/PutMetadata", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ChannelNotBroadcasting, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Starts the process of revoking the viewer session associated with a
    # specified channel ARN and viewer ID. Optionally, you can provide a
    # version to revoke viewer sessions less than and including that
    # version. For instructions on associating a viewer ID with a viewer
    # session, see [Setting Up Private
    # Channels](https://docs.aws.amazon.com/ivs/latest/userguide/private-channels.html).
    rest_operation start_viewer_session_revocation, "StartViewerSessionRevocation", ::AWS::IVS::StartViewerSessionRevocationRequest, ::AWS::IVS::StartViewerSessionRevocationResponse, "POST", "/StartViewerSessionRevocation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, PendingVerification, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disconnects the incoming RTMPS stream for the specified channel. Can
    # be used in conjunction with DeleteStreamKey to prevent further
    # streaming to a channel.
    #
    # **Note:**
    #
    # Many streaming client-software libraries automatically reconnect a
    # dropped RTMPS session, so to stop the stream permanently, you may want
    # to first revoke the `streamKey` attached to the channel.
    rest_operation stop_stream, "StopStream", ::AWS::IVS::StopStreamRequest, ::AWS::IVS::StopStreamResponse, "POST", "/StopStream",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ChannelNotBroadcasting, ResourceNotFoundException, StreamUnavailable, ValidationException]

    # Adds or updates tags for the Amazon Web Services resource with the
    # specified ARN.
    rest_operation tag_resource, "TagResource", ::AWS::IVS::TagResourceRequest, ::AWS::IVS::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes tags from the resource with the specified ARN.
    rest_operation untag_resource, "UntagResource", ::AWS::IVS::UntagResourceRequest, ::AWS::IVS::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates a specified ad configuration.
    rest_operation update_ad_configuration, "UpdateAdConfiguration", ::AWS::IVS::UpdateAdConfigurationRequest, ::AWS::IVS::UpdateAdConfigurationResponse, "POST", "/UpdateAdConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, PendingVerification, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates a channel's configuration. Live channels cannot be updated.
    # You must stop the ongoing stream, update the channel, and restart the
    # stream for the changes to take effect.
    rest_operation update_channel, "UpdateChannel", ::AWS::IVS::UpdateChannelRequest, ::AWS::IVS::UpdateChannelResponse, "POST", "/UpdateChannel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates a specified failover slate configuration.
    rest_operation update_failover_slate_configuration, "UpdateFailoverSlateConfiguration", ::AWS::IVS::UpdateFailoverSlateConfigurationRequest, ::AWS::IVS::UpdateFailoverSlateConfigurationResponse, "POST", "/UpdateFailoverSlateConfiguration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates a specified playback restriction policy.
    rest_operation update_playback_restriction_policy, "UpdatePlaybackRestrictionPolicy", ::AWS::IVS::UpdatePlaybackRestrictionPolicyRequest, ::AWS::IVS::UpdatePlaybackRestrictionPolicyResponse, "POST", "/UpdatePlaybackRestrictionPolicy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, PendingVerification, ResourceNotFoundException, ValidationException]

    def list_ad_configurations_pages(input : ListAdConfigurationsRequest) : ::Iterator(ListAdConfigurationsResponse)
      Paginators::ListAdConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_ad_configurations_pages, ListAdConfigurationsRequest, ::Iterator(ListAdConfigurationsResponse))

    def list_ad_configurations_each_item(input : ListAdConfigurationsRequest) : ::Iterator(AdConfigurationSummary)
      list_ad_configurations_pages(input).flat_map do |page|
        page.ad_configurations || ::Array(AdConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_ad_configurations_each_item, ListAdConfigurationsRequest, ::Iterator(AdConfigurationSummary))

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

    def list_failover_slate_configurations_pages(input : ListFailoverSlateConfigurationsRequest) : ::Iterator(ListFailoverSlateConfigurationsResponse)
      Paginators::ListFailoverSlateConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_failover_slate_configurations_pages, ListFailoverSlateConfigurationsRequest, ::Iterator(ListFailoverSlateConfigurationsResponse))

    def list_failover_slate_configurations_each_item(input : ListFailoverSlateConfigurationsRequest) : ::Iterator(FailoverSlateConfigurationSummary)
      list_failover_slate_configurations_pages(input).flat_map do |page|
        page.failover_slate_configurations || ::Array(FailoverSlateConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_failover_slate_configurations_each_item, ListFailoverSlateConfigurationsRequest, ::Iterator(FailoverSlateConfigurationSummary))

    def list_playback_key_pairs_pages(input : ListPlaybackKeyPairsRequest) : ::Iterator(ListPlaybackKeyPairsResponse)
      Paginators::ListPlaybackKeyPairs.new(self, input)
    end

    define_kwargs_overload(:list_playback_key_pairs_pages, ListPlaybackKeyPairsRequest, ::Iterator(ListPlaybackKeyPairsResponse))

    def list_playback_key_pairs_each_item(input : ListPlaybackKeyPairsRequest) : ::Iterator(PlaybackKeyPairSummary)
      list_playback_key_pairs_pages(input).flat_map do |page|
        page.key_pairs || ::Array(PlaybackKeyPairSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_playback_key_pairs_each_item, ListPlaybackKeyPairsRequest, ::Iterator(PlaybackKeyPairSummary))

    def list_playback_restriction_policies_pages(input : ListPlaybackRestrictionPoliciesRequest) : ::Iterator(ListPlaybackRestrictionPoliciesResponse)
      Paginators::ListPlaybackRestrictionPolicies.new(self, input)
    end

    define_kwargs_overload(:list_playback_restriction_policies_pages, ListPlaybackRestrictionPoliciesRequest, ::Iterator(ListPlaybackRestrictionPoliciesResponse))

    def list_playback_restriction_policies_each_item(input : ListPlaybackRestrictionPoliciesRequest) : ::Iterator(PlaybackRestrictionPolicySummary)
      list_playback_restriction_policies_pages(input).flat_map do |page|
        page.playback_restriction_policies || ::Array(PlaybackRestrictionPolicySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_playback_restriction_policies_each_item, ListPlaybackRestrictionPoliciesRequest, ::Iterator(PlaybackRestrictionPolicySummary))

    def list_recording_configurations_pages(input : ListRecordingConfigurationsRequest) : ::Iterator(ListRecordingConfigurationsResponse)
      Paginators::ListRecordingConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_recording_configurations_pages, ListRecordingConfigurationsRequest, ::Iterator(ListRecordingConfigurationsResponse))

    def list_recording_configurations_each_item(input : ListRecordingConfigurationsRequest) : ::Iterator(RecordingConfigurationSummary)
      list_recording_configurations_pages(input).flat_map do |page|
        page.recording_configurations || ::Array(RecordingConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recording_configurations_each_item, ListRecordingConfigurationsRequest, ::Iterator(RecordingConfigurationSummary))

    def list_stream_keys_pages(input : ListStreamKeysRequest) : ::Iterator(ListStreamKeysResponse)
      Paginators::ListStreamKeys.new(self, input)
    end

    define_kwargs_overload(:list_stream_keys_pages, ListStreamKeysRequest, ::Iterator(ListStreamKeysResponse))

    def list_stream_keys_each_item(input : ListStreamKeysRequest) : ::Iterator(StreamKeySummary)
      list_stream_keys_pages(input).flat_map do |page|
        page.stream_keys || ::Array(StreamKeySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stream_keys_each_item, ListStreamKeysRequest, ::Iterator(StreamKeySummary))

    def list_streams_pages(input : ListStreamsRequest) : ::Iterator(ListStreamsResponse)
      Paginators::ListStreams.new(self, input)
    end

    define_kwargs_overload(:list_streams_pages, ListStreamsRequest, ::Iterator(ListStreamsResponse))

    def list_streams_each_item(input : ListStreamsRequest) : ::Iterator(StreamSummary)
      list_streams_pages(input).flat_map do |page|
        page.streams || ::Array(StreamSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_streams_each_item, ListStreamsRequest, ::Iterator(StreamSummary))

    def list_stream_sessions_pages(input : ListStreamSessionsRequest) : ::Iterator(ListStreamSessionsResponse)
      Paginators::ListStreamSessions.new(self, input)
    end

    define_kwargs_overload(:list_stream_sessions_pages, ListStreamSessionsRequest, ::Iterator(ListStreamSessionsResponse))

    def list_stream_sessions_each_item(input : ListStreamSessionsRequest) : ::Iterator(StreamSessionSummary)
      list_stream_sessions_pages(input).flat_map do |page|
        page.stream_sessions || ::Array(StreamSessionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stream_sessions_each_item, ListStreamSessionsRequest, ::Iterator(StreamSessionSummary))
    OPERATIONS = {
      {name: :batch_get_channel, input: BatchGetChannelRequest, output: BatchGetChannelResponse, kind: :request},
      {name: :batch_get_stream_key, input: BatchGetStreamKeyRequest, output: BatchGetStreamKeyResponse, kind: :request},
      {name: :batch_start_viewer_session_revocation, input: BatchStartViewerSessionRevocationRequest, output: BatchStartViewerSessionRevocationResponse, kind: :request},
      {name: :create_ad_configuration, input: CreateAdConfigurationRequest, output: CreateAdConfigurationResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :create_failover_slate_configuration, input: CreateFailoverSlateConfigurationRequest, output: CreateFailoverSlateConfigurationResponse, kind: :request},
      {name: :create_playback_restriction_policy, input: CreatePlaybackRestrictionPolicyRequest, output: CreatePlaybackRestrictionPolicyResponse, kind: :request},
      {name: :create_recording_configuration, input: CreateRecordingConfigurationRequest, output: CreateRecordingConfigurationResponse, kind: :request},
      {name: :create_stream_key, input: CreateStreamKeyRequest, output: CreateStreamKeyResponse, kind: :request},
      {name: :delete_ad_configuration, input: DeleteAdConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_channel, input: DeleteChannelRequest, output: Nil, kind: :request},
      {name: :delete_failover_slate_configuration, input: DeleteFailoverSlateConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_playback_key_pair, input: DeletePlaybackKeyPairRequest, output: DeletePlaybackKeyPairResponse, kind: :request},
      {name: :delete_playback_restriction_policy, input: DeletePlaybackRestrictionPolicyRequest, output: Nil, kind: :request},
      {name: :delete_recording_configuration, input: DeleteRecordingConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_stream_key, input: DeleteStreamKeyRequest, output: Nil, kind: :request},
      {name: :get_ad_configuration, input: GetAdConfigurationRequest, output: GetAdConfigurationResponse, kind: :request},
      {name: :get_channel, input: GetChannelRequest, output: GetChannelResponse, kind: :request},
      {name: :get_failover_slate_configuration, input: GetFailoverSlateConfigurationRequest, output: GetFailoverSlateConfigurationResponse, kind: :request},
      {name: :get_playback_key_pair, input: GetPlaybackKeyPairRequest, output: GetPlaybackKeyPairResponse, kind: :request},
      {name: :get_playback_restriction_policy, input: GetPlaybackRestrictionPolicyRequest, output: GetPlaybackRestrictionPolicyResponse, kind: :request},
      {name: :get_recording_configuration, input: GetRecordingConfigurationRequest, output: GetRecordingConfigurationResponse, kind: :request},
      {name: :get_stream, input: GetStreamRequest, output: GetStreamResponse, kind: :request},
      {name: :get_stream_key, input: GetStreamKeyRequest, output: GetStreamKeyResponse, kind: :request},
      {name: :get_stream_session, input: GetStreamSessionRequest, output: GetStreamSessionResponse, kind: :request},
      {name: :import_playback_key_pair, input: ImportPlaybackKeyPairRequest, output: ImportPlaybackKeyPairResponse, kind: :request},
      {name: :insert_ad_break, input: InsertAdBreakRequest, output: InsertAdBreakResponse, kind: :request},
      {name: :list_ad_configurations, input: ListAdConfigurationsRequest, output: ListAdConfigurationsResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :list_failover_slate_configurations, input: ListFailoverSlateConfigurationsRequest, output: ListFailoverSlateConfigurationsResponse, kind: :request},
      {name: :list_playback_key_pairs, input: ListPlaybackKeyPairsRequest, output: ListPlaybackKeyPairsResponse, kind: :request},
      {name: :list_playback_restriction_policies, input: ListPlaybackRestrictionPoliciesRequest, output: ListPlaybackRestrictionPoliciesResponse, kind: :request},
      {name: :list_recording_configurations, input: ListRecordingConfigurationsRequest, output: ListRecordingConfigurationsResponse, kind: :request},
      {name: :list_stream_keys, input: ListStreamKeysRequest, output: ListStreamKeysResponse, kind: :request},
      {name: :list_streams, input: ListStreamsRequest, output: ListStreamsResponse, kind: :request},
      {name: :list_stream_sessions, input: ListStreamSessionsRequest, output: ListStreamSessionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_metadata, input: PutMetadataRequest, output: Nil, kind: :request},
      {name: :start_viewer_session_revocation, input: StartViewerSessionRevocationRequest, output: StartViewerSessionRevocationResponse, kind: :request},
      {name: :stop_stream, input: StopStreamRequest, output: StopStreamResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_ad_configuration, input: UpdateAdConfigurationRequest, output: UpdateAdConfigurationResponse, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :update_failover_slate_configuration, input: UpdateFailoverSlateConfigurationRequest, output: UpdateFailoverSlateConfigurationResponse, kind: :request},
      {name: :update_playback_restriction_policy, input: UpdatePlaybackRestrictionPolicyRequest, output: UpdatePlaybackRestrictionPolicyResponse, kind: :request},
    }
  end
end
