require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ConnectCampaigns
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "connect-campaigns", sdk_id: "ConnectCampaigns")
    end

    private RETRYABLE_ERRORS_CREATECAMPAIGN                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECAMPAIGN                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECONNECTINSTANCECONFIG      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINSTANCEONBOARDINGJOB      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBECAMPAIGN                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETCAMPAIGNSTATE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAMPAIGNSTATEBATCH            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTINSTANCECONFIG         = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETINSTANCEONBOARDINGJOBSTATUS   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTCAMPAIGNS                    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PAUSECAMPAIGN                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTDIALREQUESTBATCH              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_RESUMECAMPAIGN                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTCAMPAIGN                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTINSTANCEONBOARDINGJOB       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STOPCAMPAIGN                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNDIALERCONFIG       = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNNAME               = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNOUTBOUNDCALLCONFIG = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Creates a campaign for the specified Amazon Connect account. This API
    # is idempotent.
    rest_operation create_campaign, "CreateCampaign", ::AWS::ConnectCampaigns::CreateCampaignRequest, ::AWS::ConnectCampaigns::CreateCampaignResponse, "PUT", "/campaigns",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECAMPAIGN}

    # Deletes a campaign from the specified Amazon Connect account.
    rest_operation delete_campaign, "DeleteCampaign", ::AWS::ConnectCampaigns::DeleteCampaignRequest, nil, "DELETE", "/campaigns/{id}", return_type: Nil, path_shape: "DeleteCampaignRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAMPAIGN}

    # Deletes a connect instance config from the specified AWS account.
    rest_operation delete_connect_instance_config, "DeleteConnectInstanceConfig", ::AWS::ConnectCampaigns::DeleteConnectInstanceConfigRequest, nil, "DELETE", "/connect-instance/{connectInstanceId}/config", return_type: Nil, path_shape: "DeleteConnectInstanceConfigRequest",
      errors: [AccessDeniedException, InternalServerException, InvalidStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONNECTINSTANCECONFIG}

    # Delete the Connect Campaigns onboarding job for the specified Amazon
    # Connect instance.
    rest_operation delete_instance_onboarding_job, "DeleteInstanceOnboardingJob", ::AWS::ConnectCampaigns::DeleteInstanceOnboardingJobRequest, nil, "DELETE", "/connect-instance/{connectInstanceId}/onboarding", return_type: Nil, path_shape: "DeleteInstanceOnboardingJobRequest",
      errors: [AccessDeniedException, InternalServerException, InvalidStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINSTANCEONBOARDINGJOB}

    # Describes the specific campaign.
    rest_operation describe_campaign, "DescribeCampaign", ::AWS::ConnectCampaigns::DescribeCampaignRequest, ::AWS::ConnectCampaigns::DescribeCampaignResponse, "GET", "/campaigns/{id}", path_shape: "DescribeCampaignRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBECAMPAIGN}

    # Get state of a campaign for the specified Amazon Connect account.
    rest_operation get_campaign_state, "GetCampaignState", ::AWS::ConnectCampaigns::GetCampaignStateRequest, ::AWS::ConnectCampaigns::GetCampaignStateResponse, "GET", "/campaigns/{id}/state", path_shape: "GetCampaignStateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGNSTATE}

    # Get state of campaigns for the specified Amazon Connect account.
    rest_operation get_campaign_state_batch, "GetCampaignStateBatch", ::AWS::ConnectCampaigns::GetCampaignStateBatchRequest, ::AWS::ConnectCampaigns::GetCampaignStateBatchResponse, "POST", "/campaigns-state",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGNSTATEBATCH}

    # Get the specific Connect instance config.
    rest_operation get_connect_instance_config, "GetConnectInstanceConfig", ::AWS::ConnectCampaigns::GetConnectInstanceConfigRequest, ::AWS::ConnectCampaigns::GetConnectInstanceConfigResponse, "GET", "/connect-instance/{connectInstanceId}/config", path_shape: "GetConnectInstanceConfigRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTINSTANCECONFIG}

    # Get the specific instance onboarding job status.
    rest_operation get_instance_onboarding_job_status, "GetInstanceOnboardingJobStatus", ::AWS::ConnectCampaigns::GetInstanceOnboardingJobStatusRequest, ::AWS::ConnectCampaigns::GetInstanceOnboardingJobStatusResponse, "GET", "/connect-instance/{connectInstanceId}/onboarding", path_shape: "GetInstanceOnboardingJobStatusRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINSTANCEONBOARDINGJOBSTATUS}

    # Provides summary information about the campaigns under the specified
    # Amazon Connect account.
    rest_operation list_campaigns, "ListCampaigns", ::AWS::ConnectCampaigns::ListCampaignsRequest, ::AWS::ConnectCampaigns::ListCampaignsResponse, "POST", "/campaigns-summary",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCAMPAIGNS}

    # List tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ConnectCampaigns::ListTagsForResourceRequest, ::AWS::ConnectCampaigns::ListTagsForResourceResponse, "GET", "/tags/{arn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Pauses a campaign for the specified Amazon Connect account.
    rest_operation pause_campaign, "PauseCampaign", ::AWS::ConnectCampaigns::PauseCampaignRequest, nil, "POST", "/campaigns/{id}/pause", return_type: Nil, path_shape: "PauseCampaignRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PAUSECAMPAIGN}

    # Creates dials requests for the specified campaign Amazon Connect
    # account. This API is idempotent.
    rest_operation put_dial_request_batch, "PutDialRequestBatch", ::AWS::ConnectCampaigns::PutDialRequestBatchRequest, ::AWS::ConnectCampaigns::PutDialRequestBatchResponse, "PUT", "/campaigns/{id}/dial-requests", path_shape: "PutDialRequestBatchRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTDIALREQUESTBATCH}

    # Stops a campaign for the specified Amazon Connect account.
    rest_operation resume_campaign, "ResumeCampaign", ::AWS::ConnectCampaigns::ResumeCampaignRequest, nil, "POST", "/campaigns/{id}/resume", return_type: Nil, path_shape: "ResumeCampaignRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESUMECAMPAIGN}

    # Starts a campaign for the specified Amazon Connect account.
    rest_operation start_campaign, "StartCampaign", ::AWS::ConnectCampaigns::StartCampaignRequest, nil, "POST", "/campaigns/{id}/start", return_type: Nil, path_shape: "StartCampaignRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTCAMPAIGN}

    # Onboard the specific Amazon Connect instance to Connect Campaigns.
    rest_operation start_instance_onboarding_job, "StartInstanceOnboardingJob", ::AWS::ConnectCampaigns::StartInstanceOnboardingJobRequest, ::AWS::ConnectCampaigns::StartInstanceOnboardingJobResponse, "PUT", "/connect-instance/{connectInstanceId}/onboarding", path_shape: "StartInstanceOnboardingJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTINSTANCEONBOARDINGJOB}

    # Stops a campaign for the specified Amazon Connect account.
    rest_operation stop_campaign, "StopCampaign", ::AWS::ConnectCampaigns::StopCampaignRequest, nil, "POST", "/campaigns/{id}/stop", return_type: Nil, path_shape: "StopCampaignRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPCAMPAIGN}

    # Tag a resource.
    rest_operation tag_resource, "TagResource", ::AWS::ConnectCampaigns::TagResourceRequest, nil, "POST", "/tags/{arn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Untag a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::ConnectCampaigns::UntagResourceRequest, nil, "DELETE", "/tags/{arn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Updates the dialer config of a campaign. This API is idempotent.
    rest_operation update_campaign_dialer_config, "UpdateCampaignDialerConfig", ::AWS::ConnectCampaigns::UpdateCampaignDialerConfigRequest, nil, "POST", "/campaigns/{id}/dialer-config", return_type: Nil, path_shape: "UpdateCampaignDialerConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNDIALERCONFIG}

    # Updates the name of a campaign. This API is idempotent.
    rest_operation update_campaign_name, "UpdateCampaignName", ::AWS::ConnectCampaigns::UpdateCampaignNameRequest, nil, "POST", "/campaigns/{id}/name", return_type: Nil, path_shape: "UpdateCampaignNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNNAME}

    # Updates the outbound call config of a campaign. This API is
    # idempotent.
    rest_operation update_campaign_outbound_call_config, "UpdateCampaignOutboundCallConfig", ::AWS::ConnectCampaigns::UpdateCampaignOutboundCallConfigRequest, nil, "POST", "/campaigns/{id}/outbound-call-config", return_type: Nil, path_shape: "UpdateCampaignOutboundCallConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNOUTBOUNDCALLCONFIG}

    def list_campaigns_pages(input : ListCampaignsRequest) : ::Iterator(ListCampaignsResponse)
      Paginators::ListCampaigns.new(self, input)
    end

    define_kwargs_overload(:list_campaigns_pages, ListCampaignsRequest, ::Iterator(ListCampaignsResponse))

    def list_campaigns_each_item(input : ListCampaignsRequest) : ::Iterator(CampaignSummary)
      list_campaigns_pages(input).flat_map do |page|
        page.campaign_summary_list || ::Array(CampaignSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_campaigns_each_item, ListCampaignsRequest, ::Iterator(CampaignSummary))
    OPERATIONS = {
      {name: :create_campaign, input: CreateCampaignRequest, output: CreateCampaignResponse, kind: :request},
      {name: :delete_campaign, input: DeleteCampaignRequest, output: Nil, kind: :request},
      {name: :delete_connect_instance_config, input: DeleteConnectInstanceConfigRequest, output: Nil, kind: :request},
      {name: :delete_instance_onboarding_job, input: DeleteInstanceOnboardingJobRequest, output: Nil, kind: :request},
      {name: :describe_campaign, input: DescribeCampaignRequest, output: DescribeCampaignResponse, kind: :request},
      {name: :get_campaign_state, input: GetCampaignStateRequest, output: GetCampaignStateResponse, kind: :request},
      {name: :get_campaign_state_batch, input: GetCampaignStateBatchRequest, output: GetCampaignStateBatchResponse, kind: :request},
      {name: :get_connect_instance_config, input: GetConnectInstanceConfigRequest, output: GetConnectInstanceConfigResponse, kind: :request},
      {name: :get_instance_onboarding_job_status, input: GetInstanceOnboardingJobStatusRequest, output: GetInstanceOnboardingJobStatusResponse, kind: :request},
      {name: :list_campaigns, input: ListCampaignsRequest, output: ListCampaignsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :pause_campaign, input: PauseCampaignRequest, output: Nil, kind: :request},
      {name: :put_dial_request_batch, input: PutDialRequestBatchRequest, output: PutDialRequestBatchResponse, kind: :request},
      {name: :resume_campaign, input: ResumeCampaignRequest, output: Nil, kind: :request},
      {name: :start_campaign, input: StartCampaignRequest, output: Nil, kind: :request},
      {name: :start_instance_onboarding_job, input: StartInstanceOnboardingJobRequest, output: StartInstanceOnboardingJobResponse, kind: :request},
      {name: :stop_campaign, input: StopCampaignRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_campaign_dialer_config, input: UpdateCampaignDialerConfigRequest, output: Nil, kind: :request},
      {name: :update_campaign_name, input: UpdateCampaignNameRequest, output: Nil, kind: :request},
      {name: :update_campaign_outbound_call_config, input: UpdateCampaignOutboundCallConfigRequest, output: Nil, kind: :request},
    }
  end
end
