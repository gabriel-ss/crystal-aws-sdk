require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ConnectCampaignsV2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "connect-campaigns", sdk_id: "ConnectCampaignsV2")
    end

    private RETRYABLE_ERRORS_CREATECAMPAIGN                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECAMPAIGN                     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECAMPAIGNCHANNELSUBTYPECONFIG = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECAMPAIGNCOMMUNICATIONLIMITS  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECAMPAIGNCOMMUNICATIONTIME    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECAMPAIGNENTRYLIMITS          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DELETECONNECTINSTANCECONFIG        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONNECTINSTANCEINTEGRATION   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEINSTANCEONBOARDINGJOB        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_DESCRIBECAMPAIGN                   = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETCAMPAIGNSTATE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCAMPAIGNSTATEBATCH              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTINSTANCECONFIG           = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETINSTANCECOMMUNICATIONLIMITS     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_GETINSTANCEONBOARDINGJOBSTATUS     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTCAMPAIGNS                      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_LISTCONNECTINSTANCEINTEGRATIONS    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PAUSECAMPAIGN                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTCONNECTINSTANCEINTEGRATION      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTINSTANCECOMMUNICATIONLIMITS     = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_PUTOUTBOUNDREQUESTBATCH            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTPROFILEOUTBOUNDREQUESTBATCH     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_RESUMECAMPAIGN                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTCAMPAIGN                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTINSTANCEONBOARDINGJOB         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STOPCAMPAIGN                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNCHANNELSUBTYPECONFIG = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNCOMMUNICATIONLIMITS  = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNCOMMUNICATIONTIME    = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNENTRYLIMITS          = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNFLOWASSOCIATION      = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNNAME                 = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNSCHEDULE             = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UPDATECAMPAIGNSOURCE               = ::Set(::String){"InternalServerException"}
    # Creates a campaign for the specified Amazon Connect account. This API
    # is idempotent.
    rest_operation create_campaign, "CreateCampaign", ::AWS::ConnectCampaignsV2::CreateCampaignRequest, ::AWS::ConnectCampaignsV2::CreateCampaignResponse, "PUT", "/v2/campaigns",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECAMPAIGN}

    # Deletes a campaign from the specified Amazon Connect account.
    rest_operation delete_campaign, "DeleteCampaign", ::AWS::ConnectCampaignsV2::DeleteCampaignRequest, nil, "DELETE", "/v2/campaigns/{id}", return_type: Nil, path_shape: "DeleteCampaignRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAMPAIGN}

    # Deletes the channel subtype config of a campaign. This API is
    # idempotent.
    rest_operation delete_campaign_channel_subtype_config, "DeleteCampaignChannelSubtypeConfig", ::AWS::ConnectCampaignsV2::DeleteCampaignChannelSubtypeConfigRequest, nil, "DELETE", "/v2/campaigns/{id}/channel-subtype-config", return_type: Nil, path_shape: "DeleteCampaignChannelSubtypeConfigRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAMPAIGNCHANNELSUBTYPECONFIG}

    # Deletes the communication limits config for a campaign. This API is
    # idempotent.
    rest_operation delete_campaign_communication_limits, "DeleteCampaignCommunicationLimits", ::AWS::ConnectCampaignsV2::DeleteCampaignCommunicationLimitsRequest, nil, "DELETE", "/v2/campaigns/{id}/communication-limits", return_type: Nil, path_shape: "DeleteCampaignCommunicationLimitsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAMPAIGNCOMMUNICATIONLIMITS}

    # Deletes the communication time config for a campaign. This API is
    # idempotent.
    rest_operation delete_campaign_communication_time, "DeleteCampaignCommunicationTime", ::AWS::ConnectCampaignsV2::DeleteCampaignCommunicationTimeRequest, nil, "DELETE", "/v2/campaigns/{id}/communication-time", return_type: Nil, path_shape: "DeleteCampaignCommunicationTimeRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAMPAIGNCOMMUNICATIONTIME}

    # Deletes the entry limits config for a campaign. This API is
    # idempotent.
    rest_operation delete_campaign_entry_limits, "DeleteCampaignEntryLimits", ::AWS::ConnectCampaignsV2::DeleteCampaignEntryLimitsRequest, nil, "DELETE", "/v2/campaigns/{id}/entry-limits", return_type: Nil, path_shape: "DeleteCampaignEntryLimitsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECAMPAIGNENTRYLIMITS}

    # Deletes a connect instance config from the specified AWS account.
    rest_operation delete_connect_instance_config, "DeleteConnectInstanceConfig", ::AWS::ConnectCampaignsV2::DeleteConnectInstanceConfigRequest, nil, "DELETE", "/v2/connect-instance/{connectInstanceId}/config", return_type: Nil, path_shape: "DeleteConnectInstanceConfigRequest",
      errors: [AccessDeniedException, InternalServerException, InvalidStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONNECTINSTANCECONFIG}

    # Delete the integration for the specified Amazon Connect instance.
    rest_operation delete_connect_instance_integration, "DeleteConnectInstanceIntegration", ::AWS::ConnectCampaignsV2::DeleteConnectInstanceIntegrationRequest, nil, "POST", "/v2/connect-instance/{connectInstanceId}/integrations/delete", return_type: Nil, path_shape: "DeleteConnectInstanceIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONNECTINSTANCEINTEGRATION}

    # Delete the Connect Campaigns onboarding job for the specified Amazon
    # Connect instance.
    rest_operation delete_instance_onboarding_job, "DeleteInstanceOnboardingJob", ::AWS::ConnectCampaignsV2::DeleteInstanceOnboardingJobRequest, nil, "DELETE", "/v2/connect-instance/{connectInstanceId}/onboarding", return_type: Nil, path_shape: "DeleteInstanceOnboardingJobRequest",
      errors: [AccessDeniedException, InternalServerException, InvalidStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEINSTANCEONBOARDINGJOB}

    # Describes the specific campaign.
    rest_operation describe_campaign, "DescribeCampaign", ::AWS::ConnectCampaignsV2::DescribeCampaignRequest, ::AWS::ConnectCampaignsV2::DescribeCampaignResponse, "GET", "/v2/campaigns/{id}", path_shape: "DescribeCampaignRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBECAMPAIGN}

    # Get state of a campaign for the specified Amazon Connect account.
    rest_operation get_campaign_state, "GetCampaignState", ::AWS::ConnectCampaignsV2::GetCampaignStateRequest, ::AWS::ConnectCampaignsV2::GetCampaignStateResponse, "GET", "/v2/campaigns/{id}/state", path_shape: "GetCampaignStateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGNSTATE}

    # Get state of campaigns for the specified Amazon Connect account.
    rest_operation get_campaign_state_batch, "GetCampaignStateBatch", ::AWS::ConnectCampaignsV2::GetCampaignStateBatchRequest, ::AWS::ConnectCampaignsV2::GetCampaignStateBatchResponse, "POST", "/v2/campaigns-state",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCAMPAIGNSTATEBATCH}

    # Get the specific Connect instance config.
    rest_operation get_connect_instance_config, "GetConnectInstanceConfig", ::AWS::ConnectCampaignsV2::GetConnectInstanceConfigRequest, ::AWS::ConnectCampaignsV2::GetConnectInstanceConfigResponse, "GET", "/v2/connect-instance/{connectInstanceId}/config", path_shape: "GetConnectInstanceConfigRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTINSTANCECONFIG}

    # Get the instance communication limits.
    rest_operation get_instance_communication_limits, "GetInstanceCommunicationLimits", ::AWS::ConnectCampaignsV2::GetInstanceCommunicationLimitsRequest, ::AWS::ConnectCampaignsV2::GetInstanceCommunicationLimitsResponse, "GET", "/v2/connect-instance/{connectInstanceId}/communication-limits", path_shape: "GetInstanceCommunicationLimitsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINSTANCECOMMUNICATIONLIMITS}

    # Get the specific instance onboarding job status.
    rest_operation get_instance_onboarding_job_status, "GetInstanceOnboardingJobStatus", ::AWS::ConnectCampaignsV2::GetInstanceOnboardingJobStatusRequest, ::AWS::ConnectCampaignsV2::GetInstanceOnboardingJobStatusResponse, "GET", "/v2/connect-instance/{connectInstanceId}/onboarding", path_shape: "GetInstanceOnboardingJobStatusRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETINSTANCEONBOARDINGJOBSTATUS}

    # Provides summary information about the campaigns under the specified
    # Amazon Connect account.
    rest_operation list_campaigns, "ListCampaigns", ::AWS::ConnectCampaignsV2::ListCampaignsRequest, ::AWS::ConnectCampaignsV2::ListCampaignsResponse, "POST", "/v2/campaigns-summary",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCAMPAIGNS}

    # Provides summary information about the integration under the specified
    # Connect instance.
    rest_operation list_connect_instance_integrations, "ListConnectInstanceIntegrations", ::AWS::ConnectCampaignsV2::ListConnectInstanceIntegrationsRequest, ::AWS::ConnectCampaignsV2::ListConnectInstanceIntegrationsResponse, "GET", "/v2/connect-instance/{connectInstanceId}/integrations", path_shape: "ListConnectInstanceIntegrationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTINSTANCEINTEGRATIONS}

    # List tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ConnectCampaignsV2::ListTagsForResourceRequest, ::AWS::ConnectCampaignsV2::ListTagsForResourceResponse, "GET", "/v2/tags/{arn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Pauses a campaign for the specified Amazon Connect account.
    rest_operation pause_campaign, "PauseCampaign", ::AWS::ConnectCampaignsV2::PauseCampaignRequest, nil, "POST", "/v2/campaigns/{id}/pause", return_type: Nil, path_shape: "PauseCampaignRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PAUSECAMPAIGN}

    # Put or update the integration for the specified Amazon Connect
    # instance.
    rest_operation put_connect_instance_integration, "PutConnectInstanceIntegration", ::AWS::ConnectCampaignsV2::PutConnectInstanceIntegrationRequest, nil, "PUT", "/v2/connect-instance/{connectInstanceId}/integrations", return_type: Nil, path_shape: "PutConnectInstanceIntegrationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTCONNECTINSTANCEINTEGRATION}

    # Put the instance communication limits. This API is idempotent.
    rest_operation put_instance_communication_limits, "PutInstanceCommunicationLimits", ::AWS::ConnectCampaignsV2::PutInstanceCommunicationLimitsRequest, nil, "PUT", "/v2/connect-instance/{connectInstanceId}/communication-limits", return_type: Nil, path_shape: "PutInstanceCommunicationLimitsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTINSTANCECOMMUNICATIONLIMITS}

    # Creates outbound requests for the specified campaign Amazon Connect
    # account. This API is idempotent.
    rest_operation put_outbound_request_batch, "PutOutboundRequestBatch", ::AWS::ConnectCampaignsV2::PutOutboundRequestBatchRequest, ::AWS::ConnectCampaignsV2::PutOutboundRequestBatchResponse, "PUT", "/v2/campaigns/{id}/outbound-requests", path_shape: "PutOutboundRequestBatchRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTOUTBOUNDREQUESTBATCH}

    # Takes in a list of profile outbound requests to be placed as part of
    # an outbound campaign. This API is idempotent.
    rest_operation put_profile_outbound_request_batch, "PutProfileOutboundRequestBatch", ::AWS::ConnectCampaignsV2::PutProfileOutboundRequestBatchRequest, ::AWS::ConnectCampaignsV2::PutProfileOutboundRequestBatchResponse, "PUT", "/v2/campaigns/{id}/profile-outbound-requests", path_shape: "PutProfileOutboundRequestBatchRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTPROFILEOUTBOUNDREQUESTBATCH}

    # Stops a campaign for the specified Amazon Connect account.
    rest_operation resume_campaign, "ResumeCampaign", ::AWS::ConnectCampaignsV2::ResumeCampaignRequest, nil, "POST", "/v2/campaigns/{id}/resume", return_type: Nil, path_shape: "ResumeCampaignRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESUMECAMPAIGN}

    # Starts a campaign for the specified Amazon Connect account.
    rest_operation start_campaign, "StartCampaign", ::AWS::ConnectCampaignsV2::StartCampaignRequest, nil, "POST", "/v2/campaigns/{id}/start", return_type: Nil, path_shape: "StartCampaignRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTCAMPAIGN}

    # Onboard the specific Amazon Connect instance to Connect Campaigns.
    rest_operation start_instance_onboarding_job, "StartInstanceOnboardingJob", ::AWS::ConnectCampaignsV2::StartInstanceOnboardingJobRequest, ::AWS::ConnectCampaignsV2::StartInstanceOnboardingJobResponse, "PUT", "/v2/connect-instance/{connectInstanceId}/onboarding", path_shape: "StartInstanceOnboardingJobRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTINSTANCEONBOARDINGJOB}

    # Stops a campaign for the specified Amazon Connect account.
    rest_operation stop_campaign, "StopCampaign", ::AWS::ConnectCampaignsV2::StopCampaignRequest, nil, "POST", "/v2/campaigns/{id}/stop", return_type: Nil, path_shape: "StopCampaignRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STOPCAMPAIGN}

    # Tag a resource.
    rest_operation tag_resource, "TagResource", ::AWS::ConnectCampaignsV2::TagResourceRequest, nil, "POST", "/v2/tags/{arn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Untag a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::ConnectCampaignsV2::UntagResourceRequest, nil, "DELETE", "/v2/tags/{arn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Updates the channel subtype config of a campaign. This API is
    # idempotent.
    rest_operation update_campaign_channel_subtype_config, "UpdateCampaignChannelSubtypeConfig", ::AWS::ConnectCampaignsV2::UpdateCampaignChannelSubtypeConfigRequest, nil, "POST", "/v2/campaigns/{id}/channel-subtype-config", return_type: Nil, path_shape: "UpdateCampaignChannelSubtypeConfigRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNCHANNELSUBTYPECONFIG}

    # Updates the communication limits config for a campaign. This API is
    # idempotent.
    rest_operation update_campaign_communication_limits, "UpdateCampaignCommunicationLimits", ::AWS::ConnectCampaignsV2::UpdateCampaignCommunicationLimitsRequest, nil, "POST", "/v2/campaigns/{id}/communication-limits", return_type: Nil, path_shape: "UpdateCampaignCommunicationLimitsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNCOMMUNICATIONLIMITS}

    # Updates the communication time config for a campaign. This API is
    # idempotent.
    rest_operation update_campaign_communication_time, "UpdateCampaignCommunicationTime", ::AWS::ConnectCampaignsV2::UpdateCampaignCommunicationTimeRequest, nil, "POST", "/v2/campaigns/{id}/communication-time", return_type: Nil, path_shape: "UpdateCampaignCommunicationTimeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNCOMMUNICATIONTIME}

    # Updates the entry limits config for a campaign. This API is
    # idempotent.
    rest_operation update_campaign_entry_limits, "UpdateCampaignEntryLimits", ::AWS::ConnectCampaignsV2::UpdateCampaignEntryLimitsRequest, nil, "POST", "/v2/campaigns/{id}/entry-limits", return_type: Nil, path_shape: "UpdateCampaignEntryLimitsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNENTRYLIMITS}

    # Updates the campaign flow associated with a campaign. This API is
    # idempotent.
    rest_operation update_campaign_flow_association, "UpdateCampaignFlowAssociation", ::AWS::ConnectCampaignsV2::UpdateCampaignFlowAssociationRequest, nil, "POST", "/v2/campaigns/{id}/flow", return_type: Nil, path_shape: "UpdateCampaignFlowAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNFLOWASSOCIATION}

    # Updates the name of a campaign. This API is idempotent.
    rest_operation update_campaign_name, "UpdateCampaignName", ::AWS::ConnectCampaignsV2::UpdateCampaignNameRequest, nil, "POST", "/v2/campaigns/{id}/name", return_type: Nil, path_shape: "UpdateCampaignNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNNAME}

    # Updates the schedule for a campaign. This API is idempotent.
    rest_operation update_campaign_schedule, "UpdateCampaignSchedule", ::AWS::ConnectCampaignsV2::UpdateCampaignScheduleRequest, nil, "POST", "/v2/campaigns/{id}/schedule", return_type: Nil, path_shape: "UpdateCampaignScheduleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNSCHEDULE}

    # Updates the campaign source with a campaign. This API is idempotent.
    rest_operation update_campaign_source, "UpdateCampaignSource", ::AWS::ConnectCampaignsV2::UpdateCampaignSourceRequest, nil, "POST", "/v2/campaigns/{id}/source", return_type: Nil, path_shape: "UpdateCampaignSourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidCampaignStateException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECAMPAIGNSOURCE}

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

    def list_connect_instance_integrations_pages(input : ListConnectInstanceIntegrationsRequest) : ::Iterator(ListConnectInstanceIntegrationsResponse)
      Paginators::ListConnectInstanceIntegrations.new(self, input)
    end

    define_kwargs_overload(:list_connect_instance_integrations_pages, ListConnectInstanceIntegrationsRequest, ::Iterator(ListConnectInstanceIntegrationsResponse))

    def list_connect_instance_integrations_each_item(input : ListConnectInstanceIntegrationsRequest) : ::Iterator(IntegrationSummary::Type)
      list_connect_instance_integrations_pages(input).flat_map do |page|
        page.integration_summary_list || ::Array(IntegrationSummary::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connect_instance_integrations_each_item, ListConnectInstanceIntegrationsRequest, ::Iterator(IntegrationSummary::Type))
    OPERATIONS = {
      {name: :create_campaign, input: CreateCampaignRequest, output: CreateCampaignResponse, kind: :request},
      {name: :delete_campaign, input: DeleteCampaignRequest, output: Nil, kind: :request},
      {name: :delete_campaign_channel_subtype_config, input: DeleteCampaignChannelSubtypeConfigRequest, output: Nil, kind: :request},
      {name: :delete_campaign_communication_limits, input: DeleteCampaignCommunicationLimitsRequest, output: Nil, kind: :request},
      {name: :delete_campaign_communication_time, input: DeleteCampaignCommunicationTimeRequest, output: Nil, kind: :request},
      {name: :delete_campaign_entry_limits, input: DeleteCampaignEntryLimitsRequest, output: Nil, kind: :request},
      {name: :delete_connect_instance_config, input: DeleteConnectInstanceConfigRequest, output: Nil, kind: :request},
      {name: :delete_connect_instance_integration, input: DeleteConnectInstanceIntegrationRequest, output: Nil, kind: :request},
      {name: :delete_instance_onboarding_job, input: DeleteInstanceOnboardingJobRequest, output: Nil, kind: :request},
      {name: :describe_campaign, input: DescribeCampaignRequest, output: DescribeCampaignResponse, kind: :request},
      {name: :get_campaign_state, input: GetCampaignStateRequest, output: GetCampaignStateResponse, kind: :request},
      {name: :get_campaign_state_batch, input: GetCampaignStateBatchRequest, output: GetCampaignStateBatchResponse, kind: :request},
      {name: :get_connect_instance_config, input: GetConnectInstanceConfigRequest, output: GetConnectInstanceConfigResponse, kind: :request},
      {name: :get_instance_communication_limits, input: GetInstanceCommunicationLimitsRequest, output: GetInstanceCommunicationLimitsResponse, kind: :request},
      {name: :get_instance_onboarding_job_status, input: GetInstanceOnboardingJobStatusRequest, output: GetInstanceOnboardingJobStatusResponse, kind: :request},
      {name: :list_campaigns, input: ListCampaignsRequest, output: ListCampaignsResponse, kind: :request},
      {name: :list_connect_instance_integrations, input: ListConnectInstanceIntegrationsRequest, output: ListConnectInstanceIntegrationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :pause_campaign, input: PauseCampaignRequest, output: Nil, kind: :request},
      {name: :put_connect_instance_integration, input: PutConnectInstanceIntegrationRequest, output: Nil, kind: :request},
      {name: :put_instance_communication_limits, input: PutInstanceCommunicationLimitsRequest, output: Nil, kind: :request},
      {name: :put_outbound_request_batch, input: PutOutboundRequestBatchRequest, output: PutOutboundRequestBatchResponse, kind: :request},
      {name: :put_profile_outbound_request_batch, input: PutProfileOutboundRequestBatchRequest, output: PutProfileOutboundRequestBatchResponse, kind: :request},
      {name: :resume_campaign, input: ResumeCampaignRequest, output: Nil, kind: :request},
      {name: :start_campaign, input: StartCampaignRequest, output: Nil, kind: :request},
      {name: :start_instance_onboarding_job, input: StartInstanceOnboardingJobRequest, output: StartInstanceOnboardingJobResponse, kind: :request},
      {name: :stop_campaign, input: StopCampaignRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_campaign_channel_subtype_config, input: UpdateCampaignChannelSubtypeConfigRequest, output: Nil, kind: :request},
      {name: :update_campaign_communication_limits, input: UpdateCampaignCommunicationLimitsRequest, output: Nil, kind: :request},
      {name: :update_campaign_communication_time, input: UpdateCampaignCommunicationTimeRequest, output: Nil, kind: :request},
      {name: :update_campaign_entry_limits, input: UpdateCampaignEntryLimitsRequest, output: Nil, kind: :request},
      {name: :update_campaign_flow_association, input: UpdateCampaignFlowAssociationRequest, output: Nil, kind: :request},
      {name: :update_campaign_name, input: UpdateCampaignNameRequest, output: Nil, kind: :request},
      {name: :update_campaign_schedule, input: UpdateCampaignScheduleRequest, output: Nil, kind: :request},
      {name: :update_campaign_source, input: UpdateCampaignSourceRequest, output: Nil, kind: :request},
    }
  end
end
