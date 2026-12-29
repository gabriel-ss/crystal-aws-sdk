require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ChimeSDKVoice
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("voice-chime", config, signing_name: "chime", sdk_id: "Chime SDK Voice")
    end

    # Associates phone numbers with the specified Amazon Chime SDK Voice
    # Connector.
    rest_operation associate_phone_numbers_with_voice_connector, "AssociatePhoneNumbersWithVoiceConnector", ::AWS::ChimeSDKVoice::AssociatePhoneNumbersWithVoiceConnectorRequest, ::AWS::ChimeSDKVoice::AssociatePhoneNumbersWithVoiceConnectorResponse, "POST", "/voice-connectors/{VoiceConnectorId}?operation=associate-phone-numbers", path_shape: "AssociatePhoneNumbersWithVoiceConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Associates phone numbers with the specified Amazon Chime SDK Voice
    # Connector group.
    rest_operation associate_phone_numbers_with_voice_connector_group, "AssociatePhoneNumbersWithVoiceConnectorGroup", ::AWS::ChimeSDKVoice::AssociatePhoneNumbersWithVoiceConnectorGroupRequest, ::AWS::ChimeSDKVoice::AssociatePhoneNumbersWithVoiceConnectorGroupResponse, "POST", "/voice-connector-groups/{VoiceConnectorGroupId}?operation=associate-phone-numbers", path_shape: "AssociatePhoneNumbersWithVoiceConnectorGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Moves phone numbers into the **Deletion queue**. Phone numbers must be
    # disassociated from any users or Amazon Chime SDK Voice Connectors
    # before they can be deleted.
    #
    # Phone numbers remain in the **Deletion queue** for 7 days before they
    # are deleted permanently.
    rest_operation batch_delete_phone_number, "BatchDeletePhoneNumber", ::AWS::ChimeSDKVoice::BatchDeletePhoneNumberRequest, ::AWS::ChimeSDKVoice::BatchDeletePhoneNumberResponse, "POST", "/phone-numbers?operation=batch-delete",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates phone number product types, calling names, or phone number
    # names. You can update one attribute at a time for each
    # `UpdatePhoneNumberRequestItem`. For example, you can update the
    # product type, the calling name, or phone name.
    #
    # **Note:**
    #
    # You cannot have a duplicate `phoneNumberId` in a request.
    rest_operation batch_update_phone_number, "BatchUpdatePhoneNumber", ::AWS::ChimeSDKVoice::BatchUpdatePhoneNumberRequest, ::AWS::ChimeSDKVoice::BatchUpdatePhoneNumberResponse, "POST", "/phone-numbers?operation=batch-update",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates an order for phone numbers to be provisioned. For numbers
    # outside the U.S., you must use the Amazon Chime SDK SIP media
    # application dial-in product type.
    rest_operation create_phone_number_order, "CreatePhoneNumberOrder", ::AWS::ChimeSDKVoice::CreatePhoneNumberOrderRequest, ::AWS::ChimeSDKVoice::CreatePhoneNumberOrderResponse, "POST", "/phone-number-orders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2026-04-07.** End of support notice: On April 7,
    # 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more
    # information, refer to
    # https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_CreateProxySession.html
    #
    # Creates a proxy session for the specified Amazon Chime SDK Voice
    # Connector for the specified participant phone numbers.
    #
    # **Important:**
    #
    # End of support notice: On April 7, 2026, AWS will end support for
    # Amazon Chime SDK proxy sessions.
    @[Deprecated("End of support notice: On April 7, 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more information, refer to https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_CreateProxySession.html (since 2026-04-07)")]
    rest_operation create_proxy_session, "CreateProxySession", ::AWS::ChimeSDKVoice::CreateProxySessionRequest, ::AWS::ChimeSDKVoice::CreateProxySessionResponse, "POST", "/voice-connectors/{VoiceConnectorId}/proxy-sessions", path_shape: "CreateProxySessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates a SIP media application. For more information about SIP media
    # applications, see [Managing SIP media applications and
    # rules](https://docs.aws.amazon.com/chime-sdk/latest/ag/manage-sip-applications.html)
    # in the *Amazon Chime SDK Administrator Guide*.
    rest_operation create_sip_media_application, "CreateSipMediaApplication", ::AWS::ChimeSDKVoice::CreateSipMediaApplicationRequest, ::AWS::ChimeSDKVoice::CreateSipMediaApplicationResponse, "POST", "/sip-media-applications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates an outbound call to a phone number from the phone number
    # specified in the request, and it invokes the endpoint of the specified
    # `sipMediaApplicationId`.
    rest_operation create_sip_media_application_call, "CreateSipMediaApplicationCall", ::AWS::ChimeSDKVoice::CreateSipMediaApplicationCallRequest, ::AWS::ChimeSDKVoice::CreateSipMediaApplicationCallResponse, "POST", "/sip-media-applications/{SipMediaApplicationId}/calls", path_shape: "CreateSipMediaApplicationCallRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Creates a SIP rule, which can be used to run a SIP media application
    # as a target for a specific trigger type. For more information about
    # SIP rules, see [Managing SIP media applications and
    # rules](https://docs.aws.amazon.com/chime-sdk/latest/ag/manage-sip-applications.html)
    # in the *Amazon Chime SDK Administrator Guide*.
    rest_operation create_sip_rule, "CreateSipRule", ::AWS::ChimeSDKVoice::CreateSipRuleRequest, ::AWS::ChimeSDKVoice::CreateSipRuleResponse, "POST", "/sip-rules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Creates an Amazon Chime SDK Voice Connector. For more information
    # about Voice Connectors, see [Managing Amazon Chime SDK Voice Connector
    # groups](https://docs.aws.amazon.com/chime-sdk/latest/ag/voice-connector-groups.html)
    # in the *Amazon Chime SDK Administrator Guide*.
    rest_operation create_voice_connector, "CreateVoiceConnector", ::AWS::ChimeSDKVoice::CreateVoiceConnectorRequest, ::AWS::ChimeSDKVoice::CreateVoiceConnectorResponse, "POST", "/voice-connectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Creates an Amazon Chime SDK Voice Connector group under the
    # administrator's AWS account. You can associate Amazon Chime SDK Voice
    # Connectors with the Voice Connector group by including
    # `VoiceConnectorItems` in the request.
    #
    # You can include Voice Connectors from different AWS Regions in your
    # group. This creates a fault tolerant mechanism for fallback in case of
    # availability events.
    rest_operation create_voice_connector_group, "CreateVoiceConnectorGroup", ::AWS::ChimeSDKVoice::CreateVoiceConnectorGroupRequest, ::AWS::ChimeSDKVoice::CreateVoiceConnectorGroupResponse, "POST", "/voice-connector-groups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Creates a voice profile, which consists of an enrolled user and their
    # latest voice print.
    #
    # **Important:**
    #
    # Before creating any voice profiles, you must provide all notices and
    # obtain all consents from the speaker as required under applicable
    # privacy and biometrics laws, and as required under the [AWS service
    # terms](https://aws.amazon.com/service-terms/) for the Amazon Chime
    # SDK.
    #
    # For more information about voice profiles and voice analytics, see
    # [Using Amazon Chime SDK Voice
    # Analytics](https://docs.aws.amazon.com/chime-sdk/latest/dg/pstn-voice-analytics.html)
    # in the *Amazon Chime SDK Developer Guide*.
    rest_operation create_voice_profile, "CreateVoiceProfile", ::AWS::ChimeSDKVoice::CreateVoiceProfileRequest, ::AWS::ChimeSDKVoice::CreateVoiceProfileResponse, "POST", "/voice-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, GoneException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates a voice profile domain, a collection of voice profiles, their
    # voice prints, and encrypted enrollment audio.
    #
    # **Important:**
    #
    # Before creating any voice profiles, you must provide all notices and
    # obtain all consents from the speaker as required under applicable
    # privacy and biometrics laws, and as required under the [AWS service
    # terms](https://aws.amazon.com/service-terms/) for the Amazon Chime
    # SDK.
    #
    # For more information about voice profile domains, see [Using Amazon
    # Chime SDK Voice
    # Analytics](https://docs.aws.amazon.com/chime-sdk/latest/dg/pstn-voice-analytics.html)
    # in the *Amazon Chime SDK Developer Guide*.
    rest_operation create_voice_profile_domain, "CreateVoiceProfileDomain", ::AWS::ChimeSDKVoice::CreateVoiceProfileDomainRequest, ::AWS::ChimeSDKVoice::CreateVoiceProfileDomainResponse, "POST", "/voice-profile-domains",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Moves the specified phone number into the **Deletion queue**. A phone
    # number must be disassociated from any users or Amazon Chime SDK Voice
    # Connectors before it can be deleted.
    #
    # Deleted phone numbers remain in the **Deletion queue** queue for 7
    # days before they are deleted permanently.
    rest_operation delete_phone_number, "DeletePhoneNumber", ::AWS::ChimeSDKVoice::DeletePhoneNumberRequest, nil, "DELETE", "/phone-numbers/{PhoneNumberId}", return_type: Nil, path_shape: "DeletePhoneNumberRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # **Deprecated since 2026-04-07.** End of support notice: On April 7,
    # 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more
    # information, refer to
    # https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_DeleteProxySession.html
    #
    # Deletes the specified proxy session from the specified Amazon Chime
    # SDK Voice Connector.
    #
    # **Important:**
    #
    # End of support notice: On April 7, 2026, AWS will end support for
    # Amazon Chime SDK proxy sessions.
    @[Deprecated("End of support notice: On April 7, 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more information, refer to https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_DeleteProxySession.html (since 2026-04-07)")]
    rest_operation delete_proxy_session, "DeleteProxySession", ::AWS::ChimeSDKVoice::DeleteProxySessionRequest, nil, "DELETE", "/voice-connectors/{VoiceConnectorId}/proxy-sessions/{ProxySessionId}", return_type: Nil, path_shape: "DeleteProxySessionRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes a SIP media application.
    rest_operation delete_sip_media_application, "DeleteSipMediaApplication", ::AWS::ChimeSDKVoice::DeleteSipMediaApplicationRequest, nil, "DELETE", "/sip-media-applications/{SipMediaApplicationId}", return_type: Nil, path_shape: "DeleteSipMediaApplicationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes a SIP rule.
    rest_operation delete_sip_rule, "DeleteSipRule", ::AWS::ChimeSDKVoice::DeleteSipRuleRequest, nil, "DELETE", "/sip-rules/{SipRuleId}", return_type: Nil, path_shape: "DeleteSipRuleRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes an Amazon Chime SDK Voice Connector. Any phone numbers
    # associated with the Amazon Chime SDK Voice Connector must be
    # disassociated from it before it can be deleted.
    rest_operation delete_voice_connector, "DeleteVoiceConnector", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorRequest, nil, "DELETE", "/voice-connectors/{VoiceConnectorId}", return_type: Nil, path_shape: "DeleteVoiceConnectorRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes the emergency calling details from the specified Amazon Chime
    # SDK Voice Connector.
    rest_operation delete_voice_connector_emergency_calling_configuration, "DeleteVoiceConnectorEmergencyCallingConfiguration", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorEmergencyCallingConfigurationRequest, nil, "DELETE", "/voice-connectors/{VoiceConnectorId}/emergency-calling-configuration", return_type: Nil, path_shape: "DeleteVoiceConnectorEmergencyCallingConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes the external systems configuration for a Voice Connector.
    rest_operation delete_voice_connector_external_systems_configuration, "DeleteVoiceConnectorExternalSystemsConfiguration", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorExternalSystemsConfigurationRequest, nil, "DELETE", "/voice-connectors/{VoiceConnectorId}/external-systems-configuration", return_type: Nil, path_shape: "DeleteVoiceConnectorExternalSystemsConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes an Amazon Chime SDK Voice Connector group. Any
    # `VoiceConnectorItems` and phone numbers associated with the group must
    # be removed before it can be deleted.
    rest_operation delete_voice_connector_group, "DeleteVoiceConnectorGroup", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorGroupRequest, nil, "DELETE", "/voice-connector-groups/{VoiceConnectorGroupId}", return_type: Nil, path_shape: "DeleteVoiceConnectorGroupRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes the origination settings for the specified Amazon Chime SDK
    # Voice Connector.
    #
    # **Note:**
    #
    # If emergency calling is configured for the Voice Connector, it must be
    # deleted prior to deleting the origination settings.
    rest_operation delete_voice_connector_origination, "DeleteVoiceConnectorOrigination", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorOriginationRequest, nil, "DELETE", "/voice-connectors/{VoiceConnectorId}/origination", return_type: Nil, path_shape: "DeleteVoiceConnectorOriginationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # **Deprecated since 2026-04-07.** End of support notice: On April 7,
    # 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more
    # information, refer to
    # https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_DeleteVoiceConnectorProxy.html
    #
    # Deletes the proxy configuration from the specified Amazon Chime SDK
    # Voice Connector.
    #
    # **Important:**
    #
    # End of support notice: On April 7, 2026, AWS will end support for
    # Amazon Chime SDK proxy sessions.
    @[Deprecated("End of support notice: On April 7, 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more information, refer to https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_DeleteVoiceConnectorProxy.html (since 2026-04-07)")]
    rest_operation delete_voice_connector_proxy, "DeleteVoiceConnectorProxy", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorProxyRequest, nil, "DELETE", "/voice-connectors/{VoiceConnectorId}/programmable-numbers/proxy", return_type: Nil, path_shape: "DeleteVoiceConnectorProxyRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes a Voice Connector's streaming configuration.
    rest_operation delete_voice_connector_streaming_configuration, "DeleteVoiceConnectorStreamingConfiguration", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorStreamingConfigurationRequest, nil, "DELETE", "/voice-connectors/{VoiceConnectorId}/streaming-configuration", return_type: Nil, path_shape: "DeleteVoiceConnectorStreamingConfigurationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes the termination settings for the specified Amazon Chime SDK
    # Voice Connector.
    #
    # **Note:**
    #
    # If emergency calling is configured for the Voice Connector, it must be
    # deleted prior to deleting the termination settings.
    rest_operation delete_voice_connector_termination, "DeleteVoiceConnectorTermination", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorTerminationRequest, nil, "DELETE", "/voice-connectors/{VoiceConnectorId}/termination", return_type: Nil, path_shape: "DeleteVoiceConnectorTerminationRequest",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes the specified SIP credentials used by your equipment to
    # authenticate during call termination.
    rest_operation delete_voice_connector_termination_credentials, "DeleteVoiceConnectorTerminationCredentials", ::AWS::ChimeSDKVoice::DeleteVoiceConnectorTerminationCredentialsRequest, nil, "POST", "/voice-connectors/{VoiceConnectorId}/termination/credentials?operation=delete", return_type: Nil, path_shape: "DeleteVoiceConnectorTerminationCredentialsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes a voice profile, including its voice print and enrollment
    # data. WARNING: This action is not reversible.
    rest_operation delete_voice_profile, "DeleteVoiceProfile", ::AWS::ChimeSDKVoice::DeleteVoiceProfileRequest, nil, "DELETE", "/voice-profiles/{VoiceProfileId}", return_type: Nil, path_shape: "DeleteVoiceProfileRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes all voice profiles in the domain. WARNING: This action is not
    # reversible.
    rest_operation delete_voice_profile_domain, "DeleteVoiceProfileDomain", ::AWS::ChimeSDKVoice::DeleteVoiceProfileDomainRequest, nil, "DELETE", "/voice-profile-domains/{VoiceProfileDomainId}", return_type: Nil, path_shape: "DeleteVoiceProfileDomainRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Disassociates the specified phone numbers from the specified Amazon
    # Chime SDK Voice Connector.
    rest_operation disassociate_phone_numbers_from_voice_connector, "DisassociatePhoneNumbersFromVoiceConnector", ::AWS::ChimeSDKVoice::DisassociatePhoneNumbersFromVoiceConnectorRequest, ::AWS::ChimeSDKVoice::DisassociatePhoneNumbersFromVoiceConnectorResponse, "POST", "/voice-connectors/{VoiceConnectorId}?operation=disassociate-phone-numbers", path_shape: "DisassociatePhoneNumbersFromVoiceConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Disassociates the specified phone numbers from the specified Amazon
    # Chime SDK Voice Connector group.
    rest_operation disassociate_phone_numbers_from_voice_connector_group, "DisassociatePhoneNumbersFromVoiceConnectorGroup", ::AWS::ChimeSDKVoice::DisassociatePhoneNumbersFromVoiceConnectorGroupRequest, ::AWS::ChimeSDKVoice::DisassociatePhoneNumbersFromVoiceConnectorGroupResponse, "POST", "/voice-connector-groups/{VoiceConnectorGroupId}?operation=disassociate-phone-numbers", path_shape: "DisassociatePhoneNumbersFromVoiceConnectorGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the global settings for the Amazon Chime SDK Voice
    # Connectors in an AWS account.
    rest_operation get_global_settings, "GetGlobalSettings", nil, ::AWS::ChimeSDKVoice::GetGlobalSettingsResponse, "GET", "/settings",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves details for the specified phone number ID, such as
    # associations, capabilities, and product type.
    rest_operation get_phone_number, "GetPhoneNumber", ::AWS::ChimeSDKVoice::GetPhoneNumberRequest, ::AWS::ChimeSDKVoice::GetPhoneNumberResponse, "GET", "/phone-numbers/{PhoneNumberId}", path_shape: "GetPhoneNumberRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves details for the specified phone number order, such as the
    # order creation timestamp, phone numbers in E.164 format, product type,
    # and order status.
    rest_operation get_phone_number_order, "GetPhoneNumberOrder", ::AWS::ChimeSDKVoice::GetPhoneNumberOrderRequest, ::AWS::ChimeSDKVoice::GetPhoneNumberOrderResponse, "GET", "/phone-number-orders/{PhoneNumberOrderId}", path_shape: "GetPhoneNumberOrderRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the phone number settings for the administrator's AWS
    # account, such as the default outbound calling name.
    rest_operation get_phone_number_settings, "GetPhoneNumberSettings", nil, ::AWS::ChimeSDKVoice::GetPhoneNumberSettingsResponse, "GET", "/settings/phone-number",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2026-04-07.** End of support notice: On April 7,
    # 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more
    # information, refer to
    # https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_GetProxySession.html
    #
    # Retrieves the specified proxy session details for the specified Amazon
    # Chime SDK Voice Connector.
    #
    # **Important:**
    #
    # End of support notice: On April 7, 2026, AWS will end support for
    # Amazon Chime SDK proxy sessions.
    @[Deprecated("End of support notice: On April 7, 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more information, refer to https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_GetProxySession.html (since 2026-04-07)")]
    rest_operation get_proxy_session, "GetProxySession", ::AWS::ChimeSDKVoice::GetProxySessionRequest, ::AWS::ChimeSDKVoice::GetProxySessionResponse, "GET", "/voice-connectors/{VoiceConnectorId}/proxy-sessions/{ProxySessionId}", path_shape: "GetProxySessionRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the information for a SIP media application, including name,
    # AWS Region, and endpoints.
    rest_operation get_sip_media_application, "GetSipMediaApplication", ::AWS::ChimeSDKVoice::GetSipMediaApplicationRequest, ::AWS::ChimeSDKVoice::GetSipMediaApplicationResponse, "GET", "/sip-media-applications/{SipMediaApplicationId}", path_shape: "GetSipMediaApplicationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # **Deprecated.** Due to changes made by the Amazon Alexa service, this
    # API is no longer available for use. For more information, refer to the
    # Alexa Smart Properties
    # page(https://developer.amazon.com/en-US/alexa/alexasmartproperties).
    #
    # Gets the Alexa Skill configuration for the SIP media application.
    #
    # **Important:**
    #
    # Due to changes made by the Amazon Alexa service, this API is no longer
    # available for use. For more information, refer to the [Alexa Smart
    # Properties](https://developer.amazon.com/en-US/alexa/alexasmartproperties)
    # page.
    @[Deprecated("Due to changes made by the Amazon Alexa service, this API is no longer available for use. For more information, refer to the Alexa Smart Properties page(https://developer.amazon.com/en-US/alexa/alexasmartproperties).")]
    rest_operation get_sip_media_application_alexa_skill_configuration, "GetSipMediaApplicationAlexaSkillConfiguration", ::AWS::ChimeSDKVoice::GetSipMediaApplicationAlexaSkillConfigurationRequest, ::AWS::ChimeSDKVoice::GetSipMediaApplicationAlexaSkillConfigurationResponse, "GET", "/sip-media-applications/{SipMediaApplicationId}/alexa-skill-configuration", path_shape: "GetSipMediaApplicationAlexaSkillConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, GoneException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the logging configuration for the specified SIP media
    # application.
    rest_operation get_sip_media_application_logging_configuration, "GetSipMediaApplicationLoggingConfiguration", ::AWS::ChimeSDKVoice::GetSipMediaApplicationLoggingConfigurationRequest, ::AWS::ChimeSDKVoice::GetSipMediaApplicationLoggingConfigurationResponse, "GET", "/sip-media-applications/{SipMediaApplicationId}/logging-configuration", path_shape: "GetSipMediaApplicationLoggingConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves the details of a SIP rule, such as the rule ID, name,
    # triggers, and target endpoints.
    rest_operation get_sip_rule, "GetSipRule", ::AWS::ChimeSDKVoice::GetSipRuleRequest, ::AWS::ChimeSDKVoice::GetSipRuleResponse, "GET", "/sip-rules/{SipRuleId}", path_shape: "GetSipRuleRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves the details of the specified speaker search task.
    rest_operation get_speaker_search_task, "GetSpeakerSearchTask", ::AWS::ChimeSDKVoice::GetSpeakerSearchTaskRequest, ::AWS::ChimeSDKVoice::GetSpeakerSearchTaskResponse, "GET", "/voice-connectors/{VoiceConnectorId}/speaker-search-tasks/{SpeakerSearchTaskId}", path_shape: "GetSpeakerSearchTaskRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves details for the specified Amazon Chime SDK Voice Connector,
    # such as timestamps,name, outbound host, and encryption requirements.
    rest_operation get_voice_connector, "GetVoiceConnector", ::AWS::ChimeSDKVoice::GetVoiceConnectorRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorResponse, "GET", "/voice-connectors/{VoiceConnectorId}", path_shape: "GetVoiceConnectorRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves the emergency calling configuration details for the
    # specified Voice Connector.
    rest_operation get_voice_connector_emergency_calling_configuration, "GetVoiceConnectorEmergencyCallingConfiguration", ::AWS::ChimeSDKVoice::GetVoiceConnectorEmergencyCallingConfigurationRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorEmergencyCallingConfigurationResponse, "GET", "/voice-connectors/{VoiceConnectorId}/emergency-calling-configuration", path_shape: "GetVoiceConnectorEmergencyCallingConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets information about an external systems configuration for a Voice
    # Connector.
    rest_operation get_voice_connector_external_systems_configuration, "GetVoiceConnectorExternalSystemsConfiguration", ::AWS::ChimeSDKVoice::GetVoiceConnectorExternalSystemsConfigurationRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorExternalSystemsConfigurationResponse, "GET", "/voice-connectors/{VoiceConnectorId}/external-systems-configuration", path_shape: "GetVoiceConnectorExternalSystemsConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves details for the specified Amazon Chime SDK Voice Connector
    # group, such as timestamps,name, and associated `VoiceConnectorItems`.
    rest_operation get_voice_connector_group, "GetVoiceConnectorGroup", ::AWS::ChimeSDKVoice::GetVoiceConnectorGroupRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorGroupResponse, "GET", "/voice-connector-groups/{VoiceConnectorGroupId}", path_shape: "GetVoiceConnectorGroupRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves the logging configuration settings for the specified Voice
    # Connector. Shows whether SIP message logs are enabled for sending to
    # Amazon CloudWatch Logs.
    rest_operation get_voice_connector_logging_configuration, "GetVoiceConnectorLoggingConfiguration", ::AWS::ChimeSDKVoice::GetVoiceConnectorLoggingConfigurationRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorLoggingConfigurationResponse, "GET", "/voice-connectors/{VoiceConnectorId}/logging-configuration", path_shape: "GetVoiceConnectorLoggingConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves the origination settings for the specified Voice Connector.
    rest_operation get_voice_connector_origination, "GetVoiceConnectorOrigination", ::AWS::ChimeSDKVoice::GetVoiceConnectorOriginationRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorOriginationResponse, "GET", "/voice-connectors/{VoiceConnectorId}/origination", path_shape: "GetVoiceConnectorOriginationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # **Deprecated since 2026-04-07.** End of support notice: On April 7,
    # 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more
    # information, refer to
    # https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_GetVoiceConnectorProxy.html
    #
    # Retrieves the proxy configuration details for the specified Amazon
    # Chime SDK Voice Connector.
    #
    # **Important:**
    #
    # End of support notice: On April 7, 2026, AWS will end support for
    # Amazon Chime SDK proxy sessions.
    @[Deprecated("End of support notice: On April 7, 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more information, refer to https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_GetVoiceConnectorProxy.html (since 2026-04-07)")]
    rest_operation get_voice_connector_proxy, "GetVoiceConnectorProxy", ::AWS::ChimeSDKVoice::GetVoiceConnectorProxyRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorProxyResponse, "GET", "/voice-connectors/{VoiceConnectorId}/programmable-numbers/proxy", path_shape: "GetVoiceConnectorProxyRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the streaming configuration details for the specified Amazon
    # Chime SDK Voice Connector. Shows whether media streaming is enabled
    # for sending to Amazon Kinesis. It also shows the retention period, in
    # hours, for the Amazon Kinesis data.
    rest_operation get_voice_connector_streaming_configuration, "GetVoiceConnectorStreamingConfiguration", ::AWS::ChimeSDKVoice::GetVoiceConnectorStreamingConfigurationRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorStreamingConfigurationResponse, "GET", "/voice-connectors/{VoiceConnectorId}/streaming-configuration", path_shape: "GetVoiceConnectorStreamingConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the termination setting details for the specified Voice
    # Connector.
    rest_operation get_voice_connector_termination, "GetVoiceConnectorTermination", ::AWS::ChimeSDKVoice::GetVoiceConnectorTerminationRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorTerminationResponse, "GET", "/voice-connectors/{VoiceConnectorId}/termination", path_shape: "GetVoiceConnectorTerminationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about the last time a `SIP OPTIONS` ping was
    # received from your SIP infrastructure for the specified Amazon Chime
    # SDK Voice Connector.
    rest_operation get_voice_connector_termination_health, "GetVoiceConnectorTerminationHealth", ::AWS::ChimeSDKVoice::GetVoiceConnectorTerminationHealthRequest, ::AWS::ChimeSDKVoice::GetVoiceConnectorTerminationHealthResponse, "GET", "/voice-connectors/{VoiceConnectorId}/termination/health", path_shape: "GetVoiceConnectorTerminationHealthRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves the details of the specified voice profile.
    rest_operation get_voice_profile, "GetVoiceProfile", ::AWS::ChimeSDKVoice::GetVoiceProfileRequest, ::AWS::ChimeSDKVoice::GetVoiceProfileResponse, "GET", "/voice-profiles/{VoiceProfileId}", path_shape: "GetVoiceProfileRequest",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the details of the specified voice profile domain.
    rest_operation get_voice_profile_domain, "GetVoiceProfileDomain", ::AWS::ChimeSDKVoice::GetVoiceProfileDomainRequest, ::AWS::ChimeSDKVoice::GetVoiceProfileDomainResponse, "GET", "/voice-profile-domains/{VoiceProfileDomainId}", path_shape: "GetVoiceProfileDomainRequest",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the details of a voice tone analysis task.
    rest_operation get_voice_tone_analysis_task, "GetVoiceToneAnalysisTask", ::AWS::ChimeSDKVoice::GetVoiceToneAnalysisTaskRequest, ::AWS::ChimeSDKVoice::GetVoiceToneAnalysisTaskResponse, "GET", "/voice-connectors/{VoiceConnectorId}/voice-tone-analysis-tasks/{VoiceToneAnalysisTaskId}", path_shape: "GetVoiceToneAnalysisTaskRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the available AWS Regions in which you can create an Amazon
    # Chime SDK Voice Connector.
    rest_operation list_available_voice_connector_regions, "ListAvailableVoiceConnectorRegions", nil, ::AWS::ChimeSDKVoice::ListAvailableVoiceConnectorRegionsResponse, "GET", "/voice-connector-regions",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the phone numbers for an administrator's Amazon Chime SDK
    # account.
    rest_operation list_phone_number_orders, "ListPhoneNumberOrders", ::AWS::ChimeSDKVoice::ListPhoneNumberOrdersRequest, ::AWS::ChimeSDKVoice::ListPhoneNumberOrdersResponse, "GET", "/phone-number-orders",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the phone numbers for the specified Amazon Chime SDK account,
    # Amazon Chime SDK user, Amazon Chime SDK Voice Connector, or Amazon
    # Chime SDK Voice Connector group.
    rest_operation list_phone_numbers, "ListPhoneNumbers", ::AWS::ChimeSDKVoice::ListPhoneNumbersRequest, ::AWS::ChimeSDKVoice::ListPhoneNumbersResponse, "GET", "/phone-numbers",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # **Deprecated since 2026-04-07.** End of support notice: On April 7,
    # 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more
    # information, refer to
    # https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_ListProxySessions.html
    #
    # Lists the proxy sessions for the specified Amazon Chime SDK Voice
    # Connector.
    #
    # **Important:**
    #
    # End of support notice: On April 7, 2026, AWS will end support for
    # Amazon Chime SDK proxy sessions.
    @[Deprecated("End of support notice: On April 7, 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more information, refer to https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_ListProxySessions.html (since 2026-04-07)")]
    rest_operation list_proxy_sessions, "ListProxySessions", ::AWS::ChimeSDKVoice::ListProxySessionsRequest, ::AWS::ChimeSDKVoice::ListProxySessionsResponse, "GET", "/voice-connectors/{VoiceConnectorId}/proxy-sessions", path_shape: "ListProxySessionsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the SIP media applications under the administrator's AWS
    # account.
    rest_operation list_sip_media_applications, "ListSipMediaApplications", ::AWS::ChimeSDKVoice::ListSipMediaApplicationsRequest, ::AWS::ChimeSDKVoice::ListSipMediaApplicationsResponse, "GET", "/sip-media-applications",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the SIP rules under the administrator's AWS account.
    rest_operation list_sip_rules, "ListSipRules", ::AWS::ChimeSDKVoice::ListSipRulesRequest, ::AWS::ChimeSDKVoice::ListSipRulesResponse, "GET", "/sip-rules",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the countries that you can order phone numbers from.
    rest_operation list_supported_phone_number_countries, "ListSupportedPhoneNumberCountries", ::AWS::ChimeSDKVoice::ListSupportedPhoneNumberCountriesRequest, ::AWS::ChimeSDKVoice::ListSupportedPhoneNumberCountriesResponse, "GET", "/phone-number-countries",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Returns a list of the tags in a given resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ChimeSDKVoice::ListTagsForResourceRequest, ::AWS::ChimeSDKVoice::ListTagsForResourceResponse, "GET", "/tags",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the Amazon Chime SDK Voice Connector groups in the
    # administrator's AWS account.
    rest_operation list_voice_connector_groups, "ListVoiceConnectorGroups", ::AWS::ChimeSDKVoice::ListVoiceConnectorGroupsRequest, ::AWS::ChimeSDKVoice::ListVoiceConnectorGroupsResponse, "GET", "/voice-connector-groups",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the Amazon Chime SDK Voice Connectors in the administrators AWS
    # account.
    rest_operation list_voice_connectors, "ListVoiceConnectors", ::AWS::ChimeSDKVoice::ListVoiceConnectorsRequest, ::AWS::ChimeSDKVoice::ListVoiceConnectorsResponse, "GET", "/voice-connectors",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the SIP credentials for the specified Amazon Chime SDK Voice
    # Connector.
    rest_operation list_voice_connector_termination_credentials, "ListVoiceConnectorTerminationCredentials", ::AWS::ChimeSDKVoice::ListVoiceConnectorTerminationCredentialsRequest, ::AWS::ChimeSDKVoice::ListVoiceConnectorTerminationCredentialsResponse, "GET", "/voice-connectors/{VoiceConnectorId}/termination/credentials", path_shape: "ListVoiceConnectorTerminationCredentialsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the specified voice profile domains in the administrator's AWS
    # account.
    rest_operation list_voice_profile_domains, "ListVoiceProfileDomains", ::AWS::ChimeSDKVoice::ListVoiceProfileDomainsRequest, ::AWS::ChimeSDKVoice::ListVoiceProfileDomainsResponse, "GET", "/voice-profile-domains",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the voice profiles in a voice profile domain.
    rest_operation list_voice_profiles, "ListVoiceProfiles", ::AWS::ChimeSDKVoice::ListVoiceProfilesRequest, ::AWS::ChimeSDKVoice::ListVoiceProfilesResponse, "GET", "/voice-profiles",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # **Deprecated.** Due to changes made by the Amazon Alexa service, this
    # API is no longer available for use. For more information, refer to the
    # Alexa Smart Properties
    # page(https://developer.amazon.com/en-US/alexa/alexasmartproperties).
    #
    # Updates the Alexa Skill configuration for the SIP media application.
    #
    # **Important:**
    #
    # Due to changes made by the Amazon Alexa service, this API is no longer
    # available for use. For more information, refer to the [Alexa Smart
    # Properties](https://developer.amazon.com/en-US/alexa/alexasmartproperties)
    # page.
    @[Deprecated("Due to changes made by the Amazon Alexa service, this API is no longer available for use. For more information, refer to the Alexa Smart Properties page(https://developer.amazon.com/en-US/alexa/alexasmartproperties).")]
    rest_operation put_sip_media_application_alexa_skill_configuration, "PutSipMediaApplicationAlexaSkillConfiguration", ::AWS::ChimeSDKVoice::PutSipMediaApplicationAlexaSkillConfigurationRequest, ::AWS::ChimeSDKVoice::PutSipMediaApplicationAlexaSkillConfigurationResponse, "PUT", "/sip-media-applications/{SipMediaApplicationId}/alexa-skill-configuration", path_shape: "PutSipMediaApplicationAlexaSkillConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, GoneException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates the logging configuration for the specified SIP media
    # application.
    rest_operation put_sip_media_application_logging_configuration, "PutSipMediaApplicationLoggingConfiguration", ::AWS::ChimeSDKVoice::PutSipMediaApplicationLoggingConfigurationRequest, ::AWS::ChimeSDKVoice::PutSipMediaApplicationLoggingConfigurationResponse, "PUT", "/sip-media-applications/{SipMediaApplicationId}/logging-configuration", path_shape: "PutSipMediaApplicationLoggingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates a Voice Connector's emergency calling configuration.
    rest_operation put_voice_connector_emergency_calling_configuration, "PutVoiceConnectorEmergencyCallingConfiguration", ::AWS::ChimeSDKVoice::PutVoiceConnectorEmergencyCallingConfigurationRequest, ::AWS::ChimeSDKVoice::PutVoiceConnectorEmergencyCallingConfigurationResponse, "PUT", "/voice-connectors/{VoiceConnectorId}/emergency-calling-configuration", path_shape: "PutVoiceConnectorEmergencyCallingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Adds an external systems configuration to a Voice Connector.
    rest_operation put_voice_connector_external_systems_configuration, "PutVoiceConnectorExternalSystemsConfiguration", ::AWS::ChimeSDKVoice::PutVoiceConnectorExternalSystemsConfigurationRequest, ::AWS::ChimeSDKVoice::PutVoiceConnectorExternalSystemsConfigurationResponse, "PUT", "/voice-connectors/{VoiceConnectorId}/external-systems-configuration", path_shape: "PutVoiceConnectorExternalSystemsConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates a Voice Connector's logging configuration.
    rest_operation put_voice_connector_logging_configuration, "PutVoiceConnectorLoggingConfiguration", ::AWS::ChimeSDKVoice::PutVoiceConnectorLoggingConfigurationRequest, ::AWS::ChimeSDKVoice::PutVoiceConnectorLoggingConfigurationResponse, "PUT", "/voice-connectors/{VoiceConnectorId}/logging-configuration", path_shape: "PutVoiceConnectorLoggingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates a Voice Connector's origination settings.
    rest_operation put_voice_connector_origination, "PutVoiceConnectorOrigination", ::AWS::ChimeSDKVoice::PutVoiceConnectorOriginationRequest, ::AWS::ChimeSDKVoice::PutVoiceConnectorOriginationResponse, "PUT", "/voice-connectors/{VoiceConnectorId}/origination", path_shape: "PutVoiceConnectorOriginationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # **Deprecated since 2026-04-07.** End of support notice: On April 7,
    # 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more
    # information, refer to
    # https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_PutVoiceConnectorProxy.html
    #
    # Puts the specified proxy configuration to the specified Amazon Chime
    # SDK Voice Connector.
    #
    # **Important:**
    #
    # End of support notice: On April 7, 2026, AWS will end support for
    # Amazon Chime SDK proxy sessions.
    @[Deprecated("End of support notice: On April 7, 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more information, refer to https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_PutVoiceConnectorProxy.html (since 2026-04-07)")]
    rest_operation put_voice_connector_proxy, "PutVoiceConnectorProxy", ::AWS::ChimeSDKVoice::PutVoiceConnectorProxyRequest, ::AWS::ChimeSDKVoice::PutVoiceConnectorProxyResponse, "PUT", "/voice-connectors/{VoiceConnectorId}/programmable-numbers/proxy", path_shape: "PutVoiceConnectorProxyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates a Voice Connector's streaming configuration settings.
    rest_operation put_voice_connector_streaming_configuration, "PutVoiceConnectorStreamingConfiguration", ::AWS::ChimeSDKVoice::PutVoiceConnectorStreamingConfigurationRequest, ::AWS::ChimeSDKVoice::PutVoiceConnectorStreamingConfigurationResponse, "PUT", "/voice-connectors/{VoiceConnectorId}/streaming-configuration", path_shape: "PutVoiceConnectorStreamingConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates a Voice Connector's termination settings.
    rest_operation put_voice_connector_termination, "PutVoiceConnectorTermination", ::AWS::ChimeSDKVoice::PutVoiceConnectorTerminationRequest, ::AWS::ChimeSDKVoice::PutVoiceConnectorTerminationResponse, "PUT", "/voice-connectors/{VoiceConnectorId}/termination", path_shape: "PutVoiceConnectorTerminationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates a Voice Connector's termination credentials.
    rest_operation put_voice_connector_termination_credentials, "PutVoiceConnectorTerminationCredentials", ::AWS::ChimeSDKVoice::PutVoiceConnectorTerminationCredentialsRequest, nil, "POST", "/voice-connectors/{VoiceConnectorId}/termination/credentials?operation=put", return_type: Nil, path_shape: "PutVoiceConnectorTerminationCredentialsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Restores a deleted phone number.
    rest_operation restore_phone_number, "RestorePhoneNumber", ::AWS::ChimeSDKVoice::RestorePhoneNumberRequest, ::AWS::ChimeSDKVoice::RestorePhoneNumberResponse, "POST", "/phone-numbers/{PhoneNumberId}?operation=restore", path_shape: "RestorePhoneNumberRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Searches the provisioned phone numbers in an organization.
    rest_operation search_available_phone_numbers, "SearchAvailablePhoneNumbers", ::AWS::ChimeSDKVoice::SearchAvailablePhoneNumbersRequest, ::AWS::ChimeSDKVoice::SearchAvailablePhoneNumbersResponse, "GET", "/search?type=phone-numbers",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Starts a speaker search task.
    #
    # **Important:**
    #
    # Before starting any speaker search tasks, you must provide all notices
    # and obtain all consents from the speaker as required under applicable
    # privacy and biometrics laws, and as required under the [AWS service
    # terms](https://aws.amazon.com/service-terms/) for the Amazon Chime
    # SDK.
    rest_operation start_speaker_search_task, "StartSpeakerSearchTask", ::AWS::ChimeSDKVoice::StartSpeakerSearchTaskRequest, ::AWS::ChimeSDKVoice::StartSpeakerSearchTaskResponse, "POST", "/voice-connectors/{VoiceConnectorId}/speaker-search-tasks", path_shape: "StartSpeakerSearchTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, GoneException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException, UnprocessableEntityException]

    # Starts a voice tone analysis task. For more information about voice
    # tone analysis, see [Using Amazon Chime SDK voice
    # analytics](https://docs.aws.amazon.com/chime-sdk/latest/dg/pstn-voice-analytics.html)
    # in the *Amazon Chime SDK Developer Guide*.
    #
    # **Important:**
    #
    # Before starting any voice tone analysis tasks, you must provide all
    # notices and obtain all consents from the speaker as required under
    # applicable privacy and biometrics laws, and as required under the [AWS
    # service terms](https://aws.amazon.com/service-terms/) for the Amazon
    # Chime SDK.
    rest_operation start_voice_tone_analysis_task, "StartVoiceToneAnalysisTask", ::AWS::ChimeSDKVoice::StartVoiceToneAnalysisTaskRequest, ::AWS::ChimeSDKVoice::StartVoiceToneAnalysisTaskResponse, "POST", "/voice-connectors/{VoiceConnectorId}/voice-tone-analysis-tasks", path_shape: "StartVoiceToneAnalysisTaskRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, GoneException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException, UnprocessableEntityException]

    # Stops a speaker search task.
    rest_operation stop_speaker_search_task, "StopSpeakerSearchTask", ::AWS::ChimeSDKVoice::StopSpeakerSearchTaskRequest, nil, "POST", "/voice-connectors/{VoiceConnectorId}/speaker-search-tasks/{SpeakerSearchTaskId}?operation=stop", return_type: Nil, path_shape: "StopSpeakerSearchTaskRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException, UnprocessableEntityException]

    # Stops a voice tone analysis task.
    rest_operation stop_voice_tone_analysis_task, "StopVoiceToneAnalysisTask", ::AWS::ChimeSDKVoice::StopVoiceToneAnalysisTaskRequest, nil, "POST", "/voice-connectors/{VoiceConnectorId}/voice-tone-analysis-tasks/{VoiceToneAnalysisTaskId}?operation=stop", return_type: Nil, path_shape: "StopVoiceToneAnalysisTaskRequest",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException, UnprocessableEntityException]

    # Adds a tag to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::ChimeSDKVoice::TagResourceRequest, nil, "POST", "/tags?operation=tag-resource", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, UnauthorizedClientException]

    # Removes tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::ChimeSDKVoice::UntagResourceRequest, nil, "POST", "/tags?operation=untag-resource", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, UnauthorizedClientException]

    # Updates global settings for the Amazon Chime SDK Voice Connectors in
    # an AWS account.
    rest_operation update_global_settings, "UpdateGlobalSettings", ::AWS::ChimeSDKVoice::UpdateGlobalSettingsRequest, nil, "PUT", "/settings", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates phone number details, such as product type, calling name, or
    # phone number name for the specified phone number ID. You can update
    # one phone number detail at a time. For example, you can update either
    # the product type, calling name, or phone number name in one action.
    #
    # For numbers outside the U.S., you must use the Amazon Chime SDK SIP
    # Media Application Dial-In product type.
    #
    # Updates to outbound calling names can take 72 hours to complete.
    # Pending updates to outbound calling names must be complete before you
    # can request another update.
    rest_operation update_phone_number, "UpdatePhoneNumber", ::AWS::ChimeSDKVoice::UpdatePhoneNumberRequest, ::AWS::ChimeSDKVoice::UpdatePhoneNumberResponse, "POST", "/phone-numbers/{PhoneNumberId}", path_shape: "UpdatePhoneNumberRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates the phone number settings for the administrator's AWS account,
    # such as the default outbound calling name. You can update the default
    # outbound calling name once every seven days. Outbound calling names
    # can take up to 72 hours to update.
    rest_operation update_phone_number_settings, "UpdatePhoneNumberSettings", ::AWS::ChimeSDKVoice::UpdatePhoneNumberSettingsRequest, nil, "PUT", "/settings/phone-number", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # **Deprecated since 2026-04-07.** End of support notice: On April 7,
    # 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more
    # information, refer to
    # https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_UpdateProxySession.html
    #
    # Updates the specified proxy session details, such as voice or SMS
    # capabilities.
    #
    # **Important:**
    #
    # End of support notice: On April 7, 2026, AWS will end support for
    # Amazon Chime SDK proxy sessions.
    @[Deprecated("End of support notice: On April 7, 2026, AWS ended support for Amazon Chime SDK proxy sessions. For more information, refer to https://docs.aws.amazon.com/chime-sdk/latest/APIReference/API_voice-chime_UpdateProxySession.html (since 2026-04-07)")]
    rest_operation update_proxy_session, "UpdateProxySession", ::AWS::ChimeSDKVoice::UpdateProxySessionRequest, ::AWS::ChimeSDKVoice::UpdateProxySessionResponse, "POST", "/voice-connectors/{VoiceConnectorId}/proxy-sessions/{ProxySessionId}", path_shape: "UpdateProxySessionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates the details of the specified SIP media application.
    rest_operation update_sip_media_application, "UpdateSipMediaApplication", ::AWS::ChimeSDKVoice::UpdateSipMediaApplicationRequest, ::AWS::ChimeSDKVoice::UpdateSipMediaApplicationResponse, "PUT", "/sip-media-applications/{SipMediaApplicationId}", path_shape: "UpdateSipMediaApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Invokes the AWS Lambda function associated with the SIP media
    # application and transaction ID in an update request. The Lambda
    # function can then return a new set of actions.
    rest_operation update_sip_media_application_call, "UpdateSipMediaApplicationCall", ::AWS::ChimeSDKVoice::UpdateSipMediaApplicationCallRequest, ::AWS::ChimeSDKVoice::UpdateSipMediaApplicationCallResponse, "POST", "/sip-media-applications/{SipMediaApplicationId}/calls/{TransactionId}", path_shape: "UpdateSipMediaApplicationCallRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the details of the specified SIP rule.
    rest_operation update_sip_rule, "UpdateSipRule", ::AWS::ChimeSDKVoice::UpdateSipRuleRequest, ::AWS::ChimeSDKVoice::UpdateSipRuleResponse, "PUT", "/sip-rules/{SipRuleId}", path_shape: "UpdateSipRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the details for the specified Amazon Chime SDK Voice
    # Connector.
    rest_operation update_voice_connector, "UpdateVoiceConnector", ::AWS::ChimeSDKVoice::UpdateVoiceConnectorRequest, ::AWS::ChimeSDKVoice::UpdateVoiceConnectorResponse, "PUT", "/voice-connectors/{VoiceConnectorId}", path_shape: "UpdateVoiceConnectorRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the settings for the specified Amazon Chime SDK Voice
    # Connector group.
    rest_operation update_voice_connector_group, "UpdateVoiceConnectorGroup", ::AWS::ChimeSDKVoice::UpdateVoiceConnectorGroupRequest, ::AWS::ChimeSDKVoice::UpdateVoiceConnectorGroupResponse, "PUT", "/voice-connector-groups/{VoiceConnectorGroupId}", path_shape: "UpdateVoiceConnectorGroupRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the specified voice profile’s voice print and refreshes its
    # expiration timestamp.
    #
    # **Important:**
    #
    # As a condition of using this feature, you acknowledge that the
    # collection, use, storage, and retention of your caller’s biometric
    # identifiers and biometric information (“biometric data”) in the
    # form of a digital voiceprint requires the caller’s informed consent
    # via a written release. Such consent is required under various state
    # laws, including biometrics laws in Illinois, Texas, Washington and
    # other state privacy laws.
    #
    # You must provide a written release to each caller through a process
    # that clearly reflects each caller’s informed consent before using
    # Amazon Chime SDK Voice Insights service, as required under the terms
    # of your agreement with AWS governing your use of the service.
    rest_operation update_voice_profile, "UpdateVoiceProfile", ::AWS::ChimeSDKVoice::UpdateVoiceProfileRequest, ::AWS::ChimeSDKVoice::UpdateVoiceProfileResponse, "PUT", "/voice-profiles/{VoiceProfileId}", path_shape: "UpdateVoiceProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ConflictException, ForbiddenException, GoneException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates the settings for the specified voice profile domain.
    rest_operation update_voice_profile_domain, "UpdateVoiceProfileDomain", ::AWS::ChimeSDKVoice::UpdateVoiceProfileDomainRequest, ::AWS::ChimeSDKVoice::UpdateVoiceProfileDomainResponse, "PUT", "/voice-profile-domains/{VoiceProfileDomainId}", path_shape: "UpdateVoiceProfileDomainRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Validates an address to be used for 911 calls made with Amazon Chime
    # SDK Voice Connectors. You can use validated addresses in a Presence
    # Information Data Format Location Object file that you include in SIP
    # requests. That helps ensure that addresses are routed to the
    # appropriate Public Safety Answering Point.
    rest_operation validate_e911_address, "ValidateE911Address", ::AWS::ChimeSDKVoice::ValidateE911AddressRequest, ::AWS::ChimeSDKVoice::ValidateE911AddressResponse, "POST", "/emergency-calling/address",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    def list_phone_number_orders_pages(input : ListPhoneNumberOrdersRequest) : ::Iterator(ListPhoneNumberOrdersResponse)
      Paginators::ListPhoneNumberOrders.new(self, input)
    end

    define_kwargs_overload(:list_phone_number_orders_pages, ListPhoneNumberOrdersRequest, ::Iterator(ListPhoneNumberOrdersResponse))

    def list_phone_number_orders_each_item(input : ListPhoneNumberOrdersRequest) : ::Iterator(PhoneNumberOrder)
      list_phone_number_orders_pages(input).flat_map do |page|
        page.phone_number_orders || ::Array(PhoneNumberOrder?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_phone_number_orders_each_item, ListPhoneNumberOrdersRequest, ::Iterator(PhoneNumberOrder))

    def list_phone_numbers_pages(input : ListPhoneNumbersRequest) : ::Iterator(ListPhoneNumbersResponse)
      Paginators::ListPhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:list_phone_numbers_pages, ListPhoneNumbersRequest, ::Iterator(ListPhoneNumbersResponse))

    def list_phone_numbers_each_item(input : ListPhoneNumbersRequest) : ::Iterator(PhoneNumber)
      list_phone_numbers_pages(input).flat_map do |page|
        page.phone_numbers || ::Array(PhoneNumber?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_phone_numbers_each_item, ListPhoneNumbersRequest, ::Iterator(PhoneNumber))

    def list_proxy_sessions_pages(input : ListProxySessionsRequest) : ::Iterator(ListProxySessionsResponse)
      Paginators::ListProxySessions.new(self, input)
    end

    define_kwargs_overload(:list_proxy_sessions_pages, ListProxySessionsRequest, ::Iterator(ListProxySessionsResponse))

    def list_proxy_sessions_each_item(input : ListProxySessionsRequest) : ::Iterator(ProxySession)
      list_proxy_sessions_pages(input).flat_map do |page|
        page.proxy_sessions || ::Array(ProxySession?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_proxy_sessions_each_item, ListProxySessionsRequest, ::Iterator(ProxySession))

    def list_sip_media_applications_pages(input : ListSipMediaApplicationsRequest) : ::Iterator(ListSipMediaApplicationsResponse)
      Paginators::ListSipMediaApplications.new(self, input)
    end

    define_kwargs_overload(:list_sip_media_applications_pages, ListSipMediaApplicationsRequest, ::Iterator(ListSipMediaApplicationsResponse))

    def list_sip_media_applications_each_item(input : ListSipMediaApplicationsRequest) : ::Iterator(SipMediaApplication)
      list_sip_media_applications_pages(input).flat_map do |page|
        page.sip_media_applications || ::Array(SipMediaApplication?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sip_media_applications_each_item, ListSipMediaApplicationsRequest, ::Iterator(SipMediaApplication))

    def list_sip_rules_pages(input : ListSipRulesRequest) : ::Iterator(ListSipRulesResponse)
      Paginators::ListSipRules.new(self, input)
    end

    define_kwargs_overload(:list_sip_rules_pages, ListSipRulesRequest, ::Iterator(ListSipRulesResponse))

    def list_sip_rules_each_item(input : ListSipRulesRequest) : ::Iterator(SipRule)
      list_sip_rules_pages(input).flat_map do |page|
        page.sip_rules || ::Array(SipRule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sip_rules_each_item, ListSipRulesRequest, ::Iterator(SipRule))

    def list_voice_connector_groups_pages(input : ListVoiceConnectorGroupsRequest) : ::Iterator(ListVoiceConnectorGroupsResponse)
      Paginators::ListVoiceConnectorGroups.new(self, input)
    end

    define_kwargs_overload(:list_voice_connector_groups_pages, ListVoiceConnectorGroupsRequest, ::Iterator(ListVoiceConnectorGroupsResponse))

    def list_voice_connector_groups_each_item(input : ListVoiceConnectorGroupsRequest) : ::Iterator(VoiceConnectorGroup)
      list_voice_connector_groups_pages(input).flat_map do |page|
        page.voice_connector_groups || ::Array(VoiceConnectorGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_voice_connector_groups_each_item, ListVoiceConnectorGroupsRequest, ::Iterator(VoiceConnectorGroup))

    def list_voice_connectors_pages(input : ListVoiceConnectorsRequest) : ::Iterator(ListVoiceConnectorsResponse)
      Paginators::ListVoiceConnectors.new(self, input)
    end

    define_kwargs_overload(:list_voice_connectors_pages, ListVoiceConnectorsRequest, ::Iterator(ListVoiceConnectorsResponse))

    def list_voice_connectors_each_item(input : ListVoiceConnectorsRequest) : ::Iterator(VoiceConnector)
      list_voice_connectors_pages(input).flat_map do |page|
        page.voice_connectors || ::Array(VoiceConnector?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_voice_connectors_each_item, ListVoiceConnectorsRequest, ::Iterator(VoiceConnector))

    def list_voice_profile_domains_pages(input : ListVoiceProfileDomainsRequest) : ::Iterator(ListVoiceProfileDomainsResponse)
      Paginators::ListVoiceProfileDomains.new(self, input)
    end

    define_kwargs_overload(:list_voice_profile_domains_pages, ListVoiceProfileDomainsRequest, ::Iterator(ListVoiceProfileDomainsResponse))

    def list_voice_profile_domains_each_item(input : ListVoiceProfileDomainsRequest) : ::Iterator(VoiceProfileDomainSummary)
      list_voice_profile_domains_pages(input).flat_map do |page|
        page.voice_profile_domains || ::Array(VoiceProfileDomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_voice_profile_domains_each_item, ListVoiceProfileDomainsRequest, ::Iterator(VoiceProfileDomainSummary))

    def list_voice_profiles_pages(input : ListVoiceProfilesRequest) : ::Iterator(ListVoiceProfilesResponse)
      Paginators::ListVoiceProfiles.new(self, input)
    end

    define_kwargs_overload(:list_voice_profiles_pages, ListVoiceProfilesRequest, ::Iterator(ListVoiceProfilesResponse))

    def list_voice_profiles_each_item(input : ListVoiceProfilesRequest) : ::Iterator(VoiceProfileSummary)
      list_voice_profiles_pages(input).flat_map do |page|
        page.voice_profiles || ::Array(VoiceProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_voice_profiles_each_item, ListVoiceProfilesRequest, ::Iterator(VoiceProfileSummary))

    def search_available_phone_numbers_pages(input : SearchAvailablePhoneNumbersRequest) : ::Iterator(SearchAvailablePhoneNumbersResponse)
      Paginators::SearchAvailablePhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:search_available_phone_numbers_pages, SearchAvailablePhoneNumbersRequest, ::Iterator(SearchAvailablePhoneNumbersResponse))

    def search_available_phone_numbers_each_item(input : SearchAvailablePhoneNumbersRequest) : ::Iterator(::String)
      search_available_phone_numbers_pages(input).flat_map do |page|
        page.e164_phone_numbers || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_available_phone_numbers_each_item, SearchAvailablePhoneNumbersRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :associate_phone_numbers_with_voice_connector, input: AssociatePhoneNumbersWithVoiceConnectorRequest, output: AssociatePhoneNumbersWithVoiceConnectorResponse, kind: :request},
      {name: :associate_phone_numbers_with_voice_connector_group, input: AssociatePhoneNumbersWithVoiceConnectorGroupRequest, output: AssociatePhoneNumbersWithVoiceConnectorGroupResponse, kind: :request},
      {name: :batch_delete_phone_number, input: BatchDeletePhoneNumberRequest, output: BatchDeletePhoneNumberResponse, kind: :request},
      {name: :batch_update_phone_number, input: BatchUpdatePhoneNumberRequest, output: BatchUpdatePhoneNumberResponse, kind: :request},
      {name: :create_phone_number_order, input: CreatePhoneNumberOrderRequest, output: CreatePhoneNumberOrderResponse, kind: :request},
      {name: :create_proxy_session, input: CreateProxySessionRequest, output: CreateProxySessionResponse, kind: :request},
      {name: :create_sip_media_application, input: CreateSipMediaApplicationRequest, output: CreateSipMediaApplicationResponse, kind: :request},
      {name: :create_sip_media_application_call, input: CreateSipMediaApplicationCallRequest, output: CreateSipMediaApplicationCallResponse, kind: :request},
      {name: :create_sip_rule, input: CreateSipRuleRequest, output: CreateSipRuleResponse, kind: :request},
      {name: :create_voice_connector, input: CreateVoiceConnectorRequest, output: CreateVoiceConnectorResponse, kind: :request},
      {name: :create_voice_connector_group, input: CreateVoiceConnectorGroupRequest, output: CreateVoiceConnectorGroupResponse, kind: :request},
      {name: :create_voice_profile, input: CreateVoiceProfileRequest, output: CreateVoiceProfileResponse, kind: :request},
      {name: :create_voice_profile_domain, input: CreateVoiceProfileDomainRequest, output: CreateVoiceProfileDomainResponse, kind: :request},
      {name: :delete_phone_number, input: DeletePhoneNumberRequest, output: Nil, kind: :request},
      {name: :delete_proxy_session, input: DeleteProxySessionRequest, output: Nil, kind: :request},
      {name: :delete_sip_media_application, input: DeleteSipMediaApplicationRequest, output: Nil, kind: :request},
      {name: :delete_sip_rule, input: DeleteSipRuleRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector, input: DeleteVoiceConnectorRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector_emergency_calling_configuration, input: DeleteVoiceConnectorEmergencyCallingConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector_external_systems_configuration, input: DeleteVoiceConnectorExternalSystemsConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector_group, input: DeleteVoiceConnectorGroupRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector_origination, input: DeleteVoiceConnectorOriginationRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector_proxy, input: DeleteVoiceConnectorProxyRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector_streaming_configuration, input: DeleteVoiceConnectorStreamingConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector_termination, input: DeleteVoiceConnectorTerminationRequest, output: Nil, kind: :request},
      {name: :delete_voice_connector_termination_credentials, input: DeleteVoiceConnectorTerminationCredentialsRequest, output: Nil, kind: :request},
      {name: :delete_voice_profile, input: DeleteVoiceProfileRequest, output: Nil, kind: :request},
      {name: :delete_voice_profile_domain, input: DeleteVoiceProfileDomainRequest, output: Nil, kind: :request},
      {name: :disassociate_phone_numbers_from_voice_connector, input: DisassociatePhoneNumbersFromVoiceConnectorRequest, output: DisassociatePhoneNumbersFromVoiceConnectorResponse, kind: :request},
      {name: :disassociate_phone_numbers_from_voice_connector_group, input: DisassociatePhoneNumbersFromVoiceConnectorGroupRequest, output: DisassociatePhoneNumbersFromVoiceConnectorGroupResponse, kind: :request},
      {name: :get_global_settings, input: ::Nil, output: GetGlobalSettingsResponse, kind: :unit_input},
      {name: :get_phone_number, input: GetPhoneNumberRequest, output: GetPhoneNumberResponse, kind: :request},
      {name: :get_phone_number_order, input: GetPhoneNumberOrderRequest, output: GetPhoneNumberOrderResponse, kind: :request},
      {name: :get_phone_number_settings, input: ::Nil, output: GetPhoneNumberSettingsResponse, kind: :unit_input},
      {name: :get_proxy_session, input: GetProxySessionRequest, output: GetProxySessionResponse, kind: :request},
      {name: :get_sip_media_application, input: GetSipMediaApplicationRequest, output: GetSipMediaApplicationResponse, kind: :request},
      {name: :get_sip_media_application_alexa_skill_configuration, input: GetSipMediaApplicationAlexaSkillConfigurationRequest, output: GetSipMediaApplicationAlexaSkillConfigurationResponse, kind: :request},
      {name: :get_sip_media_application_logging_configuration, input: GetSipMediaApplicationLoggingConfigurationRequest, output: GetSipMediaApplicationLoggingConfigurationResponse, kind: :request},
      {name: :get_sip_rule, input: GetSipRuleRequest, output: GetSipRuleResponse, kind: :request},
      {name: :get_speaker_search_task, input: GetSpeakerSearchTaskRequest, output: GetSpeakerSearchTaskResponse, kind: :request},
      {name: :get_voice_connector, input: GetVoiceConnectorRequest, output: GetVoiceConnectorResponse, kind: :request},
      {name: :get_voice_connector_emergency_calling_configuration, input: GetVoiceConnectorEmergencyCallingConfigurationRequest, output: GetVoiceConnectorEmergencyCallingConfigurationResponse, kind: :request},
      {name: :get_voice_connector_external_systems_configuration, input: GetVoiceConnectorExternalSystemsConfigurationRequest, output: GetVoiceConnectorExternalSystemsConfigurationResponse, kind: :request},
      {name: :get_voice_connector_group, input: GetVoiceConnectorGroupRequest, output: GetVoiceConnectorGroupResponse, kind: :request},
      {name: :get_voice_connector_logging_configuration, input: GetVoiceConnectorLoggingConfigurationRequest, output: GetVoiceConnectorLoggingConfigurationResponse, kind: :request},
      {name: :get_voice_connector_origination, input: GetVoiceConnectorOriginationRequest, output: GetVoiceConnectorOriginationResponse, kind: :request},
      {name: :get_voice_connector_proxy, input: GetVoiceConnectorProxyRequest, output: GetVoiceConnectorProxyResponse, kind: :request},
      {name: :get_voice_connector_streaming_configuration, input: GetVoiceConnectorStreamingConfigurationRequest, output: GetVoiceConnectorStreamingConfigurationResponse, kind: :request},
      {name: :get_voice_connector_termination, input: GetVoiceConnectorTerminationRequest, output: GetVoiceConnectorTerminationResponse, kind: :request},
      {name: :get_voice_connector_termination_health, input: GetVoiceConnectorTerminationHealthRequest, output: GetVoiceConnectorTerminationHealthResponse, kind: :request},
      {name: :get_voice_profile, input: GetVoiceProfileRequest, output: GetVoiceProfileResponse, kind: :request},
      {name: :get_voice_profile_domain, input: GetVoiceProfileDomainRequest, output: GetVoiceProfileDomainResponse, kind: :request},
      {name: :get_voice_tone_analysis_task, input: GetVoiceToneAnalysisTaskRequest, output: GetVoiceToneAnalysisTaskResponse, kind: :request},
      {name: :list_available_voice_connector_regions, input: ::Nil, output: ListAvailableVoiceConnectorRegionsResponse, kind: :unit_input},
      {name: :list_phone_number_orders, input: ListPhoneNumberOrdersRequest, output: ListPhoneNumberOrdersResponse, kind: :request},
      {name: :list_phone_numbers, input: ListPhoneNumbersRequest, output: ListPhoneNumbersResponse, kind: :request},
      {name: :list_proxy_sessions, input: ListProxySessionsRequest, output: ListProxySessionsResponse, kind: :request},
      {name: :list_sip_media_applications, input: ListSipMediaApplicationsRequest, output: ListSipMediaApplicationsResponse, kind: :request},
      {name: :list_sip_rules, input: ListSipRulesRequest, output: ListSipRulesResponse, kind: :request},
      {name: :list_supported_phone_number_countries, input: ListSupportedPhoneNumberCountriesRequest, output: ListSupportedPhoneNumberCountriesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_voice_connector_groups, input: ListVoiceConnectorGroupsRequest, output: ListVoiceConnectorGroupsResponse, kind: :request},
      {name: :list_voice_connectors, input: ListVoiceConnectorsRequest, output: ListVoiceConnectorsResponse, kind: :request},
      {name: :list_voice_connector_termination_credentials, input: ListVoiceConnectorTerminationCredentialsRequest, output: ListVoiceConnectorTerminationCredentialsResponse, kind: :request},
      {name: :list_voice_profile_domains, input: ListVoiceProfileDomainsRequest, output: ListVoiceProfileDomainsResponse, kind: :request},
      {name: :list_voice_profiles, input: ListVoiceProfilesRequest, output: ListVoiceProfilesResponse, kind: :request},
      {name: :put_sip_media_application_alexa_skill_configuration, input: PutSipMediaApplicationAlexaSkillConfigurationRequest, output: PutSipMediaApplicationAlexaSkillConfigurationResponse, kind: :request},
      {name: :put_sip_media_application_logging_configuration, input: PutSipMediaApplicationLoggingConfigurationRequest, output: PutSipMediaApplicationLoggingConfigurationResponse, kind: :request},
      {name: :put_voice_connector_emergency_calling_configuration, input: PutVoiceConnectorEmergencyCallingConfigurationRequest, output: PutVoiceConnectorEmergencyCallingConfigurationResponse, kind: :request},
      {name: :put_voice_connector_external_systems_configuration, input: PutVoiceConnectorExternalSystemsConfigurationRequest, output: PutVoiceConnectorExternalSystemsConfigurationResponse, kind: :request},
      {name: :put_voice_connector_logging_configuration, input: PutVoiceConnectorLoggingConfigurationRequest, output: PutVoiceConnectorLoggingConfigurationResponse, kind: :request},
      {name: :put_voice_connector_origination, input: PutVoiceConnectorOriginationRequest, output: PutVoiceConnectorOriginationResponse, kind: :request},
      {name: :put_voice_connector_proxy, input: PutVoiceConnectorProxyRequest, output: PutVoiceConnectorProxyResponse, kind: :request},
      {name: :put_voice_connector_streaming_configuration, input: PutVoiceConnectorStreamingConfigurationRequest, output: PutVoiceConnectorStreamingConfigurationResponse, kind: :request},
      {name: :put_voice_connector_termination, input: PutVoiceConnectorTerminationRequest, output: PutVoiceConnectorTerminationResponse, kind: :request},
      {name: :put_voice_connector_termination_credentials, input: PutVoiceConnectorTerminationCredentialsRequest, output: Nil, kind: :request},
      {name: :restore_phone_number, input: RestorePhoneNumberRequest, output: RestorePhoneNumberResponse, kind: :request},
      {name: :search_available_phone_numbers, input: SearchAvailablePhoneNumbersRequest, output: SearchAvailablePhoneNumbersResponse, kind: :request},
      {name: :start_speaker_search_task, input: StartSpeakerSearchTaskRequest, output: StartSpeakerSearchTaskResponse, kind: :request},
      {name: :start_voice_tone_analysis_task, input: StartVoiceToneAnalysisTaskRequest, output: StartVoiceToneAnalysisTaskResponse, kind: :request},
      {name: :stop_speaker_search_task, input: StopSpeakerSearchTaskRequest, output: Nil, kind: :request},
      {name: :stop_voice_tone_analysis_task, input: StopVoiceToneAnalysisTaskRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_global_settings, input: UpdateGlobalSettingsRequest, output: Nil, kind: :request},
      {name: :update_phone_number, input: UpdatePhoneNumberRequest, output: UpdatePhoneNumberResponse, kind: :request},
      {name: :update_phone_number_settings, input: UpdatePhoneNumberSettingsRequest, output: Nil, kind: :request},
      {name: :update_proxy_session, input: UpdateProxySessionRequest, output: UpdateProxySessionResponse, kind: :request},
      {name: :update_sip_media_application, input: UpdateSipMediaApplicationRequest, output: UpdateSipMediaApplicationResponse, kind: :request},
      {name: :update_sip_media_application_call, input: UpdateSipMediaApplicationCallRequest, output: UpdateSipMediaApplicationCallResponse, kind: :request},
      {name: :update_sip_rule, input: UpdateSipRuleRequest, output: UpdateSipRuleResponse, kind: :request},
      {name: :update_voice_connector, input: UpdateVoiceConnectorRequest, output: UpdateVoiceConnectorResponse, kind: :request},
      {name: :update_voice_connector_group, input: UpdateVoiceConnectorGroupRequest, output: UpdateVoiceConnectorGroupResponse, kind: :request},
      {name: :update_voice_profile, input: UpdateVoiceProfileRequest, output: UpdateVoiceProfileResponse, kind: :request},
      {name: :update_voice_profile_domain, input: UpdateVoiceProfileDomainRequest, output: UpdateVoiceProfileDomainResponse, kind: :request},
      {name: :validate_e911_address, input: ValidateE911AddressRequest, output: ValidateE911AddressResponse, kind: :request},
    }
  end
end
