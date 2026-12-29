require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SocialMessaging
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("social-messaging", config, sdk_id: "SocialMessaging")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                            = ::Set(::String){"InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                                    = ::Set(::String){"InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                                  = ::Set(::String){"InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_ASSOCIATEWHATSAPPBUSINESSACCOUNT               = ::Set(::String){"DependencyException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_GETLINKEDWHATSAPPBUSINESSACCOUNT               = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_DISASSOCIATEWHATSAPPBUSINESSACCOUNT            = ::Set(::String){"DependencyException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_LISTLINKEDWHATSAPPBUSINESSACCOUNTS             = ::Set(::String){"InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_CREATEWHATSAPPDATASET                          = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_CREATEWHATSAPPFLOW                             = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_CREATEWHATSAPPMESSAGETEMPLATE                  = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_CREATEWHATSAPPMESSAGETEMPLATEFROMLIBRARY       = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_CREATEWHATSAPPMESSAGETEMPLATEMEDIA             = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_DELETEWHATSAPPFLOW                             = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_DELETEWHATSAPPMESSAGETEMPLATE                  = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_DEPRECATEWHATSAPPFLOW                          = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_GETWHATSAPPFLOW                                = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_GETWHATSAPPFLOWPREVIEW                         = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_GETWHATSAPPMESSAGETEMPLATE                     = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_LISTWHATSAPPFLOWASSETS                         = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_LISTWHATSAPPFLOWS                              = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_LISTWHATSAPPMESSAGETEMPLATES                   = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_LISTWHATSAPPTEMPLATELIBRARY                    = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_PUBLISHWHATSAPPFLOW                            = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_PUTWHATSAPPBUSINESSACCOUNTEVENTDESTINATIONS    = ::Set(::String){"InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_SENDWHATSAPPCONVERSIONEVENT                    = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_UPDATEWHATSAPPFLOW                             = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_UPDATEWHATSAPPFLOWASSETS                       = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_UPDATEWHATSAPPMESSAGETEMPLATE                  = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_GETLINKEDWHATSAPPBUSINESSACCOUNTPHONENUMBER    = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_DELETEWHATSAPPMESSAGEMEDIA                     = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_DELETEWHATSAPPUSERNAME                         = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_GETWHATSAPPBUSINESSPUBLICKEY                   = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_GETWHATSAPPCALLPERMISSION                      = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_GETWHATSAPPMESSAGEMEDIA                        = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_LISTWHATSAPPUSERNAMESUGGESTIONS                = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_POSTWHATSAPPMESSAGEMEDIA                       = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_PUTWHATSAPPBUSINESSPUBLICKEY                   = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_SENDWHATSAPPCALLEVENT                          = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_SENDWHATSAPPMESSAGE                            = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_UPDATELINKEDWHATSAPPBUSINESSACCOUNTPHONENUMBER = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    private RETRYABLE_ERRORS_UPDATEWHATSAPPUSERNAME                         = ::Set(::String){"DependencyException", "InternalServiceException", "ThrottledRequestException"}
    # List all tags associated with a resource, such as a phone number or
    # WABA.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SocialMessaging::ListTagsForResourceRequest, ::AWS::SocialMessaging::ListTagsForResourceResponse, "GET", "/v1/tags/list",
      errors: [InternalServiceException, InvalidParametersException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Adds or overwrites only the specified tags for the specified resource.
    # When you specify an existing tag key, the value is overwritten with
    # the new value.
    rest_operation tag_resource, "TagResource", ::AWS::SocialMessaging::TagResourceRequest, ::AWS::SocialMessaging::TagResourceResponse, "POST", "/v1/tags/tag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParametersException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes the specified tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SocialMessaging::UntagResourceRequest, ::AWS::SocialMessaging::UntagResourceResponse, "POST", "/v1/tags/untag-resource",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParametersException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # This is only used through the Amazon Web Services console during
    # sign-up to associate your WhatsApp Business Account to your Amazon Web
    # Services account.
    rest_operation associate_whats_app_business_account, "AssociateWhatsAppBusinessAccount", ::AWS::SocialMessaging::AssociateWhatsAppBusinessAccountRequest, ::AWS::SocialMessaging::AssociateWhatsAppBusinessAccountResponse, "POST", "/v1/whatsapp/signup",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InvalidParametersException, LimitExceededException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEWHATSAPPBUSINESSACCOUNT}

    # Get the details of your linked WhatsApp Business Account.
    rest_operation get_linked_whats_app_business_account, "GetLinkedWhatsAppBusinessAccount", ::AWS::SocialMessaging::GetLinkedWhatsAppBusinessAccountRequest, ::AWS::SocialMessaging::GetLinkedWhatsAppBusinessAccountResponse, "GET", "/v1/whatsapp/waba/details",
      errors: [DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLINKEDWHATSAPPBUSINESSACCOUNT}

    # Disassociate a WhatsApp Business Account (WABA) from your Amazon Web
    # Services account.
    rest_operation disassociate_whats_app_business_account, "DisassociateWhatsAppBusinessAccount", ::AWS::SocialMessaging::DisassociateWhatsAppBusinessAccountRequest, ::AWS::SocialMessaging::DisassociateWhatsAppBusinessAccountResponse, "DELETE", "/v1/whatsapp/waba/disassociate",
      errors: [DependencyException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEWHATSAPPBUSINESSACCOUNT}

    # List all WhatsApp Business Accounts linked to your Amazon Web Services
    # account.
    rest_operation list_linked_whats_app_business_accounts, "ListLinkedWhatsAppBusinessAccounts", ::AWS::SocialMessaging::ListLinkedWhatsAppBusinessAccountsRequest, ::AWS::SocialMessaging::ListLinkedWhatsAppBusinessAccountsResponse, "GET", "/v1/whatsapp/waba/list",
      errors: [InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLINKEDWHATSAPPBUSINESSACCOUNTS}

    # Creates a Meta Conversions API dataset for a WhatsApp Business
    # Account.
    rest_operation create_whats_app_dataset, "CreateWhatsAppDataset", ::AWS::SocialMessaging::CreateWhatsAppDatasetRequest, ::AWS::SocialMessaging::CreateWhatsAppDatasetResponse, "POST", "/v1/whatsapp/waba/dataset",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWHATSAPPDATASET}

    # Creates a new WhatsApp Flow. Flows enable businesses to create rich,
    # interactive forms and experiences that users can complete without
    # leaving WhatsApp. The Flow is created in DRAFT status. If `publish` is
    # set to `true` and a valid `flowJson` is provided, the Flow is
    # published immediately.
    rest_operation create_whats_app_flow, "CreateWhatsAppFlow", ::AWS::SocialMessaging::CreateWhatsAppFlowRequest, ::AWS::SocialMessaging::CreateWhatsAppFlowResponse, "POST", "/v1/whatsapp/flow/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWHATSAPPFLOW}

    # Creates a new WhatsApp message template from a custom definition.
    #
    # **Note:**
    #
    # Amazon Web Services End User Messaging Social does not store any
    # WhatsApp message template content.
    rest_operation create_whats_app_message_template, "CreateWhatsAppMessageTemplate", ::AWS::SocialMessaging::CreateWhatsAppMessageTemplateRequest, ::AWS::SocialMessaging::CreateWhatsAppMessageTemplateResponse, "POST", "/v1/whatsapp/template/put",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWHATSAPPMESSAGETEMPLATE}

    # Creates a new WhatsApp message template using a template from Meta's
    # template library.
    rest_operation create_whats_app_message_template_from_library, "CreateWhatsAppMessageTemplateFromLibrary", ::AWS::SocialMessaging::CreateWhatsAppMessageTemplateFromLibraryRequest, ::AWS::SocialMessaging::CreateWhatsAppMessageTemplateFromLibraryResponse, "POST", "/v1/whatsapp/template/create",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWHATSAPPMESSAGETEMPLATEFROMLIBRARY}

    # Uploads media for use in a WhatsApp message template.
    rest_operation create_whats_app_message_template_media, "CreateWhatsAppMessageTemplateMedia", ::AWS::SocialMessaging::CreateWhatsAppMessageTemplateMediaRequest, ::AWS::SocialMessaging::CreateWhatsAppMessageTemplateMediaResponse, "POST", "/v1/whatsapp/template/media",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWHATSAPPMESSAGETEMPLATEMEDIA}

    # Deletes a WhatsApp Flow permanently. Only Flows in DRAFT status can be
    # deleted. Published or deprecated Flows cannot be deleted.
    rest_operation delete_whats_app_flow, "DeleteWhatsAppFlow", ::AWS::SocialMessaging::DeleteWhatsAppFlowRequest, ::AWS::SocialMessaging::DeleteWhatsAppFlowResponse, "DELETE", "/v1/whatsapp/flow",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWHATSAPPFLOW}

    # Deletes a WhatsApp message template.
    rest_operation delete_whats_app_message_template, "DeleteWhatsAppMessageTemplate", ::AWS::SocialMessaging::DeleteWhatsAppMessageTemplateRequest, ::AWS::SocialMessaging::DeleteWhatsAppMessageTemplateResponse, "DELETE", "/v1/whatsapp/template",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWHATSAPPMESSAGETEMPLATE}

    # Deprecates a published WhatsApp Flow, marking it as no longer
    # recommended for use. The Flow must be in PUBLISHED status. This is an
    # irreversible operation.
    rest_operation deprecate_whats_app_flow, "DeprecateWhatsAppFlow", ::AWS::SocialMessaging::DeprecateWhatsAppFlowRequest, ::AWS::SocialMessaging::DeprecateWhatsAppFlowResponse, "POST", "/v1/whatsapp/flow/deprecate",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEPRECATEWHATSAPPFLOW}

    # Retrieves the metadata and status of a WhatsApp Flow, including
    # validation errors, preview information, and health status.
    rest_operation get_whats_app_flow, "GetWhatsAppFlow", ::AWS::SocialMessaging::GetWhatsAppFlowRequest, ::AWS::SocialMessaging::GetWhatsAppFlowResponse, "GET", "/v1/whatsapp/flow",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWHATSAPPFLOW}

    # Generates a web preview URL for testing a WhatsApp Flow before
    # publishing. Preview URLs expire in 30 days and can be shared with
    # stakeholders for review.
    rest_operation get_whats_app_flow_preview, "GetWhatsAppFlowPreview", ::AWS::SocialMessaging::GetWhatsAppFlowPreviewRequest, ::AWS::SocialMessaging::GetWhatsAppFlowPreviewResponse, "GET", "/v1/whatsapp/flow/preview",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWHATSAPPFLOWPREVIEW}

    # Retrieves a specific WhatsApp message template.
    rest_operation get_whats_app_message_template, "GetWhatsAppMessageTemplate", ::AWS::SocialMessaging::GetWhatsAppMessageTemplateRequest, ::AWS::SocialMessaging::GetWhatsAppMessageTemplateResponse, "GET", "/v1/whatsapp/template",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWHATSAPPMESSAGETEMPLATE}

    # Lists the assets (Flow JSON definition) of a WhatsApp Flow with
    # presigned download URLs. Download URLs are generated by Meta and
    # expire after a short period.
    rest_operation list_whats_app_flow_assets, "ListWhatsAppFlowAssets", ::AWS::SocialMessaging::ListWhatsAppFlowAssetsRequest, ::AWS::SocialMessaging::ListWhatsAppFlowAssetsResponse, "GET", "/v1/whatsapp/flow/assets",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWHATSAPPFLOWASSETS}

    # Lists all WhatsApp Flows for a WhatsApp Business Account. Returns
    # summary information including Flow ID, name, status, and categories.
    rest_operation list_whats_app_flows, "ListWhatsAppFlows", ::AWS::SocialMessaging::ListWhatsAppFlowsRequest, ::AWS::SocialMessaging::ListWhatsAppFlowsResponse, "GET", "/v1/whatsapp/flow/list",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWHATSAPPFLOWS}

    # Lists WhatsApp message templates for a specific WhatsApp Business
    # Account.
    rest_operation list_whats_app_message_templates, "ListWhatsAppMessageTemplates", ::AWS::SocialMessaging::ListWhatsAppMessageTemplatesRequest, ::AWS::SocialMessaging::ListWhatsAppMessageTemplatesResponse, "GET", "/v1/whatsapp/template/list",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWHATSAPPMESSAGETEMPLATES}

    # Lists templates available in Meta's template library for WhatsApp
    # messaging.
    rest_operation list_whats_app_template_library, "ListWhatsAppTemplateLibrary", ::AWS::SocialMessaging::ListWhatsAppTemplateLibraryRequest, ::AWS::SocialMessaging::ListWhatsAppTemplateLibraryResponse, "POST", "/v1/whatsapp/template/library",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWHATSAPPTEMPLATELIBRARY}

    # Publishes a WhatsApp Flow, making it available for use in template
    # messages. The Flow must be in DRAFT status with valid Flow JSON that
    # passes Meta's validation. This is an irreversible operation.
    rest_operation publish_whats_app_flow, "PublishWhatsAppFlow", ::AWS::SocialMessaging::PublishWhatsAppFlowRequest, ::AWS::SocialMessaging::PublishWhatsAppFlowResponse, "POST", "/v1/whatsapp/flow/publish",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUBLISHWHATSAPPFLOW}

    # Add an event destination to log event data from WhatsApp for a
    # WhatsApp Business Account (WABA). A WABA can only have one event
    # destination at a time. All resources associated with the WABA use the
    # same event destination.
    rest_operation put_whats_app_business_account_event_destinations, "PutWhatsAppBusinessAccountEventDestinations", ::AWS::SocialMessaging::PutWhatsAppBusinessAccountEventDestinationsRequest, ::AWS::SocialMessaging::PutWhatsAppBusinessAccountEventDestinationsResponse, "PUT", "/v1/whatsapp/waba/eventdestinations",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServiceException, InvalidParametersException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTWHATSAPPBUSINESSACCOUNTEVENTDESTINATIONS}

    # Sends a conversion event to Meta's Conversions API for the specified
    # WhatsApp Business Account dataset.
    rest_operation send_whats_app_conversion_event, "SendWhatsAppConversionEvent", ::AWS::SocialMessaging::SendWhatsAppConversionEventRequest, ::AWS::SocialMessaging::SendWhatsAppConversionEventResponse, "POST", "/v1/whatsapp/waba/dataset/events",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDWHATSAPPCONVERSIONEVENT}

    # Updates the metadata of a WhatsApp Flow, such as its name or
    # categories. This does not update the Flow JSON definition. Use
    # [UpdateWhatsAppFlowAssets](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_UpdateWhatsAppFlowAssets.html)
    # to update the Flow JSON.
    rest_operation update_whats_app_flow, "UpdateWhatsAppFlow", ::AWS::SocialMessaging::UpdateWhatsAppFlowRequest, ::AWS::SocialMessaging::UpdateWhatsAppFlowResponse, "POST", "/v1/whatsapp/flow/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWHATSAPPFLOW}

    # Updates the Flow JSON definition (assets) of a WhatsApp Flow. Updating
    # a published Flow's assets reverts it to DRAFT status, requiring
    # re-publishing.
    rest_operation update_whats_app_flow_assets, "UpdateWhatsAppFlowAssets", ::AWS::SocialMessaging::UpdateWhatsAppFlowAssetsRequest, ::AWS::SocialMessaging::UpdateWhatsAppFlowAssetsResponse, "POST", "/v1/whatsapp/flow/assets/update",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWHATSAPPFLOWASSETS}

    # Updates an existing WhatsApp message template.
    rest_operation update_whats_app_message_template, "UpdateWhatsAppMessageTemplate", ::AWS::SocialMessaging::UpdateWhatsAppMessageTemplateRequest, ::AWS::SocialMessaging::UpdateWhatsAppMessageTemplateResponse, "POST", "/v1/whatsapp/template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWHATSAPPMESSAGETEMPLATE}

    # Retrieve the WABA account id and phone number details of a WhatsApp
    # business account phone number.
    rest_operation get_linked_whats_app_business_account_phone_number, "GetLinkedWhatsAppBusinessAccountPhoneNumber", ::AWS::SocialMessaging::GetLinkedWhatsAppBusinessAccountPhoneNumberRequest, ::AWS::SocialMessaging::GetLinkedWhatsAppBusinessAccountPhoneNumberResponse, "GET", "/v1/whatsapp/waba/phone/details",
      errors: [DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLINKEDWHATSAPPBUSINESSACCOUNTPHONENUMBER}

    # Delete a media object from the WhatsApp service. If the object is
    # still in an Amazon S3 bucket you should delete it from there too.
    rest_operation delete_whats_app_message_media, "DeleteWhatsAppMessageMedia", ::AWS::SocialMessaging::DeleteWhatsAppMessageMediaRequest, ::AWS::SocialMessaging::DeleteWhatsAppMessageMediaResponse, "DELETE", "/v1/whatsapp/media",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWHATSAPPMESSAGEMEDIA}

    # Deletes the business username of a WhatsApp business phone number.
    # Other businesses can then claim the username.
    #
    # If your Amazon Web Services account hasn't accepted the WhatsApp
    # username agreement, this operation returns `AccessDeniedException`.
    # Accept the agreement, and then retry the request.
    rest_operation delete_whats_app_username, "DeleteWhatsAppUsername", ::AWS::SocialMessaging::DeleteWhatsAppUsernameRequest, ::AWS::SocialMessaging::DeleteWhatsAppUsernameResponse, "DELETE", "/v1/whatsapp/username",
      errors: [AccessDeniedException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWHATSAPPUSERNAME}

    # Retrieves the business public key for a phone number and its signature
    # status.
    rest_operation get_whats_app_business_public_key, "GetWhatsAppBusinessPublicKey", ::AWS::SocialMessaging::GetWhatsAppBusinessPublicKeyRequest, ::AWS::SocialMessaging::GetWhatsAppBusinessPublicKeyResponse, "GET", "/v1/whatsapp/business-public-key",
      errors: [AccessDeniedByMetaException, AccessDeniedException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWHATSAPPBUSINESSPUBLICKEY}

    # Retrieves the current calling permission for a WhatsApp end user,
    # along with the calling actions the business is allowed to take with
    # that user. Provide the destination phone number or the business-scoped
    # user ID to identify the end user.
    rest_operation get_whats_app_call_permission, "GetWhatsAppCallPermission", ::AWS::SocialMessaging::GetWhatsAppCallPermissionRequest, ::AWS::SocialMessaging::GetWhatsAppCallPermissionResponse, "POST", "/v1/whatsapp/call/permission/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWHATSAPPCALLPERMISSION}

    # Get a media file from the WhatsApp service. On successful completion
    # the media file is retrieved from Meta and stored in the specified
    # Amazon S3 bucket. Use either `destinationS3File` or
    # `destinationS3PresignedUrl` for the destination. If both are used then
    # an `InvalidParameterException` is returned.
    rest_operation get_whats_app_message_media, "GetWhatsAppMessageMedia", ::AWS::SocialMessaging::GetWhatsAppMessageMediaRequest, ::AWS::SocialMessaging::GetWhatsAppMessageMediaResponse, "POST", "/v1/whatsapp/media/get",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWHATSAPPMESSAGEMEDIA}

    # Lists the usernames that Meta has reserved for the business portfolio
    # of a WhatsApp business phone number. A reserved username is more
    # likely to be approved. To adopt one, call `UpdateWhatsAppUsername`. If
    # a Facebook Page or Instagram account already uses a suggested
    # username, you must link your phone number to that account first.
    #
    # If your Amazon Web Services account hasn't accepted the WhatsApp
    # username agreement, this operation returns `AccessDeniedException`.
    # Accept the agreement, and then retry the request.
    rest_operation list_whats_app_username_suggestions, "ListWhatsAppUsernameSuggestions", ::AWS::SocialMessaging::ListWhatsAppUsernameSuggestionsRequest, ::AWS::SocialMessaging::ListWhatsAppUsernameSuggestionsResponse, "GET", "/v1/whatsapp/username/suggestions",
      errors: [AccessDeniedException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWHATSAPPUSERNAMESUGGESTIONS}

    # Upload a media file to the WhatsApp service. Only the specified
    # `originationPhoneNumberId` has the permissions to send the media file
    # when using
    # [SendWhatsAppMessage](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_SendWhatsAppMessage.html).
    # You must use either `sourceS3File` or `sourceS3PresignedUrl` for the
    # source. If both or neither are specified then an
    # `InvalidParameterException` is returned.
    rest_operation post_whats_app_message_media, "PostWhatsAppMessageMedia", ::AWS::SocialMessaging::PostWhatsAppMessageMediaRequest, ::AWS::SocialMessaging::PostWhatsAppMessageMediaResponse, "POST", "/v1/whatsapp/media",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_POSTWHATSAPPMESSAGEMEDIA}

    # Sets the business public key used to encrypt the data exchanged with
    # the endpoint of a data exchange Flow.
    rest_operation put_whats_app_business_public_key, "PutWhatsAppBusinessPublicKey", ::AWS::SocialMessaging::PutWhatsAppBusinessPublicKeyRequest, ::AWS::SocialMessaging::PutWhatsAppBusinessPublicKeyResponse, "PUT", "/v1/whatsapp/business-public-key",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, AccessDeniedException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTWHATSAPPBUSINESSPUBLICKEY}

    # Sends a WhatsApp calling event, such as connecting or terminating a
    # call, for a business phone number. This operation passes the event
    # through to Meta. To use this operation, the origination phone number
    # must belong to a WhatsApp Business Account that is linked to your
    # Amazon Web Services account.
    rest_operation send_whats_app_call_event, "SendWhatsAppCallEvent", ::AWS::SocialMessaging::SendWhatsAppCallEventRequest, ::AWS::SocialMessaging::SendWhatsAppCallEventResponse, "POST", "/v1/whatsapp/call/event",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, ConflictException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDWHATSAPPCALLEVENT}

    # Send a WhatsApp message. For examples of sending a message using the
    # Amazon Web Services CLI, see [Sending
    # messages](https://docs.aws.amazon.com/social-messaging/latest/userguide/send-message.html)
    # in the *Amazon Web Services End User Messaging Social User Guide* .
    rest_operation send_whats_app_message, "SendWhatsAppMessage", ::AWS::SocialMessaging::SendWhatsAppMessageRequest, ::AWS::SocialMessaging::SendWhatsAppMessageResponse, "POST", "/v1/whatsapp/send",
      body: input.to_json, content_type: "application/json",
      errors: [DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDWHATSAPPMESSAGE}

    # Updates the calling settings for a linked WhatsApp business phone
    # number, such as whether calling is enabled and the hours during which
    # the business accepts calls.
    rest_operation update_linked_whats_app_business_account_phone_number, "UpdateLinkedWhatsAppBusinessAccountPhoneNumber", ::AWS::SocialMessaging::UpdateLinkedWhatsAppBusinessAccountPhoneNumberRequest, ::AWS::SocialMessaging::UpdateLinkedWhatsAppBusinessAccountPhoneNumberResponse, "PUT", "/v1/whatsapp/waba/phone",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedByMetaException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, AccessDeniedException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELINKEDWHATSAPPBUSINESSACCOUNTPHONENUMBER}

    # Adopts or changes the business username of a WhatsApp business phone
    # number. A phone number can have only one username, and usernames are
    # unique across WhatsApp.
    #
    # If your Amazon Web Services account hasn't accepted the WhatsApp
    # username agreement, this operation returns `AccessDeniedException`.
    # Accept the agreement, and then retry the request.
    rest_operation update_whats_app_username, "UpdateWhatsAppUsername", ::AWS::SocialMessaging::UpdateWhatsAppUsernameRequest, ::AWS::SocialMessaging::UpdateWhatsAppUsernameResponse, "POST", "/v1/whatsapp/username",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DependencyException, InternalServiceException, InvalidParametersException, ResourceNotFoundException, ThrottledRequestException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWHATSAPPUSERNAME}

    def list_linked_whats_app_business_accounts_pages(input : ListLinkedWhatsAppBusinessAccountsRequest) : ::Iterator(ListLinkedWhatsAppBusinessAccountsResponse)
      Paginators::ListLinkedWhatsAppBusinessAccounts.new(self, input)
    end

    define_kwargs_overload(:list_linked_whats_app_business_accounts_pages, ListLinkedWhatsAppBusinessAccountsRequest, ::Iterator(ListLinkedWhatsAppBusinessAccountsResponse))

    def list_linked_whats_app_business_accounts_each_item(input : ListLinkedWhatsAppBusinessAccountsRequest) : ::Iterator(LinkedWhatsAppBusinessAccountSummary)
      list_linked_whats_app_business_accounts_pages(input).flat_map do |page|
        page.linked_accounts || ::Array(LinkedWhatsAppBusinessAccountSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_linked_whats_app_business_accounts_each_item, ListLinkedWhatsAppBusinessAccountsRequest, ::Iterator(LinkedWhatsAppBusinessAccountSummary))

    def list_whats_app_flow_assets_pages(input : ListWhatsAppFlowAssetsRequest) : ::Iterator(ListWhatsAppFlowAssetsResponse)
      Paginators::ListWhatsAppFlowAssets.new(self, input)
    end

    define_kwargs_overload(:list_whats_app_flow_assets_pages, ListWhatsAppFlowAssetsRequest, ::Iterator(ListWhatsAppFlowAssetsResponse))

    def list_whats_app_flow_assets_each_item(input : ListWhatsAppFlowAssetsRequest) : ::Iterator(MetaFlowAsset)
      list_whats_app_flow_assets_pages(input).flat_map do |page|
        page.flow_assets || ::Array(MetaFlowAsset?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_whats_app_flow_assets_each_item, ListWhatsAppFlowAssetsRequest, ::Iterator(MetaFlowAsset))

    def list_whats_app_flows_pages(input : ListWhatsAppFlowsRequest) : ::Iterator(ListWhatsAppFlowsResponse)
      Paginators::ListWhatsAppFlows.new(self, input)
    end

    define_kwargs_overload(:list_whats_app_flows_pages, ListWhatsAppFlowsRequest, ::Iterator(ListWhatsAppFlowsResponse))

    def list_whats_app_flows_each_item(input : ListWhatsAppFlowsRequest) : ::Iterator(MetaFlowSummary)
      list_whats_app_flows_pages(input).flat_map do |page|
        page.flows || ::Array(MetaFlowSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_whats_app_flows_each_item, ListWhatsAppFlowsRequest, ::Iterator(MetaFlowSummary))

    def list_whats_app_message_templates_pages(input : ListWhatsAppMessageTemplatesRequest) : ::Iterator(ListWhatsAppMessageTemplatesResponse)
      Paginators::ListWhatsAppMessageTemplates.new(self, input)
    end

    define_kwargs_overload(:list_whats_app_message_templates_pages, ListWhatsAppMessageTemplatesRequest, ::Iterator(ListWhatsAppMessageTemplatesResponse))

    def list_whats_app_message_templates_each_item(input : ListWhatsAppMessageTemplatesRequest) : ::Iterator(TemplateSummary)
      list_whats_app_message_templates_pages(input).flat_map do |page|
        page.templates || ::Array(TemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_whats_app_message_templates_each_item, ListWhatsAppMessageTemplatesRequest, ::Iterator(TemplateSummary))

    def list_whats_app_template_library_pages(input : ListWhatsAppTemplateLibraryRequest) : ::Iterator(ListWhatsAppTemplateLibraryResponse)
      Paginators::ListWhatsAppTemplateLibrary.new(self, input)
    end

    define_kwargs_overload(:list_whats_app_template_library_pages, ListWhatsAppTemplateLibraryRequest, ::Iterator(ListWhatsAppTemplateLibraryResponse))

    def list_whats_app_template_library_each_item(input : ListWhatsAppTemplateLibraryRequest) : ::Iterator(MetaLibraryTemplateDefinition)
      list_whats_app_template_library_pages(input).flat_map do |page|
        page.meta_library_templates || ::Array(MetaLibraryTemplateDefinition?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_whats_app_template_library_each_item, ListWhatsAppTemplateLibraryRequest, ::Iterator(MetaLibraryTemplateDefinition))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :associate_whats_app_business_account, input: AssociateWhatsAppBusinessAccountRequest, output: AssociateWhatsAppBusinessAccountResponse, kind: :request},
      {name: :get_linked_whats_app_business_account, input: GetLinkedWhatsAppBusinessAccountRequest, output: GetLinkedWhatsAppBusinessAccountResponse, kind: :request},
      {name: :disassociate_whats_app_business_account, input: DisassociateWhatsAppBusinessAccountRequest, output: DisassociateWhatsAppBusinessAccountResponse, kind: :request},
      {name: :list_linked_whats_app_business_accounts, input: ListLinkedWhatsAppBusinessAccountsRequest, output: ListLinkedWhatsAppBusinessAccountsResponse, kind: :request},
      {name: :create_whats_app_dataset, input: CreateWhatsAppDatasetRequest, output: CreateWhatsAppDatasetResponse, kind: :request},
      {name: :create_whats_app_flow, input: CreateWhatsAppFlowRequest, output: CreateWhatsAppFlowResponse, kind: :request},
      {name: :create_whats_app_message_template, input: CreateWhatsAppMessageTemplateRequest, output: CreateWhatsAppMessageTemplateResponse, kind: :request},
      {name: :create_whats_app_message_template_from_library, input: CreateWhatsAppMessageTemplateFromLibraryRequest, output: CreateWhatsAppMessageTemplateFromLibraryResponse, kind: :request},
      {name: :create_whats_app_message_template_media, input: CreateWhatsAppMessageTemplateMediaRequest, output: CreateWhatsAppMessageTemplateMediaResponse, kind: :request},
      {name: :delete_whats_app_flow, input: DeleteWhatsAppFlowRequest, output: DeleteWhatsAppFlowResponse, kind: :request},
      {name: :delete_whats_app_message_template, input: DeleteWhatsAppMessageTemplateRequest, output: DeleteWhatsAppMessageTemplateResponse, kind: :request},
      {name: :deprecate_whats_app_flow, input: DeprecateWhatsAppFlowRequest, output: DeprecateWhatsAppFlowResponse, kind: :request},
      {name: :get_whats_app_flow, input: GetWhatsAppFlowRequest, output: GetWhatsAppFlowResponse, kind: :request},
      {name: :get_whats_app_flow_preview, input: GetWhatsAppFlowPreviewRequest, output: GetWhatsAppFlowPreviewResponse, kind: :request},
      {name: :get_whats_app_message_template, input: GetWhatsAppMessageTemplateRequest, output: GetWhatsAppMessageTemplateResponse, kind: :request},
      {name: :list_whats_app_flow_assets, input: ListWhatsAppFlowAssetsRequest, output: ListWhatsAppFlowAssetsResponse, kind: :request},
      {name: :list_whats_app_flows, input: ListWhatsAppFlowsRequest, output: ListWhatsAppFlowsResponse, kind: :request},
      {name: :list_whats_app_message_templates, input: ListWhatsAppMessageTemplatesRequest, output: ListWhatsAppMessageTemplatesResponse, kind: :request},
      {name: :list_whats_app_template_library, input: ListWhatsAppTemplateLibraryRequest, output: ListWhatsAppTemplateLibraryResponse, kind: :request},
      {name: :publish_whats_app_flow, input: PublishWhatsAppFlowRequest, output: PublishWhatsAppFlowResponse, kind: :request},
      {name: :put_whats_app_business_account_event_destinations, input: PutWhatsAppBusinessAccountEventDestinationsRequest, output: PutWhatsAppBusinessAccountEventDestinationsResponse, kind: :request},
      {name: :send_whats_app_conversion_event, input: SendWhatsAppConversionEventRequest, output: SendWhatsAppConversionEventResponse, kind: :request},
      {name: :update_whats_app_flow, input: UpdateWhatsAppFlowRequest, output: UpdateWhatsAppFlowResponse, kind: :request},
      {name: :update_whats_app_flow_assets, input: UpdateWhatsAppFlowAssetsRequest, output: UpdateWhatsAppFlowAssetsResponse, kind: :request},
      {name: :update_whats_app_message_template, input: UpdateWhatsAppMessageTemplateRequest, output: UpdateWhatsAppMessageTemplateResponse, kind: :request},
      {name: :get_linked_whats_app_business_account_phone_number, input: GetLinkedWhatsAppBusinessAccountPhoneNumberRequest, output: GetLinkedWhatsAppBusinessAccountPhoneNumberResponse, kind: :request},
      {name: :delete_whats_app_message_media, input: DeleteWhatsAppMessageMediaRequest, output: DeleteWhatsAppMessageMediaResponse, kind: :request},
      {name: :delete_whats_app_username, input: DeleteWhatsAppUsernameRequest, output: DeleteWhatsAppUsernameResponse, kind: :request},
      {name: :get_whats_app_business_public_key, input: GetWhatsAppBusinessPublicKeyRequest, output: GetWhatsAppBusinessPublicKeyResponse, kind: :request},
      {name: :get_whats_app_call_permission, input: GetWhatsAppCallPermissionRequest, output: GetWhatsAppCallPermissionResponse, kind: :request},
      {name: :get_whats_app_message_media, input: GetWhatsAppMessageMediaRequest, output: GetWhatsAppMessageMediaResponse, kind: :request},
      {name: :list_whats_app_username_suggestions, input: ListWhatsAppUsernameSuggestionsRequest, output: ListWhatsAppUsernameSuggestionsResponse, kind: :request},
      {name: :post_whats_app_message_media, input: PostWhatsAppMessageMediaRequest, output: PostWhatsAppMessageMediaResponse, kind: :request},
      {name: :put_whats_app_business_public_key, input: PutWhatsAppBusinessPublicKeyRequest, output: PutWhatsAppBusinessPublicKeyResponse, kind: :request},
      {name: :send_whats_app_call_event, input: SendWhatsAppCallEventRequest, output: SendWhatsAppCallEventResponse, kind: :request},
      {name: :send_whats_app_message, input: SendWhatsAppMessageRequest, output: SendWhatsAppMessageResponse, kind: :request},
      {name: :update_linked_whats_app_business_account_phone_number, input: UpdateLinkedWhatsAppBusinessAccountPhoneNumberRequest, output: UpdateLinkedWhatsAppBusinessAccountPhoneNumberResponse, kind: :request},
      {name: :update_whats_app_username, input: UpdateWhatsAppUsernameRequest, output: UpdateWhatsAppUsernameResponse, kind: :request},
    }
  end
end
