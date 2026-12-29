require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Notifications
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # User does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::AccessStatus, AccessStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Notifications::AccountContactType, AccountContactType,
    {AccountPrimary, "ACCOUNT_PRIMARY", "Primary Contact managed by AWS Account Management Service."},
    {AccountAlternateBilling, "ACCOUNT_ALTERNATE_BILLING", "Alternate Billing Contact managed by AWS Account Management Service."},
    {AccountAlternateOperations, "ACCOUNT_ALTERNATE_OPERATIONS", "Alternate Operations Contact managed by AWS Account Management Service."},
    {AccountAlternateSecurity, "ACCOUNT_ALTERNATE_SECURITY", "Alternate Security Contact managed by AWS Account Management Service."},
  )

  # Provides detailed information about the dimensions used for aggregation.
  class AggregationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Properties used to summarize aggregated events.
    member summarization_dimensions : ::Array(AWS::Notifications::SummarizationDimensionDetail), "summarizationDimensions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::AggregationDuration, AggregationDuration,
    {Long, "LONG", "Aggregate notifications for long periods of time (12 hours)"},
    {Short, "SHORT", "Aggregate notifications for short periods of time (5 mins)"},
    {None, "NONE", "Do not aggregate notifications sourced from a notification configuration"},
  )

  ::AWS::Core.define_aws_enum(::AWS::Notifications::AggregationEventType, AggregationEventType,
    {Aggregate, "AGGREGATE", ""},
    {Child, "CHILD", ""},
    {None, "NONE", ""},
  )

  # Key-value collection that indicate how notifications are grouped.
  class AggregationKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the type of aggregation key.
    member name : ::String, "name", required: true

    # **Required.**
    # Indicates the value associated with the aggregation key name.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Provides additional information about the aggregation key.
  class AggregationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the number of events associated with the aggregation key.
    member event_count : ::Int32, "eventCount", required: true

    # **Required.**
    # Indicates the criteria or rules by which notifications have been
    # grouped together.
    member aggregated_by : ::Array(AWS::Notifications::AggregationKey), "aggregatedBy", required: true

    # **Required.**
    # Indicates the Amazon Web Services accounts in the aggregation key.
    member aggregated_accounts : AWS::Notifications::SummarizationDimensionOverview, "aggregatedAccounts", required: true

    # **Required.**
    # Indicates the Amazon Web Services Regions in the aggregation key.
    member aggregated_regions : AWS::Notifications::SummarizationDimensionOverview, "aggregatedRegions", required: true

    # Indicates the collection of organizational units that are involved in
    # the aggregation key.
    member aggregated_organizational_units : AWS::Notifications::SummarizationDimensionOverview, "aggregatedOrganizationalUnits"

    # List of additional dimensions used to group and summarize data.
    member additional_summarization_dimensions : ::Array(AWS::Notifications::SummarizationDimensionOverview), "additionalSummarizationDimensions"

    define_shape_methods
  end

  class AssociateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Channel to associate with the
    # `NotificationConfiguration`.
    #
    # Supported ARNs include Amazon Q Developer in chat applications, the
    # Console Mobile Application, and notifications-contacts.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # The ARN of the `NotificationConfiguration` to associate with the
    # Channel.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    define_shape_methods
  end

  class AssociateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateManagedNotificationAccountContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique value of an Account Contact Type to associate with the
    # `ManagedNotificationConfiguration`.
    member contact_identifier : (AWS::Notifications::AccountContactType | ::String), "contactIdentifier", converter: AWS::Notifications::Converters::AccountContactType, ignore_serialize: true, required: true, http: {location: :label, wire: "contactIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration` to associate with the Account
    # Contact.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    # Specifies whether this contact is subscribed to sensitive events. The
    # `notifications:SubscribeSensitiveEvents` permission controls access to
    # sensitive events. Defaults to false.
    member is_sensitive_events_subscribed : ::Bool, "isSensitiveEventsSubscribed"

    define_shape_methods
  end

  class AssociateManagedNotificationAccountContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateManagedNotificationAdditionalChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Channel to associate with the
    # `ManagedNotificationConfiguration`.
    #
    # Supported ARNs include Amazon Q Developer in chat applications, the
    # Console Mobile Application, and email (notifications-contacts).
    member channel_arn : ::String, "channelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "channelArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration` to associate with the additional
    # Channel.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    # Specifies whether this channel is subscribed to sensitive events. The
    # `notifications:SubscribeSensitiveEvents` permission controls access to
    # sensitive events. Defaults to false.
    member is_sensitive_events_subscribed : ::Bool, "isSensitiveEventsSubscribed"

    define_shape_methods
  end

  class AssociateManagedNotificationAdditionalChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateOrganizationalUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the organizational unit to associate.
    member organizational_unit_id : ::String, "organizationalUnitId", ignore_serialize: true, required: true, http: {location: :label, wire: "organizationalUnitId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification configuration to
    # associate with the organizational unit.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    define_shape_methods
  end

  class AssociateOrganizationalUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::ChannelAssociationOverrideOption, ChannelAssociationOverrideOption,
    {Enabled, "ENABLED", "AWS User Notification service users can associate or disassociate a\nChannel with a notification configuration."},
    {Disabled, "DISABLED", "AWS User Notification service users can not associate or disassociate a\nChannel with a notification configuration."},
  )

  ::AWS::Core.define_aws_enum(::AWS::Notifications::ChannelType, ChannelType,
    {Mobile, "MOBILE", "AWS Console Mobile App sends notifications to mobile devices.\nLink:https://aws.amazon.com/console/mobile/"},
    {Chatbot, "CHATBOT", "Chatbot sends notifications to group platforms, like Slack or Chime.\nLink:https://aws.amazon.com/chatbot/"},
    {Email, "EMAIL", "Email sends notifications to email addresses."},
    {AccountContact, "ACCOUNT_CONTACT", "User Notification Service sends notifications to Account Managed contacts."},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource ID that prompted the conflict error.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # Updating or deleting a resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateEventRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `NotificationConfiguration`
    # associated with this `EventRule`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    # **Required.**
    # The matched event source.
    #
    # Must match one of the valid EventBridge sources. Only Amazon Web
    # Services service sourced events are supported. For example, `aws.ec2`
    # and `aws.cloudwatch`. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member source : ::String, "source", required: true

    # **Required.**
    # The event type to match.
    #
    # Must match one of the valid Amazon EventBridge event types. For
    # example, EC2 Instance State-change Notification and Amazon CloudWatch
    # Alarm State Change. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member event_type : ::String, "eventType", required: true

    # An additional event pattern used to further filter the events this
    # `EventRule` receives.
    #
    # For more information, see [Amazon EventBridge event
    # patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-event-patterns.html)
    # in the *Amazon EventBridge User Guide.*
    member event_pattern : ::String, "eventPattern"

    # **Required.**
    # A list of Amazon Web Services Regions that send events to this
    # `EventRule`.
    member regions : ::Array(::String), "regions", required: true

    define_shape_methods
  end

  class CreateEventRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of a `NotificationConfiguration`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    # **Required.**
    # A list of an `EventRule`'s status by Region. Regions are mapped to
    # `EventRuleStatusSummary`.
    member status_summary_by_region : ::Hash(::String, AWS::Notifications::EventRuleStatusSummary), "statusSummaryByRegion", required: true

    define_shape_methods
  end

  class CreateNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the `NotificationConfiguration`. Supports RFC 3986's
    # unreserved characters.
    member name : ::String, "name", required: true

    # **Required.**
    # The description of the `NotificationConfiguration`.
    member description : ::String, "description", required: true

    # The aggregation preference of the `NotificationConfiguration`.
    #
    # - Values: `LONG` Aggregate notifications for long periods of time (12
    #   hours).
    #
    # `SHORT`
    #
    # - Aggregate notifications for short periods of time (5 minutes).
    #
    # `NONE`
    #
    # - Don't aggregate notifications.
    member aggregation_duration : (AWS::Notifications::AggregationDuration | ::String), "aggregationDuration", converter: AWS::Notifications::Converters::AggregationDuration

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the `NotificationConfiguration`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The current status of this `NotificationConfiguration`.
    member status : (AWS::Notifications::NotificationConfigurationStatus | ::String), "status", converter: AWS::Notifications::Converters::NotificationConfigurationStatus, required: true

    define_shape_methods
  end

  class DeleteEventRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `EventRule` to delete.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class DeleteEventRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `NotificationConfiguration` to
    # delete.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class DeleteNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterNotificationHubRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `NotificationHub` Region.
    member notification_hub_region : ::String, "notificationHubRegion", ignore_serialize: true, required: true, http: {location: :label, wire: "notificationHubRegion"}

    define_shape_methods
  end

  class DeregisterNotificationHubResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `NotificationHub` Region.
    member notification_hub_region : ::String, "notificationHubRegion", required: true

    # **Required.**
    # `NotificationHub` status information.
    member status_summary : AWS::Notifications::NotificationHubStatusSummary, "statusSummary", required: true

    define_shape_methods
  end

  # The key-value pair of properties for an event.
  class Dimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dimension
    member name : ::String, "name", required: true

    # **Required.**
    # The value of the dimension.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class DisableNotificationsAccessForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DisableNotificationsAccessForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Channel to disassociate.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # The ARN of the `NotificationConfiguration` to disassociate.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    define_shape_methods
  end

  class DisassociateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateManagedNotificationAccountContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique value of an Account Contact Type to associate with the
    # `ManagedNotificationConfiguration`.
    member contact_identifier : (AWS::Notifications::AccountContactType | ::String), "contactIdentifier", converter: AWS::Notifications::Converters::AccountContactType, ignore_serialize: true, required: true, http: {location: :label, wire: "contactIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration` to associate with the Account
    # Contact.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    define_shape_methods
  end

  class DisassociateManagedNotificationAccountContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateManagedNotificationAdditionalChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Channel to associate with the
    # `ManagedNotificationConfiguration`.
    member channel_arn : ::String, "channelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "channelArn"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the Managed Notification
    # Configuration to associate with the additional Channel.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    define_shape_methods
  end

  class DisassociateManagedNotificationAdditionalChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateOrganizationalUnitRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the organizational unit to disassociate.
    member organizational_unit_id : ::String, "organizationalUnitId", ignore_serialize: true, required: true, http: {location: :label, wire: "organizationalUnitId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification configuration to
    # disassociate from the organizational unit.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    define_shape_methods
  end

  class DisassociateOrganizationalUnitResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class EnableNotificationsAccessForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class EnableNotificationsAccessForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::EventRuleStatus, EventRuleStatus,
    {Active, "ACTIVE", "EventRule is processing events. Any call can be executed."},
    {Inactive, "INACTIVE", "EventRule is in a bad state and may not be processing events. Any call can\nbe executed."},
    {Creating, "CREATING", "This EventRule is being created. Only GET/LIST calls can be executed."},
    {Updating, "UPDATING", "This EventRule is being updated. Only GET/LIST calls can be executed."},
    {Deleting, "DELETING", "This EventRule is being deleted. Only GET/LIST calls can be executed."},
  )

  # Provides additional information about the current `EventRule` status.
  class EventRuleStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the `EventRule`.
    #
    # - Values: `ACTIVE` The `EventRule` can process events.
    #
    # `INACTIVE`
    #
    # - The `EventRule` may be unable to process events.
    #
    # `CREATING`
    #
    # - The `EventRule` is being created. Only `GET` and `LIST` calls can be
    #   run.
    #
    # `UPDATING`
    #
    # - The `EventRule` is being updated. Only `GET` and `LIST` calls can be
    #   run.
    #
    # `DELETING`
    #
    # - The `EventRule` is being deleted. Only `GET` and `LIST` calls can be
    #   run.
    member status : (AWS::Notifications::EventRuleStatus | ::String), "status", converter: AWS::Notifications::Converters::EventRuleStatus, required: true

    # **Required.**
    # A human-readable reason for `EventRuleStatus`.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  # Contains a complete list of fields related to an `EventRule`.
  class EventRuleStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the `EventRule`. CloudFormation
    # stack generates this ARN and then uses this ARN to associate with the
    # `NotificationConfiguration`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN for the `NotificationConfiguration` associated with this
    # `EventRule`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    # **Required.**
    # The creation time of the `EventRule`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The event source this rule should match with the EventBridge event
    # sources. It must match with atleast one of the valid EventBridge event
    # sources. Only Amazon Web Services service sourced events are
    # supported. For example, `aws.ec2` and `aws.cloudwatch`. For more
    # information, see [Event delivery from Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member source : ::String, "source", required: true

    # **Required.**
    # The event type this rule should match with the EventBridge events. It
    # must match with atleast one of the valid EventBridge event types. For
    # example, Amazon EC2 Instance State change Notification and Amazon
    # CloudWatch State Change. For more information, see [Event delivery
    # from Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # An additional event pattern used to further filter the events this
    # `EventRule` receives.
    #
    # For more information, see [Amazon EventBridge event
    # patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-event-patterns.html)
    # in the *Amazon EventBridge User Guide.*
    member event_pattern : ::String, "eventPattern", required: true

    # **Required.**
    # A list of Amazon Web Services Regions that send events to this
    # `EventRule`.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # A list of Amazon EventBridge Managed Rule ARNs associated with this
    # `EventRule`.
    #
    # **Note:**
    #
    # These are created by User Notifications within your account so your
    # `EventRules` can function.
    member managed_rules : ::Array(::String), "managedRules", required: true

    # **Required.**
    # A list of an `EventRule`'s status by Region. Regions are mapped to
    # `EventRuleStatusSummary`.
    member status_summary_by_region : ::Hash(::String, AWS::Notifications::EventRuleStatusSummary), "statusSummaryByRegion", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::EventStatus, EventStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  class GetEventRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `EventRule` to return.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class GetEventRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of a `NotificationConfiguration`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    # **Required.**
    # The date when the `EventRule` was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The matched event source.
    #
    # Must match one of the valid EventBridge sources. Only Amazon Web
    # Services service sourced events are supported. For example, `aws.ec2`
    # and `aws.cloudwatch`. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member source : ::String, "source", required: true

    # **Required.**
    # The event type to match.
    #
    # Must match one of the valid Amazon EventBridge event types. For
    # example, EC2 Instance State-change Notification and Amazon CloudWatch
    # Alarm State Change. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # An additional event pattern used to further filter the events this
    # `EventRule` receives.
    #
    # For more information, see [Amazon EventBridge event
    # patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-event-patterns.html)
    # in the *Amazon EventBridge User Guide.*
    member event_pattern : ::String, "eventPattern", required: true

    # **Required.**
    # A list of Amazon Web Services Regions that send events to this
    # `EventRule`.
    member regions : ::Array(::String), "regions", required: true

    # **Required.**
    # A list of managed rules from EventBridge that are associated with this
    # `EventRule`.
    #
    # **Note:**
    #
    # These are created by User Notifications within your account so this
    # `EventRule` functions.
    member managed_rules : ::Array(::String), "managedRules", required: true

    # **Required.**
    # A list of an `EventRule`'s status by Region. Regions are mapped to
    # `EventRuleStatusSummary`.
    member status_summary_by_region : ::Hash(::String, AWS::Notifications::EventRuleStatusSummary), "statusSummaryByRegion", required: true

    define_shape_methods
  end

  class GetManagedNotificationChildEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `ManagedNotificationChildEvent`
    # to return.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # The locale code of the language used for the retrieved
    # `ManagedNotificationChildEvent`. The default locale is English
    # `en_US`.
    member locale : (AWS::Notifications::LocaleCode | ::String), "locale", converter: AWS::Notifications::Converters::LocaleCode, ignore_serialize: true, http: {location: :query, wire: "locale"}

    define_shape_methods
  end

  class GetManagedNotificationChildEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration` associated with the
    # `ManagedNotificationChildEvent`.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    # **Required.**
    # The creation time of the `ManagedNotificationChildEvent`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The content of the `ManagedNotificationChildEvent`.
    member content : AWS::Notifications::ManagedNotificationChildEvent, "content", required: true

    define_shape_methods
  end

  class GetManagedNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration` to return.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class GetManagedNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the `ManagedNotificationConfiguration` resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the `ManagedNotificationConfiguration`.
    member name : ::String, "name", required: true

    # **Required.**
    # The description of the `ManagedNotificationConfiguration`.
    member description : ::String, "description", required: true

    # **Required.**
    # The category of the `ManagedNotificationConfiguration`.
    member category : ::String, "category", required: true

    # **Required.**
    # The subCategory of the `ManagedNotificationConfiguration`.
    member sub_category : ::String, "subCategory", required: true

    define_shape_methods
  end

  class GetManagedNotificationEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `ManagedNotificationEvent` to
    # return.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # The locale code of the language used for the retrieved
    # `ManagedNotificationEvent`. The default locale is English `(en_US)`.
    member locale : (AWS::Notifications::LocaleCode | ::String), "locale", converter: AWS::Notifications::Converters::LocaleCode, ignore_serialize: true, http: {location: :query, wire: "locale"}

    define_shape_methods
  end

  class GetManagedNotificationEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of the `ManagedNotificationConfiguration`.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    # **Required.**
    # The creation time of the `ManagedNotificationEvent`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The content of the `ManagedNotificationEvent`.
    member content : AWS::Notifications::ManagedNotificationEvent, "content", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", managed_notification_configuration_arn="
      @managed_notification_configuration_arn.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `NotificationConfiguration` to
    # return.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class GetNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the `NotificationConfiguration`.
    member name : ::String, "name", required: true

    # **Required.**
    # The description of the `NotificationConfiguration`.
    member description : ::String, "description", required: true

    # **Required.**
    # The status of this `NotificationConfiguration`.
    member status : (AWS::Notifications::NotificationConfigurationStatus | ::String), "status", converter: AWS::Notifications::Converters::NotificationConfigurationStatus, required: true

    # **Required.**
    # The creation time of the `NotificationConfiguration`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The aggregation preference of the `NotificationConfiguration`.
    #
    # - Values: `LONG` Aggregate notifications for long periods of time (12
    #   hours).
    #
    # `SHORT`
    #
    # - Aggregate notifications for short periods of time (5 minutes).
    #
    # `NONE`
    #
    # - Don't aggregate notifications.
    member aggregation_duration : (AWS::Notifications::AggregationDuration | ::String), "aggregationDuration", converter: AWS::Notifications::Converters::AggregationDuration

    # The subtype of the notification configuration returned in the
    # response.
    member subtype : (AWS::Notifications::NotificationConfigurationSubtype | ::String), "subtype", converter: AWS::Notifications::Converters::NotificationConfigurationSubtype

    define_shape_methods
  end

  class GetNotificationEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `NotificationEvent` to return.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # The locale code of the language used for the retrieved
    # `NotificationEvent`. The default locale is English `en_US`.
    member locale : (AWS::Notifications::LocaleCode | ::String), "locale", converter: AWS::Notifications::Converters::LocaleCode, ignore_serialize: true, http: {location: :query, wire: "locale"}

    define_shape_methods
  end

  class GetNotificationEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of the `NotificationConfiguration`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    # **Required.**
    # The creation time of the `NotificationEvent`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The content of the `NotificationEvent`.
    member content : AWS::Notifications::NotificationEventSchema, "content", required: true

    define_shape_methods
  end

  class GetNotificationsAccessForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetNotificationsAccessForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `AccessStatus` of Service Trust Enablement for User Notifications
    # to Amazon Web Services Organizations.
    member notifications_access_for_organization : AWS::Notifications::NotificationsAccessForOrganization, "notificationsAccessForOrganization", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Unexpected error during processing of request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `NotificationConfiguration`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "notificationConfigurationArn"}

    # The maximum number of results to be returned in this call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The start token for paginated calls. Retrieved from the response of a
    # previous ListNotificationEvents call. `NextToken` uses Base64
    # encoding.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Channels.
    member channels : ::Array(::String), "channels", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEventRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `NotificationConfiguration`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "notificationConfigurationArn"}

    # The maximum number of results to be returned in this call. The default
    # value is 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The start token for paginated calls. Retrieved from the response of a
    # previous `ListEventRules` call. Next token uses Base64 encoding.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEventRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `EventRules`.
    member event_rules : ::Array(AWS::Notifications::EventRuleStructure), "eventRules", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedNotificationChannelAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration` to match.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "managedNotificationConfigurationArn"}

    # The maximum number of results to be returned in this call. Defaults to
    # 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The start token for paginated calls. Retrieved from the response of a
    # previous `ListManagedNotificationChannelAssociations` call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListManagedNotificationChannelAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list that contains the following information about a channel
    # association.
    member channel_associations : ::Array(AWS::Notifications::ManagedNotificationChannelAssociationSummary), "channelAssociations", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedNotificationChildEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the `ManagedNotificationEvent`.
    member aggregate_managed_notification_event_arn : ::String, "aggregateManagedNotificationEventArn", ignore_serialize: true, required: true, http: {location: :label, wire: "aggregateManagedNotificationEventArn"}

    # The earliest time of events to return from this call.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "startTime", format: "date-time"}

    # Latest time of events to return from this call.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "endTime", format: "date-time"}

    # The locale code of the language used for the retrieved
    # `NotificationEvent`. The default locale is English.`en_US`.
    member locale : (AWS::Notifications::LocaleCode | ::String), "locale", converter: AWS::Notifications::Converters::LocaleCode, ignore_serialize: true, http: {location: :query, wire: "locale"}

    # The maximum number of results to be returned in this call. Defaults to
    # 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The Amazon Web Services account ID associated with the Managed
    # Notification Child Events.
    member related_account : ::String, "relatedAccount", ignore_serialize: true, http: {location: :query, wire: "relatedAccount"}

    # The identifier of the Amazon Web Services Organizations organizational
    # unit (OU) associated with the Managed Notification Child Events.
    member organizational_unit_id : ::String, "organizationalUnitId", ignore_serialize: true, http: {location: :query, wire: "organizationalUnitId"}

    # The start token for paginated calls. Retrieved from the response of a
    # previous ListManagedNotificationChannelAssociations call. Next token
    # uses Base64 encoding.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListManagedNotificationChildEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member managed_notification_child_events : ::Array(AWS::Notifications::ManagedNotificationChildEventOverview), "managedNotificationChildEvents", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedNotificationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier or ARN of the notification channel to filter
    # configurations by.
    member channel_identifier : ::String, "channelIdentifier", ignore_serialize: true, http: {location: :query, wire: "channelIdentifier"}

    # The maximum number of results to be returned in this call. Defaults to
    # 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The start token for paginated calls. Retrieved from the response of a
    # previous ListManagedNotificationChannelAssociations call. Next token
    # uses Base64 encoding.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListManagedNotificationConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Managed Notification Configurations matching the request
    # criteria.
    member managed_notification_configurations : ::Array(AWS::Notifications::ManagedNotificationConfigurationStructure), "managedNotificationConfigurations", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedNotificationEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The earliest time of events to return from this call.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "startTime", format: "date-time"}

    # Latest time of events to return from this call.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "endTime", format: "date-time"}

    # The locale code of the language used for the retrieved
    # NotificationEvent. The default locale is English (en_US).
    member locale : (AWS::Notifications::LocaleCode | ::String), "locale", converter: AWS::Notifications::Converters::LocaleCode, ignore_serialize: true, http: {location: :query, wire: "locale"}

    # The Amazon Web Services service the event originates from. For example
    # aws.cloudwatch.
    member source : ::String, "source", ignore_serialize: true, http: {location: :query, wire: "source"}

    # The maximum number of results to be returned in this call. Defaults to
    # 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The start token for paginated calls. Retrieved from the response of a
    # previous `ListManagedNotificationChannelAssociations` call. Next token
    # uses Base64 encoding.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The Organizational Unit Id that an Amazon Web Services account belongs
    # to.
    member organizational_unit_id : ::String, "organizationalUnitId", ignore_serialize: true, http: {location: :query, wire: "organizationalUnitId"}

    # The Amazon Web Services account ID associated with the Managed
    # Notification Events.
    member related_account : ::String, "relatedAccount", ignore_serialize: true, http: {location: :query, wire: "relatedAccount"}

    # Specifies whether to include sensitive events in the result. By
    # default, only non-sensitive events are returned. The
    # `notifications:AccessSensitiveEvents` permission controls access to
    # sensitive events.
    member include_sensitive_events : ::Bool, "includeSensitiveEvents", ignore_serialize: true, http: {location: :query, wire: "includeSensitiveEvents"}

    define_shape_methods
  end

  class ListManagedNotificationEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Managed Notification Events matching the request criteria.
    member managed_notification_events : ::Array(AWS::Notifications::ManagedNotificationEventOverview), "managedNotificationEvents", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMemberAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification configuration used
    # to filter the member accounts.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "notificationConfigurationArn"}

    # The maximum number of results to return in a single call. Valid values
    # are 1-100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. Use the value returned in the
    # previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The member account identifier used to filter the results.
    member member_account : ::String, "memberAccount", ignore_serialize: true, http: {location: :query, wire: "memberAccount"}

    # The status used to filter the member accounts.
    member status : (AWS::Notifications::MemberAccountNotificationConfigurationStatus | ::String), "status", converter: AWS::Notifications::Converters::MemberAccountNotificationConfigurationStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The organizational unit ID used to filter the member accounts.
    member organizational_unit_id : ::String, "organizationalUnitId", ignore_serialize: true, http: {location: :query, wire: "organizationalUnitId"}

    define_shape_methods
  end

  class ListMemberAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of member accounts that match the specified criteria.
    member member_accounts : ::Array(AWS::Notifications::MemberAccount), "memberAccounts", required: true

    # The token to use for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNotificationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The matched event source.
    #
    # Must match one of the valid EventBridge sources. Only Amazon Web
    # Services service sourced events are supported. For example, `aws.ec2`
    # and `aws.cloudwatch`. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member event_rule_source : ::String, "eventRuleSource", ignore_serialize: true, http: {location: :query, wire: "eventRuleSource"}

    # The Amazon Resource Name (ARN) of the Channel to match.
    member channel_arn : ::String, "channelArn", ignore_serialize: true, http: {location: :query, wire: "channelArn"}

    # The `NotificationConfiguration` status to match.
    #
    # - Values: `ACTIVE` All `EventRules` are `ACTIVE` and any call can be
    #   run.
    #
    # `PARTIALLY_ACTIVE`
    #
    # - Some `EventRules` are `ACTIVE` and some are `INACTIVE`. Any call can
    #   be run.
    # - Any call can be run.
    #
    # `INACTIVE`
    #
    # - All `EventRules` are `INACTIVE` and any call can be run.
    #
    # `DELETING`
    #
    # - This `NotificationConfiguration` is being deleted.
    # - Only `GET` and `LIST` calls can be run.
    member status : (AWS::Notifications::NotificationConfigurationStatus | ::String), "status", converter: AWS::Notifications::Converters::NotificationConfigurationStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The subtype used to filter the notification configurations in the
    # request.
    member subtype : (AWS::Notifications::NotificationConfigurationSubtype | ::String), "subtype", converter: AWS::Notifications::Converters::NotificationConfigurationSubtype, ignore_serialize: true, http: {location: :query, wire: "subtype"}

    # The maximum number of results to be returned in this call. Defaults to
    # 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The start token for paginated calls. Retrieved from the response of a
    # previous `ListEventRules` call. Next token uses Base64 encoding.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNotificationConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `NotificationConfigurations` in the account.
    member notification_configurations : ::Array(AWS::Notifications::NotificationConfigurationStructure), "notificationConfigurations", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNotificationEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The earliest time of events to return from this call.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "startTime", format: "date-time"}

    # Latest time of events to return from this call.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "endTime", format: "date-time"}

    # The locale code of the language used for the retrieved
    # `NotificationEvent`. The default locale is English `(en_US)`.
    member locale : (AWS::Notifications::LocaleCode | ::String), "locale", converter: AWS::Notifications::Converters::LocaleCode, ignore_serialize: true, http: {location: :query, wire: "locale"}

    # The matched event source.
    #
    # Must match one of the valid EventBridge sources. Only Amazon Web
    # Services service sourced events are supported. For example, `aws.ec2`
    # and `aws.cloudwatch`. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member source : ::String, "source", ignore_serialize: true, http: {location: :query, wire: "source"}

    # Include aggregated child events in the result.
    member include_child_events : ::Bool, "includeChildEvents", ignore_serialize: true, http: {location: :query, wire: "includeChildEvents"}

    # The Amazon Resource Name (ARN) of the `aggregatedNotificationEventArn`
    # to match.
    member aggregate_notification_event_arn : ::String, "aggregateNotificationEventArn", ignore_serialize: true, http: {location: :query, wire: "aggregateNotificationEventArn"}

    # The maximum number of results to be returned in this call. Defaults to
    # 20.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The start token for paginated calls. Retrieved from the response of a
    # previous `ListEventRules` call. Next token uses Base64 encoding.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The unique identifier of the organizational unit used to filter
    # notification events.
    member organizational_unit_id : ::String, "organizationalUnitId", ignore_serialize: true, http: {location: :query, wire: "organizationalUnitId"}

    define_shape_methods
  end

  class ListNotificationEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of notification events.
    member notification_events : ::Array(AWS::Notifications::NotificationEventOverview), "notificationEvents", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNotificationHubsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of records to list in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token. Set to null to start listing notification hubs
    # from the start.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNotificationHubsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `NotificationHubs` in the account.
    member notification_hubs : ::Array(AWS::Notifications::NotificationHubOverview), "notificationHubs", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOrganizationalUnitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification configuration used
    # to filter the organizational units.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "notificationConfigurationArn"}

    # The maximum number of organizational units to return in a single call.
    # Valid values are 1-100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. Use the value returned in the
    # previous response.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListOrganizationalUnitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of organizational units that match the specified criteria.
    member organizational_units : ::Array(::String), "organizationalUnits", required: true

    # The token to use for the next page of results. If there are no
    # additional results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to list tags.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags for the specified ARN.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::LocaleCode, LocaleCode,
    {DeDe, "de_DE", "German (Germany)"},
    {EnCa, "en_CA", "English (Canada)"},
    {EnUs, "en_US", "English (United States). This is the default locale."},
    {EnUk, "en_UK", "English (United Kingdom)"},
    {EsEs, "es_ES", "Spanish (Spain)"},
    {FrCa, "fr_CA", "French (Canada)"},
    {FrFr, "fr_FR", "French (France)"},
    {IdId, "id_ID", "Bahasa Indonesian (Indonesia)"},
    {ItIt, "it_IT", "Italian (Italy)"},
    {JaJp, "ja_JP", "Japanese (Japan)"},
    {KoKr, "ko_KR", "Korean (Korea)"},
    {PtBr, "pt_BR", "Portuguese (Brazil)"},
    {TrTr, "tr_TR", "Turkish (Turkey)"},
    {ZhCn, "zh_CN", "Chinese (China)"},
    {ZhTw, "zh_TW", "Chinese (Taiwan)"},
  )

  # Provides a summary of channel associations for a managed notification
  # configuration.
  class ManagedNotificationChannelAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the notification channel.
    member channel_identifier : ::String, "channelIdentifier", required: true

    # **Required.**
    # The type of notification channel used for message delivery.
    #
    # - Values: `ACCOUNT_CONTACT` Delivers notifications to Account Managed
    #   contacts through the User Notification Service.
    #
    # `MOBILE`
    #
    # - Delivers notifications through the Amazon Web Services Console
    #   Mobile Application to mobile devices.
    #
    # `CHATBOT`
    #
    # - Delivers notifications through Amazon Q Developer in chat
    #   applications to collaboration platforms (Slack, Chime).
    #
    # `EMAIL`
    #
    # - Delivers notifications to email addresses.
    member channel_type : (AWS::Notifications::ChannelType | ::String), "channelType", converter: AWS::Notifications::Converters::ChannelType, required: true

    # Controls whether users can modify channel associations for a
    # notification configuration.
    #
    # - Values: `ENABLED` Users can associate or disassociate channels with
    #   the notification configuration.
    #
    # `DISABLED`
    #
    # - Users cannot associate or disassociate channels with the
    #   notification configuration.
    member override_option : (AWS::Notifications::ChannelAssociationOverrideOption | ::String), "overrideOption", converter: AWS::Notifications::Converters::ChannelAssociationOverrideOption

    # Specifies whether this channel association is subscribed to sensitive
    # events. Defaults to false for associations created without the flag.
    member is_sensitive_events_subscribed : ::Bool, "isSensitiveEventsSubscribed"

    define_shape_methods
  end

  # A notification-focused representation of an event. They contain semantic
  # information used to create aggregated or non-aggregated end-user
  # notifications.
  class ManagedNotificationChildEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema version of the Managed Notification Child Event.
    member schema_version : (AWS::Notifications::SchemaVersion | ::String), "schemaVersion", converter: AWS::Notifications::Converters::SchemaVersion, required: true

    # **Required.**
    # The unique identifier for a Managed Notification Child Event.
    member id : ::String, "id", required: true

    # **Required.**
    member message_components : AWS::Notifications::MessageComponents, "messageComponents", required: true

    # **Required.**
    # The type of event causing the notification.
    #
    # - Values: `ALERT` A notification about an event where something was
    #   triggered, initiated, reopened, deployed, or a threshold was
    #   breached.
    #
    # `WARNING`
    #
    # - A notification about an event where an issue is about to arise. For
    #   example, something is approaching a threshold.
    #
    # `ANNOUNCEMENT`
    #
    # - A notification about an important event. For example, a step in a
    #   workflow or escalation path or that a workflow was updated.
    #
    # `INFORMATIONAL`
    #
    # - A notification about informational messages. For example,
    #   recommendations, service announcements, or reminders.
    member notification_type : (AWS::Notifications::NotificationType | ::String), "notificationType", converter: AWS::Notifications::Converters::NotificationType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ManagedNotificationEvent that is
    # associated with this Managed Notification Child Event.
    member aggregate_managed_notification_event_arn : ::String, "aggregateManagedNotificationEventArn", required: true

    # **Required.**
    # A list of text values.
    member text_parts : ::Hash(::String, AWS::Notifications::TextPartValue), "textParts", required: true

    # The source event URL.
    member source_event_detail_url : ::String, "sourceEventDetailUrl"

    # The detailed URL for the source event.
    member source_event_detail_url_display_text : ::String, "sourceEventDetailUrlDisplayText"

    # The assesed nature of the event.
    #
    # - Values: `HEALTHY` All `EventRules` are `ACTIVE`.
    #
    # `UNHEALTHY`
    #
    # - Some `EventRules` are `ACTIVE` and some are `INACTIVE`.
    member event_status : (AWS::Notifications::EventStatus | ::String), "eventStatus", converter: AWS::Notifications::Converters::EventStatus

    # The notification event start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The end time of the event.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The Organizational Unit Id that an Amazon Web Services account belongs
    # to.
    member organizational_unit_id : ::String, "organizationalUnitId"

    # Provides detailed information about the dimensions used for event
    # summarization and aggregation.
    member aggregation_detail : AWS::Notifications::AggregationDetail, "aggregationDetail"

    define_shape_methods
  end

  # Describes an overview and metadata for a
  # `ManagedNotificationChildEvent`.
  class ManagedNotificationChildEventOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the `ManagedNotificationChildEvent`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration`.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    # **Required.**
    # The account that related to the `ManagedNotificationChildEvent`.
    member related_account : ::String, "relatedAccount", required: true

    # **Required.**
    # The creation time of the `ManagedNotificationChildEvent`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The content of the `ManagedNotificationChildEvent`.
    member child_event : AWS::Notifications::ManagedNotificationChildEventSummary, "childEvent", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ManagedNotificationEvent that is
    # associated with this `ManagedNotificationChildEvent`.
    member aggregate_managed_notification_event_arn : ::String, "aggregateManagedNotificationEventArn", required: true

    # The Organizational Unit Id that an AWS account belongs to.
    member organizational_unit_id : ::String, "organizationalUnitId"

    define_shape_methods
  end

  # Describes a short summary and metadata for a
  # `ManagedNotificationChildEvent`.
  class ManagedNotificationChildEventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema version of the `ManagedNotificationChildEvent`.
    member schema_version : (AWS::Notifications::SchemaVersion | ::String), "schemaVersion", converter: AWS::Notifications::Converters::SchemaVersion, required: true

    # **Required.**
    # Contains all event metadata present identically across all
    # `NotificationEvents`. All fields are present in Source Events via
    # Eventbridge.
    member source_event_metadata : AWS::Notifications::ManagedSourceEventMetadataSummary, "sourceEventMetadata", required: true

    # **Required.**
    member message_components : AWS::Notifications::MessageComponentsSummary, "messageComponents", required: true

    # **Required.**
    # Provides detailed information about the dimensions used for event
    # summarization and aggregation.
    member aggregation_detail : AWS::Notifications::AggregationDetail, "aggregationDetail", required: true

    # **Required.**
    # The perceived nature of the event.
    #
    # - Values: `HEALTHY` All EventRules are `ACTIVE` and any call can be
    #   run.
    #
    # `UNHEALTHY`
    #
    # - Some EventRules are `ACTIVE` and some are `INACTIVE`. Any call can
    #   be run.
    member event_status : (AWS::Notifications::EventStatus | ::String), "eventStatus", converter: AWS::Notifications::Converters::EventStatus, required: true

    # **Required.**
    # The Type of the event causing this notification.
    #
    # - Values: `ALERT` A notification about an event where something was
    #   triggered, initiated, reopened, deployed, or a threshold was
    #   breached.
    #
    # `WARNING`
    #
    # - A notification about an event where an issue is about to arise. For
    #   example, something is approaching a threshold.
    #
    # `ANNOUNCEMENT`
    #
    # - A notification about an important event. For example, a step in a
    #   workflow or escalation path or that a workflow was updated.
    #
    # `INFORMATIONAL`
    #
    # - A notification about informational messages. For example,
    #   recommendations, service announcements, or reminders.
    member notification_type : (AWS::Notifications::NotificationType | ::String), "notificationType", converter: AWS::Notifications::Converters::NotificationType, required: true

    define_shape_methods
  end

  # Describes the basic structure and properties of a
  # `ManagedNotificationConfiguration`.
  class ManagedNotificationConfigurationStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the `ManagedNotificationConfiguration`.
    member name : ::String, "name", required: true

    # **Required.**
    # The description of the `ManagedNotificationConfiguration`.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  # A notification-focused representation of an event. They contain semantic
  # information used by AccountContacts or Additional Channels to create
  # end-user notifications.
  class ManagedNotificationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Version of the `ManagedNotificationEvent` schema.
    member schema_version : (AWS::Notifications::SchemaVersion | ::String), "schemaVersion", converter: AWS::Notifications::Converters::SchemaVersion, required: true

    # **Required.**
    # Unique identifier for a `ManagedNotificationEvent`.
    member id : ::String, "id", required: true

    # **Required.**
    member message_components : AWS::Notifications::MessageComponents, "messageComponents", required: true

    # **Required.**
    # The nature of the event causing this notification.
    #
    # - Values: `ALERT` A notification about an event where something was
    #   triggered, initiated, reopened, deployed, or a threshold was
    #   breached.
    #
    # `WARNING`
    #
    # - A notification about an event where an issue is about to arise. For
    #   example, something is approaching a threshold.
    #
    # `ANNOUNCEMENT`
    #
    # - A notification about an important event. For example, a step in a
    #   workflow or escalation path or that a workflow was updated.
    #
    # `INFORMATIONAL`
    #
    # - A notification about informational messages. For example,
    #   recommendations, service announcements, or reminders.
    member notification_type : (AWS::Notifications::NotificationType | ::String), "notificationType", converter: AWS::Notifications::Converters::NotificationType, required: true

    # **Required.**
    # A list of text values.
    member text_parts : ::Hash(::String, AWS::Notifications::TextPartValue), "textParts", required: true

    # URL defined by Source Service to be used by notification consumers to
    # get additional information about event.
    member source_event_detail_url : ::String, "sourceEventDetailUrl"

    # Text that needs to be hyperlinked with the sourceEventDetailUrl. For
    # example, the description of the sourceEventDetailUrl.
    member source_event_detail_url_display_text : ::String, "sourceEventDetailUrlDisplayText"

    # The status of an event.
    #
    # - Values: `HEALTHY` All EventRules are `ACTIVE` and any call can be
    #   run.
    #
    # `UNHEALTHY`
    #
    # - Some EventRules are `ACTIVE` and some are `INACTIVE`. Any call can
    #   be run.
    member event_status : (AWS::Notifications::EventStatus | ::String), "eventStatus", converter: AWS::Notifications::Converters::EventStatus

    # The notifications aggregation type.
    member aggregation_event_type : (AWS::Notifications::AggregationEventType | ::String), "aggregationEventType", converter: AWS::Notifications::Converters::AggregationEventType

    member aggregation_summary : AWS::Notifications::AggregationSummary, "aggregationSummary"

    # The earliest time of events to return from this call.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The end time of the notification event.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The Organizational Unit Id that an Amazon Web Services account belongs
    # to.
    member organizational_unit_id : ::String, "organizationalUnitId"

    # A list of files attached to the notification event.
    member attachments : ::Array(AWS::Notifications::NotificationEventAttachment), "attachments"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " schema_version="
      @schema_version.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", message_components="
      @message_components.inspect(io)
      io << ", notification_type="
      @notification_type.inspect(io)
      io << ", text_parts="
      @text_parts.inspect(io)
      io << ", source_event_detail_url="
      @source_event_detail_url.inspect(io)
      io << ", source_event_detail_url_display_text="
      @source_event_detail_url_display_text.inspect(io)
      io << ", event_status="
      @event_status.inspect(io)
      io << ", aggregation_event_type="
      @aggregation_event_type.inspect(io)
      io << ", aggregation_summary="
      @aggregation_summary.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", organizational_unit_id="
      @organizational_unit_id.inspect(io)
      io << ", attachments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes an overview and metadata for a ManagedNotificationEvent.
  class ManagedNotificationEventOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ManagedNotificationEvent.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration`.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    # **Required.**
    # The account that related to the `ManagedNotificationEvent`.
    member related_account : ::String, "relatedAccount", required: true

    # **Required.**
    # The creation time of the `ManagedNotificationEvent`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    member notification_event : AWS::Notifications::ManagedNotificationEventSummary, "notificationEvent", required: true

    # The notifications aggregation type.
    #
    # - Values: `AGGREGATE` The notification event is an aggregate
    #   notification. Aggregate notifications summarize grouped events over
    #   a specified time period.
    #
    # `CHILD`
    #
    # - Some `EventRules` are `ACTIVE` and some are `INACTIVE`. Any call can
    #   be run.
    #
    # `NONE`
    #
    # - The notification isn't aggregated.
    member aggregation_event_type : (AWS::Notifications::AggregationEventType | ::String), "aggregationEventType", converter: AWS::Notifications::Converters::AggregationEventType

    # The Organizational Unit Id that an Amazon Web Services account belongs
    # to.
    member organizational_unit_id : ::String, "organizationalUnitId"

    member aggregation_summary : AWS::Notifications::AggregationSummary, "aggregationSummary"

    # The list of the regions where the aggregated notifications in this
    # `NotificationEvent` originated.
    member aggregated_notification_regions : ::Array(::String), "aggregatedNotificationRegions"

    define_shape_methods
  end

  # A short summary of a `ManagedNotificationEvent`. This is only used when
  # listing managed notification events.
  class ManagedNotificationEventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema version of the `ManagedNotificationEvent`.
    member schema_version : (AWS::Notifications::SchemaVersion | ::String), "schemaVersion", converter: AWS::Notifications::Converters::SchemaVersion, required: true

    # **Required.**
    # Contains metadata about the event that caused the
    # `ManagedNotificationEvent`.
    member source_event_metadata : AWS::Notifications::ManagedSourceEventMetadataSummary, "sourceEventMetadata", required: true

    # **Required.**
    member message_components : AWS::Notifications::MessageComponentsSummary, "messageComponents", required: true

    # **Required.**
    # The managed notification event status.
    #
    # - Values: `HEALTHY` All `EventRules` are `ACTIVE`.
    #
    # `UNHEALTHY`
    #
    # - Some `EventRules` are `ACTIVE` and some are `INACTIVE`.
    member event_status : (AWS::Notifications::EventStatus | ::String), "eventStatus", converter: AWS::Notifications::Converters::EventStatus, required: true

    # **Required.**
    # The Type of event causing the notification.
    #
    # - Values: `ALERT` A notification about an event where something was
    #   triggered, initiated, reopened, deployed, or a threshold was
    #   breached.
    #
    # `WARNING`
    #
    # - A notification about an event where an issue is about to arise. For
    #   example, something is approaching a threshold.
    #
    # `ANNOUNCEMENT`
    #
    # - A notification about an important event. For example, a step in a
    #   workflow or escalation path or that a workflow was updated.
    #
    # `INFORMATIONAL`
    #
    # - A notification about informational messages. For example,
    #   recommendations, service announcements, or reminders.
    member notification_type : (AWS::Notifications::NotificationType | ::String), "notificationType", converter: AWS::Notifications::Converters::NotificationType, required: true

    define_shape_methods
  end

  # A short summary and metadata for a managed notification event.
  class ManagedSourceEventMetadataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source service of the notification.
    #
    # Must match one of the valid EventBridge sources. Only Amazon Web
    # Services service sourced events are supported. For example, `aws.ec2`
    # and `aws.cloudwatch`. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member source : ::String, "source", required: true

    # **Required.**
    # The event Type of the notification.
    member event_type : ::String, "eventType", required: true

    # The Region where the notification originated.
    member event_origin_region : ::String, "eventOriginRegion"

    define_shape_methods
  end

  # Describes a media element.
  class MediaElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for the media.
    member media_id : ::String, "mediaId", required: true

    # **Required.**
    # The type of media.
    member type_ : (AWS::Notifications::MediaElementType | ::String), "type", converter: AWS::Notifications::Converters::MediaElementType, required: true

    # **Required.**
    # The URL of the media.
    member url : ::String, "url", required: true

    # **Required.**
    # The caption of the media.
    member caption : ::String, "caption", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::MediaElementType, MediaElementType,
    {Image, "IMAGE", ""},
  )

  # Contains information about a member account.
  class MemberAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS account ID of the member account.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The current status of the member account.
    member status : (AWS::Notifications::MemberAccountNotificationConfigurationStatus | ::String), "status", converter: AWS::Notifications::Converters::MemberAccountNotificationConfigurationStatus, required: true

    # **Required.**
    # The reason for the current status of the member account.
    member status_reason : ::String, "statusReason", required: true

    # **Required.**
    # The unique identifier of the organizational unit containing the member
    # account.
    member organizational_unit_id : ::String, "organizationalUnitId", required: true

    # The Amazon Resource Name (ARN) of the notification configuration
    # associated with the member account.
    member notification_configuration_arn : ::String, "notificationConfigurationArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::MemberAccountNotificationConfigurationStatus, MemberAccountNotificationConfigurationStatus,
    {Active, "ACTIVE", "The member account Notification Configuration status is ACTIVE."},
    {Pending, "PENDING", "The member account Notification Configuration status is PENDING."},
    {Inactive, "INACTIVE", "The member account Notification Configuration status is INACTIVE."},
    {Creating, "CREATING", "The member account Notification Configuration status is CREATING."},
    {Deleting, "DELETING", "The member account Notification Configuration status is DELETING."},
  )

  # Describes the components of a notification message.
  class MessageComponents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A sentence long summary. For example, titles or an email subject line.
    member headline : ::String, "headline"

    # A paragraph long or multiple sentence summary. For example, Amazon Q
    # Developer in chat applications notifications.
    member paragraph_summary : ::String, "paragraphSummary"

    # A complete summary with all possible relevant information.
    member complete_description : ::String, "completeDescription"

    # A rich description in Portable Text format, which you can convert to
    # markup formats such as HTML, Markdown, or plain text. Channels that
    # don't support rich rendering ignore this field and use the plain text
    # components instead.
    member markup_description : ::String, "markupDescription"

    # A list of properties in key-value pairs. Pairs are shown in order of
    # importance from most important to least important. Channels may limit
    # the number of dimensions shown to the notification viewer.
    #
    # **Note:**
    #
    # Included dimensions, keys, and values are subject to change.
    member dimensions : ::Array(AWS::Notifications::Dimension), "dimensions"

    define_shape_methods
  end

  # Contains the headline message component.
  class MessageComponentsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A sentence long summary. For example, titles or an email subject line.
    member headline : ::String, "headline", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::NotificationConfigurationStatus, NotificationConfigurationStatus,
    {Active, "ACTIVE", "All of the EventRules are in ACTIVE Status. Any call can be executed."},
    {PartiallyActive, "PARTIALLY_ACTIVE", "Some EventRules are in ACTIVE Status and some are INACTIVE. Any call can\nbe executed."},
    {Inactive, "INACTIVE", "All of the EventRules are in INACTIVE Status. Any call can be executed."},
    {Deleting, "DELETING", "This NotificationConfiguration is being deleted. Only GET/LIST calls can\nbe executed."},
  )

  # Contains the complete list of fields for a NotificationConfiguration.
  class NotificationConfigurationStructure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the `NotificationConfiguration`
    # resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the `NotificationConfiguration`. Supports RFC 3986's
    # unreserved characters.
    member name : ::String, "name", required: true

    # **Required.**
    # The description of the `NotificationConfiguration`.
    member description : ::String, "description", required: true

    # **Required.**
    # The current status of the `NotificationConfiguration`.
    member status : (AWS::Notifications::NotificationConfigurationStatus | ::String), "status", converter: AWS::Notifications::Converters::NotificationConfigurationStatus, required: true

    # **Required.**
    # The creation time of the `NotificationConfiguration`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The aggregation preference of the `NotificationConfiguration`.
    #
    # - Values: `LONG` Aggregate notifications for long periods of time (12
    #   hours).
    #
    # `SHORT`
    #
    # - Aggregate notifications for short periods of time (5 minutes).
    #
    # `NONE`
    #
    # - Don't aggregate notifications.
    member aggregation_duration : (AWS::Notifications::AggregationDuration | ::String), "aggregationDuration", converter: AWS::Notifications::Converters::AggregationDuration

    # The subtype of the notification configuration.
    member subtype : (AWS::Notifications::NotificationConfigurationSubtype | ::String), "subtype", converter: AWS::Notifications::Converters::NotificationConfigurationSubtype

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::NotificationConfigurationSubtype, NotificationConfigurationSubtype,
    {Account, "ACCOUNT", "Notification configuration created by the account"},
    {AdminManaged, "ADMIN_MANAGED", "Notification configuration managed by an administrator account"},
  )

  # A file attached to a notification event.
  class NotificationEventAttachment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attachment that recipients see.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # The MIME content type of the attachment, for example
    # `application/pdf`.
    member content_type : ::String, "contentType", required: true

    # A temporary URL for downloading the attachment. The URL expires
    # shortly after it's issued.
    member attachment_download_url : ::String, "attachmentDownloadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display_name="
      @display_name.inspect(io)
      io << ", content_type="
      @content_type.inspect(io)
      io << ", attachment_download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes a short summary of a `NotificationEvent`. This is only used
  # when listing notification events.
  class NotificationEventOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of the `NotificationConfiguration`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    # **Required.**
    # The account name containing the `NotificationHub`.
    member related_account : ::String, "relatedAccount", required: true

    # **Required.**
    # The creation time of the `NotificationEvent`.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Refers to a `NotificationEventSummary` object.
    #
    # Similar in structure to `content` in the `GetNotificationEvent`
    # response.
    member notification_event : AWS::Notifications::NotificationEventSummary, "notificationEvent", required: true

    # The `NotificationConfiguration`'s aggregation type.
    #
    # - Values: `AGGREGATE` The notification event is an aggregate
    #   notification. Aggregate notifications summarize grouped events over
    #   a specified time period.
    #
    # `CHILD`
    #
    # - Some `EventRules` are `ACTIVE` and some are `INACTIVE`. Any call can
    #   be run.
    #
    # `NONE`
    #
    # - The notification isn't aggregated.
    member aggregation_event_type : (AWS::Notifications::AggregationEventType | ::String), "aggregationEventType", converter: AWS::Notifications::Converters::AggregationEventType

    # The ARN of the `aggregatedNotificationEventArn` to match.
    member aggregate_notification_event_arn : ::String, "aggregateNotificationEventArn"

    # Provides an aggregated summary data for notification events.
    member aggregation_summary : AWS::Notifications::AggregationSummary, "aggregationSummary"

    # The unique identifier of the organizational unit in the notification
    # event overview.
    member organizational_unit_id : ::String, "organizationalUnitId"

    define_shape_methods
  end

  # A `NotificationEvent` is a notification-focused representation of an
  # event. They contain semantic information used by Channels to create
  # end-user notifications.
  class NotificationEventSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema version of the Notification Event.
    member schema_version : (AWS::Notifications::SchemaVersion | ::String), "schemaVersion", converter: AWS::Notifications::Converters::SchemaVersion, required: true

    # **Required.**
    # The unique identifier for a `NotificationEvent`.
    member id : ::String, "id", required: true

    # **Required.**
    # The source event metadata.
    member source_event_metadata : AWS::Notifications::SourceEventMetadata, "sourceEventMetadata", required: true

    # **Required.**
    member message_components : AWS::Notifications::MessageComponents, "messageComponents", required: true

    # **Required.**
    # The type of event causing the notification.
    #
    # - Values: `ALERT` A notification about an event where something was
    #   triggered, initiated, reopened, deployed, or a threshold was
    #   breached.
    #
    # `WARNING`
    #
    # - A notification about an event where an issue is about to arise. For
    #   example, something is approaching a threshold.
    #
    # `ANNOUNCEMENT`
    #
    # - A notification about an important event. For example, a step in a
    #   workflow or escalation path or that a workflow was updated.
    #
    # `INFORMATIONAL`
    #
    # - A notification about informational messages. For example,
    #   recommendations, service announcements, or reminders.
    member notification_type : (AWS::Notifications::NotificationType | ::String), "notificationType", converter: AWS::Notifications::Converters::NotificationType, required: true

    # **Required.**
    # A list of text values.
    member text_parts : ::Hash(::String, AWS::Notifications::TextPartValue), "textParts", required: true

    # **Required.**
    # A list of media elements.
    member media : ::Array(AWS::Notifications::MediaElement), "media", required: true

    # The source event URL.
    member source_event_detail_url : ::String, "sourceEventDetailUrl"

    # The detailed URL for the source event.
    member source_event_detail_url_display_text : ::String, "sourceEventDetailUrlDisplayText"

    # The assessed nature of the event.
    #
    # - Values: `HEALTHY` All `EventRules` are `ACTIVE` and any call can be
    #   run.
    #
    # `UNHEALTHY`
    #
    # - Some `EventRules` are `ACTIVE` and some are `INACTIVE`. Any call can
    #   be run.
    member event_status : (AWS::Notifications::EventStatus | ::String), "eventStatus", converter: AWS::Notifications::Converters::EventStatus

    # The aggregation type of the `NotificationConfiguration`.
    #
    # - Values: `AGGREGATE` The notification event is an aggregate
    #   notification. Aggregate notifications summarize grouped events over
    #   a specified time period.
    #
    # `CHILD`
    #
    # - Some `EventRules` are `ACTIVE` and some are `INACTIVE`. Any call can
    #   be run.
    #
    # `NONE`
    #
    # - The notification isn't aggregated.
    member aggregation_event_type : (AWS::Notifications::AggregationEventType | ::String), "aggregationEventType", converter: AWS::Notifications::Converters::AggregationEventType

    # If the value of `aggregationEventType` is not `NONE`, this is the
    # Amazon Resource Event (ARN) of the parent aggregate notification.
    #
    # This is omitted if notification isn't aggregated.
    member aggregate_notification_event_arn : ::String, "aggregateNotificationEventArn"

    # Provides additional information about how multiple notifications are
    # grouped.
    member aggregation_summary : AWS::Notifications::AggregationSummary, "aggregationSummary"

    # The notification event start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The end time of the event.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier of the organizational unit associated with the
    # notification event.
    member organizational_unit_id : ::String, "organizationalUnitId"

    define_shape_methods
  end

  # Describes a short summary and metadata for a `NotificationEvent`.
  class NotificationEventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The schema version of the Notification Event.
    member schema_version : (AWS::Notifications::SchemaVersion | ::String), "schemaVersion", converter: AWS::Notifications::Converters::SchemaVersion, required: true

    # **Required.**
    # The source event metadata.
    member source_event_metadata : AWS::Notifications::SourceEventMetadataSummary, "sourceEventMetadata", required: true

    # **Required.**
    # The message components of a notification event.
    member message_components : AWS::Notifications::MessageComponentsSummary, "messageComponents", required: true

    # **Required.**
    # Provides additional information about the current status of the
    # `NotificationEvent`.
    #
    # - Values: `HEALTHY` All `EventRules` are `ACTIVE`.
    #
    # `UNHEALTHY`
    #
    # - Some `EventRules` are `ACTIVE` and some are `INACTIVE`.
    member event_status : (AWS::Notifications::EventStatus | ::String), "eventStatus", converter: AWS::Notifications::Converters::EventStatus, required: true

    # **Required.**
    # The type of event causing the notification.
    #
    # - Values: `ALERT` A notification about an event where something was
    #   triggered, initiated, reopened, deployed, or a threshold was
    #   breached.
    #
    # `WARNING`
    #
    # - A notification about an event where an issue is about to arise. For
    #   example, something is approaching a threshold.
    #
    # `ANNOUNCEMENT`
    #
    # - A notification about an important event. For example, a step in a
    #   workflow or escalation path or that a workflow was updated.
    #
    # `INFORMATIONAL`
    #
    # - A notification about informational messages. For example,
    #   recommendations, service announcements, or reminders.
    member notification_type : (AWS::Notifications::NotificationType | ::String), "notificationType", converter: AWS::Notifications::Converters::NotificationType, required: true

    define_shape_methods
  end

  # Describes an overview of a `NotificationHub`.
  #
  # A `NotificationConfiguration` is an account-level setting used to select
  # the Regions where you want to store, process and replicate your
  # notifications.
  class NotificationHubOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Region of the resource.
    member notification_hub_region : ::String, "notificationHubRegion", required: true

    # **Required.**
    # The status summary of the resource.
    member status_summary : AWS::Notifications::NotificationHubStatusSummary, "statusSummary", required: true

    # **Required.**
    # The date and time the `NotificationHubOverview` was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The most recent time this `NotificationHub` had an `ACTIVE` status.
    member last_activation_time : ::Time, "lastActivationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::NotificationHubStatus, NotificationHubStatus,
    {Active, "ACTIVE", "Incoming Notification Events are being replicated to this Notification\nHub. A Notification Hub with this status can be deregistered."},
    {Registering, "REGISTERING", "Notification Hub is initializing. Cannot deregister a Notification Hub in\nthis status."},
    {Deregistering, "DEREGISTERING", "Notification Hub is being deleted. Cannot register a Notification Hub in\nthe same region as one in this status."},
    {Inactive, "INACTIVE", "Notification Hub is in a failure state. Incoming Notification Events are\nnot being replicated to this Hub."},
  )

  # Provides additional information about the current `NotificationHub`
  # status.
  class NotificationHubStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Status information about the `NotificationHub`.
    #
    # - Values: `ACTIVE` Incoming `NotificationEvents` are replicated to
    #   this `NotificationHub`.
    #
    # `REGISTERING`
    #
    # - The `NotificationConfiguration` is initializing. A
    #   `NotificationConfiguration` with this status can't be deregistered.
    #
    # `DEREGISTERING`
    #
    # - The `NotificationConfiguration` is being deleted. You can't register
    #   additional `NotificationHubs` in the same Region as a
    #   `NotificationConfiguration` with this status.
    member status : (AWS::Notifications::NotificationHubStatus | ::String), "status", converter: AWS::Notifications::Converters::NotificationHubStatus, required: true

    # **Required.**
    # An explanation for the current status.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::NotificationType, NotificationType,
    {Alert, "ALERT", ""},
    {Warning, "WARNING", ""},
    {Announcement, "ANNOUNCEMENT", ""},
    {Informational, "INFORMATIONAL", ""},
  )

  # Orgs Service trust for User Notifications.
  class NotificationsAccessForOrganization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Access Status for the Orgs Service.
    member access_status : (AWS::Notifications::AccessStatus | ::String), "accessStatus", converter: AWS::Notifications::Converters::AccessStatus, required: true

    define_shape_methods
  end

  class RegisterNotificationHubRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Region of the `NotificationHub`.
    member notification_hub_region : ::String, "notificationHubRegion", required: true

    define_shape_methods
  end

  class RegisterNotificationHubResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Region of the `NotificationHub`.
    member notification_hub_region : ::String, "notificationHubRegion", required: true

    # **Required.**
    # Provides additional information about the current `NotificationHub`
    # status information.
    member status_summary : AWS::Notifications::NotificationHubStatusSummary, "statusSummary", required: true

    # **Required.**
    # The date the resource was created.
    member creation_time : ::Time, "creationTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The date the resource was last activated.
    member last_activation_time : ::Time, "lastActivationTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A resource affected by or closely linked to an event.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the resource.
    #
    # At least one id or ARN is required.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the resource. At least one id or ARN
    # is required.
    member arn : ::String, "arn"

    # The URL to the resource's detail page. If a detail page URL is
    # unavailable, it is the URL to an informational page that describes the
    # resource's type.
    member detail_url : ::String, "detailUrl"

    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Array(::String), "tags"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource that wasn't found.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # Request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::SchemaVersion, SchemaVersion,
    {SchemaVersion10, "v1.0", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The type of the resource that exceeds the service quota.
    member resource_type : ::String, "resourceType"

    # The ID of the resource that exceeds the service quota.
    member resource_id : ::String, "resourceId"

    # The code for the service quota exceeded in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member service_code : ::String, "serviceCode"

    # The code for the service quota in [Service
    # Quotas](https://docs.aws.amazon.com/servicequotas/latest/userguide/intro.html).
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Describes the metadata for a source event.
  #
  # For more information, see [Event structure
  # reference](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-events-structure.html)
  # in the *Amazon EventBridge User Guide*.
  class SourceEventMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version of the type of event.
    member event_type_version : ::String, "eventTypeVersion", required: true

    # **Required.**
    # The source event id.
    member source_event_id : ::String, "sourceEventId", required: true

    # **Required.**
    # The primary Amazon Web Services account of `SourceEvent`.
    member related_account : ::String, "relatedAccount", required: true

    # **Required.**
    # The Amazon Web Services service the event originates from. For example
    # `aws.cloudwatch`.
    member source : ::String, "source", required: true

    # **Required.**
    # The date and time the source event occurred. This is based on the
    # Source Event.
    member event_occurrence_time : ::Time, "eventOccurrenceTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The type of event. For example, an Amazon CloudWatch state change.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # A list of resources related to this `NotificationEvent`.
    member related_resources : ::Array(AWS::Notifications::Resource), "relatedResources", required: true

    # The Region the event originated from.
    member event_origin_region : ::String, "eventOriginRegion"

    define_shape_methods
  end

  # Contains metadata about the event that caused the `NotificationEvent`.
  # For other specific values, see `sourceEventMetadata`.
  class SourceEventMetadataSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The matched event source.
    #
    # Must match one of the valid EventBridge sources. Only Amazon Web
    # Services service sourced events are supported. For example, `aws.ec2`
    # and `aws.cloudwatch`. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member source : ::String, "source", required: true

    # **Required.**
    # The event type to match.
    #
    # Must match one of the valid Amazon EventBridge event types. For
    # example, EC2 Instance State-change Notification and Amazon CloudWatch
    # Alarm State Change. For more information, see [Event delivery from
    # Amazon Web Services
    # services](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-service-event.html#eb-service-event-delivery-level)
    # in the *Amazon EventBridge User Guide*.
    member event_type : ::String, "eventType", required: true

    # The Region where the notification originated.
    #
    # Unavailable for aggregated notifications.
    member event_origin_region : ::String, "eventOriginRegion"

    define_shape_methods
  end

  # Provides detailed information about the dimensions used for event
  # summarization and aggregation.
  class SummarizationDimensionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the SummarizationDimensionDetail.
    member name : ::String, "name", required: true

    # **Required.**
    # Value of the property used to summarize aggregated events.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Provides an overview of how data is summarized across different
  # dimensions.
  class SummarizationDimensionOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the summarization dimension.
    member name : ::String, "name", required: true

    # **Required.**
    # Total number of occurrences for this dimension.
    member count : ::Int32, "count", required: true

    # Indicates the sample values found within the dimension.
    member sample_values : ::Array(::String), "sampleValues"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to tag a resource.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # A map of tags assigned to a resource. A tag is a string-to-string map
    # of key-value pairs.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::TextPartType, TextPartType,
    {LocalizedText, "LOCALIZED_TEXT", ""},
    {PlainText, "PLAIN_TEXT", ""},
    {Url, "URL", ""},
    {PortableText, "PORTABLE_TEXT", ""},
  )

  # Describes text information objects containing fields that determine how
  # text part objects are composed.
  class TextPartValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of text part. Determines the usage of all other fields and
    # whether or not they're required.
    member type_ : (AWS::Notifications::TextPartType | ::String), "type", converter: AWS::Notifications::Converters::TextPartType, required: true

    # A short single line description of the link. Must be hyper-linked with
    # the URL itself.
    #
    # Used for text parts with the type `URL`.
    member display_text : ::String, "displayText"

    # A map of locales to the text in that locale.
    member text_by_locale : ::Hash((AWS::Notifications::LocaleCode | ::String), ::String), "textByLocale", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Notifications::LocaleCode, AWS::JSON::IdentityConverter(::String))

    # The URL itself.
    member url : ::String, "url"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # Identifies the service being throttled.
    member service_code : ::String, "serviceCode"

    # Identifies the quota that is being throttled.
    member quota_code : ::String, "quotaCode"

    # The number of seconds a client should wait before retrying the
    # request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to untag a resource.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # **Required.**
    # The tag keys to use to untag a resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEventRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to update the `EventRule`.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # An additional event pattern used to further filter the events this
    # `EventRule` receives.
    #
    # For more information, see [Amazon EventBridge event
    # patterns](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-event-patterns.html)
    # in the *Amazon EventBridge User Guide.*
    member event_pattern : ::String, "eventPattern"

    # A list of Amazon Web Services Regions that sends events to this
    # `EventRule`.
    member regions : ::Array(::String), "regions"

    define_shape_methods
  end

  class UpdateEventRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) to use to update the `EventRule`.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ARN of the `NotificationConfiguration`.
    member notification_configuration_arn : ::String, "notificationConfigurationArn", required: true

    # **Required.**
    # The status of the action by Region.
    member status_summary_by_region : ::Hash(::String, AWS::Notifications::EventRuleStatusSummary), "statusSummaryByRegion", required: true

    define_shape_methods
  end

  class UpdateManagedNotificationChannelAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the
    # `ManagedNotificationConfiguration` whose Channel association property
    # you want to update.
    member managed_notification_configuration_arn : ::String, "managedNotificationConfigurationArn", required: true

    # **Required.**
    # The identifier of the channel association to update. You can specify
    # one of the following:
    #
    # - An Account contact identifier.
    # - A Channel ARN.
    member channel_identifier : ::String, "channelIdentifier", required: true

    # Specifies whether the association is subscribed to sensitive events.
    # The `notifications:SubscribeSensitiveEvents` permission controls
    # access to sensitive events.
    member is_sensitive_events_subscribed : ::Bool, "isSensitiveEventsSubscribed"

    define_shape_methods
  end

  class UpdateManagedNotificationChannelAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNotificationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) used to update the
    # `NotificationConfiguration`.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    # The name of the `NotificationConfiguration`.
    member name : ::String, "name"

    # The description of the `NotificationConfiguration`.
    member description : ::String, "description"

    # The aggregation preference of the `NotificationConfiguration`.
    #
    # - Values: `LONG` Aggregate notifications for long periods of time (12
    #   hours).
    #
    # `SHORT`
    #
    # - Aggregate notifications for short periods of time (5 minutes).
    #
    # `NONE`
    #
    # - Don't aggregate notifications.
    member aggregation_duration : (AWS::Notifications::AggregationDuration | ::String), "aggregationDuration", converter: AWS::Notifications::Converters::AggregationDuration

    define_shape_methods
  end

  class UpdateNotificationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN used to update the `NotificationConfiguration`.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason why your input is considered invalid.
    member reason : (AWS::Notifications::ValidationExceptionReason | ::String), "reason", converter: AWS::Notifications::Converters::ValidationExceptionReason

    # The list of input fields that are invalid.
    member field_list : ::Array(AWS::Notifications::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # This exception is thrown when the notification event fails validation.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Stores information about a field passed inside a request that resulted
  # in an exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name where the invalid entry was detected.
    member name : ::String, "name", required: true

    # **Required.**
    # A message with the reason for the validation exception error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Notifications::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
