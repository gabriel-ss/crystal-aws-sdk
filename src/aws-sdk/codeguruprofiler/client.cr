require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CodeGuruProfiler
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("codeguru-profiler", config, sdk_id: "CodeGuruProfiler")
    end

    private RETRYABLE_ERRORS_GETFINDINGSREPORTACCOUNTSUMMARY = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE             = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBEPROFILINGGROUP          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROFILINGGROUP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROFILINGGROUP            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROFILINGGROUP            = ::Set(::String){"InternalServerException", "ServiceQuotaExceededException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILINGGROUPS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ADDNOTIFICATIONCHANNELS         = ::Set(::String){"InternalServerException", "ServiceQuotaExceededException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETFRAMEMETRICDATA         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CONFIGUREAGENT                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETNOTIFICATIONCONFIGURATION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPOLICY                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETRECOMMENDATIONS              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFINDINGSREPORTS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILETIMES                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_POSTAGENTPROFILE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTPERMISSION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REMOVENOTIFICATIONCHANNEL       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REMOVEPERMISSION                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SUBMITFEEDBACK                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Returns a list of
    # [`FindingsReportSummary`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_FindingsReportSummary.html)
    # objects that contain analysis results for all profiling groups in your
    # AWS account.
    rest_operation get_findings_report_account_summary, "GetFindingsReportAccountSummary", ::AWS::CodeGuruProfiler::GetFindingsReportAccountSummaryRequest, ::AWS::CodeGuruProfiler::GetFindingsReportAccountSummaryResponse, "GET", "/internal/findingsReports",
      errors: [InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINDINGSREPORTACCOUNTSUMMARY}

    # Returns a list of the tags that are assigned to a specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodeGuruProfiler::ListTagsForResourceRequest, ::AWS::CodeGuruProfiler::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Use to assign one or more tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::CodeGuruProfiler::TagResourceRequest, ::AWS::CodeGuruProfiler::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Use to remove one or more tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::CodeGuruProfiler::UntagResourceRequest, ::AWS::CodeGuruProfiler::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Returns a
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # object that contains information about the requested profiling group.
    rest_operation describe_profiling_group, "DescribeProfilingGroup", ::AWS::CodeGuruProfiler::DescribeProfilingGroupRequest, ::AWS::CodeGuruProfiler::DescribeProfilingGroupResponse, "GET", "/profilingGroups/{profilingGroupName}", path_shape: "DescribeProfilingGroupRequest", decode: :response,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEPROFILINGGROUP}

    # Updates a profiling group.
    rest_operation update_profiling_group, "UpdateProfilingGroup", ::AWS::CodeGuruProfiler::UpdateProfilingGroupRequest, ::AWS::CodeGuruProfiler::UpdateProfilingGroupResponse, "PUT", "/profilingGroups/{profilingGroupName}", path_shape: "UpdateProfilingGroupRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROFILINGGROUP}

    # Deletes a profiling group.
    rest_operation delete_profiling_group, "DeleteProfilingGroup", ::AWS::CodeGuruProfiler::DeleteProfilingGroupRequest, ::AWS::CodeGuruProfiler::DeleteProfilingGroupResponse, "DELETE", "/profilingGroups/{profilingGroupName}", path_shape: "DeleteProfilingGroupRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROFILINGGROUP}

    # Creates a profiling group.
    rest_operation create_profiling_group, "CreateProfilingGroup", ::AWS::CodeGuruProfiler::CreateProfilingGroupRequest, ::AWS::CodeGuruProfiler::CreateProfilingGroupResponse, "POST", "/profilingGroups", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROFILINGGROUP},
      idempotency_token: true

    # Returns a list of profiling groups. The profiling groups are returned
    # as
    # [`ProfilingGroupDescription`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ProfilingGroupDescription.html)
    # objects.
    rest_operation list_profiling_groups, "ListProfilingGroups", ::AWS::CodeGuruProfiler::ListProfilingGroupsRequest, ::AWS::CodeGuruProfiler::ListProfilingGroupsResponse, "GET", "/profilingGroups",
      errors: [InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILINGGROUPS}

    # Add up to 2 anomaly notifications channels for a profiling group.
    rest_operation add_notification_channels, "AddNotificationChannels", ::AWS::CodeGuruProfiler::AddNotificationChannelsRequest, ::AWS::CodeGuruProfiler::AddNotificationChannelsResponse, "POST", "/profilingGroups/{profilingGroupName}/notificationConfiguration", path_shape: "AddNotificationChannelsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDNOTIFICATIONCHANNELS}

    # Returns the time series of values for a requested list of frame
    # metrics from a time period.
    rest_operation batch_get_frame_metric_data, "BatchGetFrameMetricData", ::AWS::CodeGuruProfiler::BatchGetFrameMetricDataRequest, ::AWS::CodeGuruProfiler::BatchGetFrameMetricDataResponse, "POST", "/profilingGroups/{profilingGroupName}/frames/-/metrics", path_shape: "BatchGetFrameMetricDataRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETFRAMEMETRICDATA}

    # Used by profiler agents to report their current state and to receive
    # remote configuration updates. For example, `ConfigureAgent` can be
    # used to tell an agent whether to profile or not and for how long to
    # return profiling data.
    rest_operation configure_agent, "ConfigureAgent", ::AWS::CodeGuruProfiler::ConfigureAgentRequest, ::AWS::CodeGuruProfiler::ConfigureAgentResponse, "POST", "/profilingGroups/{profilingGroupName}/configureAgent", path_shape: "ConfigureAgentRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CONFIGUREAGENT}

    # Get the current configuration for anomaly notifications for a
    # profiling group.
    rest_operation get_notification_configuration, "GetNotificationConfiguration", ::AWS::CodeGuruProfiler::GetNotificationConfigurationRequest, ::AWS::CodeGuruProfiler::GetNotificationConfigurationResponse, "GET", "/profilingGroups/{profilingGroupName}/notificationConfiguration", path_shape: "GetNotificationConfigurationRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETNOTIFICATIONCONFIGURATION}

    # Returns the JSON-formatted resource-based policy on a profiling group.
    rest_operation get_policy, "GetPolicy", ::AWS::CodeGuruProfiler::GetPolicyRequest, ::AWS::CodeGuruProfiler::GetPolicyResponse, "GET", "/profilingGroups/{profilingGroupName}/policy", path_shape: "GetPolicyRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPOLICY}

    # Gets the aggregated profile of a profiling group for a specified time
    # range. Amazon CodeGuru Profiler collects posted agent profiles for a
    # profiling group into aggregated profiles.
    #
    # **Note:**
    #
    # Because aggregated profiles expire over time `GetProfile` is not
    # idempotent.
    #
    # Specify the time range for the requested aggregated profile using 1 or
    # 2 of the following parameters: `startTime`, `endTime`, `period`. The
    # maximum time range allowed is 7 days. If you specify all 3 parameters,
    # an exception is thrown. If you specify only `period`, the latest
    # aggregated profile is returned.
    #
    # Aggregated profiles are available with aggregation periods of 5
    # minutes, 1 hour, and 1 day, aligned to UTC. The aggregation period of
    # an aggregated profile determines how long it is retained. For more
    # information, see
    # [`AggregatedProfileTime`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_AggregatedProfileTime.html).
    # The aggregated profile's aggregation period determines how long it is
    # retained by CodeGuru Profiler.
    #
    # - If the aggregation period is 5 minutes, the aggregated profile is
    #   retained for 15 days.
    # - If the aggregation period is 1 hour, the aggregated profile is
    #   retained for 60 days.
    # - If the aggregation period is 1 day, the aggregated profile is
    #   retained for 3 years.
    #
    # There are two use cases for calling `GetProfile`.
    #
    # - If you want to return an aggregated profile that already exists, use
    #   [`ListProfileTimes`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ListProfileTimes.html)
    #   to view the time ranges of existing aggregated profiles. Use them in
    #   a `GetProfile` request to return a specific, existing aggregated
    #   profile.
    # - If you want to return an aggregated profile for a time range that
    #   doesn't align with an existing aggregated profile, then CodeGuru
    #   Profiler makes a best effort to combine existing aggregated profiles
    #   from the requested time range and return them as one aggregated
    #   profile. If aggregated profiles do not exist for the full time range
    #   requested, then aggregated profiles for a smaller time range are
    #   returned. For example, if the requested time range is from 00:00 to
    #   00:20, and the existing aggregated profiles are from 00:15 and
    #   00:25, then the aggregated profiles from 00:15 to 00:20 are
    #   returned.
    rest_operation get_profile, "GetProfile", ::AWS::CodeGuruProfiler::GetProfileRequest, ::AWS::CodeGuruProfiler::GetProfileResponse, "GET", "/profilingGroups/{profilingGroupName}/profile", path_shape: "GetProfileRequest", decode: :response,
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROFILE}

    # Returns a list of
    # [`Recommendation`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_Recommendation.html)
    # objects that contain recommendations for a profiling group for a given
    # time period. A list of
    # [`Anomaly`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_Anomaly.html)
    # objects that contains details about anomalies detected in the
    # profiling group for the same time period is also returned.
    rest_operation get_recommendations, "GetRecommendations", ::AWS::CodeGuruProfiler::GetRecommendationsRequest, ::AWS::CodeGuruProfiler::GetRecommendationsResponse, "GET", "/internal/profilingGroups/{profilingGroupName}/recommendations", path_shape: "GetRecommendationsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRECOMMENDATIONS}

    # List the available reports for a given profiling group and time range.
    rest_operation list_findings_reports, "ListFindingsReports", ::AWS::CodeGuruProfiler::ListFindingsReportsRequest, ::AWS::CodeGuruProfiler::ListFindingsReportsResponse, "GET", "/internal/profilingGroups/{profilingGroupName}/findingsReports", path_shape: "ListFindingsReportsRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFINDINGSREPORTS}

    # Lists the start times of the available aggregated profiles of a
    # profiling group for an aggregation period within the specified time
    # range.
    rest_operation list_profile_times, "ListProfileTimes", ::AWS::CodeGuruProfiler::ListProfileTimesRequest, ::AWS::CodeGuruProfiler::ListProfileTimesResponse, "GET", "/profilingGroups/{profilingGroupName}/profileTimes", path_shape: "ListProfileTimesRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILETIMES}

    # Submits profiling data to an aggregated profile of a profiling group.
    # To get an aggregated profile that is created with this profiling data,
    # use
    # [`GetProfile`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_GetProfile.html).
    rest_operation post_agent_profile, "PostAgentProfile", ::AWS::CodeGuruProfiler::PostAgentProfileRequest, ::AWS::CodeGuruProfiler::PostAgentProfileResponse, "POST", "/profilingGroups/{profilingGroupName}/agentProfile", path_shape: "PostAgentProfileRequest",
      body: input.agent_profile, content_type: "application/octet-stream",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_POSTAGENTPROFILE},
      idempotency_token: true

    # Adds permissions to a profiling group's resource-based policy that are
    # provided using an action group. If a profiling group doesn't have a
    # resource-based policy, one is created for it using the permissions in
    # the action group and the roles and users in the `principals`
    # parameter.
    #
    # The one supported action group that can be added is `agentPermission`
    # which grants `ConfigureAgent` and `PostAgent` permissions. For more
    # information, see [Resource-based policies in CodeGuru
    # Profiler](https://docs.aws.amazon.com/codeguru/latest/profiler-ug/resource-based-policies.html)
    # in the *Amazon CodeGuru Profiler User Guide*,
    # [`ConfigureAgent`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ConfigureAgent.html),
    # and
    # [`PostAgentProfile`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_PostAgentProfile.html).
    #
    # The first time you call `PutPermission` on a profiling group, do not
    # specify a `revisionId` because it doesn't have a resource-based
    # policy. Subsequent calls must provide a `revisionId` to specify which
    # revision of the resource-based policy to add the permissions to.
    #
    # The response contains the profiling group's JSON-formatted resource
    # policy.
    rest_operation put_permission, "PutPermission", ::AWS::CodeGuruProfiler::PutPermissionRequest, ::AWS::CodeGuruProfiler::PutPermissionResponse, "PUT", "/profilingGroups/{profilingGroupName}/policy/{actionGroup}", path_shape: "PutPermissionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTPERMISSION}

    # Remove one anomaly notifications channel for a profiling group.
    rest_operation remove_notification_channel, "RemoveNotificationChannel", ::AWS::CodeGuruProfiler::RemoveNotificationChannelRequest, ::AWS::CodeGuruProfiler::RemoveNotificationChannelResponse, "DELETE", "/profilingGroups/{profilingGroupName}/notificationConfiguration/{channelId}", path_shape: "RemoveNotificationChannelRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVENOTIFICATIONCHANNEL}

    # Removes permissions from a profiling group's resource-based policy
    # that are provided using an action group. The one supported action
    # group that can be removed is `agentPermission` which grants
    # `ConfigureAgent` and `PostAgent` permissions. For more information,
    # see [Resource-based policies in CodeGuru
    # Profiler](https://docs.aws.amazon.com/codeguru/latest/profiler-ug/resource-based-policies.html)
    # in the *Amazon CodeGuru Profiler User Guide*,
    # [`ConfigureAgent`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_ConfigureAgent.html),
    # and
    # [`PostAgentProfile`](https://docs.aws.amazon.com/codeguru/latest/profiler-api/API_PostAgentProfile.html).
    rest_operation remove_permission, "RemovePermission", ::AWS::CodeGuruProfiler::RemovePermissionRequest, ::AWS::CodeGuruProfiler::RemovePermissionResponse, "DELETE", "/profilingGroups/{profilingGroupName}/policy/{actionGroup}", path_shape: "RemovePermissionRequest",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEPERMISSION}

    # Sends feedback to CodeGuru Profiler about whether the anomaly detected
    # by the analysis is useful or not.
    rest_operation submit_feedback, "SubmitFeedback", ::AWS::CodeGuruProfiler::SubmitFeedbackRequest, ::AWS::CodeGuruProfiler::SubmitFeedbackResponse, "POST", "/internal/profilingGroups/{profilingGroupName}/anomalies/{anomalyInstanceId}/feedback", path_shape: "SubmitFeedbackRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SUBMITFEEDBACK}

    def get_findings_report_account_summary_pages(input : GetFindingsReportAccountSummaryRequest) : ::Iterator(GetFindingsReportAccountSummaryResponse)
      Paginators::GetFindingsReportAccountSummary.new(self, input)
    end

    define_kwargs_overload(:get_findings_report_account_summary_pages, GetFindingsReportAccountSummaryRequest, ::Iterator(GetFindingsReportAccountSummaryResponse))

    def get_findings_report_account_summary_each_item(input : GetFindingsReportAccountSummaryRequest) : ::Iterator(FindingsReportSummary)
      get_findings_report_account_summary_pages(input).flat_map do |page|
        page.report_summaries || ::Array(FindingsReportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_findings_report_account_summary_each_item, GetFindingsReportAccountSummaryRequest, ::Iterator(FindingsReportSummary))

    def list_profiling_groups_pages(input : ListProfilingGroupsRequest) : ::Iterator(ListProfilingGroupsResponse)
      Paginators::ListProfilingGroups.new(self, input)
    end

    define_kwargs_overload(:list_profiling_groups_pages, ListProfilingGroupsRequest, ::Iterator(ListProfilingGroupsResponse))

    def list_findings_reports_pages(input : ListFindingsReportsRequest) : ::Iterator(ListFindingsReportsResponse)
      Paginators::ListFindingsReports.new(self, input)
    end

    define_kwargs_overload(:list_findings_reports_pages, ListFindingsReportsRequest, ::Iterator(ListFindingsReportsResponse))

    def list_findings_reports_each_item(input : ListFindingsReportsRequest) : ::Iterator(FindingsReportSummary)
      list_findings_reports_pages(input).flat_map do |page|
        page.findings_report_summaries || ::Array(FindingsReportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_reports_each_item, ListFindingsReportsRequest, ::Iterator(FindingsReportSummary))

    def list_profile_times_pages(input : ListProfileTimesRequest) : ::Iterator(ListProfileTimesResponse)
      Paginators::ListProfileTimes.new(self, input)
    end

    define_kwargs_overload(:list_profile_times_pages, ListProfileTimesRequest, ::Iterator(ListProfileTimesResponse))

    def list_profile_times_each_item(input : ListProfileTimesRequest) : ::Iterator(ProfileTime)
      list_profile_times_pages(input).flat_map do |page|
        page.profile_times || ::Array(ProfileTime?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profile_times_each_item, ListProfileTimesRequest, ::Iterator(ProfileTime))
    OPERATIONS = {
      {name: :get_findings_report_account_summary, input: GetFindingsReportAccountSummaryRequest, output: GetFindingsReportAccountSummaryResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :describe_profiling_group, input: DescribeProfilingGroupRequest, output: DescribeProfilingGroupResponse, kind: :request},
      {name: :update_profiling_group, input: UpdateProfilingGroupRequest, output: UpdateProfilingGroupResponse, kind: :request},
      {name: :delete_profiling_group, input: DeleteProfilingGroupRequest, output: DeleteProfilingGroupResponse, kind: :request},
      {name: :create_profiling_group, input: CreateProfilingGroupRequest, output: CreateProfilingGroupResponse, kind: :request},
      {name: :list_profiling_groups, input: ListProfilingGroupsRequest, output: ListProfilingGroupsResponse, kind: :request},
      {name: :add_notification_channels, input: AddNotificationChannelsRequest, output: AddNotificationChannelsResponse, kind: :request},
      {name: :batch_get_frame_metric_data, input: BatchGetFrameMetricDataRequest, output: BatchGetFrameMetricDataResponse, kind: :request},
      {name: :configure_agent, input: ConfigureAgentRequest, output: ConfigureAgentResponse, kind: :request},
      {name: :get_notification_configuration, input: GetNotificationConfigurationRequest, output: GetNotificationConfigurationResponse, kind: :request},
      {name: :get_policy, input: GetPolicyRequest, output: GetPolicyResponse, kind: :request},
      {name: :get_profile, input: GetProfileRequest, output: GetProfileResponse, kind: :request},
      {name: :get_recommendations, input: GetRecommendationsRequest, output: GetRecommendationsResponse, kind: :request},
      {name: :list_findings_reports, input: ListFindingsReportsRequest, output: ListFindingsReportsResponse, kind: :request},
      {name: :list_profile_times, input: ListProfileTimesRequest, output: ListProfileTimesResponse, kind: :request},
      {name: :post_agent_profile, input: PostAgentProfileRequest, output: PostAgentProfileResponse, kind: :request},
      {name: :put_permission, input: PutPermissionRequest, output: PutPermissionResponse, kind: :request},
      {name: :remove_notification_channel, input: RemoveNotificationChannelRequest, output: RemoveNotificationChannelResponse, kind: :request},
      {name: :remove_permission, input: RemovePermissionRequest, output: RemovePermissionResponse, kind: :request},
      {name: :submit_feedback, input: SubmitFeedbackRequest, output: SubmitFeedbackResponse, kind: :request},
    }
  end
end
