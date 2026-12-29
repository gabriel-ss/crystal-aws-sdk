require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Notifications
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("notifications", config, sdk_id: "Notifications")
    end

    private RETRYABLE_ERRORS_LISTMANAGEDNOTIFICATIONCHANNELASSOCIATIONS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMANAGEDNOTIFICATIONCHANNELASSOCIATIONS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMEMBERACCOUNTS                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMEMBERACCOUNTS                               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMANAGEDNOTIFICATIONCHANNELASSOCIATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMANAGEDNOTIFICATIONCHANNELASSOCIATION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATECHANNEL                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATECHANNEL                              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATECHANNEL                                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATECHANNEL                                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCHANNELS                                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCHANNELS                                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEEVENTRULE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEEVENTRULE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETEVENTRULE                                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETEVENTRULE                                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEEVENTRULE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEEVENTRULE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEEVENTRULE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEEVENTRULE                                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEVENTRULES                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEVENTRULES                                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEMANAGEDNOTIFICATIONACCOUNTCONTACT     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEMANAGEDNOTIFICATIONACCOUNTCONTACT    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEMANAGEDNOTIFICATIONACCOUNTCONTACT        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEMANAGEDNOTIFICATIONACCOUNTCONTACT       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEMANAGEDNOTIFICATIONADDITIONALCHANNEL  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEMANAGEDNOTIFICATIONADDITIONALCHANNEL = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEMANAGEDNOTIFICATIONADDITIONALCHANNEL     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEMANAGEDNOTIFICATIONADDITIONALCHANNEL    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMANAGEDNOTIFICATIONCHILDEVENT                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMANAGEDNOTIFICATIONCHILDEVENT                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMANAGEDNOTIFICATIONCHILDEVENTS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMANAGEDNOTIFICATIONCHILDEVENTS               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMANAGEDNOTIFICATIONCONFIGURATION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMANAGEDNOTIFICATIONCONFIGURATION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMANAGEDNOTIFICATIONCONFIGURATIONS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMANAGEDNOTIFICATIONCONFIGURATIONS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMANAGEDNOTIFICATIONEVENT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMANAGEDNOTIFICATIONEVENT                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMANAGEDNOTIFICATIONEVENTS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMANAGEDNOTIFICATIONEVENTS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATENOTIFICATIONCONFIGURATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATENOTIFICATIONCONFIGURATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETNOTIFICATIONCONFIGURATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETNOTIFICATIONCONFIGURATION                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETENOTIFICATIONCONFIGURATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETENOTIFICATIONCONFIGURATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATENOTIFICATIONCONFIGURATION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATENOTIFICATIONCONFIGURATION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNOTIFICATIONCONFIGURATIONS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTNOTIFICATIONCONFIGURATIONS                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETNOTIFICATIONEVENT                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETNOTIFICATIONEVENT                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNOTIFICATIONEVENTS                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTNOTIFICATIONEVENTS                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DEREGISTERNOTIFICATIONHUB                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DEREGISTERNOTIFICATIONHUB                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REGISTERNOTIFICATIONHUB                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REGISTERNOTIFICATIONHUB                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTNOTIFICATIONHUBS                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTNOTIFICATIONHUBS                             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETNOTIFICATIONSACCESSFORORGANIZATION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETNOTIFICATIONSACCESSFORORGANIZATION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISABLENOTIFICATIONSACCESSFORORGANIZATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISABLENOTIFICATIONSACCESSFORORGANIZATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ENABLENOTIFICATIONSACCESSFORORGANIZATION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ENABLENOTIFICATIONSACCESSFORORGANIZATION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEORGANIZATIONALUNIT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISASSOCIATEORGANIZATIONALUNIT                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEORGANIZATIONALUNIT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ASSOCIATEORGANIZATIONALUNIT                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTORGANIZATIONALUNITS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTORGANIZATIONALUNITS                          = ::Set(::String){"ThrottlingException"}
    # Returns a list of Account contacts and Channels associated with a
    # `ManagedNotificationConfiguration`, in paginated format.
    rest_operation list_managed_notification_channel_associations, "ListManagedNotificationChannelAssociations", ::AWS::Notifications::ListManagedNotificationChannelAssociationsRequest, ::AWS::Notifications::ListManagedNotificationChannelAssociationsResponse, "GET", "/channels/list-managed-notification-channel-associations",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMANAGEDNOTIFICATIONCHANNELASSOCIATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTMANAGEDNOTIFICATIONCHANNELASSOCIATIONS}

    # Returns a list of member accounts associated with a notification
    # configuration.
    rest_operation list_member_accounts, "ListMemberAccounts", ::AWS::Notifications::ListMemberAccountsRequest, ::AWS::Notifications::ListMemberAccountsResponse, "GET", "/list-member-accounts",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMEMBERACCOUNTS, throttling_error_codes: THROTTLING_ERRORS_LISTMEMBERACCOUNTS}

    # Returns a list of tags for a specified Amazon Resource Name (ARN).
    #
    # For more information, see [Tagging your Amazon Web Services
    # resources](https://docs.aws.amazon.com/tag-editor/latest/userguide/tagging.html)
    # in the *Tagging Amazon Web Services Resources User Guide*.
    #
    # **Note:**
    #
    # This is only supported for `NotificationConfigurations`.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Notifications::ListTagsForResourceRequest, ::AWS::Notifications::ListTagsForResourceResponse, "GET", "/tags/{arn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Tags the resource with a tag key and value.
    #
    # For more information, see [Tagging your Amazon Web Services
    # resources](https://docs.aws.amazon.com/tag-editor/latest/userguide/tagging.html)
    # in the *Tagging Amazon Web Services Resources User Guide*.
    #
    # **Note:**
    #
    # This is only supported for `NotificationConfigurations`.
    rest_operation tag_resource, "TagResource", ::AWS::Notifications::TagResourceRequest, ::AWS::Notifications::TagResourceResponse, "POST", "/tags/{arn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Untags a resource with a specified Amazon Resource Name (ARN).
    #
    # For more information, see [Tagging your Amazon Web Services
    # resources](https://docs.aws.amazon.com/tag-editor/latest/userguide/tagging.html)
    # in the *Tagging Amazon Web Services Resources User Guide*.
    rest_operation untag_resource, "UntagResource", ::AWS::Notifications::UntagResourceRequest, ::AWS::Notifications::UntagResourceResponse, "DELETE", "/tags/{arn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates the `isSensitiveEventsSubscribed` property of a particular
    # ManagedNotification channel association.
    rest_operation update_managed_notification_channel_association, "UpdateManagedNotificationChannelAssociation", ::AWS::Notifications::UpdateManagedNotificationChannelAssociationRequest, ::AWS::Notifications::UpdateManagedNotificationChannelAssociationResponse, "PUT", "/channels/update-managed-notification-channel-association",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMANAGEDNOTIFICATIONCHANNELASSOCIATION, throttling_error_codes: THROTTLING_ERRORS_UPDATEMANAGEDNOTIFICATIONCHANNELASSOCIATION}

    # Disassociates a Channel from a specified `NotificationConfiguration`.
    # Supported Channels include Amazon Q Developer in chat applications,
    # the Console Mobile Application, and emails (notifications-contacts).
    rest_operation disassociate_channel, "DisassociateChannel", ::AWS::Notifications::DisassociateChannelRequest, ::AWS::Notifications::DisassociateChannelResponse, "POST", "/channels/disassociate/{arn}", path_shape: "DisassociateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATECHANNEL, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATECHANNEL}

    # Associates a delivery
    # [Channel](https://docs.aws.amazon.com/notifications/latest/userguide/managing-delivery-channels.html)
    # with a particular `NotificationConfiguration`. Supported Channels
    # include Amazon Q Developer in chat applications, the Console Mobile
    # Application, and emails (notifications-contacts).
    rest_operation associate_channel, "AssociateChannel", ::AWS::Notifications::AssociateChannelRequest, ::AWS::Notifications::AssociateChannelResponse, "POST", "/channels/associate/{arn}", path_shape: "AssociateChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATECHANNEL, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATECHANNEL}

    # Returns a list of Channels for a `NotificationConfiguration`.
    rest_operation list_channels, "ListChannels", ::AWS::Notifications::ListChannelsRequest, ::AWS::Notifications::ListChannelsResponse, "GET", "/channels",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCHANNELS, throttling_error_codes: THROTTLING_ERRORS_LISTCHANNELS}

    # Creates an
    # [`EventRule`](https://docs.aws.amazon.com/notifications/latest/userguide/glossary.html)
    # that is associated with a specified `NotificationConfiguration`.
    rest_operation create_event_rule, "CreateEventRule", ::AWS::Notifications::CreateEventRuleRequest, ::AWS::Notifications::CreateEventRuleResponse, "POST", "/event-rules",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEEVENTRULE, throttling_error_codes: THROTTLING_ERRORS_CREATEEVENTRULE}

    # Returns a specified `EventRule`.
    rest_operation get_event_rule, "GetEventRule", ::AWS::Notifications::GetEventRuleRequest, ::AWS::Notifications::GetEventRuleResponse, "GET", "/event-rules/{arn}", path_shape: "GetEventRuleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETEVENTRULE, throttling_error_codes: THROTTLING_ERRORS_GETEVENTRULE}

    # Deletes an `EventRule`.
    rest_operation delete_event_rule, "DeleteEventRule", ::AWS::Notifications::DeleteEventRuleRequest, ::AWS::Notifications::DeleteEventRuleResponse, "DELETE", "/event-rules/{arn}", path_shape: "DeleteEventRuleRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEVENTRULE, throttling_error_codes: THROTTLING_ERRORS_DELETEEVENTRULE}

    # Updates an existing `EventRule`.
    rest_operation update_event_rule, "UpdateEventRule", ::AWS::Notifications::UpdateEventRuleRequest, ::AWS::Notifications::UpdateEventRuleResponse, "PUT", "/event-rules/{arn}", path_shape: "UpdateEventRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEEVENTRULE, throttling_error_codes: THROTTLING_ERRORS_UPDATEEVENTRULE}

    # Returns a list of `EventRules` according to specified filters, in
    # reverse chronological order (newest first).
    rest_operation list_event_rules, "ListEventRules", ::AWS::Notifications::ListEventRulesRequest, ::AWS::Notifications::ListEventRulesResponse, "GET", "/event-rules",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTEVENTRULES, throttling_error_codes: THROTTLING_ERRORS_LISTEVENTRULES}

    # Disassociates an Account Contact with a particular
    # `ManagedNotificationConfiguration`.
    rest_operation disassociate_managed_notification_account_contact, "DisassociateManagedNotificationAccountContact", ::AWS::Notifications::DisassociateManagedNotificationAccountContactRequest, ::AWS::Notifications::DisassociateManagedNotificationAccountContactResponse, "PUT", "/contacts/disassociate-managed-notification/{contactIdentifier}", path_shape: "DisassociateManagedNotificationAccountContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEMANAGEDNOTIFICATIONACCOUNTCONTACT, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEMANAGEDNOTIFICATIONACCOUNTCONTACT}

    # Associates an Account Contact with a particular
    # `ManagedNotificationConfiguration`.
    rest_operation associate_managed_notification_account_contact, "AssociateManagedNotificationAccountContact", ::AWS::Notifications::AssociateManagedNotificationAccountContactRequest, ::AWS::Notifications::AssociateManagedNotificationAccountContactResponse, "PUT", "/contacts/associate-managed-notification/{contactIdentifier}", path_shape: "AssociateManagedNotificationAccountContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEMANAGEDNOTIFICATIONACCOUNTCONTACT, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEMANAGEDNOTIFICATIONACCOUNTCONTACT}

    # Disassociates an additional Channel from a particular
    # `ManagedNotificationConfiguration`.
    #
    # Supported Channels include Amazon Q Developer in chat applications,
    # the Console Mobile Application, and emails (notifications-contacts).
    rest_operation disassociate_managed_notification_additional_channel, "DisassociateManagedNotificationAdditionalChannel", ::AWS::Notifications::DisassociateManagedNotificationAdditionalChannelRequest, ::AWS::Notifications::DisassociateManagedNotificationAdditionalChannelResponse, "PUT", "/channels/disassociate-managed-notification/{channelArn}", path_shape: "DisassociateManagedNotificationAdditionalChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEMANAGEDNOTIFICATIONADDITIONALCHANNEL, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEMANAGEDNOTIFICATIONADDITIONALCHANNEL}

    # Associates an additional Channel with a particular
    # `ManagedNotificationConfiguration`.
    #
    # Supported Channels include Amazon Q Developer in chat applications,
    # the Console Mobile Application, and emails (notifications-contacts).
    rest_operation associate_managed_notification_additional_channel, "AssociateManagedNotificationAdditionalChannel", ::AWS::Notifications::AssociateManagedNotificationAdditionalChannelRequest, ::AWS::Notifications::AssociateManagedNotificationAdditionalChannelResponse, "PUT", "/channels/associate-managed-notification/{channelArn}", path_shape: "AssociateManagedNotificationAdditionalChannelRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEMANAGEDNOTIFICATIONADDITIONALCHANNEL, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEMANAGEDNOTIFICATIONADDITIONALCHANNEL}

    # Returns the child event of a specific given
    # `ManagedNotificationEvent`.
    rest_operation get_managed_notification_child_event, "GetManagedNotificationChildEvent", ::AWS::Notifications::GetManagedNotificationChildEventRequest, ::AWS::Notifications::GetManagedNotificationChildEventResponse, "GET", "/managed-notification-child-events/{arn}", path_shape: "GetManagedNotificationChildEventRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMANAGEDNOTIFICATIONCHILDEVENT, throttling_error_codes: THROTTLING_ERRORS_GETMANAGEDNOTIFICATIONCHILDEVENT}

    # Returns a list of `ManagedNotificationChildEvents` for a specified
    # aggregate `ManagedNotificationEvent`, ordered by creation time in
    # reverse chronological order (newest first).
    rest_operation list_managed_notification_child_events, "ListManagedNotificationChildEvents", ::AWS::Notifications::ListManagedNotificationChildEventsRequest, ::AWS::Notifications::ListManagedNotificationChildEventsResponse, "GET", "/list-managed-notification-child-events/{aggregateManagedNotificationEventArn}", path_shape: "ListManagedNotificationChildEventsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMANAGEDNOTIFICATIONCHILDEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTMANAGEDNOTIFICATIONCHILDEVENTS}

    # Returns a specified `ManagedNotificationConfiguration`.
    rest_operation get_managed_notification_configuration, "GetManagedNotificationConfiguration", ::AWS::Notifications::GetManagedNotificationConfigurationRequest, ::AWS::Notifications::GetManagedNotificationConfigurationResponse, "GET", "/managed-notification-configurations/{arn}", path_shape: "GetManagedNotificationConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMANAGEDNOTIFICATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETMANAGEDNOTIFICATIONCONFIGURATION}

    # Returns a list of Managed Notification Configurations according to
    # specified filters, ordered by creation time in reverse chronological
    # order (newest first).
    rest_operation list_managed_notification_configurations, "ListManagedNotificationConfigurations", ::AWS::Notifications::ListManagedNotificationConfigurationsRequest, ::AWS::Notifications::ListManagedNotificationConfigurationsResponse, "GET", "/managed-notification-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMANAGEDNOTIFICATIONCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTMANAGEDNOTIFICATIONCONFIGURATIONS}

    # Returns a specified `ManagedNotificationEvent`.
    rest_operation get_managed_notification_event, "GetManagedNotificationEvent", ::AWS::Notifications::GetManagedNotificationEventRequest, ::AWS::Notifications::GetManagedNotificationEventResponse, "GET", "/managed-notification-events/{arn}", path_shape: "GetManagedNotificationEventRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETMANAGEDNOTIFICATIONEVENT, throttling_error_codes: THROTTLING_ERRORS_GETMANAGEDNOTIFICATIONEVENT}

    # Returns a list of Managed Notification Events according to specified
    # filters, ordered by creation time in reverse chronological order
    # (newest first).
    rest_operation list_managed_notification_events, "ListManagedNotificationEvents", ::AWS::Notifications::ListManagedNotificationEventsRequest, ::AWS::Notifications::ListManagedNotificationEventsResponse, "GET", "/managed-notification-events",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMANAGEDNOTIFICATIONEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTMANAGEDNOTIFICATIONEVENTS}

    # Creates a new `NotificationConfiguration`.
    rest_operation create_notification_configuration, "CreateNotificationConfiguration", ::AWS::Notifications::CreateNotificationConfigurationRequest, ::AWS::Notifications::CreateNotificationConfigurationResponse, "POST", "/notification-configurations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATENOTIFICATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_CREATENOTIFICATIONCONFIGURATION}

    # Returns a specified `NotificationConfiguration`.
    rest_operation get_notification_configuration, "GetNotificationConfiguration", ::AWS::Notifications::GetNotificationConfigurationRequest, ::AWS::Notifications::GetNotificationConfigurationResponse, "GET", "/notification-configurations/{arn}", path_shape: "GetNotificationConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETNOTIFICATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_GETNOTIFICATIONCONFIGURATION}

    # Deletes a `NotificationConfiguration`.
    rest_operation delete_notification_configuration, "DeleteNotificationConfiguration", ::AWS::Notifications::DeleteNotificationConfigurationRequest, ::AWS::Notifications::DeleteNotificationConfigurationResponse, "DELETE", "/notification-configurations/{arn}", path_shape: "DeleteNotificationConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETENOTIFICATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_DELETENOTIFICATIONCONFIGURATION}

    # Updates a `NotificationConfiguration`.
    rest_operation update_notification_configuration, "UpdateNotificationConfiguration", ::AWS::Notifications::UpdateNotificationConfigurationRequest, ::AWS::Notifications::UpdateNotificationConfigurationResponse, "PUT", "/notification-configurations/{arn}", path_shape: "UpdateNotificationConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATENOTIFICATIONCONFIGURATION, throttling_error_codes: THROTTLING_ERRORS_UPDATENOTIFICATIONCONFIGURATION}

    # Returns a list of abbreviated `NotificationConfigurations` according
    # to specified filters, in reverse chronological order (newest first).
    rest_operation list_notification_configurations, "ListNotificationConfigurations", ::AWS::Notifications::ListNotificationConfigurationsRequest, ::AWS::Notifications::ListNotificationConfigurationsResponse, "GET", "/notification-configurations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTNOTIFICATIONCONFIGURATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTNOTIFICATIONCONFIGURATIONS}

    # Returns a specified `NotificationEvent`.
    #
    # **Important:**
    #
    # User Notifications stores notifications in the individual Regions you
    # register as notification hubs and the Region of the source event rule.
    # `GetNotificationEvent` only returns notifications stored in the same
    # Region in which the action is called. User Notifications doesn't
    # backfill notifications to new Regions selected as notification hubs.
    # For this reason, we recommend that you make calls in your oldest
    # registered notification hub. For more information, see [Notification
    # hubs](https://docs.aws.amazon.com/notifications/latest/userguide/notification-hubs.html)
    # in the *Amazon Web Services User Notifications User Guide*.
    rest_operation get_notification_event, "GetNotificationEvent", ::AWS::Notifications::GetNotificationEventRequest, ::AWS::Notifications::GetNotificationEventResponse, "GET", "/notification-events/{arn}", path_shape: "GetNotificationEventRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETNOTIFICATIONEVENT, throttling_error_codes: THROTTLING_ERRORS_GETNOTIFICATIONEVENT}

    # Returns a list of `NotificationEvents` according to specified filters,
    # in reverse chronological order (newest first).
    #
    # **Important:**
    #
    # User Notifications stores notifications in the individual Regions you
    # register as notification hubs and the Region of the source event rule.
    # ListNotificationEvents only returns notifications stored in the same
    # Region in which the action is called. User Notifications doesn't
    # backfill notifications to new Regions selected as notification hubs.
    # For this reason, we recommend that you make calls in your oldest
    # registered notification hub. For more information, see [Notification
    # hubs](https://docs.aws.amazon.com/notifications/latest/userguide/notification-hubs.html)
    # in the *Amazon Web Services User Notifications User Guide*.
    rest_operation list_notification_events, "ListNotificationEvents", ::AWS::Notifications::ListNotificationEventsRequest, ::AWS::Notifications::ListNotificationEventsResponse, "GET", "/notification-events",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTNOTIFICATIONEVENTS, throttling_error_codes: THROTTLING_ERRORS_LISTNOTIFICATIONEVENTS}

    # Deregisters a `NotificationHub` in the specified Region.
    #
    # **Note:**
    #
    # You can't deregister the last `NotificationHub` in the account.
    # `NotificationEvents` stored in the deregistered `NotificationHub` are
    # no longer visible. Recreating a new `NotificationHub` in the same
    # Region restores access to those `NotificationEvents`.
    rest_operation deregister_notification_hub, "DeregisterNotificationHub", ::AWS::Notifications::DeregisterNotificationHubRequest, ::AWS::Notifications::DeregisterNotificationHubResponse, "DELETE", "/notification-hubs/{notificationHubRegion}", path_shape: "DeregisterNotificationHubRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DEREGISTERNOTIFICATIONHUB, throttling_error_codes: THROTTLING_ERRORS_DEREGISTERNOTIFICATIONHUB}

    # Registers a `NotificationHub` in the specified Region.
    #
    # There is a maximum of one `NotificationHub` per Region. You can have a
    # maximum of 3 `NotificationHub` resources at a time.
    rest_operation register_notification_hub, "RegisterNotificationHub", ::AWS::Notifications::RegisterNotificationHubRequest, ::AWS::Notifications::RegisterNotificationHubResponse, "POST", "/notification-hubs",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REGISTERNOTIFICATIONHUB, throttling_error_codes: THROTTLING_ERRORS_REGISTERNOTIFICATIONHUB}

    # Returns a list of `NotificationHubs`.
    rest_operation list_notification_hubs, "ListNotificationHubs", ::AWS::Notifications::ListNotificationHubsRequest, ::AWS::Notifications::ListNotificationHubsResponse, "GET", "/notification-hubs",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTNOTIFICATIONHUBS, throttling_error_codes: THROTTLING_ERRORS_LISTNOTIFICATIONHUBS}

    # Returns the AccessStatus of Service Trust Enablement for User
    # Notifications and Amazon Web Services Organizations.
    rest_operation get_notifications_access_for_organization, "GetNotificationsAccessForOrganization", ::AWS::Notifications::GetNotificationsAccessForOrganizationRequest, ::AWS::Notifications::GetNotificationsAccessForOrganizationResponse, "GET", "/organization/access",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETNOTIFICATIONSACCESSFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_GETNOTIFICATIONSACCESSFORORGANIZATION}

    # Disables service trust between User Notifications and Amazon Web
    # Services Organizations.
    rest_operation disable_notifications_access_for_organization, "DisableNotificationsAccessForOrganization", ::AWS::Notifications::DisableNotificationsAccessForOrganizationRequest, ::AWS::Notifications::DisableNotificationsAccessForOrganizationResponse, "DELETE", "/organization/access",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLENOTIFICATIONSACCESSFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_DISABLENOTIFICATIONSACCESSFORORGANIZATION}

    # Enables service trust between User Notifications and Amazon Web
    # Services Organizations.
    rest_operation enable_notifications_access_for_organization, "EnableNotificationsAccessForOrganization", ::AWS::Notifications::EnableNotificationsAccessForOrganizationRequest, ::AWS::Notifications::EnableNotificationsAccessForOrganizationResponse, "POST", "/organization/access",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLENOTIFICATIONSACCESSFORORGANIZATION, throttling_error_codes: THROTTLING_ERRORS_ENABLENOTIFICATIONSACCESSFORORGANIZATION}

    # Removes the association between an organizational unit and a
    # notification configuration.
    rest_operation disassociate_organizational_unit, "DisassociateOrganizationalUnit", ::AWS::Notifications::DisassociateOrganizationalUnitRequest, ::AWS::Notifications::DisassociateOrganizationalUnitResponse, "POST", "/organizational-units/disassociate/{organizationalUnitId}", path_shape: "DisassociateOrganizationalUnitRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEORGANIZATIONALUNIT, throttling_error_codes: THROTTLING_ERRORS_DISASSOCIATEORGANIZATIONALUNIT}

    # Associates an organizational unit with a notification configuration.
    rest_operation associate_organizational_unit, "AssociateOrganizationalUnit", ::AWS::Notifications::AssociateOrganizationalUnitRequest, ::AWS::Notifications::AssociateOrganizationalUnitResponse, "POST", "/organizational-units/associate/{organizationalUnitId}", path_shape: "AssociateOrganizationalUnitRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEORGANIZATIONALUNIT, throttling_error_codes: THROTTLING_ERRORS_ASSOCIATEORGANIZATIONALUNIT}

    # Returns a list of organizational units associated with a notification
    # configuration.
    rest_operation list_organizational_units, "ListOrganizationalUnits", ::AWS::Notifications::ListOrganizationalUnitsRequest, ::AWS::Notifications::ListOrganizationalUnitsResponse, "GET", "/organizational-units",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTORGANIZATIONALUNITS, throttling_error_codes: THROTTLING_ERRORS_LISTORGANIZATIONALUNITS}

    def list_managed_notification_channel_associations_pages(input : ListManagedNotificationChannelAssociationsRequest) : ::Iterator(ListManagedNotificationChannelAssociationsResponse)
      Paginators::ListManagedNotificationChannelAssociations.new(self, input)
    end

    define_kwargs_overload(:list_managed_notification_channel_associations_pages, ListManagedNotificationChannelAssociationsRequest, ::Iterator(ListManagedNotificationChannelAssociationsResponse))

    def list_managed_notification_channel_associations_each_item(input : ListManagedNotificationChannelAssociationsRequest) : ::Iterator(ManagedNotificationChannelAssociationSummary)
      list_managed_notification_channel_associations_pages(input).flat_map do |page|
        page.channel_associations || ::Array(ManagedNotificationChannelAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_notification_channel_associations_each_item, ListManagedNotificationChannelAssociationsRequest, ::Iterator(ManagedNotificationChannelAssociationSummary))

    def list_member_accounts_pages(input : ListMemberAccountsRequest) : ::Iterator(ListMemberAccountsResponse)
      Paginators::ListMemberAccounts.new(self, input)
    end

    define_kwargs_overload(:list_member_accounts_pages, ListMemberAccountsRequest, ::Iterator(ListMemberAccountsResponse))

    def list_member_accounts_each_item(input : ListMemberAccountsRequest) : ::Iterator(MemberAccount)
      list_member_accounts_pages(input).flat_map do |page|
        page.member_accounts || ::Array(MemberAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_member_accounts_each_item, ListMemberAccountsRequest, ::Iterator(MemberAccount))

    def list_channels_pages(input : ListChannelsRequest) : ::Iterator(ListChannelsResponse)
      Paginators::ListChannels.new(self, input)
    end

    define_kwargs_overload(:list_channels_pages, ListChannelsRequest, ::Iterator(ListChannelsResponse))

    def list_channels_each_item(input : ListChannelsRequest) : ::Iterator(::String)
      list_channels_pages(input).flat_map do |page|
        page.channels || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_channels_each_item, ListChannelsRequest, ::Iterator(::String))

    def list_event_rules_pages(input : ListEventRulesRequest) : ::Iterator(ListEventRulesResponse)
      Paginators::ListEventRules.new(self, input)
    end

    define_kwargs_overload(:list_event_rules_pages, ListEventRulesRequest, ::Iterator(ListEventRulesResponse))

    def list_event_rules_each_item(input : ListEventRulesRequest) : ::Iterator(EventRuleStructure)
      list_event_rules_pages(input).flat_map do |page|
        page.event_rules || ::Array(EventRuleStructure?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_rules_each_item, ListEventRulesRequest, ::Iterator(EventRuleStructure))

    def list_managed_notification_child_events_pages(input : ListManagedNotificationChildEventsRequest) : ::Iterator(ListManagedNotificationChildEventsResponse)
      Paginators::ListManagedNotificationChildEvents.new(self, input)
    end

    define_kwargs_overload(:list_managed_notification_child_events_pages, ListManagedNotificationChildEventsRequest, ::Iterator(ListManagedNotificationChildEventsResponse))

    def list_managed_notification_child_events_each_item(input : ListManagedNotificationChildEventsRequest) : ::Iterator(ManagedNotificationChildEventOverview)
      list_managed_notification_child_events_pages(input).flat_map do |page|
        page.managed_notification_child_events || ::Array(ManagedNotificationChildEventOverview?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_notification_child_events_each_item, ListManagedNotificationChildEventsRequest, ::Iterator(ManagedNotificationChildEventOverview))

    def list_managed_notification_configurations_pages(input : ListManagedNotificationConfigurationsRequest) : ::Iterator(ListManagedNotificationConfigurationsResponse)
      Paginators::ListManagedNotificationConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_managed_notification_configurations_pages, ListManagedNotificationConfigurationsRequest, ::Iterator(ListManagedNotificationConfigurationsResponse))

    def list_managed_notification_configurations_each_item(input : ListManagedNotificationConfigurationsRequest) : ::Iterator(ManagedNotificationConfigurationStructure)
      list_managed_notification_configurations_pages(input).flat_map do |page|
        page.managed_notification_configurations || ::Array(ManagedNotificationConfigurationStructure?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_notification_configurations_each_item, ListManagedNotificationConfigurationsRequest, ::Iterator(ManagedNotificationConfigurationStructure))

    def list_managed_notification_events_pages(input : ListManagedNotificationEventsRequest) : ::Iterator(ListManagedNotificationEventsResponse)
      Paginators::ListManagedNotificationEvents.new(self, input)
    end

    define_kwargs_overload(:list_managed_notification_events_pages, ListManagedNotificationEventsRequest, ::Iterator(ListManagedNotificationEventsResponse))

    def list_managed_notification_events_each_item(input : ListManagedNotificationEventsRequest) : ::Iterator(ManagedNotificationEventOverview)
      list_managed_notification_events_pages(input).flat_map do |page|
        page.managed_notification_events || ::Array(ManagedNotificationEventOverview?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_notification_events_each_item, ListManagedNotificationEventsRequest, ::Iterator(ManagedNotificationEventOverview))

    def list_notification_configurations_pages(input : ListNotificationConfigurationsRequest) : ::Iterator(ListNotificationConfigurationsResponse)
      Paginators::ListNotificationConfigurations.new(self, input)
    end

    define_kwargs_overload(:list_notification_configurations_pages, ListNotificationConfigurationsRequest, ::Iterator(ListNotificationConfigurationsResponse))

    def list_notification_configurations_each_item(input : ListNotificationConfigurationsRequest) : ::Iterator(NotificationConfigurationStructure)
      list_notification_configurations_pages(input).flat_map do |page|
        page.notification_configurations || ::Array(NotificationConfigurationStructure?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notification_configurations_each_item, ListNotificationConfigurationsRequest, ::Iterator(NotificationConfigurationStructure))

    def list_notification_events_pages(input : ListNotificationEventsRequest) : ::Iterator(ListNotificationEventsResponse)
      Paginators::ListNotificationEvents.new(self, input)
    end

    define_kwargs_overload(:list_notification_events_pages, ListNotificationEventsRequest, ::Iterator(ListNotificationEventsResponse))

    def list_notification_events_each_item(input : ListNotificationEventsRequest) : ::Iterator(NotificationEventOverview)
      list_notification_events_pages(input).flat_map do |page|
        page.notification_events || ::Array(NotificationEventOverview?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notification_events_each_item, ListNotificationEventsRequest, ::Iterator(NotificationEventOverview))

    def list_notification_hubs_pages(input : ListNotificationHubsRequest) : ::Iterator(ListNotificationHubsResponse)
      Paginators::ListNotificationHubs.new(self, input)
    end

    define_kwargs_overload(:list_notification_hubs_pages, ListNotificationHubsRequest, ::Iterator(ListNotificationHubsResponse))

    def list_notification_hubs_each_item(input : ListNotificationHubsRequest) : ::Iterator(NotificationHubOverview)
      list_notification_hubs_pages(input).flat_map do |page|
        page.notification_hubs || ::Array(NotificationHubOverview?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notification_hubs_each_item, ListNotificationHubsRequest, ::Iterator(NotificationHubOverview))

    def list_organizational_units_pages(input : ListOrganizationalUnitsRequest) : ::Iterator(ListOrganizationalUnitsResponse)
      Paginators::ListOrganizationalUnits.new(self, input)
    end

    define_kwargs_overload(:list_organizational_units_pages, ListOrganizationalUnitsRequest, ::Iterator(ListOrganizationalUnitsResponse))

    def list_organizational_units_each_item(input : ListOrganizationalUnitsRequest) : ::Iterator(::String)
      list_organizational_units_pages(input).flat_map do |page|
        page.organizational_units || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organizational_units_each_item, ListOrganizationalUnitsRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :list_managed_notification_channel_associations, input: ListManagedNotificationChannelAssociationsRequest, output: ListManagedNotificationChannelAssociationsResponse, kind: :request},
      {name: :list_member_accounts, input: ListMemberAccountsRequest, output: ListMemberAccountsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_managed_notification_channel_association, input: UpdateManagedNotificationChannelAssociationRequest, output: UpdateManagedNotificationChannelAssociationResponse, kind: :request},
      {name: :disassociate_channel, input: DisassociateChannelRequest, output: DisassociateChannelResponse, kind: :request},
      {name: :associate_channel, input: AssociateChannelRequest, output: AssociateChannelResponse, kind: :request},
      {name: :list_channels, input: ListChannelsRequest, output: ListChannelsResponse, kind: :request},
      {name: :create_event_rule, input: CreateEventRuleRequest, output: CreateEventRuleResponse, kind: :request},
      {name: :get_event_rule, input: GetEventRuleRequest, output: GetEventRuleResponse, kind: :request},
      {name: :delete_event_rule, input: DeleteEventRuleRequest, output: DeleteEventRuleResponse, kind: :request},
      {name: :update_event_rule, input: UpdateEventRuleRequest, output: UpdateEventRuleResponse, kind: :request},
      {name: :list_event_rules, input: ListEventRulesRequest, output: ListEventRulesResponse, kind: :request},
      {name: :disassociate_managed_notification_account_contact, input: DisassociateManagedNotificationAccountContactRequest, output: DisassociateManagedNotificationAccountContactResponse, kind: :request},
      {name: :associate_managed_notification_account_contact, input: AssociateManagedNotificationAccountContactRequest, output: AssociateManagedNotificationAccountContactResponse, kind: :request},
      {name: :disassociate_managed_notification_additional_channel, input: DisassociateManagedNotificationAdditionalChannelRequest, output: DisassociateManagedNotificationAdditionalChannelResponse, kind: :request},
      {name: :associate_managed_notification_additional_channel, input: AssociateManagedNotificationAdditionalChannelRequest, output: AssociateManagedNotificationAdditionalChannelResponse, kind: :request},
      {name: :get_managed_notification_child_event, input: GetManagedNotificationChildEventRequest, output: GetManagedNotificationChildEventResponse, kind: :request},
      {name: :list_managed_notification_child_events, input: ListManagedNotificationChildEventsRequest, output: ListManagedNotificationChildEventsResponse, kind: :request},
      {name: :get_managed_notification_configuration, input: GetManagedNotificationConfigurationRequest, output: GetManagedNotificationConfigurationResponse, kind: :request},
      {name: :list_managed_notification_configurations, input: ListManagedNotificationConfigurationsRequest, output: ListManagedNotificationConfigurationsResponse, kind: :request},
      {name: :get_managed_notification_event, input: GetManagedNotificationEventRequest, output: GetManagedNotificationEventResponse, kind: :request},
      {name: :list_managed_notification_events, input: ListManagedNotificationEventsRequest, output: ListManagedNotificationEventsResponse, kind: :request},
      {name: :create_notification_configuration, input: CreateNotificationConfigurationRequest, output: CreateNotificationConfigurationResponse, kind: :request},
      {name: :get_notification_configuration, input: GetNotificationConfigurationRequest, output: GetNotificationConfigurationResponse, kind: :request},
      {name: :delete_notification_configuration, input: DeleteNotificationConfigurationRequest, output: DeleteNotificationConfigurationResponse, kind: :request},
      {name: :update_notification_configuration, input: UpdateNotificationConfigurationRequest, output: UpdateNotificationConfigurationResponse, kind: :request},
      {name: :list_notification_configurations, input: ListNotificationConfigurationsRequest, output: ListNotificationConfigurationsResponse, kind: :request},
      {name: :get_notification_event, input: GetNotificationEventRequest, output: GetNotificationEventResponse, kind: :request},
      {name: :list_notification_events, input: ListNotificationEventsRequest, output: ListNotificationEventsResponse, kind: :request},
      {name: :deregister_notification_hub, input: DeregisterNotificationHubRequest, output: DeregisterNotificationHubResponse, kind: :request},
      {name: :register_notification_hub, input: RegisterNotificationHubRequest, output: RegisterNotificationHubResponse, kind: :request},
      {name: :list_notification_hubs, input: ListNotificationHubsRequest, output: ListNotificationHubsResponse, kind: :request},
      {name: :get_notifications_access_for_organization, input: GetNotificationsAccessForOrganizationRequest, output: GetNotificationsAccessForOrganizationResponse, kind: :request},
      {name: :disable_notifications_access_for_organization, input: DisableNotificationsAccessForOrganizationRequest, output: DisableNotificationsAccessForOrganizationResponse, kind: :request},
      {name: :enable_notifications_access_for_organization, input: EnableNotificationsAccessForOrganizationRequest, output: EnableNotificationsAccessForOrganizationResponse, kind: :request},
      {name: :disassociate_organizational_unit, input: DisassociateOrganizationalUnitRequest, output: DisassociateOrganizationalUnitResponse, kind: :request},
      {name: :associate_organizational_unit, input: AssociateOrganizationalUnitRequest, output: AssociateOrganizationalUnitResponse, kind: :request},
      {name: :list_organizational_units, input: ListOrganizationalUnitsRequest, output: ListOrganizationalUnitsResponse, kind: :request},
    }
  end
end
