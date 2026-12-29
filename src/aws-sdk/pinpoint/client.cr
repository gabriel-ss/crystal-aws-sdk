require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Pinpoint
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("pinpoint", config, signing_name: "mobiletargeting", sdk_id: "Pinpoint")
    end

    # Creates an application.
    rest_operation create_app, "CreateApp", ::AWS::Pinpoint::CreateAppRequest, ::AWS::Pinpoint::CreateAppResponse, "POST", "/v1/apps", decode: :response,
      body: (input.create_application_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a new campaign for an application or updates the settings of
    # an existing campaign for an application.
    rest_operation create_campaign, "CreateCampaign", ::AWS::Pinpoint::CreateCampaignRequest, ::AWS::Pinpoint::CreateCampaignResponse, "POST", "/v1/apps/{ApplicationId}/campaigns", path_shape: "CreateCampaignRequest", decode: :response,
      body: (input.write_campaign_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a message template for messages that are sent through the
    # email channel.
    rest_operation create_email_template, "CreateEmailTemplate", ::AWS::Pinpoint::CreateEmailTemplateRequest, ::AWS::Pinpoint::CreateEmailTemplateResponse, "POST", "/v1/templates/{TemplateName}/email", path_shape: "CreateEmailTemplateRequest", decode: :response,
      body: (input.email_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Creates an export job for an application.
    rest_operation create_export_job, "CreateExportJob", ::AWS::Pinpoint::CreateExportJobRequest, ::AWS::Pinpoint::CreateExportJobResponse, "POST", "/v1/apps/{ApplicationId}/jobs/export", path_shape: "CreateExportJobRequest", decode: :response,
      body: (input.export_job_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates an import job for an application.
    rest_operation create_import_job, "CreateImportJob", ::AWS::Pinpoint::CreateImportJobRequest, ::AWS::Pinpoint::CreateImportJobResponse, "POST", "/v1/apps/{ApplicationId}/jobs/import", path_shape: "CreateImportJobRequest", decode: :response,
      body: (input.import_job_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a new message template for messages using the in-app message
    # channel.
    rest_operation create_in_app_template, "CreateInAppTemplate", ::AWS::Pinpoint::CreateInAppTemplateRequest, ::AWS::Pinpoint::CreateInAppTemplateResponse, "POST", "/v1/templates/{TemplateName}/inapp", path_shape: "CreateInAppTemplateRequest", decode: :response,
      body: (input.in_app_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Creates a journey for an application.
    rest_operation create_journey, "CreateJourney", ::AWS::Pinpoint::CreateJourneyRequest, ::AWS::Pinpoint::CreateJourneyResponse, "POST", "/v1/apps/{ApplicationId}/journeys", path_shape: "CreateJourneyRequest", decode: :response,
      body: (input.write_journey_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a message template for messages that are sent through a push
    # notification channel.
    rest_operation create_push_template, "CreatePushTemplate", ::AWS::Pinpoint::CreatePushTemplateRequest, ::AWS::Pinpoint::CreatePushTemplateResponse, "POST", "/v1/templates/{TemplateName}/push", path_shape: "CreatePushTemplateRequest", decode: :response,
      body: (input.push_notification_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Creates an Amazon Pinpoint configuration for a recommender model.
    rest_operation create_recommender_configuration, "CreateRecommenderConfiguration", ::AWS::Pinpoint::CreateRecommenderConfigurationRequest, ::AWS::Pinpoint::CreateRecommenderConfigurationResponse, "POST", "/v1/recommenders", decode: :response,
      body: (input.create_recommender_configuration.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a new segment for an application or updates the configuration,
    # dimension, and other settings for an existing segment that's
    # associated with an application.
    rest_operation create_segment, "CreateSegment", ::AWS::Pinpoint::CreateSegmentRequest, ::AWS::Pinpoint::CreateSegmentResponse, "POST", "/v1/apps/{ApplicationId}/segments", path_shape: "CreateSegmentRequest", decode: :response,
      body: (input.write_segment_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a message template for messages that are sent through the SMS
    # channel.
    rest_operation create_sms_template, "CreateSmsTemplate", ::AWS::Pinpoint::CreateSmsTemplateRequest, ::AWS::Pinpoint::CreateSmsTemplateResponse, "POST", "/v1/templates/{TemplateName}/sms", path_shape: "CreateSmsTemplateRequest", decode: :response,
      body: (input.sms_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Creates a message template for messages that are sent through the
    # voice channel.
    rest_operation create_voice_template, "CreateVoiceTemplate", ::AWS::Pinpoint::CreateVoiceTemplateRequest, ::AWS::Pinpoint::CreateVoiceTemplateResponse, "POST", "/v1/templates/{TemplateName}/voice", path_shape: "CreateVoiceTemplateRequest", decode: :response,
      body: (input.voice_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Disables the ADM channel for an application and deletes any existing
    # settings for the channel.
    rest_operation delete_adm_channel, "DeleteAdmChannel", ::AWS::Pinpoint::DeleteAdmChannelRequest, ::AWS::Pinpoint::DeleteAdmChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/adm", path_shape: "DeleteAdmChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the APNs channel for an application and deletes any existing
    # settings for the channel.
    rest_operation delete_apns_channel, "DeleteApnsChannel", ::AWS::Pinpoint::DeleteApnsChannelRequest, ::AWS::Pinpoint::DeleteApnsChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/apns", path_shape: "DeleteApnsChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the APNs sandbox channel for an application and deletes any
    # existing settings for the channel.
    rest_operation delete_apns_sandbox_channel, "DeleteApnsSandboxChannel", ::AWS::Pinpoint::DeleteApnsSandboxChannelRequest, ::AWS::Pinpoint::DeleteApnsSandboxChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/apns_sandbox", path_shape: "DeleteApnsSandboxChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the APNs VoIP channel for an application and deletes any
    # existing settings for the channel.
    rest_operation delete_apns_voip_channel, "DeleteApnsVoipChannel", ::AWS::Pinpoint::DeleteApnsVoipChannelRequest, ::AWS::Pinpoint::DeleteApnsVoipChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/apns_voip", path_shape: "DeleteApnsVoipChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the APNs VoIP sandbox channel for an application and deletes
    # any existing settings for the channel.
    rest_operation delete_apns_voip_sandbox_channel, "DeleteApnsVoipSandboxChannel", ::AWS::Pinpoint::DeleteApnsVoipSandboxChannelRequest, ::AWS::Pinpoint::DeleteApnsVoipSandboxChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/apns_voip_sandbox", path_shape: "DeleteApnsVoipSandboxChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes an application.
    rest_operation delete_app, "DeleteApp", ::AWS::Pinpoint::DeleteAppRequest, ::AWS::Pinpoint::DeleteAppResponse, "DELETE", "/v1/apps/{ApplicationId}", path_shape: "DeleteAppRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the Baidu channel for an application and deletes any existing
    # settings for the channel.
    rest_operation delete_baidu_channel, "DeleteBaiduChannel", ::AWS::Pinpoint::DeleteBaiduChannelRequest, ::AWS::Pinpoint::DeleteBaiduChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/baidu", path_shape: "DeleteBaiduChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes a campaign from an application.
    rest_operation delete_campaign, "DeleteCampaign", ::AWS::Pinpoint::DeleteCampaignRequest, ::AWS::Pinpoint::DeleteCampaignResponse, "DELETE", "/v1/apps/{ApplicationId}/campaigns/{CampaignId}", path_shape: "DeleteCampaignRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the email channel for an application and deletes any existing
    # settings for the channel.
    rest_operation delete_email_channel, "DeleteEmailChannel", ::AWS::Pinpoint::DeleteEmailChannelRequest, ::AWS::Pinpoint::DeleteEmailChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/email", path_shape: "DeleteEmailChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes a message template for messages that were sent through the
    # email channel.
    rest_operation delete_email_template, "DeleteEmailTemplate", ::AWS::Pinpoint::DeleteEmailTemplateRequest, ::AWS::Pinpoint::DeleteEmailTemplateResponse, "DELETE", "/v1/templates/{TemplateName}/email", path_shape: "DeleteEmailTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes an endpoint from an application.
    rest_operation delete_endpoint, "DeleteEndpoint", ::AWS::Pinpoint::DeleteEndpointRequest, ::AWS::Pinpoint::DeleteEndpointResponse, "DELETE", "/v1/apps/{ApplicationId}/endpoints/{EndpointId}", path_shape: "DeleteEndpointRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes the event stream for an application.
    rest_operation delete_event_stream, "DeleteEventStream", ::AWS::Pinpoint::DeleteEventStreamRequest, ::AWS::Pinpoint::DeleteEventStreamResponse, "DELETE", "/v1/apps/{ApplicationId}/eventstream", path_shape: "DeleteEventStreamRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the GCM channel for an application and deletes any existing
    # settings for the channel.
    rest_operation delete_gcm_channel, "DeleteGcmChannel", ::AWS::Pinpoint::DeleteGcmChannelRequest, ::AWS::Pinpoint::DeleteGcmChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/gcm", path_shape: "DeleteGcmChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes a message template for messages sent using the in-app message
    # channel.
    rest_operation delete_in_app_template, "DeleteInAppTemplate", ::AWS::Pinpoint::DeleteInAppTemplateRequest, ::AWS::Pinpoint::DeleteInAppTemplateResponse, "DELETE", "/v1/templates/{TemplateName}/inapp", path_shape: "DeleteInAppTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes a journey from an application.
    rest_operation delete_journey, "DeleteJourney", ::AWS::Pinpoint::DeleteJourneyRequest, ::AWS::Pinpoint::DeleteJourneyResponse, "DELETE", "/v1/apps/{ApplicationId}/journeys/{JourneyId}", path_shape: "DeleteJourneyRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes a message template for messages that were sent through a push
    # notification channel.
    rest_operation delete_push_template, "DeletePushTemplate", ::AWS::Pinpoint::DeletePushTemplateRequest, ::AWS::Pinpoint::DeletePushTemplateResponse, "DELETE", "/v1/templates/{TemplateName}/push", path_shape: "DeletePushTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes an Amazon Pinpoint configuration for a recommender model.
    rest_operation delete_recommender_configuration, "DeleteRecommenderConfiguration", ::AWS::Pinpoint::DeleteRecommenderConfigurationRequest, ::AWS::Pinpoint::DeleteRecommenderConfigurationResponse, "DELETE", "/v1/recommenders/{RecommenderId}", path_shape: "DeleteRecommenderConfigurationRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes a segment from an application.
    rest_operation delete_segment, "DeleteSegment", ::AWS::Pinpoint::DeleteSegmentRequest, ::AWS::Pinpoint::DeleteSegmentResponse, "DELETE", "/v1/apps/{ApplicationId}/segments/{SegmentId}", path_shape: "DeleteSegmentRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the SMS channel for an application and deletes any existing
    # settings for the channel.
    rest_operation delete_sms_channel, "DeleteSmsChannel", ::AWS::Pinpoint::DeleteSmsChannelRequest, ::AWS::Pinpoint::DeleteSmsChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/sms", path_shape: "DeleteSmsChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes a message template for messages that were sent through the SMS
    # channel.
    rest_operation delete_sms_template, "DeleteSmsTemplate", ::AWS::Pinpoint::DeleteSmsTemplateRequest, ::AWS::Pinpoint::DeleteSmsTemplateResponse, "DELETE", "/v1/templates/{TemplateName}/sms", path_shape: "DeleteSmsTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes all the endpoints that are associated with a specific user ID.
    rest_operation delete_user_endpoints, "DeleteUserEndpoints", ::AWS::Pinpoint::DeleteUserEndpointsRequest, ::AWS::Pinpoint::DeleteUserEndpointsResponse, "DELETE", "/v1/apps/{ApplicationId}/users/{UserId}", path_shape: "DeleteUserEndpointsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Disables the voice channel for an application and deletes any existing
    # settings for the channel.
    rest_operation delete_voice_channel, "DeleteVoiceChannel", ::AWS::Pinpoint::DeleteVoiceChannelRequest, ::AWS::Pinpoint::DeleteVoiceChannelResponse, "DELETE", "/v1/apps/{ApplicationId}/channels/voice", path_shape: "DeleteVoiceChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Deletes a message template for messages that were sent through the
    # voice channel.
    rest_operation delete_voice_template, "DeleteVoiceTemplate", ::AWS::Pinpoint::DeleteVoiceTemplateRequest, ::AWS::Pinpoint::DeleteVoiceTemplateResponse, "DELETE", "/v1/templates/{TemplateName}/voice", path_shape: "DeleteVoiceTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the ADM channel
    # for an application.
    rest_operation get_adm_channel, "GetAdmChannel", ::AWS::Pinpoint::GetAdmChannelRequest, ::AWS::Pinpoint::GetAdmChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/adm", path_shape: "GetAdmChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the APNs
    # channel for an application.
    rest_operation get_apns_channel, "GetApnsChannel", ::AWS::Pinpoint::GetApnsChannelRequest, ::AWS::Pinpoint::GetApnsChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/apns", path_shape: "GetApnsChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the APNs
    # sandbox channel for an application.
    rest_operation get_apns_sandbox_channel, "GetApnsSandboxChannel", ::AWS::Pinpoint::GetApnsSandboxChannelRequest, ::AWS::Pinpoint::GetApnsSandboxChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/apns_sandbox", path_shape: "GetApnsSandboxChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the APNs VoIP
    # channel for an application.
    rest_operation get_apns_voip_channel, "GetApnsVoipChannel", ::AWS::Pinpoint::GetApnsVoipChannelRequest, ::AWS::Pinpoint::GetApnsVoipChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/apns_voip", path_shape: "GetApnsVoipChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the APNs VoIP
    # sandbox channel for an application.
    rest_operation get_apns_voip_sandbox_channel, "GetApnsVoipSandboxChannel", ::AWS::Pinpoint::GetApnsVoipSandboxChannelRequest, ::AWS::Pinpoint::GetApnsVoipSandboxChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/apns_voip_sandbox", path_shape: "GetApnsVoipSandboxChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about an application.
    rest_operation get_app, "GetApp", ::AWS::Pinpoint::GetAppRequest, ::AWS::Pinpoint::GetAppResponse, "GET", "/v1/apps/{ApplicationId}", path_shape: "GetAppRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves (queries) pre-aggregated data for a standard metric that
    # applies to an application.
    rest_operation get_application_date_range_kpi, "GetApplicationDateRangeKpi", ::AWS::Pinpoint::GetApplicationDateRangeKpiRequest, ::AWS::Pinpoint::GetApplicationDateRangeKpiResponse, "GET", "/v1/apps/{ApplicationId}/kpis/daterange/{KpiName}", path_shape: "GetApplicationDateRangeKpiRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the settings for an application.
    rest_operation get_application_settings, "GetApplicationSettings", ::AWS::Pinpoint::GetApplicationSettingsRequest, ::AWS::Pinpoint::GetApplicationSettingsResponse, "GET", "/v1/apps/{ApplicationId}/settings", path_shape: "GetApplicationSettingsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about all the applications that are associated
    # with your Amazon Pinpoint account.
    rest_operation get_apps, "GetApps", ::AWS::Pinpoint::GetAppsRequest, ::AWS::Pinpoint::GetAppsResponse, "GET", "/v1/apps", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the Baidu
    # channel for an application.
    rest_operation get_baidu_channel, "GetBaiduChannel", ::AWS::Pinpoint::GetBaiduChannelRequest, ::AWS::Pinpoint::GetBaiduChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/baidu", path_shape: "GetBaiduChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status, configuration, and other
    # settings for a campaign.
    rest_operation get_campaign, "GetCampaign", ::AWS::Pinpoint::GetCampaignRequest, ::AWS::Pinpoint::GetCampaignResponse, "GET", "/v1/apps/{ApplicationId}/campaigns/{CampaignId}", path_shape: "GetCampaignRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about all the activities for a campaign.
    rest_operation get_campaign_activities, "GetCampaignActivities", ::AWS::Pinpoint::GetCampaignActivitiesRequest, ::AWS::Pinpoint::GetCampaignActivitiesResponse, "GET", "/v1/apps/{ApplicationId}/campaigns/{CampaignId}/activities", path_shape: "GetCampaignActivitiesRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves (queries) pre-aggregated data for a standard metric that
    # applies to a campaign.
    rest_operation get_campaign_date_range_kpi, "GetCampaignDateRangeKpi", ::AWS::Pinpoint::GetCampaignDateRangeKpiRequest, ::AWS::Pinpoint::GetCampaignDateRangeKpiResponse, "GET", "/v1/apps/{ApplicationId}/campaigns/{CampaignId}/kpis/daterange/{KpiName}", path_shape: "GetCampaignDateRangeKpiRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status, configuration, and other
    # settings for all the campaigns that are associated with an
    # application.
    rest_operation get_campaigns, "GetCampaigns", ::AWS::Pinpoint::GetCampaignsRequest, ::AWS::Pinpoint::GetCampaignsResponse, "GET", "/v1/apps/{ApplicationId}/campaigns", path_shape: "GetCampaignsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status, configuration, and other
    # settings for a specific version of a campaign.
    rest_operation get_campaign_version, "GetCampaignVersion", ::AWS::Pinpoint::GetCampaignVersionRequest, ::AWS::Pinpoint::GetCampaignVersionResponse, "GET", "/v1/apps/{ApplicationId}/campaigns/{CampaignId}/versions/{Version}", path_shape: "GetCampaignVersionRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status, configuration, and other
    # settings for all versions of a campaign.
    rest_operation get_campaign_versions, "GetCampaignVersions", ::AWS::Pinpoint::GetCampaignVersionsRequest, ::AWS::Pinpoint::GetCampaignVersionsResponse, "GET", "/v1/apps/{ApplicationId}/campaigns/{CampaignId}/versions", path_shape: "GetCampaignVersionsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the history and status of each channel for
    # an application.
    rest_operation get_channels, "GetChannels", ::AWS::Pinpoint::GetChannelsRequest, ::AWS::Pinpoint::GetChannelsResponse, "GET", "/v1/apps/{ApplicationId}/channels", path_shape: "GetChannelsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the email
    # channel for an application.
    rest_operation get_email_channel, "GetEmailChannel", ::AWS::Pinpoint::GetEmailChannelRequest, ::AWS::Pinpoint::GetEmailChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/email", path_shape: "GetEmailChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves the content and settings of a message template for messages
    # that are sent through the email channel.
    rest_operation get_email_template, "GetEmailTemplate", ::AWS::Pinpoint::GetEmailTemplateRequest, ::AWS::Pinpoint::GetEmailTemplateResponse, "GET", "/v1/templates/{TemplateName}/email", path_shape: "GetEmailTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the settings and attributes of a specific
    # endpoint for an application.
    rest_operation get_endpoint, "GetEndpoint", ::AWS::Pinpoint::GetEndpointRequest, ::AWS::Pinpoint::GetEndpointResponse, "GET", "/v1/apps/{ApplicationId}/endpoints/{EndpointId}", path_shape: "GetEndpointRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the event stream settings for an
    # application.
    rest_operation get_event_stream, "GetEventStream", ::AWS::Pinpoint::GetEventStreamRequest, ::AWS::Pinpoint::GetEventStreamResponse, "GET", "/v1/apps/{ApplicationId}/eventstream", path_shape: "GetEventStreamRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of a specific
    # export job for an application.
    rest_operation get_export_job, "GetExportJob", ::AWS::Pinpoint::GetExportJobRequest, ::AWS::Pinpoint::GetExportJobResponse, "GET", "/v1/apps/{ApplicationId}/jobs/export/{JobId}", path_shape: "GetExportJobRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of all the export
    # jobs for an application.
    rest_operation get_export_jobs, "GetExportJobs", ::AWS::Pinpoint::GetExportJobsRequest, ::AWS::Pinpoint::GetExportJobsResponse, "GET", "/v1/apps/{ApplicationId}/jobs/export", path_shape: "GetExportJobsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the GCM channel
    # for an application.
    rest_operation get_gcm_channel, "GetGcmChannel", ::AWS::Pinpoint::GetGcmChannelRequest, ::AWS::Pinpoint::GetGcmChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/gcm", path_shape: "GetGcmChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of a specific
    # import job for an application.
    rest_operation get_import_job, "GetImportJob", ::AWS::Pinpoint::GetImportJobRequest, ::AWS::Pinpoint::GetImportJobResponse, "GET", "/v1/apps/{ApplicationId}/jobs/import/{JobId}", path_shape: "GetImportJobRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of all the import
    # jobs for an application.
    rest_operation get_import_jobs, "GetImportJobs", ::AWS::Pinpoint::GetImportJobsRequest, ::AWS::Pinpoint::GetImportJobsResponse, "GET", "/v1/apps/{ApplicationId}/jobs/import", path_shape: "GetImportJobsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves the in-app messages targeted for the provided endpoint ID.
    rest_operation get_in_app_messages, "GetInAppMessages", ::AWS::Pinpoint::GetInAppMessagesRequest, ::AWS::Pinpoint::GetInAppMessagesResponse, "GET", "/v1/apps/{ApplicationId}/endpoints/{EndpointId}/inappmessages", path_shape: "GetInAppMessagesRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves the content and settings of a message template for messages
    # sent through the in-app channel.
    rest_operation get_in_app_template, "GetInAppTemplate", ::AWS::Pinpoint::GetInAppTemplateRequest, ::AWS::Pinpoint::GetInAppTemplateResponse, "GET", "/v1/templates/{TemplateName}/inapp", path_shape: "GetInAppTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status, configuration, and other
    # settings for a journey.
    rest_operation get_journey, "GetJourney", ::AWS::Pinpoint::GetJourneyRequest, ::AWS::Pinpoint::GetJourneyResponse, "GET", "/v1/apps/{ApplicationId}/journeys/{JourneyId}", path_shape: "GetJourneyRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves (queries) pre-aggregated data for a standard engagement
    # metric that applies to a journey.
    rest_operation get_journey_date_range_kpi, "GetJourneyDateRangeKpi", ::AWS::Pinpoint::GetJourneyDateRangeKpiRequest, ::AWS::Pinpoint::GetJourneyDateRangeKpiResponse, "GET", "/v1/apps/{ApplicationId}/journeys/{JourneyId}/kpis/daterange/{KpiName}", path_shape: "GetJourneyDateRangeKpiRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves (queries) pre-aggregated data for a standard execution
    # metric that applies to a journey activity.
    rest_operation get_journey_execution_activity_metrics, "GetJourneyExecutionActivityMetrics", ::AWS::Pinpoint::GetJourneyExecutionActivityMetricsRequest, ::AWS::Pinpoint::GetJourneyExecutionActivityMetricsResponse, "GET", "/v1/apps/{ApplicationId}/journeys/{JourneyId}/activities/{JourneyActivityId}/execution-metrics", path_shape: "GetJourneyExecutionActivityMetricsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves (queries) pre-aggregated data for a standard execution
    # metric that applies to a journey.
    rest_operation get_journey_execution_metrics, "GetJourneyExecutionMetrics", ::AWS::Pinpoint::GetJourneyExecutionMetricsRequest, ::AWS::Pinpoint::GetJourneyExecutionMetricsResponse, "GET", "/v1/apps/{ApplicationId}/journeys/{JourneyId}/execution-metrics", path_shape: "GetJourneyExecutionMetricsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves (queries) pre-aggregated data for a standard run execution
    # metric that applies to a journey activity.
    rest_operation get_journey_run_execution_activity_metrics, "GetJourneyRunExecutionActivityMetrics", ::AWS::Pinpoint::GetJourneyRunExecutionActivityMetricsRequest, ::AWS::Pinpoint::GetJourneyRunExecutionActivityMetricsResponse, "GET", "/v1/apps/{ApplicationId}/journeys/{JourneyId}/runs/{RunId}/activities/{JourneyActivityId}/execution-metrics", path_shape: "GetJourneyRunExecutionActivityMetricsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves (queries) pre-aggregated data for a standard run execution
    # metric that applies to a journey.
    rest_operation get_journey_run_execution_metrics, "GetJourneyRunExecutionMetrics", ::AWS::Pinpoint::GetJourneyRunExecutionMetricsRequest, ::AWS::Pinpoint::GetJourneyRunExecutionMetricsResponse, "GET", "/v1/apps/{ApplicationId}/journeys/{JourneyId}/runs/{RunId}/execution-metrics", path_shape: "GetJourneyRunExecutionMetricsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Provides information about the runs of a journey.
    rest_operation get_journey_runs, "GetJourneyRuns", ::AWS::Pinpoint::GetJourneyRunsRequest, ::AWS::Pinpoint::GetJourneyRunsResponse, "GET", "/v1/apps/{ApplicationId}/journeys/{JourneyId}/runs", path_shape: "GetJourneyRunsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves the content and settings of a message template for messages
    # that are sent through a push notification channel.
    rest_operation get_push_template, "GetPushTemplate", ::AWS::Pinpoint::GetPushTemplateRequest, ::AWS::Pinpoint::GetPushTemplateResponse, "GET", "/v1/templates/{TemplateName}/push", path_shape: "GetPushTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about an Amazon Pinpoint configuration for a
    # recommender model.
    rest_operation get_recommender_configuration, "GetRecommenderConfiguration", ::AWS::Pinpoint::GetRecommenderConfigurationRequest, ::AWS::Pinpoint::GetRecommenderConfigurationResponse, "GET", "/v1/recommenders/{RecommenderId}", path_shape: "GetRecommenderConfigurationRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about all the recommender model configurations
    # that are associated with your Amazon Pinpoint account.
    rest_operation get_recommender_configurations, "GetRecommenderConfigurations", ::AWS::Pinpoint::GetRecommenderConfigurationsRequest, ::AWS::Pinpoint::GetRecommenderConfigurationsResponse, "GET", "/v1/recommenders", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the configuration, dimension, and other
    # settings for a specific segment that's associated with an application.
    rest_operation get_segment, "GetSegment", ::AWS::Pinpoint::GetSegmentRequest, ::AWS::Pinpoint::GetSegmentResponse, "GET", "/v1/apps/{ApplicationId}/segments/{SegmentId}", path_shape: "GetSegmentRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the export jobs
    # for a segment.
    rest_operation get_segment_export_jobs, "GetSegmentExportJobs", ::AWS::Pinpoint::GetSegmentExportJobsRequest, ::AWS::Pinpoint::GetSegmentExportJobsResponse, "GET", "/v1/apps/{ApplicationId}/segments/{SegmentId}/jobs/export", path_shape: "GetSegmentExportJobsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the import jobs
    # for a segment.
    rest_operation get_segment_import_jobs, "GetSegmentImportJobs", ::AWS::Pinpoint::GetSegmentImportJobsRequest, ::AWS::Pinpoint::GetSegmentImportJobsResponse, "GET", "/v1/apps/{ApplicationId}/segments/{SegmentId}/jobs/import", path_shape: "GetSegmentImportJobsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the configuration, dimension, and other
    # settings for all the segments that are associated with an application.
    rest_operation get_segments, "GetSegments", ::AWS::Pinpoint::GetSegmentsRequest, ::AWS::Pinpoint::GetSegmentsResponse, "GET", "/v1/apps/{ApplicationId}/segments", path_shape: "GetSegmentsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the configuration, dimension, and other
    # settings for a specific version of a segment that's associated with an
    # application.
    rest_operation get_segment_version, "GetSegmentVersion", ::AWS::Pinpoint::GetSegmentVersionRequest, ::AWS::Pinpoint::GetSegmentVersionResponse, "GET", "/v1/apps/{ApplicationId}/segments/{SegmentId}/versions/{Version}", path_shape: "GetSegmentVersionRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the configuration, dimension, and other
    # settings for all the versions of a specific segment that's associated
    # with an application.
    rest_operation get_segment_versions, "GetSegmentVersions", ::AWS::Pinpoint::GetSegmentVersionsRequest, ::AWS::Pinpoint::GetSegmentVersionsResponse, "GET", "/v1/apps/{ApplicationId}/segments/{SegmentId}/versions", path_shape: "GetSegmentVersionsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the SMS channel
    # for an application.
    rest_operation get_sms_channel, "GetSmsChannel", ::AWS::Pinpoint::GetSmsChannelRequest, ::AWS::Pinpoint::GetSmsChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/sms", path_shape: "GetSmsChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves the content and settings of a message template for messages
    # that are sent through the SMS channel.
    rest_operation get_sms_template, "GetSmsTemplate", ::AWS::Pinpoint::GetSmsTemplateRequest, ::AWS::Pinpoint::GetSmsTemplateResponse, "GET", "/v1/templates/{TemplateName}/sms", path_shape: "GetSmsTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about all the endpoints that are associated with
    # a specific user ID.
    rest_operation get_user_endpoints, "GetUserEndpoints", ::AWS::Pinpoint::GetUserEndpointsRequest, ::AWS::Pinpoint::GetUserEndpointsResponse, "GET", "/v1/apps/{ApplicationId}/users/{UserId}", path_shape: "GetUserEndpointsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status and settings of the voice
    # channel for an application.
    rest_operation get_voice_channel, "GetVoiceChannel", ::AWS::Pinpoint::GetVoiceChannelRequest, ::AWS::Pinpoint::GetVoiceChannelResponse, "GET", "/v1/apps/{ApplicationId}/channels/voice", path_shape: "GetVoiceChannelRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves the content and settings of a message template for messages
    # that are sent through the voice channel.
    rest_operation get_voice_template, "GetVoiceTemplate", ::AWS::Pinpoint::GetVoiceTemplateRequest, ::AWS::Pinpoint::GetVoiceTemplateResponse, "GET", "/v1/templates/{TemplateName}/voice", path_shape: "GetVoiceTemplateRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about the status, configuration, and other
    # settings for all the journeys that are associated with an application.
    rest_operation list_journeys, "ListJourneys", ::AWS::Pinpoint::ListJourneysRequest, ::AWS::Pinpoint::ListJourneysResponse, "GET", "/v1/apps/{ApplicationId}/journeys", path_shape: "ListJourneysRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves all the tags (keys and values) that are associated with an
    # application, campaign, message template, or segment.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Pinpoint::ListTagsForResourceRequest, ::AWS::Pinpoint::ListTagsForResourceResponse, "GET", "/v1/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest", decode: :response

    # Retrieves information about all the message templates that are
    # associated with your Amazon Pinpoint account.
    rest_operation list_templates, "ListTemplates", ::AWS::Pinpoint::ListTemplatesRequest, ::AWS::Pinpoint::ListTemplatesResponse, "GET", "/v1/templates", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, TooManyRequestsException]

    # Retrieves information about all the versions of a specific message
    # template.
    rest_operation list_template_versions, "ListTemplateVersions", ::AWS::Pinpoint::ListTemplateVersionsRequest, ::AWS::Pinpoint::ListTemplateVersionsResponse, "GET", "/v1/templates/{TemplateName}/{TemplateType}/versions", path_shape: "ListTemplateVersionsRequest", decode: :response,
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Retrieves information about a phone number.
    rest_operation phone_number_validate, "PhoneNumberValidate", ::AWS::Pinpoint::PhoneNumberValidateRequest, ::AWS::Pinpoint::PhoneNumberValidateResponse, "POST", "/v1/phone/number/validate", decode: :response,
      body: (input.number_validate_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a new event to record for endpoints, or creates or updates
    # endpoint data that existing events are associated with.
    rest_operation put_events, "PutEvents", ::AWS::Pinpoint::PutEventsRequest, ::AWS::Pinpoint::PutEventsResponse, "POST", "/v1/apps/{ApplicationId}/events", path_shape: "PutEventsRequest", decode: :response,
      body: (input.events_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a new event stream for an application or updates the settings
    # of an existing event stream for an application.
    rest_operation put_event_stream, "PutEventStream", ::AWS::Pinpoint::PutEventStreamRequest, ::AWS::Pinpoint::PutEventStreamResponse, "POST", "/v1/apps/{ApplicationId}/eventstream", path_shape: "PutEventStreamRequest", decode: :response,
      body: (input.write_event_stream.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Removes one or more custom attributes, of the same attribute type,
    # from the application. Existing endpoints still have the attributes but
    # Amazon Pinpoint will stop capturing new or changed values for these
    # attributes.
    rest_operation remove_attributes, "RemoveAttributes", ::AWS::Pinpoint::RemoveAttributesRequest, ::AWS::Pinpoint::RemoveAttributesResponse, "PUT", "/v1/apps/{ApplicationId}/attributes/{AttributeType}", path_shape: "RemoveAttributesRequest", decode: :response,
      body: (input.update_attributes_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates and sends a direct message.
    rest_operation send_messages, "SendMessages", ::AWS::Pinpoint::SendMessagesRequest, ::AWS::Pinpoint::SendMessagesResponse, "POST", "/v1/apps/{ApplicationId}/messages", path_shape: "SendMessagesRequest", decode: :response,
      body: (input.message_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Send an OTP message
    rest_operation send_otp_message, "SendOTPMessage", ::AWS::Pinpoint::SendOTPMessageRequest, ::AWS::Pinpoint::SendOTPMessageResponse, "POST", "/v1/apps/{ApplicationId}/otp", path_shape: "SendOTPMessageRequest", decode: :response,
      body: (input.send_otp_message_request_parameters.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates and sends a message to a list of users.
    rest_operation send_users_messages, "SendUsersMessages", ::AWS::Pinpoint::SendUsersMessagesRequest, ::AWS::Pinpoint::SendUsersMessagesResponse, "POST", "/v1/apps/{ApplicationId}/users-messages", path_shape: "SendUsersMessagesRequest", decode: :response,
      body: (input.send_users_message_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Adds one or more tags (keys and values) to an application, campaign,
    # message template, or segment.
    rest_operation tag_resource, "TagResource", ::AWS::Pinpoint::TagResourceRequest, nil, "POST", "/v1/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: (input.tags_model.try(&.to_json) || "{}"), content_type: "application/json"

    # Removes one or more tags (keys and values) from an application,
    # campaign, message template, or segment.
    rest_operation untag_resource, "UntagResource", ::AWS::Pinpoint::UntagResourceRequest, nil, "DELETE", "/v1/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest"

    # Enables the ADM channel for an application or updates the status and
    # settings of the ADM channel for an application.
    rest_operation update_adm_channel, "UpdateAdmChannel", ::AWS::Pinpoint::UpdateAdmChannelRequest, ::AWS::Pinpoint::UpdateAdmChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/adm", path_shape: "UpdateAdmChannelRequest", decode: :response,
      body: (input.adm_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the APNs channel for an application or updates the status and
    # settings of the APNs channel for an application.
    rest_operation update_apns_channel, "UpdateApnsChannel", ::AWS::Pinpoint::UpdateApnsChannelRequest, ::AWS::Pinpoint::UpdateApnsChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/apns", path_shape: "UpdateApnsChannelRequest", decode: :response,
      body: (input.apns_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the APNs sandbox channel for an application or updates the
    # status and settings of the APNs sandbox channel for an application.
    rest_operation update_apns_sandbox_channel, "UpdateApnsSandboxChannel", ::AWS::Pinpoint::UpdateApnsSandboxChannelRequest, ::AWS::Pinpoint::UpdateApnsSandboxChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/apns_sandbox", path_shape: "UpdateApnsSandboxChannelRequest", decode: :response,
      body: (input.apns_sandbox_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the APNs VoIP channel for an application or updates the status
    # and settings of the APNs VoIP channel for an application.
    rest_operation update_apns_voip_channel, "UpdateApnsVoipChannel", ::AWS::Pinpoint::UpdateApnsVoipChannelRequest, ::AWS::Pinpoint::UpdateApnsVoipChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/apns_voip", path_shape: "UpdateApnsVoipChannelRequest", decode: :response,
      body: (input.apns_voip_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the APNs VoIP sandbox channel for an application or updates
    # the status and settings of the APNs VoIP sandbox channel for an
    # application.
    rest_operation update_apns_voip_sandbox_channel, "UpdateApnsVoipSandboxChannel", ::AWS::Pinpoint::UpdateApnsVoipSandboxChannelRequest, ::AWS::Pinpoint::UpdateApnsVoipSandboxChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/apns_voip_sandbox", path_shape: "UpdateApnsVoipSandboxChannelRequest", decode: :response,
      body: (input.apns_voip_sandbox_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates the settings for an application.
    rest_operation update_application_settings, "UpdateApplicationSettings", ::AWS::Pinpoint::UpdateApplicationSettingsRequest, ::AWS::Pinpoint::UpdateApplicationSettingsResponse, "PUT", "/v1/apps/{ApplicationId}/settings", path_shape: "UpdateApplicationSettingsRequest", decode: :response,
      body: (input.write_application_settings_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the Baidu channel for an application or updates the status and
    # settings of the Baidu channel for an application.
    rest_operation update_baidu_channel, "UpdateBaiduChannel", ::AWS::Pinpoint::UpdateBaiduChannelRequest, ::AWS::Pinpoint::UpdateBaiduChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/baidu", path_shape: "UpdateBaiduChannelRequest", decode: :response,
      body: (input.baidu_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates the configuration and other settings for a campaign.
    rest_operation update_campaign, "UpdateCampaign", ::AWS::Pinpoint::UpdateCampaignRequest, ::AWS::Pinpoint::UpdateCampaignResponse, "PUT", "/v1/apps/{ApplicationId}/campaigns/{CampaignId}", path_shape: "UpdateCampaignRequest", decode: :response,
      body: (input.write_campaign_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the email channel for an application or updates the status and
    # settings of the email channel for an application.
    rest_operation update_email_channel, "UpdateEmailChannel", ::AWS::Pinpoint::UpdateEmailChannelRequest, ::AWS::Pinpoint::UpdateEmailChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/email", path_shape: "UpdateEmailChannelRequest", decode: :response,
      body: (input.email_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates an existing message template for messages that are sent
    # through the email channel.
    rest_operation update_email_template, "UpdateEmailTemplate", ::AWS::Pinpoint::UpdateEmailTemplateRequest, ::AWS::Pinpoint::UpdateEmailTemplateResponse, "PUT", "/v1/templates/{TemplateName}/email", path_shape: "UpdateEmailTemplateRequest", decode: :response,
      body: (input.email_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a new endpoint for an application or updates the settings and
    # attributes of an existing endpoint for an application. You can also
    # use this operation to define custom attributes for an endpoint. If an
    # update includes one or more values for a custom attribute, Amazon
    # Pinpoint replaces (overwrites) any existing values with the new
    # values.
    rest_operation update_endpoint, "UpdateEndpoint", ::AWS::Pinpoint::UpdateEndpointRequest, ::AWS::Pinpoint::UpdateEndpointResponse, "PUT", "/v1/apps/{ApplicationId}/endpoints/{EndpointId}", path_shape: "UpdateEndpointRequest", decode: :response,
      body: (input.endpoint_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a new batch of endpoints for an application or updates the
    # settings and attributes of a batch of existing endpoints for an
    # application. You can also use this operation to define custom
    # attributes for a batch of endpoints. If an update includes one or more
    # values for a custom attribute, Amazon Pinpoint replaces (overwrites)
    # any existing values with the new values.
    rest_operation update_endpoints_batch, "UpdateEndpointsBatch", ::AWS::Pinpoint::UpdateEndpointsBatchRequest, ::AWS::Pinpoint::UpdateEndpointsBatchResponse, "PUT", "/v1/apps/{ApplicationId}/endpoints", path_shape: "UpdateEndpointsBatchRequest", decode: :response,
      body: (input.endpoint_batch_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the GCM channel for an application or updates the status and
    # settings of the GCM channel for an application.
    rest_operation update_gcm_channel, "UpdateGcmChannel", ::AWS::Pinpoint::UpdateGcmChannelRequest, ::AWS::Pinpoint::UpdateGcmChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/gcm", path_shape: "UpdateGcmChannelRequest", decode: :response,
      body: (input.gcm_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates an existing message template for messages sent through the
    # in-app message channel.
    rest_operation update_in_app_template, "UpdateInAppTemplate", ::AWS::Pinpoint::UpdateInAppTemplateRequest, ::AWS::Pinpoint::UpdateInAppTemplateResponse, "PUT", "/v1/templates/{TemplateName}/inapp", path_shape: "UpdateInAppTemplateRequest", decode: :response,
      body: (input.in_app_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates the configuration and other settings for a journey.
    rest_operation update_journey, "UpdateJourney", ::AWS::Pinpoint::UpdateJourneyRequest, ::AWS::Pinpoint::UpdateJourneyResponse, "PUT", "/v1/apps/{ApplicationId}/journeys/{JourneyId}", path_shape: "UpdateJourneyRequest", decode: :response,
      body: (input.write_journey_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Cancels (stops) an active journey.
    rest_operation update_journey_state, "UpdateJourneyState", ::AWS::Pinpoint::UpdateJourneyStateRequest, ::AWS::Pinpoint::UpdateJourneyStateResponse, "PUT", "/v1/apps/{ApplicationId}/journeys/{JourneyId}/state", path_shape: "UpdateJourneyStateRequest", decode: :response,
      body: (input.journey_state_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates an existing message template for messages that are sent
    # through a push notification channel.
    rest_operation update_push_template, "UpdatePushTemplate", ::AWS::Pinpoint::UpdatePushTemplateRequest, ::AWS::Pinpoint::UpdatePushTemplateResponse, "PUT", "/v1/templates/{TemplateName}/push", path_shape: "UpdatePushTemplateRequest", decode: :response,
      body: (input.push_notification_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates an Amazon Pinpoint configuration for a recommender model.
    rest_operation update_recommender_configuration, "UpdateRecommenderConfiguration", ::AWS::Pinpoint::UpdateRecommenderConfigurationRequest, ::AWS::Pinpoint::UpdateRecommenderConfigurationResponse, "PUT", "/v1/recommenders/{RecommenderId}", path_shape: "UpdateRecommenderConfigurationRequest", decode: :response,
      body: (input.update_recommender_configuration.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Creates a new segment for an application or updates the configuration,
    # dimension, and other settings for an existing segment that's
    # associated with an application.
    rest_operation update_segment, "UpdateSegment", ::AWS::Pinpoint::UpdateSegmentRequest, ::AWS::Pinpoint::UpdateSegmentResponse, "PUT", "/v1/apps/{ApplicationId}/segments/{SegmentId}", path_shape: "UpdateSegmentRequest", decode: :response,
      body: (input.write_segment_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the SMS channel for an application or updates the status and
    # settings of the SMS channel for an application.
    rest_operation update_sms_channel, "UpdateSmsChannel", ::AWS::Pinpoint::UpdateSmsChannelRequest, ::AWS::Pinpoint::UpdateSmsChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/sms", path_shape: "UpdateSmsChannelRequest", decode: :response,
      body: (input.sms_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates an existing message template for messages that are sent
    # through the SMS channel.
    rest_operation update_sms_template, "UpdateSmsTemplate", ::AWS::Pinpoint::UpdateSmsTemplateRequest, ::AWS::Pinpoint::UpdateSmsTemplateResponse, "PUT", "/v1/templates/{TemplateName}/sms", path_shape: "UpdateSmsTemplateRequest", decode: :response,
      body: (input.sms_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Changes the status of a specific version of a message template to
    # *active*.
    rest_operation update_template_active_version, "UpdateTemplateActiveVersion", ::AWS::Pinpoint::UpdateTemplateActiveVersionRequest, ::AWS::Pinpoint::UpdateTemplateActiveVersionResponse, "PUT", "/v1/templates/{TemplateName}/{TemplateType}/active-version", path_shape: "UpdateTemplateActiveVersionRequest", decode: :response,
      body: (input.template_active_version_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Enables the voice channel for an application or updates the status and
    # settings of the voice channel for an application.
    rest_operation update_voice_channel, "UpdateVoiceChannel", ::AWS::Pinpoint::UpdateVoiceChannelRequest, ::AWS::Pinpoint::UpdateVoiceChannelResponse, "PUT", "/v1/apps/{ApplicationId}/channels/voice", path_shape: "UpdateVoiceChannelRequest", decode: :response,
      body: (input.voice_channel_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Updates an existing message template for messages that are sent
    # through the voice channel.
    rest_operation update_voice_template, "UpdateVoiceTemplate", ::AWS::Pinpoint::UpdateVoiceTemplateRequest, ::AWS::Pinpoint::UpdateVoiceTemplateResponse, "PUT", "/v1/templates/{TemplateName}/voice", path_shape: "UpdateVoiceTemplateRequest", decode: :response,
      body: (input.voice_template_request.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    # Verify an OTP
    rest_operation verify_otp_message, "VerifyOTPMessage", ::AWS::Pinpoint::VerifyOTPMessageRequest, ::AWS::Pinpoint::VerifyOTPMessageResponse, "POST", "/v1/apps/{ApplicationId}/verify-otp", path_shape: "VerifyOTPMessageRequest", decode: :response,
      body: (input.verify_otp_message_request_parameters.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, InternalServerErrorException, MethodNotAllowedException, NotFoundException, PayloadTooLargeException, TooManyRequestsException]

    OPERATIONS = {
      {name: :create_app, input: CreateAppRequest, output: CreateAppResponse, kind: :request},
      {name: :create_campaign, input: CreateCampaignRequest, output: CreateCampaignResponse, kind: :request},
      {name: :create_email_template, input: CreateEmailTemplateRequest, output: CreateEmailTemplateResponse, kind: :request},
      {name: :create_export_job, input: CreateExportJobRequest, output: CreateExportJobResponse, kind: :request},
      {name: :create_import_job, input: CreateImportJobRequest, output: CreateImportJobResponse, kind: :request},
      {name: :create_in_app_template, input: CreateInAppTemplateRequest, output: CreateInAppTemplateResponse, kind: :request},
      {name: :create_journey, input: CreateJourneyRequest, output: CreateJourneyResponse, kind: :request},
      {name: :create_push_template, input: CreatePushTemplateRequest, output: CreatePushTemplateResponse, kind: :request},
      {name: :create_recommender_configuration, input: CreateRecommenderConfigurationRequest, output: CreateRecommenderConfigurationResponse, kind: :request},
      {name: :create_segment, input: CreateSegmentRequest, output: CreateSegmentResponse, kind: :request},
      {name: :create_sms_template, input: CreateSmsTemplateRequest, output: CreateSmsTemplateResponse, kind: :request},
      {name: :create_voice_template, input: CreateVoiceTemplateRequest, output: CreateVoiceTemplateResponse, kind: :request},
      {name: :delete_adm_channel, input: DeleteAdmChannelRequest, output: DeleteAdmChannelResponse, kind: :request},
      {name: :delete_apns_channel, input: DeleteApnsChannelRequest, output: DeleteApnsChannelResponse, kind: :request},
      {name: :delete_apns_sandbox_channel, input: DeleteApnsSandboxChannelRequest, output: DeleteApnsSandboxChannelResponse, kind: :request},
      {name: :delete_apns_voip_channel, input: DeleteApnsVoipChannelRequest, output: DeleteApnsVoipChannelResponse, kind: :request},
      {name: :delete_apns_voip_sandbox_channel, input: DeleteApnsVoipSandboxChannelRequest, output: DeleteApnsVoipSandboxChannelResponse, kind: :request},
      {name: :delete_app, input: DeleteAppRequest, output: DeleteAppResponse, kind: :request},
      {name: :delete_baidu_channel, input: DeleteBaiduChannelRequest, output: DeleteBaiduChannelResponse, kind: :request},
      {name: :delete_campaign, input: DeleteCampaignRequest, output: DeleteCampaignResponse, kind: :request},
      {name: :delete_email_channel, input: DeleteEmailChannelRequest, output: DeleteEmailChannelResponse, kind: :request},
      {name: :delete_email_template, input: DeleteEmailTemplateRequest, output: DeleteEmailTemplateResponse, kind: :request},
      {name: :delete_endpoint, input: DeleteEndpointRequest, output: DeleteEndpointResponse, kind: :request},
      {name: :delete_event_stream, input: DeleteEventStreamRequest, output: DeleteEventStreamResponse, kind: :request},
      {name: :delete_gcm_channel, input: DeleteGcmChannelRequest, output: DeleteGcmChannelResponse, kind: :request},
      {name: :delete_in_app_template, input: DeleteInAppTemplateRequest, output: DeleteInAppTemplateResponse, kind: :request},
      {name: :delete_journey, input: DeleteJourneyRequest, output: DeleteJourneyResponse, kind: :request},
      {name: :delete_push_template, input: DeletePushTemplateRequest, output: DeletePushTemplateResponse, kind: :request},
      {name: :delete_recommender_configuration, input: DeleteRecommenderConfigurationRequest, output: DeleteRecommenderConfigurationResponse, kind: :request},
      {name: :delete_segment, input: DeleteSegmentRequest, output: DeleteSegmentResponse, kind: :request},
      {name: :delete_sms_channel, input: DeleteSmsChannelRequest, output: DeleteSmsChannelResponse, kind: :request},
      {name: :delete_sms_template, input: DeleteSmsTemplateRequest, output: DeleteSmsTemplateResponse, kind: :request},
      {name: :delete_user_endpoints, input: DeleteUserEndpointsRequest, output: DeleteUserEndpointsResponse, kind: :request},
      {name: :delete_voice_channel, input: DeleteVoiceChannelRequest, output: DeleteVoiceChannelResponse, kind: :request},
      {name: :delete_voice_template, input: DeleteVoiceTemplateRequest, output: DeleteVoiceTemplateResponse, kind: :request},
      {name: :get_adm_channel, input: GetAdmChannelRequest, output: GetAdmChannelResponse, kind: :request},
      {name: :get_apns_channel, input: GetApnsChannelRequest, output: GetApnsChannelResponse, kind: :request},
      {name: :get_apns_sandbox_channel, input: GetApnsSandboxChannelRequest, output: GetApnsSandboxChannelResponse, kind: :request},
      {name: :get_apns_voip_channel, input: GetApnsVoipChannelRequest, output: GetApnsVoipChannelResponse, kind: :request},
      {name: :get_apns_voip_sandbox_channel, input: GetApnsVoipSandboxChannelRequest, output: GetApnsVoipSandboxChannelResponse, kind: :request},
      {name: :get_app, input: GetAppRequest, output: GetAppResponse, kind: :request},
      {name: :get_application_date_range_kpi, input: GetApplicationDateRangeKpiRequest, output: GetApplicationDateRangeKpiResponse, kind: :request},
      {name: :get_application_settings, input: GetApplicationSettingsRequest, output: GetApplicationSettingsResponse, kind: :request},
      {name: :get_apps, input: GetAppsRequest, output: GetAppsResponse, kind: :request},
      {name: :get_baidu_channel, input: GetBaiduChannelRequest, output: GetBaiduChannelResponse, kind: :request},
      {name: :get_campaign, input: GetCampaignRequest, output: GetCampaignResponse, kind: :request},
      {name: :get_campaign_activities, input: GetCampaignActivitiesRequest, output: GetCampaignActivitiesResponse, kind: :request},
      {name: :get_campaign_date_range_kpi, input: GetCampaignDateRangeKpiRequest, output: GetCampaignDateRangeKpiResponse, kind: :request},
      {name: :get_campaigns, input: GetCampaignsRequest, output: GetCampaignsResponse, kind: :request},
      {name: :get_campaign_version, input: GetCampaignVersionRequest, output: GetCampaignVersionResponse, kind: :request},
      {name: :get_campaign_versions, input: GetCampaignVersionsRequest, output: GetCampaignVersionsResponse, kind: :request},
      {name: :get_channels, input: GetChannelsRequest, output: GetChannelsResponse, kind: :request},
      {name: :get_email_channel, input: GetEmailChannelRequest, output: GetEmailChannelResponse, kind: :request},
      {name: :get_email_template, input: GetEmailTemplateRequest, output: GetEmailTemplateResponse, kind: :request},
      {name: :get_endpoint, input: GetEndpointRequest, output: GetEndpointResponse, kind: :request},
      {name: :get_event_stream, input: GetEventStreamRequest, output: GetEventStreamResponse, kind: :request},
      {name: :get_export_job, input: GetExportJobRequest, output: GetExportJobResponse, kind: :request},
      {name: :get_export_jobs, input: GetExportJobsRequest, output: GetExportJobsResponse, kind: :request},
      {name: :get_gcm_channel, input: GetGcmChannelRequest, output: GetGcmChannelResponse, kind: :request},
      {name: :get_import_job, input: GetImportJobRequest, output: GetImportJobResponse, kind: :request},
      {name: :get_import_jobs, input: GetImportJobsRequest, output: GetImportJobsResponse, kind: :request},
      {name: :get_in_app_messages, input: GetInAppMessagesRequest, output: GetInAppMessagesResponse, kind: :request},
      {name: :get_in_app_template, input: GetInAppTemplateRequest, output: GetInAppTemplateResponse, kind: :request},
      {name: :get_journey, input: GetJourneyRequest, output: GetJourneyResponse, kind: :request},
      {name: :get_journey_date_range_kpi, input: GetJourneyDateRangeKpiRequest, output: GetJourneyDateRangeKpiResponse, kind: :request},
      {name: :get_journey_execution_activity_metrics, input: GetJourneyExecutionActivityMetricsRequest, output: GetJourneyExecutionActivityMetricsResponse, kind: :request},
      {name: :get_journey_execution_metrics, input: GetJourneyExecutionMetricsRequest, output: GetJourneyExecutionMetricsResponse, kind: :request},
      {name: :get_journey_run_execution_activity_metrics, input: GetJourneyRunExecutionActivityMetricsRequest, output: GetJourneyRunExecutionActivityMetricsResponse, kind: :request},
      {name: :get_journey_run_execution_metrics, input: GetJourneyRunExecutionMetricsRequest, output: GetJourneyRunExecutionMetricsResponse, kind: :request},
      {name: :get_journey_runs, input: GetJourneyRunsRequest, output: GetJourneyRunsResponse, kind: :request},
      {name: :get_push_template, input: GetPushTemplateRequest, output: GetPushTemplateResponse, kind: :request},
      {name: :get_recommender_configuration, input: GetRecommenderConfigurationRequest, output: GetRecommenderConfigurationResponse, kind: :request},
      {name: :get_recommender_configurations, input: GetRecommenderConfigurationsRequest, output: GetRecommenderConfigurationsResponse, kind: :request},
      {name: :get_segment, input: GetSegmentRequest, output: GetSegmentResponse, kind: :request},
      {name: :get_segment_export_jobs, input: GetSegmentExportJobsRequest, output: GetSegmentExportJobsResponse, kind: :request},
      {name: :get_segment_import_jobs, input: GetSegmentImportJobsRequest, output: GetSegmentImportJobsResponse, kind: :request},
      {name: :get_segments, input: GetSegmentsRequest, output: GetSegmentsResponse, kind: :request},
      {name: :get_segment_version, input: GetSegmentVersionRequest, output: GetSegmentVersionResponse, kind: :request},
      {name: :get_segment_versions, input: GetSegmentVersionsRequest, output: GetSegmentVersionsResponse, kind: :request},
      {name: :get_sms_channel, input: GetSmsChannelRequest, output: GetSmsChannelResponse, kind: :request},
      {name: :get_sms_template, input: GetSmsTemplateRequest, output: GetSmsTemplateResponse, kind: :request},
      {name: :get_user_endpoints, input: GetUserEndpointsRequest, output: GetUserEndpointsResponse, kind: :request},
      {name: :get_voice_channel, input: GetVoiceChannelRequest, output: GetVoiceChannelResponse, kind: :request},
      {name: :get_voice_template, input: GetVoiceTemplateRequest, output: GetVoiceTemplateResponse, kind: :request},
      {name: :list_journeys, input: ListJourneysRequest, output: ListJourneysResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_templates, input: ListTemplatesRequest, output: ListTemplatesResponse, kind: :request},
      {name: :list_template_versions, input: ListTemplateVersionsRequest, output: ListTemplateVersionsResponse, kind: :request},
      {name: :phone_number_validate, input: PhoneNumberValidateRequest, output: PhoneNumberValidateResponse, kind: :request},
      {name: :put_events, input: PutEventsRequest, output: PutEventsResponse, kind: :request},
      {name: :put_event_stream, input: PutEventStreamRequest, output: PutEventStreamResponse, kind: :request},
      {name: :remove_attributes, input: RemoveAttributesRequest, output: RemoveAttributesResponse, kind: :request},
      {name: :send_messages, input: SendMessagesRequest, output: SendMessagesResponse, kind: :request},
      {name: :send_otp_message, input: SendOTPMessageRequest, output: SendOTPMessageResponse, kind: :request},
      {name: :send_users_messages, input: SendUsersMessagesRequest, output: SendUsersMessagesResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_adm_channel, input: UpdateAdmChannelRequest, output: UpdateAdmChannelResponse, kind: :request},
      {name: :update_apns_channel, input: UpdateApnsChannelRequest, output: UpdateApnsChannelResponse, kind: :request},
      {name: :update_apns_sandbox_channel, input: UpdateApnsSandboxChannelRequest, output: UpdateApnsSandboxChannelResponse, kind: :request},
      {name: :update_apns_voip_channel, input: UpdateApnsVoipChannelRequest, output: UpdateApnsVoipChannelResponse, kind: :request},
      {name: :update_apns_voip_sandbox_channel, input: UpdateApnsVoipSandboxChannelRequest, output: UpdateApnsVoipSandboxChannelResponse, kind: :request},
      {name: :update_application_settings, input: UpdateApplicationSettingsRequest, output: UpdateApplicationSettingsResponse, kind: :request},
      {name: :update_baidu_channel, input: UpdateBaiduChannelRequest, output: UpdateBaiduChannelResponse, kind: :request},
      {name: :update_campaign, input: UpdateCampaignRequest, output: UpdateCampaignResponse, kind: :request},
      {name: :update_email_channel, input: UpdateEmailChannelRequest, output: UpdateEmailChannelResponse, kind: :request},
      {name: :update_email_template, input: UpdateEmailTemplateRequest, output: UpdateEmailTemplateResponse, kind: :request},
      {name: :update_endpoint, input: UpdateEndpointRequest, output: UpdateEndpointResponse, kind: :request},
      {name: :update_endpoints_batch, input: UpdateEndpointsBatchRequest, output: UpdateEndpointsBatchResponse, kind: :request},
      {name: :update_gcm_channel, input: UpdateGcmChannelRequest, output: UpdateGcmChannelResponse, kind: :request},
      {name: :update_in_app_template, input: UpdateInAppTemplateRequest, output: UpdateInAppTemplateResponse, kind: :request},
      {name: :update_journey, input: UpdateJourneyRequest, output: UpdateJourneyResponse, kind: :request},
      {name: :update_journey_state, input: UpdateJourneyStateRequest, output: UpdateJourneyStateResponse, kind: :request},
      {name: :update_push_template, input: UpdatePushTemplateRequest, output: UpdatePushTemplateResponse, kind: :request},
      {name: :update_recommender_configuration, input: UpdateRecommenderConfigurationRequest, output: UpdateRecommenderConfigurationResponse, kind: :request},
      {name: :update_segment, input: UpdateSegmentRequest, output: UpdateSegmentResponse, kind: :request},
      {name: :update_sms_channel, input: UpdateSmsChannelRequest, output: UpdateSmsChannelResponse, kind: :request},
      {name: :update_sms_template, input: UpdateSmsTemplateRequest, output: UpdateSmsTemplateResponse, kind: :request},
      {name: :update_template_active_version, input: UpdateTemplateActiveVersionRequest, output: UpdateTemplateActiveVersionResponse, kind: :request},
      {name: :update_voice_channel, input: UpdateVoiceChannelRequest, output: UpdateVoiceChannelResponse, kind: :request},
      {name: :update_voice_template, input: UpdateVoiceTemplateRequest, output: UpdateVoiceTemplateResponse, kind: :request},
      {name: :verify_otp_message, input: VerifyOTPMessageRequest, output: VerifyOTPMessageResponse, kind: :request},
    }
  end
end
