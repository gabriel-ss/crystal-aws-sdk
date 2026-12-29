require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaTailor
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("api.mediatailor", config, signing_name: "mediatailor", sdk_id: "MediaTailor")
    end

    # Defines where AWS Elemental MediaTailor sends logs for the playback
    # configuration.
    rest_operation configure_logs_for_playback_configuration, "ConfigureLogsForPlaybackConfiguration", ::AWS::MediaTailor::ConfigureLogsForPlaybackConfigurationRequest, ::AWS::MediaTailor::ConfigureLogsForPlaybackConfigurationResponse, "PUT", "/configureLogs/playbackConfiguration",
      body: input.to_json, content_type: "application/json"

    # Lists the alerts that are associated with a MediaTailor channel
    # assembly resource.
    rest_operation list_alerts, "ListAlerts", ::AWS::MediaTailor::ListAlertsRequest, ::AWS::MediaTailor::ListAlertsResponse, "GET", "/alerts"

    # A list of tags that are associated with this resource. Tags are
    # key-value pairs that you can associate with Amazon resources to help
    # with organization, access control, and cost tracking. For more
    # information, see [Tagging AWS Elemental MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::MediaTailor::ListTagsForResourceRequest, ::AWS::MediaTailor::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException]

    # The resource to tag. Tags are key-value pairs that you can associate
    # with Amazon resources to help with organization, access control, and
    # cost tracking. For more information, see [Tagging AWS Elemental
    # MediaTailor
    # Resources](https://docs.aws.amazon.com/mediatailor/latest/ug/tagging.html).
    rest_operation tag_resource, "TagResource", ::AWS::MediaTailor::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException]

    # The resource to untag.
    rest_operation untag_resource, "UntagResource", ::AWS::MediaTailor::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestException]

    # Describes a channel. For information about MediaTailor channels, see
    # [Working with
    # channels](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-channels.html)
    # in the *MediaTailor User Guide*.
    rest_operation describe_channel, "DescribeChannel", ::AWS::MediaTailor::DescribeChannelRequest, ::AWS::MediaTailor::DescribeChannelResponse, "GET", "/channel/{ChannelName}", path_shape: "DescribeChannelRequest"

    # Updates a channel. For information about MediaTailor channels, see
    # [Working with
    # channels](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-channels.html)
    # in the *MediaTailor User Guide*.
    rest_operation update_channel, "UpdateChannel", ::AWS::MediaTailor::UpdateChannelRequest, ::AWS::MediaTailor::UpdateChannelResponse, "PUT", "/channel/{ChannelName}", path_shape: "UpdateChannelRequest",
      body: input.to_json, content_type: "application/json"

    # Deletes a channel. For information about MediaTailor channels, see
    # [Working with
    # channels](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-channels.html)
    # in the *MediaTailor User Guide*.
    rest_operation delete_channel, "DeleteChannel", ::AWS::MediaTailor::DeleteChannelRequest, ::AWS::MediaTailor::DeleteChannelResponse, "DELETE", "/channel/{ChannelName}", path_shape: "DeleteChannelRequest"

    # Creates a channel. For information about MediaTailor channels, see
    # [Working with
    # channels](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-channels.html)
    # in the *MediaTailor User Guide*.
    rest_operation create_channel, "CreateChannel", ::AWS::MediaTailor::CreateChannelRequest, ::AWS::MediaTailor::CreateChannelResponse, "POST", "/channel/{ChannelName}", path_shape: "CreateChannelRequest",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about the channels that are associated with the
    # current AWS account.
    rest_operation list_channels, "ListChannels", ::AWS::MediaTailor::ListChannelsRequest, ::AWS::MediaTailor::ListChannelsResponse, "GET", "/channels"

    # Configures Amazon CloudWatch log settings for a channel.
    rest_operation configure_logs_for_channel, "ConfigureLogsForChannel", ::AWS::MediaTailor::ConfigureLogsForChannelRequest, ::AWS::MediaTailor::ConfigureLogsForChannelResponse, "PUT", "/configureLogs/channel",
      body: input.to_json, content_type: "application/json"

    # Retrieves information about your channel's schedule.
    rest_operation get_channel_schedule, "GetChannelSchedule", ::AWS::MediaTailor::GetChannelScheduleRequest, ::AWS::MediaTailor::GetChannelScheduleResponse, "GET", "/channel/{ChannelName}/schedule", path_shape: "GetChannelScheduleRequest"

    # Starts a channel. For information about MediaTailor channels, see
    # [Working with
    # channels](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-channels.html)
    # in the *MediaTailor User Guide*.
    rest_operation start_channel, "StartChannel", ::AWS::MediaTailor::StartChannelRequest, ::AWS::MediaTailor::StartChannelResponse, "PUT", "/channel/{ChannelName}/start", path_shape: "StartChannelRequest"

    # Stops a channel. For information about MediaTailor channels, see
    # [Working with
    # channels](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-channels.html)
    # in the *MediaTailor User Guide*.
    rest_operation stop_channel, "StopChannel", ::AWS::MediaTailor::StopChannelRequest, ::AWS::MediaTailor::StopChannelResponse, "PUT", "/channel/{ChannelName}/stop", path_shape: "StopChannelRequest"

    # Returns the channel's IAM policy. IAM policies are used to control
    # access to your channel.
    rest_operation get_channel_policy, "GetChannelPolicy", ::AWS::MediaTailor::GetChannelPolicyRequest, ::AWS::MediaTailor::GetChannelPolicyResponse, "GET", "/channel/{ChannelName}/policy", path_shape: "GetChannelPolicyRequest"

    # The channel policy to delete.
    rest_operation delete_channel_policy, "DeleteChannelPolicy", ::AWS::MediaTailor::DeleteChannelPolicyRequest, ::AWS::MediaTailor::DeleteChannelPolicyResponse, "DELETE", "/channel/{ChannelName}/policy", path_shape: "DeleteChannelPolicyRequest"

    # Creates an IAM policy for the channel. IAM policies are used to
    # control access to your channel.
    rest_operation put_channel_policy, "PutChannelPolicy", ::AWS::MediaTailor::PutChannelPolicyRequest, ::AWS::MediaTailor::PutChannelPolicyResponse, "PUT", "/channel/{ChannelName}/policy", path_shape: "PutChannelPolicyRequest",
      body: input.to_json, content_type: "application/json"

    # Describes a program within a channel. For information about programs,
    # see [Working with
    # programs](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-programs.html)
    # in the *MediaTailor User Guide*.
    rest_operation describe_program, "DescribeProgram", ::AWS::MediaTailor::DescribeProgramRequest, ::AWS::MediaTailor::DescribeProgramResponse, "GET", "/channel/{ChannelName}/program/{ProgramName}", path_shape: "DescribeProgramRequest"

    # Updates a program within a channel.
    rest_operation update_program, "UpdateProgram", ::AWS::MediaTailor::UpdateProgramRequest, ::AWS::MediaTailor::UpdateProgramResponse, "PUT", "/channel/{ChannelName}/program/{ProgramName}", path_shape: "UpdateProgramRequest",
      body: input.to_json, content_type: "application/json"

    # Deletes a program within a channel. For information about programs,
    # see [Working with
    # programs](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-programs.html)
    # in the *MediaTailor User Guide*.
    rest_operation delete_program, "DeleteProgram", ::AWS::MediaTailor::DeleteProgramRequest, ::AWS::MediaTailor::DeleteProgramResponse, "DELETE", "/channel/{ChannelName}/program/{ProgramName}", path_shape: "DeleteProgramRequest"

    # Creates a program within a channel. For information about programs,
    # see [Working with
    # programs](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-programs.html)
    # in the *MediaTailor User Guide*.
    rest_operation create_program, "CreateProgram", ::AWS::MediaTailor::CreateProgramRequest, ::AWS::MediaTailor::CreateProgramResponse, "POST", "/channel/{ChannelName}/program/{ProgramName}", path_shape: "CreateProgramRequest",
      body: input.to_json, content_type: "application/json"

    # Retrieves the configuration and metadata for a function. For more
    # information about functions, see [Working with
    # functions](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions.html)
    # in the *MediaTailor User Guide*.
    rest_operation get_function, "GetFunction", ::AWS::MediaTailor::GetFunctionRequest, ::AWS::MediaTailor::GetFunctionResponse, "GET", "/function/{FunctionId}", path_shape: "GetFunctionRequest"

    # Deletes a function. MediaTailor prevents deletion of a function that
    # is still referenced by a playback configuration or by another
    # function. Remove all references before deleting. For more information
    # about functions, see [Working with
    # functions](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions.html)
    # in the *MediaTailor User Guide*.
    rest_operation delete_function, "DeleteFunction", ::AWS::MediaTailor::DeleteFunctionRequest, ::AWS::MediaTailor::DeleteFunctionResponse, "DELETE", "/function/{FunctionId}", path_shape: "DeleteFunctionRequest"

    # Creates or updates a function. A function defines reusable logic that
    # MediaTailor executes at lifecycle hooks during ad insertion. For more
    # information about functions, see [Working with
    # functions](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions.html)
    # in the *MediaTailor User Guide*.
    rest_operation put_function, "PutFunction", ::AWS::MediaTailor::PutFunctionRequest, ::AWS::MediaTailor::PutFunctionResponse, "PUT", "/function/{FunctionId}", path_shape: "PutFunctionRequest",
      body: input.to_json, content_type: "application/json"

    # Retrieves all functions associated with your AWS account in the
    # current Region. For more information about functions, see [Working
    # with
    # functions](https://docs.aws.amazon.com/mediatailor/latest/ug/monetization-functions.html)
    # in the *MediaTailor User Guide*.
    rest_operation list_functions, "ListFunctions", ::AWS::MediaTailor::ListFunctionsRequest, ::AWS::MediaTailor::ListFunctionsResponse, "GET", "/functions"

    # The live source to describe.
    rest_operation describe_live_source, "DescribeLiveSource", ::AWS::MediaTailor::DescribeLiveSourceRequest, ::AWS::MediaTailor::DescribeLiveSourceResponse, "GET", "/sourceLocation/{SourceLocationName}/liveSource/{LiveSourceName}", path_shape: "DescribeLiveSourceRequest"

    # Updates a live source's configuration.
    rest_operation update_live_source, "UpdateLiveSource", ::AWS::MediaTailor::UpdateLiveSourceRequest, ::AWS::MediaTailor::UpdateLiveSourceResponse, "PUT", "/sourceLocation/{SourceLocationName}/liveSource/{LiveSourceName}", path_shape: "UpdateLiveSourceRequest",
      body: input.to_json, content_type: "application/json"

    # The live source to delete.
    rest_operation delete_live_source, "DeleteLiveSource", ::AWS::MediaTailor::DeleteLiveSourceRequest, ::AWS::MediaTailor::DeleteLiveSourceResponse, "DELETE", "/sourceLocation/{SourceLocationName}/liveSource/{LiveSourceName}", path_shape: "DeleteLiveSourceRequest"

    # The live source configuration.
    rest_operation create_live_source, "CreateLiveSource", ::AWS::MediaTailor::CreateLiveSourceRequest, ::AWS::MediaTailor::CreateLiveSourceResponse, "POST", "/sourceLocation/{SourceLocationName}/liveSource/{LiveSourceName}", path_shape: "CreateLiveSourceRequest",
      body: input.to_json, content_type: "application/json"

    # Lists the live sources contained in a source location. A source
    # represents a piece of content.
    rest_operation list_live_sources, "ListLiveSources", ::AWS::MediaTailor::ListLiveSourcesRequest, ::AWS::MediaTailor::ListLiveSourcesResponse, "GET", "/sourceLocation/{SourceLocationName}/liveSources", path_shape: "ListLiveSourcesRequest"

    # Retrieves a playback configuration. For information about MediaTailor
    # configurations, see [Working with configurations in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/configurations.html).
    rest_operation get_playback_configuration, "GetPlaybackConfiguration", ::AWS::MediaTailor::GetPlaybackConfigurationRequest, ::AWS::MediaTailor::GetPlaybackConfigurationResponse, "GET", "/playbackConfiguration/{Name}", path_shape: "GetPlaybackConfigurationRequest"

    # Deletes a playback configuration. For information about MediaTailor
    # configurations, see [Working with configurations in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/configurations.html).
    rest_operation delete_playback_configuration, "DeletePlaybackConfiguration", ::AWS::MediaTailor::DeletePlaybackConfigurationRequest, ::AWS::MediaTailor::DeletePlaybackConfigurationResponse, "DELETE", "/playbackConfiguration/{Name}", path_shape: "DeletePlaybackConfigurationRequest"

    # Creates a playback configuration. For information about MediaTailor
    # configurations, see [Working with configurations in AWS Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/configurations.html).
    rest_operation put_playback_configuration, "PutPlaybackConfiguration", ::AWS::MediaTailor::PutPlaybackConfigurationRequest, ::AWS::MediaTailor::PutPlaybackConfigurationResponse, "PUT", "/playbackConfiguration",
      body: input.to_json, content_type: "application/json"

    # Retrieves existing playback configurations. For information about
    # MediaTailor configurations, see [Working with Configurations in AWS
    # Elemental
    # MediaTailor](https://docs.aws.amazon.com/mediatailor/latest/ug/configurations.html).
    rest_operation list_playback_configurations, "ListPlaybackConfigurations", ::AWS::MediaTailor::ListPlaybackConfigurationsRequest, ::AWS::MediaTailor::ListPlaybackConfigurationsResponse, "GET", "/playbackConfigurations"

    # Retrieves a prefetch schedule for a playback configuration. A prefetch
    # schedule allows you to tell MediaTailor to fetch and prepare certain
    # ads before an ad break happens. For more information about ad
    # prefetching, see [Using ad
    # prefetching](https://docs.aws.amazon.com/mediatailor/latest/ug/prefetching-ads.html)
    # in the *MediaTailor User Guide*.
    rest_operation get_prefetch_schedule, "GetPrefetchSchedule", ::AWS::MediaTailor::GetPrefetchScheduleRequest, ::AWS::MediaTailor::GetPrefetchScheduleResponse, "GET", "/prefetchSchedule/{PlaybackConfigurationName}/{Name}", path_shape: "GetPrefetchScheduleRequest"

    # Deletes a prefetch schedule for a specific playback configuration. If
    # you call `DeletePrefetchSchedule` on an expired prefetch schedule,
    # MediaTailor returns an HTTP 404 status code. For more information
    # about ad prefetching, see [Using ad
    # prefetching](https://docs.aws.amazon.com/mediatailor/latest/ug/prefetching-ads.html)
    # in the *MediaTailor User Guide*.
    rest_operation delete_prefetch_schedule, "DeletePrefetchSchedule", ::AWS::MediaTailor::DeletePrefetchScheduleRequest, ::AWS::MediaTailor::DeletePrefetchScheduleResponse, "DELETE", "/prefetchSchedule/{PlaybackConfigurationName}/{Name}", path_shape: "DeletePrefetchScheduleRequest"

    # Creates a prefetch schedule for a playback configuration. A prefetch
    # schedule allows you to tell MediaTailor to fetch and prepare certain
    # ads before an ad break happens. For more information about ad
    # prefetching, see [Using ad
    # prefetching](https://docs.aws.amazon.com/mediatailor/latest/ug/prefetching-ads.html)
    # in the *MediaTailor User Guide*.
    rest_operation create_prefetch_schedule, "CreatePrefetchSchedule", ::AWS::MediaTailor::CreatePrefetchScheduleRequest, ::AWS::MediaTailor::CreatePrefetchScheduleResponse, "POST", "/prefetchSchedule/{PlaybackConfigurationName}/{Name}", path_shape: "CreatePrefetchScheduleRequest",
      body: input.to_json, content_type: "application/json"

    # Lists the prefetch schedules for a playback configuration.
    rest_operation list_prefetch_schedules, "ListPrefetchSchedules", ::AWS::MediaTailor::ListPrefetchSchedulesRequest, ::AWS::MediaTailor::ListPrefetchSchedulesResponse, "POST", "/prefetchSchedule/{PlaybackConfigurationName}", path_shape: "ListPrefetchSchedulesRequest",
      body: input.to_json, content_type: "application/json"

    # Describes a source location. A source location is a container for
    # sources. For more information about source locations, see [Working
    # with source
    # locations](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-source-locations.html)
    # in the *MediaTailor User Guide*.
    rest_operation describe_source_location, "DescribeSourceLocation", ::AWS::MediaTailor::DescribeSourceLocationRequest, ::AWS::MediaTailor::DescribeSourceLocationResponse, "GET", "/sourceLocation/{SourceLocationName}", path_shape: "DescribeSourceLocationRequest"

    # Updates a source location. A source location is a container for
    # sources. For more information about source locations, see [Working
    # with source
    # locations](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-source-locations.html)
    # in the *MediaTailor User Guide*.
    rest_operation update_source_location, "UpdateSourceLocation", ::AWS::MediaTailor::UpdateSourceLocationRequest, ::AWS::MediaTailor::UpdateSourceLocationResponse, "PUT", "/sourceLocation/{SourceLocationName}", path_shape: "UpdateSourceLocationRequest",
      body: input.to_json, content_type: "application/json"

    # Deletes a source location. A source location is a container for
    # sources. For more information about source locations, see [Working
    # with source
    # locations](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-source-locations.html)
    # in the *MediaTailor User Guide*.
    rest_operation delete_source_location, "DeleteSourceLocation", ::AWS::MediaTailor::DeleteSourceLocationRequest, ::AWS::MediaTailor::DeleteSourceLocationResponse, "DELETE", "/sourceLocation/{SourceLocationName}", path_shape: "DeleteSourceLocationRequest"

    # Creates a source location. A source location is a container for
    # sources. For more information about source locations, see [Working
    # with source
    # locations](https://docs.aws.amazon.com/mediatailor/latest/ug/channel-assembly-source-locations.html)
    # in the *MediaTailor User Guide*.
    rest_operation create_source_location, "CreateSourceLocation", ::AWS::MediaTailor::CreateSourceLocationRequest, ::AWS::MediaTailor::CreateSourceLocationResponse, "POST", "/sourceLocation/{SourceLocationName}", path_shape: "CreateSourceLocationRequest",
      body: input.to_json, content_type: "application/json"

    # Lists the source locations for a channel. A source location defines
    # the host server URL, and contains a list of sources.
    rest_operation list_source_locations, "ListSourceLocations", ::AWS::MediaTailor::ListSourceLocationsRequest, ::AWS::MediaTailor::ListSourceLocationsResponse, "GET", "/sourceLocations"

    # Provides details about a specific video on demand (VOD) source in a
    # specific source location.
    rest_operation describe_vod_source, "DescribeVodSource", ::AWS::MediaTailor::DescribeVodSourceRequest, ::AWS::MediaTailor::DescribeVodSourceResponse, "GET", "/sourceLocation/{SourceLocationName}/vodSource/{VodSourceName}", path_shape: "DescribeVodSourceRequest"

    # Updates a VOD source's configuration.
    rest_operation update_vod_source, "UpdateVodSource", ::AWS::MediaTailor::UpdateVodSourceRequest, ::AWS::MediaTailor::UpdateVodSourceResponse, "PUT", "/sourceLocation/{SourceLocationName}/vodSource/{VodSourceName}", path_shape: "UpdateVodSourceRequest",
      body: input.to_json, content_type: "application/json"

    # The video on demand (VOD) source to delete.
    rest_operation delete_vod_source, "DeleteVodSource", ::AWS::MediaTailor::DeleteVodSourceRequest, ::AWS::MediaTailor::DeleteVodSourceResponse, "DELETE", "/sourceLocation/{SourceLocationName}/vodSource/{VodSourceName}", path_shape: "DeleteVodSourceRequest"

    # The VOD source configuration parameters.
    rest_operation create_vod_source, "CreateVodSource", ::AWS::MediaTailor::CreateVodSourceRequest, ::AWS::MediaTailor::CreateVodSourceResponse, "POST", "/sourceLocation/{SourceLocationName}/vodSource/{VodSourceName}", path_shape: "CreateVodSourceRequest",
      body: input.to_json, content_type: "application/json"

    # Lists the VOD sources contained in a source location. A source
    # represents a piece of content.
    rest_operation list_vod_sources, "ListVodSources", ::AWS::MediaTailor::ListVodSourcesRequest, ::AWS::MediaTailor::ListVodSourcesResponse, "GET", "/sourceLocation/{SourceLocationName}/vodSources", path_shape: "ListVodSourcesRequest"

    def list_alerts_pages(input : ListAlertsRequest) : ::Iterator(ListAlertsResponse)
      Paginators::ListAlerts.new(self, input)
    end

    define_kwargs_overload(:list_alerts_pages, ListAlertsRequest, ::Iterator(ListAlertsResponse))

    def list_alerts_each_item(input : ListAlertsRequest) : ::Iterator(Alert)
      list_alerts_pages(input).flat_map do |page|
        page.items || ::Array(Alert?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_alerts_each_item, ListAlertsRequest, ::Iterator(Alert))

    def list_channels_pages(input : ListChannelsRequest) : ::Iterator(ListChannelsResponse)
      Paginators::ListChannels.new(self, input)
    end

    define_kwargs_overload(:list_channels_pages, ListChannelsRequest, ::Iterator(ListChannelsResponse))

    def list_channels_each_item(input : ListChannelsRequest) : ::Iterator(Channel)
      list_channels_pages(input).flat_map do |page|
        page.items || ::Array(Channel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_each_item, ListChannelsRequest, ::Iterator(Channel))

    def get_channel_schedule_pages(input : GetChannelScheduleRequest) : ::Iterator(GetChannelScheduleResponse)
      Paginators::GetChannelSchedule.new(self, input)
    end

    define_kwargs_overload(:get_channel_schedule_pages, GetChannelScheduleRequest, ::Iterator(GetChannelScheduleResponse))

    def get_channel_schedule_each_item(input : GetChannelScheduleRequest) : ::Iterator(ScheduleEntry)
      get_channel_schedule_pages(input).flat_map do |page|
        page.items || ::Array(ScheduleEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_channel_schedule_each_item, GetChannelScheduleRequest, ::Iterator(ScheduleEntry))

    def list_functions_pages(input : ListFunctionsRequest) : ::Iterator(ListFunctionsResponse)
      Paginators::ListFunctions.new(self, input)
    end

    define_kwargs_overload(:list_functions_pages, ListFunctionsRequest, ::Iterator(ListFunctionsResponse))

    def list_functions_each_item(input : ListFunctionsRequest) : ::Iterator(Function)
      list_functions_pages(input).flat_map do |page|
        page.items || ::Array(Function?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_functions_each_item, ListFunctionsRequest, ::Iterator(Function))

    def list_live_sources_pages(input : ListLiveSourcesRequest) : ::Iterator(ListLiveSourcesResponse)
      Paginators::ListLiveSources.new(self, input)
    end

    define_kwargs_overload(:list_live_sources_pages, ListLiveSourcesRequest, ::Iterator(ListLiveSourcesResponse))

    def list_live_sources_each_item(input : ListLiveSourcesRequest) : ::Iterator(LiveSource)
      list_live_sources_pages(input).flat_map do |page|
        page.items || ::Array(LiveSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_live_sources_each_item, ListLiveSourcesRequest, ::Iterator(LiveSource))

    def list_playback_configurations_pages(input : ListPlaybackConfigurationsRequest) : ::Iterator(ListPlaybackConfigurationsResponse)
      Paginators::ListPlaybackConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_playback_configurations_pages, ListPlaybackConfigurationsRequest, ::Iterator(ListPlaybackConfigurationsResponse))

    def list_playback_configurations_each_item(input : ListPlaybackConfigurationsRequest) : ::Iterator(PlaybackConfiguration)
      list_playback_configurations_pages(input).flat_map do |page|
        page.items || ::Array(PlaybackConfiguration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_playback_configurations_each_item, ListPlaybackConfigurationsRequest, ::Iterator(PlaybackConfiguration))

    def list_prefetch_schedules_pages(input : ListPrefetchSchedulesRequest) : ::Iterator(ListPrefetchSchedulesResponse)
      Paginators::ListPrefetchSchedules.new(self, input)
    end

    define_kwargs_overload(:list_prefetch_schedules_pages, ListPrefetchSchedulesRequest, ::Iterator(ListPrefetchSchedulesResponse))

    def list_prefetch_schedules_each_item(input : ListPrefetchSchedulesRequest) : ::Iterator(PrefetchSchedule)
      list_prefetch_schedules_pages(input).flat_map do |page|
        page.items || ::Array(PrefetchSchedule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_prefetch_schedules_each_item, ListPrefetchSchedulesRequest, ::Iterator(PrefetchSchedule))

    def list_source_locations_pages(input : ListSourceLocationsRequest) : ::Iterator(ListSourceLocationsResponse)
      Paginators::ListSourceLocations.new(self, input)
    end

    define_kwargs_overload(:list_source_locations_pages, ListSourceLocationsRequest, ::Iterator(ListSourceLocationsResponse))

    def list_source_locations_each_item(input : ListSourceLocationsRequest) : ::Iterator(SourceLocation)
      list_source_locations_pages(input).flat_map do |page|
        page.items || ::Array(SourceLocation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_source_locations_each_item, ListSourceLocationsRequest, ::Iterator(SourceLocation))

    def list_vod_sources_pages(input : ListVodSourcesRequest) : ::Iterator(ListVodSourcesResponse)
      Paginators::ListVodSources.new(self, input)
    end

    define_kwargs_overload(:list_vod_sources_pages, ListVodSourcesRequest, ::Iterator(ListVodSourcesResponse))

    def list_vod_sources_each_item(input : ListVodSourcesRequest) : ::Iterator(VodSource)
      list_vod_sources_pages(input).flat_map do |page|
        page.items || ::Array(VodSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_vod_sources_each_item, ListVodSourcesRequest, ::Iterator(VodSource))
    OPERATIONS = {
      {name: :configure_logs_for_playback_configuration, input: ConfigureLogsForPlaybackConfigurationRequest, output: ConfigureLogsForPlaybackConfigurationResponse, kind: :request},
      {name: :list_alerts, input: ListAlertsRequest, output: ListAlertsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :describe_channel, input: DescribeChannelRequest, output: DescribeChannelResponse, kind: :request},
      {name: :update_channel, input: UpdateChannelRequest, output: UpdateChannelResponse, kind: :request},
      {name: :delete_channel, input: DeleteChannelRequest, output: DeleteChannelResponse, kind: :request},
      {name: :create_channel, input: CreateChannelRequest, output: CreateChannelResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :configure_logs_for_channel, input: ConfigureLogsForChannelRequest, output: ConfigureLogsForChannelResponse, kind: :request},
      {name: :get_channel_schedule, input: GetChannelScheduleRequest, output: GetChannelScheduleResponse, kind: :request},
      {name: :start_channel, input: StartChannelRequest, output: StartChannelResponse, kind: :request},
      {name: :stop_channel, input: StopChannelRequest, output: StopChannelResponse, kind: :request},
      {name: :get_channel_policy, input: GetChannelPolicyRequest, output: GetChannelPolicyResponse, kind: :request},
      {name: :delete_channel_policy, input: DeleteChannelPolicyRequest, output: DeleteChannelPolicyResponse, kind: :request},
      {name: :put_channel_policy, input: PutChannelPolicyRequest, output: PutChannelPolicyResponse, kind: :request},
      {name: :describe_program, input: DescribeProgramRequest, output: DescribeProgramResponse, kind: :request},
      {name: :update_program, input: UpdateProgramRequest, output: UpdateProgramResponse, kind: :request},
      {name: :delete_program, input: DeleteProgramRequest, output: DeleteProgramResponse, kind: :request},
      {name: :create_program, input: CreateProgramRequest, output: CreateProgramResponse, kind: :request},
      {name: :get_function, input: GetFunctionRequest, output: GetFunctionResponse, kind: :request},
      {name: :delete_function, input: DeleteFunctionRequest, output: DeleteFunctionResponse, kind: :request},
      {name: :put_function, input: PutFunctionRequest, output: PutFunctionResponse, kind: :request},
      {name: :list_functions, input: ListFunctionsRequest, output: ListFunctionsResponse, kind: :request},
      {name: :describe_live_source, input: DescribeLiveSourceRequest, output: DescribeLiveSourceResponse, kind: :request},
      {name: :update_live_source, input: UpdateLiveSourceRequest, output: UpdateLiveSourceResponse, kind: :request},
      {name: :delete_live_source, input: DeleteLiveSourceRequest, output: DeleteLiveSourceResponse, kind: :request},
      {name: :create_live_source, input: CreateLiveSourceRequest, output: CreateLiveSourceResponse, kind: :request},
      {name: :list_live_sources, input: ListLiveSourcesRequest, output: ListLiveSourcesResponse, kind: :request},
      {name: :get_playback_configuration, input: GetPlaybackConfigurationRequest, output: GetPlaybackConfigurationResponse, kind: :request},
      {name: :delete_playback_configuration, input: DeletePlaybackConfigurationRequest, output: DeletePlaybackConfigurationResponse, kind: :request},
      {name: :put_playback_configuration, input: PutPlaybackConfigurationRequest, output: PutPlaybackConfigurationResponse, kind: :request},
      {name: :list_playback_configurations, input: ListPlaybackConfigurationsRequest, output: ListPlaybackConfigurationsResponse, kind: :request},
      {name: :get_prefetch_schedule, input: GetPrefetchScheduleRequest, output: GetPrefetchScheduleResponse, kind: :request},
      {name: :delete_prefetch_schedule, input: DeletePrefetchScheduleRequest, output: DeletePrefetchScheduleResponse, kind: :request},
      {name: :create_prefetch_schedule, input: CreatePrefetchScheduleRequest, output: CreatePrefetchScheduleResponse, kind: :request},
      {name: :list_prefetch_schedules, input: ListPrefetchSchedulesRequest, output: ListPrefetchSchedulesResponse, kind: :request},
      {name: :describe_source_location, input: DescribeSourceLocationRequest, output: DescribeSourceLocationResponse, kind: :request},
      {name: :update_source_location, input: UpdateSourceLocationRequest, output: UpdateSourceLocationResponse, kind: :request},
      {name: :delete_source_location, input: DeleteSourceLocationRequest, output: DeleteSourceLocationResponse, kind: :request},
      {name: :create_source_location, input: CreateSourceLocationRequest, output: CreateSourceLocationResponse, kind: :request},
      {name: :list_source_locations, input: ListSourceLocationsRequest, output: ListSourceLocationsResponse, kind: :request},
      {name: :describe_vod_source, input: DescribeVodSourceRequest, output: DescribeVodSourceResponse, kind: :request},
      {name: :update_vod_source, input: UpdateVodSourceRequest, output: UpdateVodSourceResponse, kind: :request},
      {name: :delete_vod_source, input: DeleteVodSourceRequest, output: DeleteVodSourceResponse, kind: :request},
      {name: :create_vod_source, input: CreateVodSourceRequest, output: CreateVodSourceResponse, kind: :request},
      {name: :list_vod_sources, input: ListVodSourcesRequest, output: ListVodSourcesResponse, kind: :request},
    }
  end
end
