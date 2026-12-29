require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ChimeSDKMediaPipelines
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("media-pipelines-chime", config, signing_name: "chime", sdk_id: "Chime SDK Media Pipelines")
    end

    # Creates a media pipeline.
    rest_operation create_media_capture_pipeline, "CreateMediaCapturePipeline", ::AWS::ChimeSDKMediaPipelines::CreateMediaCapturePipelineRequest, ::AWS::ChimeSDKMediaPipelines::CreateMediaCapturePipelineResponse, "POST", "/sdk-media-capture-pipelines",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a media concatenation pipeline.
    rest_operation create_media_concatenation_pipeline, "CreateMediaConcatenationPipeline", ::AWS::ChimeSDKMediaPipelines::CreateMediaConcatenationPipelineRequest, ::AWS::ChimeSDKMediaPipelines::CreateMediaConcatenationPipelineResponse, "POST", "/sdk-media-concatenation-pipelines",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a media insights pipeline.
    rest_operation create_media_insights_pipeline, "CreateMediaInsightsPipeline", ::AWS::ChimeSDKMediaPipelines::CreateMediaInsightsPipelineRequest, ::AWS::ChimeSDKMediaPipelines::CreateMediaInsightsPipelineResponse, "POST", "/media-insights-pipelines",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # A structure that contains the static configurations for a media
    # insights pipeline.
    rest_operation create_media_insights_pipeline_configuration, "CreateMediaInsightsPipelineConfiguration", ::AWS::ChimeSDKMediaPipelines::CreateMediaInsightsPipelineConfigurationRequest, ::AWS::ChimeSDKMediaPipelines::CreateMediaInsightsPipelineConfigurationResponse, "POST", "/media-insights-pipeline-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a media live connector pipeline in an Amazon Chime SDK
    # meeting.
    rest_operation create_media_live_connector_pipeline, "CreateMediaLiveConnectorPipeline", ::AWS::ChimeSDKMediaPipelines::CreateMediaLiveConnectorPipelineRequest, ::AWS::ChimeSDKMediaPipelines::CreateMediaLiveConnectorPipelineResponse, "POST", "/sdk-media-live-connector-pipelines",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates an Amazon Kinesis Video Stream pool for use with media stream
    # pipelines.
    #
    # **Note:**
    #
    # If a meeting uses an opt-in Region as its
    # [MediaRegion](https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_meeting-chime_CreateMeeting.html#chimesdk-meeting-chime_CreateMeeting-request-MediaRegion),
    # the KVS stream must be in that same Region. For example, if a meeting
    # uses the `af-south-1` Region, the KVS stream must also be in
    # `af-south-1`. However, if the meeting uses a Region that AWS turns on
    # by default, the KVS stream can be in any available Region, including
    # an opt-in Region. For example, if the meeting uses `ca-central-1`, the
    # KVS stream can be in `eu-west-2`, `us-east-1`, `af-south-1`, or any
    # other Region that the Amazon Chime SDK supports.
    #
    # To learn which AWS Region a meeting uses, call the
    # [GetMeeting](https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_meeting-chime_GetMeeting.html)
    # API and use the
    # [MediaRegion](https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_meeting-chime_CreateMeeting.html#chimesdk-meeting-chime_CreateMeeting-request-MediaRegion)
    # parameter from the response.
    #
    # For more information about opt-in Regions, refer to [Available
    # Regions](https://docs.aws.amazon.com/chime-sdk/latest/dg/sdk-available-regions.html)
    # in the *Amazon Chime SDK Developer Guide*, and [Specify which AWS
    # Regions your account can
    # use](https://docs.aws.amazon.com/accounts/latest/reference/manage-acct-regions.html#rande-manage-enable.html),
    # in the *AWS Account Management Reference Guide*.
    rest_operation create_media_pipeline_kinesis_video_stream_pool, "CreateMediaPipelineKinesisVideoStreamPool", ::AWS::ChimeSDKMediaPipelines::CreateMediaPipelineKinesisVideoStreamPoolRequest, ::AWS::ChimeSDKMediaPipelines::CreateMediaPipelineKinesisVideoStreamPoolResponse, "POST", "/media-pipeline-kinesis-video-stream-pools",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a streaming media pipeline.
    rest_operation create_media_stream_pipeline, "CreateMediaStreamPipeline", ::AWS::ChimeSDKMediaPipelines::CreateMediaStreamPipelineRequest, ::AWS::ChimeSDKMediaPipelines::CreateMediaStreamPipelineResponse, "POST", "/sdk-media-stream-pipelines",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes the media pipeline.
    rest_operation delete_media_capture_pipeline, "DeleteMediaCapturePipeline", ::AWS::ChimeSDKMediaPipelines::DeleteMediaCapturePipelineRequest, nil, "DELETE", "/sdk-media-capture-pipelines/{MediaPipelineId}", return_type: Nil, path_shape: "DeleteMediaCapturePipelineRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes the specified configuration settings.
    rest_operation delete_media_insights_pipeline_configuration, "DeleteMediaInsightsPipelineConfiguration", ::AWS::ChimeSDKMediaPipelines::DeleteMediaInsightsPipelineConfigurationRequest, nil, "DELETE", "/media-insights-pipeline-configurations/{Identifier}", return_type: Nil, path_shape: "DeleteMediaInsightsPipelineConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes the media pipeline.
    rest_operation delete_media_pipeline, "DeleteMediaPipeline", ::AWS::ChimeSDKMediaPipelines::DeleteMediaPipelineRequest, nil, "DELETE", "/sdk-media-pipelines/{MediaPipelineId}", return_type: Nil, path_shape: "DeleteMediaPipelineRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes an Amazon Kinesis Video Stream pool.
    rest_operation delete_media_pipeline_kinesis_video_stream_pool, "DeleteMediaPipelineKinesisVideoStreamPool", ::AWS::ChimeSDKMediaPipelines::DeleteMediaPipelineKinesisVideoStreamPoolRequest, nil, "DELETE", "/media-pipeline-kinesis-video-stream-pools/{Identifier}", return_type: Nil, path_shape: "DeleteMediaPipelineKinesisVideoStreamPoolRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Gets an existing media pipeline.
    rest_operation get_media_capture_pipeline, "GetMediaCapturePipeline", ::AWS::ChimeSDKMediaPipelines::GetMediaCapturePipelineRequest, ::AWS::ChimeSDKMediaPipelines::GetMediaCapturePipelineResponse, "GET", "/sdk-media-capture-pipelines/{MediaPipelineId}", path_shape: "GetMediaCapturePipelineRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets the configuration settings for a media insights pipeline.
    rest_operation get_media_insights_pipeline_configuration, "GetMediaInsightsPipelineConfiguration", ::AWS::ChimeSDKMediaPipelines::GetMediaInsightsPipelineConfigurationRequest, ::AWS::ChimeSDKMediaPipelines::GetMediaInsightsPipelineConfigurationResponse, "GET", "/media-insights-pipeline-configurations/{Identifier}", path_shape: "GetMediaInsightsPipelineConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets an existing media pipeline.
    rest_operation get_media_pipeline, "GetMediaPipeline", ::AWS::ChimeSDKMediaPipelines::GetMediaPipelineRequest, ::AWS::ChimeSDKMediaPipelines::GetMediaPipelineResponse, "GET", "/sdk-media-pipelines/{MediaPipelineId}", path_shape: "GetMediaPipelineRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets an Kinesis video stream pool.
    rest_operation get_media_pipeline_kinesis_video_stream_pool, "GetMediaPipelineKinesisVideoStreamPool", ::AWS::ChimeSDKMediaPipelines::GetMediaPipelineKinesisVideoStreamPoolRequest, ::AWS::ChimeSDKMediaPipelines::GetMediaPipelineKinesisVideoStreamPoolResponse, "GET", "/media-pipeline-kinesis-video-stream-pools/{Identifier}", path_shape: "GetMediaPipelineKinesisVideoStreamPoolRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the details of the specified speaker search task.
    rest_operation get_speaker_search_task, "GetSpeakerSearchTask", ::AWS::ChimeSDKMediaPipelines::GetSpeakerSearchTaskRequest, ::AWS::ChimeSDKMediaPipelines::GetSpeakerSearchTaskResponse, "GET", "/media-insights-pipelines/{Identifier}/speaker-search-tasks/{SpeakerSearchTaskId}", path_shape: "GetSpeakerSearchTaskRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves the details of a voice tone analysis task.
    rest_operation get_voice_tone_analysis_task, "GetVoiceToneAnalysisTask", ::AWS::ChimeSDKMediaPipelines::GetVoiceToneAnalysisTaskRequest, ::AWS::ChimeSDKMediaPipelines::GetVoiceToneAnalysisTaskResponse, "GET", "/media-insights-pipelines/{Identifier}/voice-tone-analysis-tasks/{VoiceToneAnalysisTaskId}", path_shape: "GetVoiceToneAnalysisTaskRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Returns a list of media pipelines.
    rest_operation list_media_capture_pipelines, "ListMediaCapturePipelines", ::AWS::ChimeSDKMediaPipelines::ListMediaCapturePipelinesRequest, ::AWS::ChimeSDKMediaPipelines::ListMediaCapturePipelinesResponse, "GET", "/sdk-media-capture-pipelines",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the available media insights pipeline configurations.
    rest_operation list_media_insights_pipeline_configurations, "ListMediaInsightsPipelineConfigurations", ::AWS::ChimeSDKMediaPipelines::ListMediaInsightsPipelineConfigurationsRequest, ::AWS::ChimeSDKMediaPipelines::ListMediaInsightsPipelineConfigurationsResponse, "GET", "/media-insights-pipeline-configurations",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the video stream pools in the media pipeline.
    rest_operation list_media_pipeline_kinesis_video_stream_pools, "ListMediaPipelineKinesisVideoStreamPools", ::AWS::ChimeSDKMediaPipelines::ListMediaPipelineKinesisVideoStreamPoolsRequest, ::AWS::ChimeSDKMediaPipelines::ListMediaPipelineKinesisVideoStreamPoolsResponse, "GET", "/media-pipeline-kinesis-video-stream-pools",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Returns a list of media pipelines.
    rest_operation list_media_pipelines, "ListMediaPipelines", ::AWS::ChimeSDKMediaPipelines::ListMediaPipelinesRequest, ::AWS::ChimeSDKMediaPipelines::ListMediaPipelinesResponse, "GET", "/sdk-media-pipelines",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the tags available for a media pipeline.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ChimeSDKMediaPipelines::ListTagsForResourceRequest, ::AWS::ChimeSDKMediaPipelines::ListTagsForResourceResponse, "GET", "/tags",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Starts a speaker search task.
    #
    # **Important:**
    #
    # Before starting any speaker search tasks, you must provide all notices
    # and obtain all consents from the speaker as required under applicable
    # privacy and biometrics laws, and as required under the [AWS service
    # terms](https://aws.amazon.com/service-terms/) for the Amazon Chime
    # SDK.
    rest_operation start_speaker_search_task, "StartSpeakerSearchTask", ::AWS::ChimeSDKMediaPipelines::StartSpeakerSearchTaskRequest, ::AWS::ChimeSDKMediaPipelines::StartSpeakerSearchTaskResponse, "POST", "/media-insights-pipelines/{Identifier}/speaker-search-tasks?operation=start", path_shape: "StartSpeakerSearchTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Starts a voice tone analysis task. For more information about voice
    # tone analysis, see [Using Amazon Chime SDK voice
    # analytics](https://docs.aws.amazon.com/chime-sdk/latest/dg/voice-analytics.html)
    # in the *Amazon Chime SDK Developer Guide*.
    #
    # **Important:**
    #
    # Before starting any voice tone analysis tasks, you must provide all
    # notices and obtain all consents from the speaker as required under
    # applicable privacy and biometrics laws, and as required under the [AWS
    # service terms](https://aws.amazon.com/service-terms/) for the Amazon
    # Chime SDK.
    rest_operation start_voice_tone_analysis_task, "StartVoiceToneAnalysisTask", ::AWS::ChimeSDKMediaPipelines::StartVoiceToneAnalysisTaskRequest, ::AWS::ChimeSDKMediaPipelines::StartVoiceToneAnalysisTaskResponse, "POST", "/media-insights-pipelines/{Identifier}/voice-tone-analysis-tasks?operation=start", path_shape: "StartVoiceToneAnalysisTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      idempotency_token: true

    # Stops a speaker search task.
    rest_operation stop_speaker_search_task, "StopSpeakerSearchTask", ::AWS::ChimeSDKMediaPipelines::StopSpeakerSearchTaskRequest, nil, "POST", "/media-insights-pipelines/{Identifier}/speaker-search-tasks/{SpeakerSearchTaskId}?operation=stop", return_type: Nil, path_shape: "StopSpeakerSearchTaskRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Stops a voice tone analysis task.
    rest_operation stop_voice_tone_analysis_task, "StopVoiceToneAnalysisTask", ::AWS::ChimeSDKMediaPipelines::StopVoiceToneAnalysisTaskRequest, nil, "POST", "/media-insights-pipelines/{Identifier}/voice-tone-analysis-tasks/{VoiceToneAnalysisTaskId}?operation=stop", return_type: Nil, path_shape: "StopVoiceToneAnalysisTaskRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # The ARN of the media pipeline that you want to tag. Consists of the
    # pipeline's endpoint region, resource ID, and pipeline ID.
    rest_operation tag_resource, "TagResource", ::AWS::ChimeSDKMediaPipelines::TagResourceRequest, ::AWS::ChimeSDKMediaPipelines::TagResourceResponse, "POST", "/tags?operation=tag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Removes any tags from a media pipeline.
    rest_operation untag_resource, "UntagResource", ::AWS::ChimeSDKMediaPipelines::UntagResourceRequest, ::AWS::ChimeSDKMediaPipelines::UntagResourceResponse, "POST", "/tags?operation=untag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the media insights pipeline's configuration settings.
    rest_operation update_media_insights_pipeline_configuration, "UpdateMediaInsightsPipelineConfiguration", ::AWS::ChimeSDKMediaPipelines::UpdateMediaInsightsPipelineConfigurationRequest, ::AWS::ChimeSDKMediaPipelines::UpdateMediaInsightsPipelineConfigurationResponse, "PUT", "/media-insights-pipeline-configurations/{Identifier}", path_shape: "UpdateMediaInsightsPipelineConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates the status of a media insights pipeline.
    rest_operation update_media_insights_pipeline_status, "UpdateMediaInsightsPipelineStatus", ::AWS::ChimeSDKMediaPipelines::UpdateMediaInsightsPipelineStatusRequest, nil, "PUT", "/media-insights-pipeline-status/{Identifier}", return_type: Nil, path_shape: "UpdateMediaInsightsPipelineStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates an Amazon Kinesis Video Stream pool in a media pipeline.
    rest_operation update_media_pipeline_kinesis_video_stream_pool, "UpdateMediaPipelineKinesisVideoStreamPool", ::AWS::ChimeSDKMediaPipelines::UpdateMediaPipelineKinesisVideoStreamPoolRequest, ::AWS::ChimeSDKMediaPipelines::UpdateMediaPipelineKinesisVideoStreamPoolResponse, "PUT", "/media-pipeline-kinesis-video-stream-pools/{Identifier}", path_shape: "UpdateMediaPipelineKinesisVideoStreamPoolRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    def list_media_capture_pipelines_pages(input : ListMediaCapturePipelinesRequest) : ::Iterator(ListMediaCapturePipelinesResponse)
      Paginators::ListMediaCapturePipelines.new(self, input)
    end

    define_kwargs_overload(:list_media_capture_pipelines_pages, ListMediaCapturePipelinesRequest, ::Iterator(ListMediaCapturePipelinesResponse))

    def list_media_capture_pipelines_each_item(input : ListMediaCapturePipelinesRequest) : ::Iterator(MediaCapturePipelineSummary)
      list_media_capture_pipelines_pages(input).flat_map do |page|
        page.media_capture_pipelines || ::Array(MediaCapturePipelineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_media_capture_pipelines_each_item, ListMediaCapturePipelinesRequest, ::Iterator(MediaCapturePipelineSummary))

    def list_media_insights_pipeline_configurations_pages(input : ListMediaInsightsPipelineConfigurationsRequest) : ::Iterator(ListMediaInsightsPipelineConfigurationsResponse)
      Paginators::ListMediaInsightsPipelineConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_media_insights_pipeline_configurations_pages, ListMediaInsightsPipelineConfigurationsRequest, ::Iterator(ListMediaInsightsPipelineConfigurationsResponse))

    def list_media_insights_pipeline_configurations_each_item(input : ListMediaInsightsPipelineConfigurationsRequest) : ::Iterator(MediaInsightsPipelineConfigurationSummary)
      list_media_insights_pipeline_configurations_pages(input).flat_map do |page|
        page.media_insights_pipeline_configurations || ::Array(MediaInsightsPipelineConfigurationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_media_insights_pipeline_configurations_each_item, ListMediaInsightsPipelineConfigurationsRequest, ::Iterator(MediaInsightsPipelineConfigurationSummary))

    def list_media_pipeline_kinesis_video_stream_pools_pages(input : ListMediaPipelineKinesisVideoStreamPoolsRequest) : ::Iterator(ListMediaPipelineKinesisVideoStreamPoolsResponse)
      Paginators::ListMediaPipelineKinesisVideoStreamPools.new(self, input)
    end

    define_kwargs_overload(:list_media_pipeline_kinesis_video_stream_pools_pages, ListMediaPipelineKinesisVideoStreamPoolsRequest, ::Iterator(ListMediaPipelineKinesisVideoStreamPoolsResponse))

    def list_media_pipeline_kinesis_video_stream_pools_each_item(input : ListMediaPipelineKinesisVideoStreamPoolsRequest) : ::Iterator(KinesisVideoStreamPoolSummary)
      list_media_pipeline_kinesis_video_stream_pools_pages(input).flat_map do |page|
        page.kinesis_video_stream_pools || ::Array(KinesisVideoStreamPoolSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_media_pipeline_kinesis_video_stream_pools_each_item, ListMediaPipelineKinesisVideoStreamPoolsRequest, ::Iterator(KinesisVideoStreamPoolSummary))

    def list_media_pipelines_pages(input : ListMediaPipelinesRequest) : ::Iterator(ListMediaPipelinesResponse)
      Paginators::ListMediaPipelines.new(self, input)
    end

    define_kwargs_overload(:list_media_pipelines_pages, ListMediaPipelinesRequest, ::Iterator(ListMediaPipelinesResponse))

    def list_media_pipelines_each_item(input : ListMediaPipelinesRequest) : ::Iterator(MediaPipelineSummary)
      list_media_pipelines_pages(input).flat_map do |page|
        page.media_pipelines || ::Array(MediaPipelineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_media_pipelines_each_item, ListMediaPipelinesRequest, ::Iterator(MediaPipelineSummary))
    OPERATIONS = {
      {name: :create_media_capture_pipeline, input: CreateMediaCapturePipelineRequest, output: CreateMediaCapturePipelineResponse, kind: :request},
      {name: :create_media_concatenation_pipeline, input: CreateMediaConcatenationPipelineRequest, output: CreateMediaConcatenationPipelineResponse, kind: :request},
      {name: :create_media_insights_pipeline, input: CreateMediaInsightsPipelineRequest, output: CreateMediaInsightsPipelineResponse, kind: :request},
      {name: :create_media_insights_pipeline_configuration, input: CreateMediaInsightsPipelineConfigurationRequest, output: CreateMediaInsightsPipelineConfigurationResponse, kind: :request},
      {name: :create_media_live_connector_pipeline, input: CreateMediaLiveConnectorPipelineRequest, output: CreateMediaLiveConnectorPipelineResponse, kind: :request},
      {name: :create_media_pipeline_kinesis_video_stream_pool, input: CreateMediaPipelineKinesisVideoStreamPoolRequest, output: CreateMediaPipelineKinesisVideoStreamPoolResponse, kind: :request},
      {name: :create_media_stream_pipeline, input: CreateMediaStreamPipelineRequest, output: CreateMediaStreamPipelineResponse, kind: :request},
      {name: :delete_media_capture_pipeline, input: DeleteMediaCapturePipelineRequest, output: Nil, kind: :request},
      {name: :delete_media_insights_pipeline_configuration, input: DeleteMediaInsightsPipelineConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_media_pipeline, input: DeleteMediaPipelineRequest, output: Nil, kind: :request},
      {name: :delete_media_pipeline_kinesis_video_stream_pool, input: DeleteMediaPipelineKinesisVideoStreamPoolRequest, output: Nil, kind: :request},
      {name: :get_media_capture_pipeline, input: GetMediaCapturePipelineRequest, output: GetMediaCapturePipelineResponse, kind: :request},
      {name: :get_media_insights_pipeline_configuration, input: GetMediaInsightsPipelineConfigurationRequest, output: GetMediaInsightsPipelineConfigurationResponse, kind: :request},
      {name: :get_media_pipeline, input: GetMediaPipelineRequest, output: GetMediaPipelineResponse, kind: :request},
      {name: :get_media_pipeline_kinesis_video_stream_pool, input: GetMediaPipelineKinesisVideoStreamPoolRequest, output: GetMediaPipelineKinesisVideoStreamPoolResponse, kind: :request},
      {name: :get_speaker_search_task, input: GetSpeakerSearchTaskRequest, output: GetSpeakerSearchTaskResponse, kind: :request},
      {name: :get_voice_tone_analysis_task, input: GetVoiceToneAnalysisTaskRequest, output: GetVoiceToneAnalysisTaskResponse, kind: :request},
      {name: :list_media_capture_pipelines, input: ListMediaCapturePipelinesRequest, output: ListMediaCapturePipelinesResponse, kind: :request},
      {name: :list_media_insights_pipeline_configurations, input: ListMediaInsightsPipelineConfigurationsRequest, output: ListMediaInsightsPipelineConfigurationsResponse, kind: :request},
      {name: :list_media_pipeline_kinesis_video_stream_pools, input: ListMediaPipelineKinesisVideoStreamPoolsRequest, output: ListMediaPipelineKinesisVideoStreamPoolsResponse, kind: :request},
      {name: :list_media_pipelines, input: ListMediaPipelinesRequest, output: ListMediaPipelinesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_speaker_search_task, input: StartSpeakerSearchTaskRequest, output: StartSpeakerSearchTaskResponse, kind: :request},
      {name: :start_voice_tone_analysis_task, input: StartVoiceToneAnalysisTaskRequest, output: StartVoiceToneAnalysisTaskResponse, kind: :request},
      {name: :stop_speaker_search_task, input: StopSpeakerSearchTaskRequest, output: Nil, kind: :request},
      {name: :stop_voice_tone_analysis_task, input: StopVoiceToneAnalysisTaskRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_media_insights_pipeline_configuration, input: UpdateMediaInsightsPipelineConfigurationRequest, output: UpdateMediaInsightsPipelineConfigurationResponse, kind: :request},
      {name: :update_media_insights_pipeline_status, input: UpdateMediaInsightsPipelineStatusRequest, output: Nil, kind: :request},
      {name: :update_media_pipeline_kinesis_video_stream_pool, input: UpdateMediaPipelineKinesisVideoStreamPoolRequest, output: UpdateMediaPipelineKinesisVideoStreamPoolResponse, kind: :request},
    }
  end
end
