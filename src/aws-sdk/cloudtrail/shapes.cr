require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudTrail
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountHasOngoingImportExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when you start a new import and a previous
  # import is still in progress.
  class AccountHasOngoingImportException < ServiceError
    json_error AccountHasOngoingImportExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified account is not found or not
  # part of an organization.
  class AccountNotFoundException < ServiceError
    json_error AccountNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountNotRegisteredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified account is not registered as
  # the CloudTrail delegated administrator.
  class AccountNotRegisteredException < ServiceError
    json_error AccountNotRegisteredExceptionPayload, message: message, message_key: "Message"
  end

  struct AccountRegisteredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the account is already registered as the
  # CloudTrail delegated administrator.
  class AccountRegisteredException < ServiceError
    json_error AccountRegisteredExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies the tags to add to a trail, event data store, dashboard, or
  # channel.
  class AddTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the trail, event data store, dashboard, or
    # channel to which one or more tags will be added.
    #
    # The format of a trail ARN is:
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    #
    # The format of an event data store ARN is:
    # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
    #
    # The format of a dashboard ARN is:
    # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
    #
    # The format of a channel ARN is:
    # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # Contains a list of tags, up to a limit of 50
    member tags_list : ::Array(AWS::CloudTrail::Tag), "TagsList", required: true

    define_shape_methods
  end

  # Returns the objects or data if successful. Otherwise, returns an error.
  class AddTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Advanced event selectors let you create fine-grained selectors for
  # CloudTrail management, data, and network activity events. They help you
  # control costs by logging only those events that are important to you.
  # For more information about configuring advanced event selectors, see the
  # [Logging data
  # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-data-events-with-cloudtrail.html),
  # [Logging network activity
  # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-network-events-with-cloudtrail.html),
  # and [Logging management
  # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-management-events-with-cloudtrail.html)
  # topics in the *CloudTrail User Guide*.
  #
  # You cannot apply both event selectors and advanced event selectors to a
  # trail.
  #
  # For information about configurable advanced event selector fields, see
  # [AdvancedEventSelector](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_AdvancedEventSelector.html)
  # in the *CloudTrail API Reference*.
  class AdvancedEventSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains all selector statements in an advanced event selector.
    member field_selectors : ::Array(AWS::CloudTrail::AdvancedFieldSelector), "FieldSelectors", required: true

    # An optional, descriptive name for an advanced event selector, such as
    # "Log data events for only two S3 buckets".
    member name : ::String, "Name"

    define_shape_methods
  end

  # A single selector statement in an advanced event selector.
  class AdvancedFieldSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A field in a CloudTrail event record on which to filter events to be
    # logged. For event data stores for CloudTrail Insights events, Config
    # configuration items, Audit Manager evidence, or events outside of
    # Amazon Web Services, the field is used only for selecting events as
    # filtering is not supported.
    #
    # For more information, see
    # [AdvancedFieldSelector](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_AdvancedFieldSelector.html)
    # in the *CloudTrail API Reference*.
    #
    # **Note:**
    #
    # Selectors don't support the use of wildcards like `*` . To match
    # multiple values with a single condition, you may use `StartsWith`,
    # `EndsWith`, `NotStartsWith`, or `NotEndsWith` to explicitly match the
    # beginning or end of the event field.
    member field : ::String, "Field", required: true

    # An operator that includes events that match the exact value of the
    # event record field specified as the value of `Field`. This is the only
    # valid operator that you can use with the `readOnly`, `eventCategory`,
    # and `resources.type` fields.
    member equals : ::Array(::String), "Equals"

    # An operator that includes events that match the first few characters
    # of the event record field specified as the value of `Field`.
    member starts_with : ::Array(::String), "StartsWith"

    # An operator that includes events that match the last few characters of
    # the event record field specified as the value of `Field`.
    member ends_with : ::Array(::String), "EndsWith"

    # An operator that excludes events that match the exact value of the
    # event record field specified as the value of `Field`.
    member not_equals : ::Array(::String), "NotEquals"

    # An operator that excludes events that match the first few characters
    # of the event record field specified as the value of `Field`.
    member not_starts_with : ::Array(::String), "NotStartsWith"

    # An operator that excludes events that match the last few characters of
    # the event record field specified as the value of `Field`.
    member not_ends_with : ::Array(::String), "NotEndsWith"

    define_shape_methods
  end

  # An object that contains configuration settings for aggregating events.
  class AggregationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of aggregation templates that can be used to configure event
    # aggregation.
    member templates : ::Array((AWS::CloudTrail::Template | ::String)), "Templates", converter: ::JSON::ArrayConverter(AWS::CloudTrail::Converters::Template), required: true

    # **Required.**
    # Specifies the event category for which aggregation should be
    # performed.
    member event_category : (AWS::CloudTrail::EventCategoryAggregation | ::String), "EventCategory", converter: AWS::CloudTrail::Converters::EventCategoryAggregation, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::BillingMode, BillingMode,
    {ExtendableRetentionPricing, "EXTENDABLE_RETENTION_PRICING", ""},
    {FixedRetentionPricing, "FIXED_RETENTION_PRICING", ""},
  )

  class CancelQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** EventDataStore is no longer required by
    # CancelQueryRequest
    #
    # The ARN (or the ID suffix of the ARN) of an event data store on which
    # the specified query is running.
    member event_data_store : ::String, "EventDataStore"

    # **Required.**
    # The ID of the query that you want to cancel. The `QueryId` comes from
    # the response of a `StartQuery` operation.
    member query_id : ::String, "QueryId", required: true

    # The account ID of the event data store owner.
    member event_data_store_owner_account_id : ::String, "EventDataStoreOwnerAccountId"

    define_shape_methods
  end

  class CancelQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the canceled query.
    member query_id : ::String, "QueryId", required: true

    # **Required.**
    # Shows the status of a query after a `CancelQuery` request. Typically,
    # the values shown are either `RUNNING` or `CANCELLED`.
    member query_status : (AWS::CloudTrail::QueryStatus | ::String), "QueryStatus", converter: AWS::CloudTrail::Converters::QueryStatus, required: true

    # The account ID of the event data store owner.
    member event_data_store_owner_account_id : ::String, "EventDataStoreOwnerAccountId"

    define_shape_methods
  end

  struct CannotDelegateManagementAccountExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the management account of an organization
  # is registered as the CloudTrail delegated administrator.
  class CannotDelegateManagementAccountException < ServiceError
    json_error CannotDelegateManagementAccountExceptionPayload, message: message, message_key: "Message"
  end

  # Contains information about a returned CloudTrail channel.
  class Channel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a channel.
    member channel_arn : ::String, "ChannelArn"

    # The name of the CloudTrail channel. For service-linked channels, the
    # name is `aws-service-channel/service-name/custom-suffix` where
    # `service-name` represents the name of the Amazon Web Services service
    # that created the channel and `custom-suffix` represents the suffix
    # created by the Amazon Web Services service.
    member name : ::String, "Name"

    define_shape_methods
  end

  struct ChannelARNInvalidExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified value of `ChannelARN` is not
  # valid.
  class ChannelARNInvalidException < ServiceError
    json_error ChannelARNInvalidExceptionPayload, message: message, message_key: "Message"
  end

  struct ChannelAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided channel already exists.
  class ChannelAlreadyExistsException < ServiceError
    json_error ChannelAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ChannelExistsForEDSExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified event data store cannot yet
  # be deleted because it is in use by a channel.
  class ChannelExistsForEDSException < ServiceError
    json_error ChannelExistsForEDSExceptionPayload, message: message, message_key: "Message"
  end

  struct ChannelMaxLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the maximum number of channels limit is
  # exceeded.
  class ChannelMaxLimitExceededException < ServiceError
    json_error ChannelMaxLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ChannelNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when CloudTrail cannot find the specified
  # channel.
  class ChannelNotFoundException < ServiceError
    json_error ChannelNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct CloudTrailARNInvalidExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when an operation is called with an ARN that is
  # not valid.
  #
  # The following is the format of a trail ARN:
  # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
  #
  # The following is the format of an event data store ARN:
  # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
  #
  # The following is the format of a dashboard ARN:
  # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
  #
  # The following is the format of a channel ARN:
  # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
  class CloudTrailARNInvalidException < ServiceError
    json_error CloudTrailARNInvalidExceptionPayload, message: message, message_key: "Message"
  end

  struct CloudTrailAccessNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when trusted access has not been enabled
  # between CloudTrail and Organizations. For more information, see [How to
  # enable or disable trusted
  # access](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services.html#orgs_how-to-enable-disable-trusted-access)
  # in the *Organizations User Guide* and [Prepare For Creating a Trail For
  # Your
  # Organization](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/creating-an-organizational-trail-prepare.html)
  # in the *CloudTrail User Guide*.
  class CloudTrailAccessNotEnabledException < ServiceError
    json_error CloudTrailAccessNotEnabledExceptionPayload, message: message, message_key: "Message"
  end

  struct CloudTrailInvalidClientTokenIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when a call results in the
  # `InvalidClientTokenId` error code. This can occur when you are creating
  # or updating a trail to send notifications to an Amazon SNS topic that is
  # in a suspended Amazon Web Services account.
  class CloudTrailInvalidClientTokenIdException < ServiceError
    json_error CloudTrailInvalidClientTokenIdExceptionPayload, message: message, message_key: "Message"
  end

  struct CloudWatchLogsDeliveryUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Cannot set a CloudWatch Logs delivery for this Region.
  class CloudWatchLogsDeliveryUnavailableException < ServiceError
    json_error CloudWatchLogsDeliveryUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You are trying to update a resource when another request is in progress.
  # Allow sufficient wait time for the previous request to complete, then
  # retry your request.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "Message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified resource is not ready for an
  # operation. This can occur when you try to run an operation on a resource
  # before CloudTrail has time to fully load the resource, or because
  # another operation is modifying the resource. If this exception occurs,
  # wait a few minutes, and then try the operation again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # An object that contains information types to be included in CloudTrail
  # enriched events.
  class ContextKeySelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of the event record field in ContextKeySelector.
    # Valid values include RequestContext, TagContext.
    member type_ : (AWS::CloudTrail::Type | ::String), "Type", converter: AWS::CloudTrail::Converters::Type, required: true

    # **Required.**
    # A list of keys defined by Type to be included in CloudTrail enriched
    # events.
    member equals : ::Array(::String), "Equals", required: true

    define_shape_methods
  end

  class CreateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the channel.
    member name : ::String, "Name", required: true

    # **Required.**
    # The name of the partner or external event source. You cannot change
    # this name after you create the channel. A maximum of one channel is
    # allowed per source.
    #
    # A source can be either `Custom` for all valid non-Amazon Web Services
    # events, or the name of a partner event source. For information about
    # the source names for available partners, see [Additional information
    # about integration
    # partners](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-event-data-store-integration.html#cloudtrail-lake-partner-information)
    # in the CloudTrail User Guide.
    member source : ::String, "Source", required: true

    # **Required.**
    # One or more event data stores to which events arriving through a
    # channel will be logged.
    member destinations : ::Array(AWS::CloudTrail::Destination), "Destinations", required: true

    member tags : ::Array(AWS::CloudTrail::Tag), "Tags"

    define_shape_methods
  end

  class CreateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the new channel.
    member channel_arn : ::String, "ChannelArn"

    # The name of the new channel.
    member name : ::String, "Name"

    # The partner or external event source name.
    member source : ::String, "Source"

    # The event data stores that log the events arriving through the
    # channel.
    member destinations : ::Array(AWS::CloudTrail::Destination), "Destinations"

    member tags : ::Array(AWS::CloudTrail::Tag), "Tags"

    define_shape_methods
  end

  class CreateDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dashboard. The name must be unique to your account.
    #
    # To create the Highlights dashboard, the name must be
    # `AWSCloudTrail-Highlights`.
    member name : ::String, "Name", required: true

    # The refresh schedule configuration for the dashboard.
    #
    # To create the Highlights dashboard, you must set a refresh schedule
    # and set the `Status` to `ENABLED`. The `Unit` for the refresh schedule
    # must be `HOURS` and the `Value` must be `6`.
    member refresh_schedule : AWS::CloudTrail::RefreshSchedule, "RefreshSchedule"

    member tags_list : ::Array(AWS::CloudTrail::Tag), "TagsList"

    # Specifies whether termination protection is enabled for the dashboard.
    # If termination protection is enabled, you cannot delete the dashboard
    # until termination protection is disabled.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    # An array of widgets for a custom dashboard. A custom dashboard can
    # have a maximum of ten widgets.
    #
    # You do not need to specify widgets for the Highlights dashboard.
    member widgets : ::Array(AWS::CloudTrail::RequestWidget), "Widgets"

    define_shape_methods
  end

  class CreateDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the dashboard.
    member dashboard_arn : ::String, "DashboardArn"

    # The name of the dashboard.
    member name : ::String, "Name"

    # The dashboard type.
    member type_ : (AWS::CloudTrail::DashboardType | ::String), "Type", converter: AWS::CloudTrail::Converters::DashboardType

    # An array of widgets for the dashboard.
    member widgets : ::Array(AWS::CloudTrail::Widget), "Widgets"

    member tags_list : ::Array(AWS::CloudTrail::Tag), "TagsList"

    # The refresh schedule for the dashboard, if configured.
    member refresh_schedule : AWS::CloudTrail::RefreshSchedule, "RefreshSchedule"

    # Indicates whether termination protection is enabled for the dashboard.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    define_shape_methods
  end

  class CreateEventDataStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the event data store.
    member name : ::String, "Name", required: true

    # The advanced event selectors to use to select the events for the data
    # store. You can configure up to five advanced event selectors for each
    # event data store.
    #
    # For more information about how to use advanced event selectors to log
    # CloudTrail events, see [Log events by using advanced event
    # selectors](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-data-events-with-cloudtrail.html#creating-data-event-selectors-advanced)
    # in the CloudTrail User Guide.
    #
    # For more information about how to use advanced event selectors to
    # include Config configuration items in your event data store, see
    # [Create an event data store for Config configuration
    # items](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/lake-eds-cli.html#lake-cli-create-eds-config)
    # in the CloudTrail User Guide.
    #
    # For more information about how to use advanced event selectors to
    # include events outside of Amazon Web Services events in your event
    # data store, see [Create an integration to log events from outside
    # Amazon Web
    # Services](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/lake-integrations-cli.html#lake-cli-create-integration)
    # in the CloudTrail User Guide.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    # Specifies whether the event data store includes events from all
    # Regions, or only from the Region in which the event data store is
    # created.
    member multi_region_enabled : ::Bool, "MultiRegionEnabled"

    # Specifies whether an event data store collects events logged for an
    # organization in Organizations.
    member organization_enabled : ::Bool, "OrganizationEnabled"

    # The retention period of the event data store, in days. If
    # `BillingMode` is set to `EXTENDABLE_RETENTION_PRICING`, you can set a
    # retention period of up to 3653 days, the equivalent of 10 years. If
    # `BillingMode` is set to `FIXED_RETENTION_PRICING`, you can set a
    # retention period of up to 2557 days, the equivalent of seven years.
    #
    # CloudTrail Lake determines whether to retain an event by checking if
    # the `eventTime` of the event is within the specified retention period.
    # For example, if you set a retention period of 90 days, CloudTrail will
    # remove events when the `eventTime` is older than 90 days.
    #
    # **Note:**
    #
    # If you plan to copy trail events to this event data store, we
    # recommend that you consider both the age of the events that you want
    # to copy as well as how long you want to keep the copied events in your
    # event data store. For example, if you copy trail events that are 5
    # years old and specify a retention period of 7 years, the event data
    # store will retain those events for two years.
    member retention_period : ::Int32, "RetentionPeriod"

    # Specifies whether termination protection is enabled for the event data
    # store. If termination protection is enabled, you cannot delete the
    # event data store until termination protection is disabled.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    member tags_list : ::Array(AWS::CloudTrail::Tag), "TagsList"

    # Specifies the KMS key ID to use to encrypt the events delivered by
    # CloudTrail. The value can be an alias name prefixed by `alias/`, a
    # fully specified ARN to an alias, a fully specified ARN to a key, or a
    # globally unique identifier.
    #
    # **Important:**
    #
    # Disabling or deleting the KMS key, or removing CloudTrail permissions
    # on the key, prevents CloudTrail from logging events to the event data
    # store, and prevents users from querying the data in the event data
    # store that was encrypted with the key. After you associate an event
    # data store with a KMS key, the KMS key cannot be removed or changed.
    # Before you disable or delete a KMS key that you are using with an
    # event data store, delete or back up your event data store.
    #
    # CloudTrail also supports KMS multi-Region keys. For more information
    # about multi-Region keys, see [Using multi-Region
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html)
    # in the *Key Management Service Developer Guide*.
    #
    # Examples:
    #
    # - `alias/MyAliasName`
    # - `arn:aws:kms:us-east-2:123456789012:alias/MyAliasName`
    # - `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    # - `12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies whether the event data store should start ingesting live
    # events. The default is true.
    member start_ingestion : ::Bool, "StartIngestion"

    # The billing mode for the event data store determines the cost for
    # ingesting events and the default and maximum retention period for the
    # event data store.
    #
    # The following are the possible values:
    #
    # - `EXTENDABLE_RETENTION_PRICING` - This billing mode is generally
    #   recommended if you want a flexible retention period of up to 3653
    #   days (about 10 years). The default retention period for this billing
    #   mode is 366 days.
    # - `FIXED_RETENTION_PRICING` - This billing mode is recommended if you
    #   expect to ingest more than 25 TB of event data per month and need a
    #   retention period of up to 2557 days (about 7 years). The default
    #   retention period for this billing mode is 2557 days.
    #
    # The default value is `EXTENDABLE_RETENTION_PRICING`.
    #
    # For more information about CloudTrail pricing, see [CloudTrail
    # Pricing](http://aws.amazon.com/cloudtrail/pricing/) and [Managing
    # CloudTrail Lake
    # costs](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-manage-costs.html).
    member billing_mode : (AWS::CloudTrail::BillingMode | ::String), "BillingMode", converter: AWS::CloudTrail::Converters::BillingMode

    define_shape_methods
  end

  class CreateEventDataStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the event data store.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The name of the event data store.
    member name : ::String, "Name"

    # The status of event data store creation.
    member status : (AWS::CloudTrail::EventDataStoreStatus | ::String), "Status", converter: AWS::CloudTrail::Converters::EventDataStoreStatus

    # The advanced event selectors that were used to select the events for
    # the data store.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    # Indicates whether the event data store collects events from all
    # Regions, or only from the Region in which it was created.
    member multi_region_enabled : ::Bool, "MultiRegionEnabled"

    # Indicates whether an event data store is collecting logged events for
    # an organization in Organizations.
    member organization_enabled : ::Bool, "OrganizationEnabled"

    # The retention period of an event data store, in days.
    member retention_period : ::Int32, "RetentionPeriod"

    # Indicates whether termination protection is enabled for the event data
    # store.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    member tags_list : ::Array(AWS::CloudTrail::Tag), "TagsList"

    # The timestamp that shows when the event data store was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that shows when an event data store was updated, if
    # applicable. `UpdatedTimestamp` is always either the same or newer than
    # the time shown in `CreatedTimestamp`.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the KMS key ID that encrypts the events delivered by
    # CloudTrail. The value is a fully specified ARN to a KMS key in the
    # following format.
    #
    # `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # The billing mode for the event data store.
    member billing_mode : (AWS::CloudTrail::BillingMode | ::String), "BillingMode", converter: AWS::CloudTrail::Converters::BillingMode

    define_shape_methods
  end

  # Specifies the settings for each trail.
  class CreateTrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the trail. The name must meet the following
    # requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), periods (.),
    #   underscores (_), or dashes (-)
    # - Start with a letter or number, and end with a letter or number
    # - Be between 3 and 128 characters
    # - Have no adjacent periods, underscores or dashes. Names like
    #   `my-_namespace` and `my--namespace` are not valid.
    # - Not be in IP address format (for example, 192.168.5.4)
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies the name of the Amazon S3 bucket designated for publishing
    # log files. For information about bucket naming rules, see [Bucket
    # naming
    # rules](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html)
    # in the *Amazon Simple Storage Service User Guide*.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    # Specifies the Amazon S3 key prefix that comes after the name of the
    # bucket you have designated for log file delivery. For more
    # information, see [Finding Your CloudTrail Log
    # Files](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/get-and-view-cloudtrail-log-files.html#cloudtrail-find-log-files).
    # The maximum length is 200 characters.
    member s3_key_prefix : ::String, "S3KeyPrefix"

    # Specifies the name or ARN of the Amazon SNS topic defined for
    # notification of log file delivery. The maximum length is 256
    # characters.
    member sns_topic_name : ::String, "SnsTopicName"

    # Specifies whether the trail is publishing events from global services
    # such as IAM to the log files. Setting this value to `true` only
    # delivers global service events to the trail if the trail is
    # multi-Region or if the trail's home Region is the partition leader
    # Region (for example, us-east-1).
    member include_global_service_events : ::Bool, "IncludeGlobalServiceEvents"

    # Specifies whether the trail is created in the current Region or in all
    # Regions. The default is false, which creates a trail only in the
    # Region where you are signed in. As a best practice, consider creating
    # trails that log events in all Regions.
    member is_multi_region_trail : ::Bool, "IsMultiRegionTrail"

    # Specifies whether log file integrity validation is enabled. The
    # default is false.
    #
    # **Note:**
    #
    # When you disable log file integrity validation, the chain of digest
    # files is broken after one hour. CloudTrail does not create digest
    # files for log files that were delivered during a period in which log
    # file integrity validation was disabled. For example, if you enable log
    # file integrity validation at noon on January 1, disable it at noon on
    # January 2, and re-enable it at noon on January 10, digest files will
    # not be created for the log files delivered from noon on January 2 to
    # noon on January 10. The same applies whenever you stop CloudTrail
    # logging or delete a trail.
    member enable_log_file_validation : ::Bool, "EnableLogFileValidation"

    # Specifies a log group name using an Amazon Resource Name (ARN), a
    # unique identifier that represents the log group to which CloudTrail
    # logs will be delivered. You must use a log group that exists in your
    # account.
    #
    # Not required unless you specify `CloudWatchLogsRoleArn`.
    member cloud_watch_logs_log_group_arn : ::String, "CloudWatchLogsLogGroupArn"

    # Specifies the role for the CloudWatch Logs endpoint to assume to write
    # to a user's log group. You must use a role that exists in your
    # account.
    member cloud_watch_logs_role_arn : ::String, "CloudWatchLogsRoleArn"

    # Specifies the KMS key ID to use to encrypt the logs and digest files
    # delivered by CloudTrail. The value can be an alias name prefixed by
    # `alias/`, a fully specified ARN to an alias, a fully specified ARN to
    # a key, or a globally unique identifier.
    #
    # CloudTrail also supports KMS multi-Region keys. For more information
    # about multi-Region keys, see [Using multi-Region
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html)
    # in the *Key Management Service Developer Guide*.
    #
    # Examples:
    #
    # - `alias/MyAliasName`
    # - `arn:aws:kms:us-east-2:123456789012:alias/MyAliasName`
    # - `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    # - `12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies whether the trail is created for all accounts in an
    # organization in Organizations, or only for the current Amazon Web
    # Services account. The default is false, and cannot be true unless the
    # call is made on behalf of an Amazon Web Services account that is the
    # management account or delegated administrator account for an
    # organization in Organizations.
    member is_organization_trail : ::Bool, "IsOrganizationTrail"

    member tags_list : ::Array(AWS::CloudTrail::Tag), "TagsList"

    # Specifies whether recursive logging is enabled for the trail. If you
    # set `RecursiveLogging` to `false`, CloudTrail suppresses events
    # generated by CloudTrail when it delivers log files to your trail's
    # destinations, including Amazon S3 and CloudWatch Logs. The default
    # value is `true`.
    member recursive_logging : ::Bool, "RecursiveLogging"

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class CreateTrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the name of the trail.
    member name : ::String, "Name"

    # Specifies the name of the Amazon S3 bucket designated for publishing
    # log files.
    member s3_bucket_name : ::String, "S3BucketName"

    # Specifies the Amazon S3 key prefix that comes after the name of the
    # bucket you have designated for log file delivery. For more
    # information, see [Finding Your CloudTrail Log
    # Files](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/get-and-view-cloudtrail-log-files.html#cloudtrail-find-log-files).
    member s3_key_prefix : ::String, "S3KeyPrefix"

    # **Deprecated.**
    #
    # This field is no longer in use. Use `SnsTopicARN`.
    member sns_topic_name : ::String, "SnsTopicName"

    # Specifies the ARN of the Amazon SNS topic that CloudTrail uses to send
    # notifications when log files are delivered. The format of a topic ARN
    # is:
    #
    # `arn:aws:sns:us-east-2:123456789012:MyTopic`
    member sns_topic_arn : ::String, "SnsTopicARN"

    # Specifies whether the trail is publishing events from global services
    # such as IAM to the log files. Setting this value to `true` only
    # delivers global service events to the trail if the trail is
    # multi-Region or if the trail's home Region is the partition leader
    # Region (for example, us-east-1).
    member include_global_service_events : ::Bool, "IncludeGlobalServiceEvents"

    # Specifies whether the trail exists in one Region or in all Regions.
    member is_multi_region_trail : ::Bool, "IsMultiRegionTrail"

    # Specifies the ARN of the trail that was created. The format of a trail
    # ARN is:
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member trail_arn : ::String, "TrailARN"

    # Specifies whether log file integrity validation is enabled.
    member log_file_validation_enabled : ::Bool, "LogFileValidationEnabled"

    # Specifies the Amazon Resource Name (ARN) of the log group to which
    # CloudTrail logs will be delivered.
    member cloud_watch_logs_log_group_arn : ::String, "CloudWatchLogsLogGroupArn"

    # Specifies the role for the CloudWatch Logs endpoint to assume to write
    # to a user's log group.
    member cloud_watch_logs_role_arn : ::String, "CloudWatchLogsRoleArn"

    # Specifies the KMS key ID that encrypts the events delivered by
    # CloudTrail. The value is a fully specified ARN to a KMS key in the
    # following format.
    #
    # `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies whether the trail is an organization trail.
    member is_organization_trail : ::Bool, "IsOrganizationTrail"

    # Specifies whether recursive logging is enabled for the trail.
    member recursive_logging : ::Bool, "RecursiveLogging"

    define_shape_methods
  end

  # Provides information about a CloudTrail Lake dashboard.
  class DashboardDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the dashboard.
    member dashboard_arn : ::String, "DashboardArn"

    # The type of dashboard.
    member type_ : (AWS::CloudTrail::DashboardType | ::String), "Type", converter: AWS::CloudTrail::Converters::DashboardType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::DashboardStatus, DashboardStatus,
    {Creating, "CREATING", ""},
    {Created, "CREATED", ""},
    {Updating, "UPDATING", ""},
    {Updated, "UPDATED", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::DashboardType, DashboardType,
    {Managed, "MANAGED", ""},
    {Custom, "CUSTOM", ""},
  )

  # You can configure the `DataResource` in an `EventSelector` to log data
  # events for the following three resource types:
  #
  # - `AWS::DynamoDB::Table`
  # - `AWS::Lambda::Function`
  # - `AWS::S3::Object`
  #
  # To log data events for all other resource types including objects stored
  # in [directory
  # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/directory-buckets-overview.html),
  # you must use
  # [AdvancedEventSelectors](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_AdvancedEventSelector.html).
  # You must also use `AdvancedEventSelectors` if you want to filter on the
  # `eventName` field.
  #
  # Configure the `DataResource` to specify the resource type and resource
  # ARNs for which you want to log data events.
  #
  # **Note:**
  #
  # The total number of allowed data resources is 250. This number can be
  # distributed between 1 and 5 event selectors, but the total cannot exceed
  # 250 across all selectors for the trail.
  #
  # The following example demonstrates how logging works when you configure
  # logging of all data events for a general purpose bucket named
  # `amzn-s3-demo-bucket1`. In this example, the CloudTrail user specified
  # an empty prefix, and the option to log both `Read` and `Write` data
  # events.
  #
  # - A user uploads an image file to `amzn-s3-demo-bucket1`.
  # - The `PutObject` API operation is an Amazon S3 object-level API. It is
  #   recorded as a data event in CloudTrail. Because the CloudTrail user
  #   specified an S3 bucket with an empty prefix, events that occur on any
  #   object in that bucket are logged. The trail processes and logs the
  #   event.
  # - A user uploads an object to an Amazon S3 bucket named
  #   `arn:aws:s3:::amzn-s3-demo-bucket1`.
  # - The `PutObject` API operation occurred for an object in an S3 bucket
  #   that the CloudTrail user didn't specify for the trail. The trail
  #   doesn’t log the event.
  #
  # The following example demonstrates how logging works when you configure
  # logging of Lambda data events for a Lambda function named
  # *MyLambdaFunction*, but not for all Lambda functions.
  #
  # - A user runs a script that includes a call to the *MyLambdaFunction*
  #   function and the *MyOtherLambdaFunction* function.
  # - The `Invoke` API operation on *MyLambdaFunction* is an Lambda API. It
  #   is recorded as a data event in CloudTrail. Because the CloudTrail user
  #   specified logging data events for *MyLambdaFunction*, any invocations
  #   of that function are logged. The trail processes and logs the event.
  # - The `Invoke` API operation on *MyOtherLambdaFunction* is an Lambda
  #   API. Because the CloudTrail user did not specify logging data events
  #   for all Lambda functions, the `Invoke` operation for
  #   *MyOtherLambdaFunction* does not match the function specified for the
  #   trail. The trail doesn’t log the event.
  class DataResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type in which you want to log data events. You can
    # specify the following *basic* event selector resource types:
    #
    # - `AWS::DynamoDB::Table`
    # - `AWS::Lambda::Function`
    # - `AWS::S3::Object`
    #
    # Additional resource types are available through *advanced* event
    # selectors. For more information, see
    # [AdvancedEventSelector](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_AdvancedEventSelector.html).
    member type_ : ::String, "Type"

    # An array of Amazon Resource Name (ARN) strings or partial ARN strings
    # for the specified resource type.
    #
    # - To log data events for all objects in all S3 buckets in your Amazon
    #   Web Services account, specify the prefix as `arn:aws:s3`. This also
    #   enables logging of data event activity performed by any user or role
    #   in your Amazon Web Services account, even if that activity is
    #   performed on a bucket that belongs to another Amazon Web Services
    #   account.
    # - To log data events for all objects in an S3 bucket, specify the
    #   bucket and an empty object prefix such as
    #   `arn:aws:s3:::amzn-s3-demo-bucket1/`. The trail logs data events for
    #   all objects in this S3 bucket.
    # - To log data events for specific objects, specify the S3 bucket and
    #   object prefix such as
    #   `arn:aws:s3:::amzn-s3-demo-bucket1/example-images`. The trail logs
    #   data events for objects in this S3 bucket that match the prefix.
    # - To log data events for all Lambda functions in your Amazon Web
    #   Services account, specify the prefix as `arn:aws:lambda`. This also
    #   enables logging of `Invoke` activity performed by any user or role
    #   in your Amazon Web Services account, even if that activity is
    #   performed on a function that belongs to another Amazon Web Services
    #   account.
    # - To log data events for a specific Lambda function, specify the
    #   function ARN. Lambda function ARNs are exact. For example, if you
    #   specify a function ARN
    #   *arn:aws:lambda:us-west-2:111111111111:function:helloworld*, data
    #   events will only be logged for
    #   *arn:aws:lambda:us-west-2:111111111111:function:helloworld*. They
    #   will not be logged for
    #   *arn:aws:lambda:us-west-2:111111111111:function:helloworld2*.
    # - To log data events for all DynamoDB tables in your Amazon Web
    #   Services account, specify the prefix as `arn:aws:dynamodb`.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  struct DelegatedAdminAccountLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the maximum number of CloudTrail delegated
  # administrators is reached.
  class DelegatedAdminAccountLimitExceededException < ServiceError
    json_error DelegatedAdminAccountLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or the `UUID` value of the channel that you want to delete.
    member channel : ::String, "Channel", required: true

    define_shape_methods
  end

  class DeleteChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN for the dashboard.
    member dashboard_id : ::String, "DashboardId", required: true

    define_shape_methods
  end

  class DeleteDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEventDataStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or the ID suffix of the ARN) of the event data store to
    # delete.
    member event_data_store : ::String, "EventDataStore", required: true

    define_shape_methods
  end

  class DeleteEventDataStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudTrail event data store,
    # dashboard, or channel you're deleting the resource-based policy from.
    #
    # Example event data store ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
    #
    # Example dashboard ARN format:
    # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
    #
    # Example channel ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request that specifies the name of a trail to delete.
  class DeleteTrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name or the CloudTrail ARN of the trail to be deleted.
    # The following is the format of a trail ARN.
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class DeleteTrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::DeliveryStatus, DeliveryStatus,
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {FailedSigningFile, "FAILED_SIGNING_FILE", ""},
    {Pending, "PENDING", ""},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", ""},
    {AccessDenied, "ACCESS_DENIED", ""},
    {AccessDeniedSigningFile, "ACCESS_DENIED_SIGNING_FILE", ""},
    {Cancelled, "CANCELLED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Removes CloudTrail delegated administrator permissions from a specified
  # member account in an organization that is currently designated as a
  # delegated administrator.
  class DeregisterOrganizationDelegatedAdminRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A delegated administrator account ID. This is a member account in an
    # organization that is currently designated as a delegated
    # administrator.
    member delegated_admin_account_id : ::String, "DelegatedAdminAccountId", required: true

    define_shape_methods
  end

  # Returns the following response if successful. Otherwise, returns an
  # error.
  class DeregisterOrganizationDelegatedAdminResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** EventDataStore is no longer required by
    # DescribeQueryRequest
    #
    # The ARN (or the ID suffix of the ARN) of an event data store on which
    # the specified query was run.
    member event_data_store : ::String, "EventDataStore"

    # The query ID.
    member query_id : ::String, "QueryId"

    # The alias that identifies a query template.
    member query_alias : ::String, "QueryAlias"

    # The ID of the dashboard refresh.
    member refresh_id : ::String, "RefreshId"

    # The account ID of the event data store owner.
    member event_data_store_owner_account_id : ::String, "EventDataStoreOwnerAccountId"

    define_shape_methods
  end

  class DescribeQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the query.
    member query_id : ::String, "QueryId"

    # The SQL code of a query.
    member query_string : ::String, "QueryString"

    # The status of a query. Values for `QueryStatus` include `QUEUED`,
    # `RUNNING`, `FINISHED`, `FAILED`, `TIMED_OUT`, or `CANCELLED`
    member query_status : (AWS::CloudTrail::QueryStatus | ::String), "QueryStatus", converter: AWS::CloudTrail::Converters::QueryStatus

    # Metadata about a query, including the number of events that were
    # matched, the total number of events scanned, the query run time in
    # milliseconds, and the query's creation time.
    member query_statistics : AWS::CloudTrail::QueryStatisticsForDescribeQuery, "QueryStatistics"

    # The error message returned if a query failed.
    member error_message : ::String, "ErrorMessage"

    # The URI for the S3 bucket where CloudTrail delivered query results, if
    # applicable.
    member delivery_s3_uri : ::String, "DeliveryS3Uri"

    # The delivery status.
    member delivery_status : (AWS::CloudTrail::DeliveryStatus | ::String), "DeliveryStatus", converter: AWS::CloudTrail::Converters::DeliveryStatus

    # The prompt used for a generated query. For information about generated
    # queries, see [Create CloudTrail Lake queries from natural language
    # prompts](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/lake-query-generator.html)
    # in the *CloudTrail* user guide.
    member prompt : ::String, "Prompt"

    # The account ID of the event data store owner.
    member event_data_store_owner_account_id : ::String, "EventDataStoreOwnerAccountId"

    define_shape_methods
  end

  # Returns information about the trail.
  class DescribeTrailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a list of trail names, trail ARNs, or both, of the trails to
    # describe. The format of a trail ARN is:
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    #
    # If an empty list is specified, information for the trail in the
    # current Region is returned.
    #
    # - If an empty list is specified and `IncludeShadowTrails` is false,
    #   then information for all trails in the current Region is returned.
    # - If an empty list is specified and IncludeShadowTrails is null or
    #   true, then information for all trails in the current Region and any
    #   associated shadow trails in other Regions is returned.
    #
    # **Note:**
    #
    # If one or more trail names are specified, information is returned only
    # if the names match the names of trails belonging only to the current
    # Region and current account. To return information about a trail in
    # another Region, you must specify its trail ARN.
    member trail_name_list : ::Array(::String), "trailNameList"

    # Specifies whether to include shadow trails in the response. A shadow
    # trail is the replication in a Region of a trail that was created in a
    # different Region, or in the case of an organization trail, the
    # replication of an organization trail in member accounts. If you do not
    # include shadow trails, organization trails in a member account and
    # Region replication trails will not be returned. The default is true.
    member include_shadow_trails : ::Bool, "includeShadowTrails"

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class DescribeTrailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of trail objects. Trail objects with string values are only
    # returned if values for the objects exist in a trail's configuration.
    # For example, `SNSTopicName` and `SNSTopicARN` are only returned in
    # results if a trail is configured to send SNS notifications. Similarly,
    # `KMSKeyId` only appears in results if a trail's log files are
    # encrypted with KMS customer managed keys.
    member trail_list : ::Array(AWS::CloudTrail::Trail), "trailList"

    define_shape_methods
  end

  # Contains information about the destination receiving events.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of destination for events arriving from a channel. For
    # channels used for a CloudTrail Lake integration, the value is
    # `EVENT_DATA_STORE`. For service-linked channels, the value is
    # `AWS_SERVICE`.
    member type_ : (AWS::CloudTrail::DestinationType | ::String), "Type", converter: AWS::CloudTrail::Converters::DestinationType, required: true

    # **Required.**
    # For channels used for a CloudTrail Lake integration, the location is
    # the ARN of an event data store that receives events from a channel.
    # For service-linked channels, the location is the name of the Amazon
    # Web Services service.
    member location : ::String, "Location", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::DestinationType, DestinationType,
    {EventDataStore, "EVENT_DATA_STORE", ""},
    {AwsService, "AWS_SERVICE", ""},
  )

  class DisableFederationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or ID suffix of the ARN) of the event data store for which
    # you want to disable Lake query federation.
    member event_data_store : ::String, "EventDataStore", required: true

    define_shape_methods
  end

  class DisableFederationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the event data store for which you disabled Lake query
    # federation.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The federation status.
    member federation_status : (AWS::CloudTrail::FederationStatus | ::String), "FederationStatus", converter: AWS::CloudTrail::Converters::FederationStatus

    define_shape_methods
  end

  class EnableFederationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or ID suffix of the ARN) of the event data store for which
    # you want to enable Lake query federation.
    member event_data_store : ::String, "EventDataStore", required: true

    # **Required.**
    # The ARN of the federation role to use for the event data store. Amazon
    # Web Services services like Lake Formation use this federation role to
    # access data for the federated event data store. The federation role
    # must exist in your account and provide the [required minimum
    # permissions](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-federation.html#query-federation-permissions-role).
    member federation_role_arn : ::String, "FederationRoleArn", required: true

    define_shape_methods
  end

  class EnableFederationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the event data store for which you enabled Lake query
    # federation.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The federation status.
    member federation_status : (AWS::CloudTrail::FederationStatus | ::String), "FederationStatus", converter: AWS::CloudTrail::Converters::FederationStatus

    # The ARN of the federation role.
    member federation_role_arn : ::String, "FederationRoleArn"

    define_shape_methods
  end

  # Contains information about an event that was returned by a lookup
  # request. The result includes a representation of a CloudTrail event.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CloudTrail ID of the event returned.
    member event_id : ::String, "EventId"

    # The name of the event returned.
    member event_name : ::String, "EventName"

    # Information about whether the event is a write event or a read event.
    member read_only : ::String, "ReadOnly"

    # The Amazon Web Services access key ID that was used to sign the
    # request. If the request was made with temporary security credentials,
    # this is the access key ID of the temporary credentials.
    member access_key_id : ::String, "AccessKeyId"

    # The date and time of the event returned.
    member event_time : ::Time, "EventTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services service to which the request was made.
    member event_source : ::String, "EventSource"

    # A user name or role name of the requester that called the API in the
    # event returned.
    member username : ::String, "Username"

    # A list of resources referenced by the event returned.
    member resources : ::Array(AWS::CloudTrail::Resource), "Resources"

    # A JSON string that contains a representation of the event returned.
    member cloud_trail_event : ::String, "CloudTrailEvent"

    define_shape_methods
  end

  # Specifies the event category for which aggregation configuration is
  # enabled. Valid value is Data.
  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::EventCategory, EventCategory,
    {Insight, "insight", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::EventCategoryAggregation, EventCategoryAggregation,
    {Data, "Data", ""},
  )

  # A storage lake of event data against which you can run complex SQL-based
  # queries. An event data store can include events that you have logged on
  # your account. To select events for an event data store, use [advanced
  # event
  # selectors](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-concepts.html#adv-event-selectors).
  class EventDataStore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the event data store.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The name of the event data store.
    member name : ::String, "Name"

    # **Deprecated.** TerminationProtectionEnabled is no longer returned by
    # ListEventDataStores
    #
    # Indicates whether the event data store is protected from termination.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    # **Deprecated.** Status is no longer returned by ListEventDataStores
    #
    # The status of an event data store.
    member status : (AWS::CloudTrail::EventDataStoreStatus | ::String), "Status", converter: AWS::CloudTrail::Converters::EventDataStoreStatus

    # **Deprecated.** AdvancedEventSelectors is no longer returned by
    # ListEventDataStores
    #
    # The advanced event selectors that were used to select events for the
    # data store.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    # **Deprecated.** MultiRegionEnabled is no longer returned by
    # ListEventDataStores
    #
    # Indicates whether the event data store includes events from all
    # Regions, or only from the Region in which it was created.
    member multi_region_enabled : ::Bool, "MultiRegionEnabled"

    # **Deprecated.** OrganizationEnabled is no longer returned by
    # ListEventDataStores
    #
    # Indicates that an event data store is collecting logged events for an
    # organization.
    member organization_enabled : ::Bool, "OrganizationEnabled"

    # **Deprecated.** RetentionPeriod is no longer returned by
    # ListEventDataStores
    #
    # The retention period, in days.
    member retention_period : ::Int32, "RetentionPeriod"

    # **Deprecated.** CreatedTimestamp is no longer returned by
    # ListEventDataStores
    #
    # The timestamp of the event data store's creation.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # **Deprecated.** UpdatedTimestamp is no longer returned by
    # ListEventDataStores
    #
    # The timestamp showing when an event data store was updated, if
    # applicable. `UpdatedTimestamp` is always either the same or newer than
    # the time shown in `CreatedTimestamp`.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct EventDataStoreARNInvalidExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified event data store ARN is not valid or does not map to an
  # event data store in your account.
  class EventDataStoreARNInvalidException < ServiceError
    json_error EventDataStoreARNInvalidExceptionPayload, message: message, message_key: "Message"
  end

  struct EventDataStoreAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # An event data store with that name already exists.
  class EventDataStoreAlreadyExistsException < ServiceError
    json_error EventDataStoreAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct EventDataStoreFederationEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You cannot delete the event data store because Lake query federation is
  # enabled. To delete the event data store, run the `DisableFederation`
  # operation to disable Lake query federation on the event data store.
  class EventDataStoreFederationEnabledException < ServiceError
    json_error EventDataStoreFederationEnabledExceptionPayload, message: message, message_key: "Message"
  end

  struct EventDataStoreHasOngoingImportExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when you try to update or delete an event data
  # store that currently has an import in progress.
  class EventDataStoreHasOngoingImportException < ServiceError
    json_error EventDataStoreHasOngoingImportExceptionPayload, message: message, message_key: "Message"
  end

  struct EventDataStoreMaxLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Your account has used the maximum number of event data stores.
  class EventDataStoreMaxLimitExceededException < ServiceError
    json_error EventDataStoreMaxLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct EventDataStoreNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified event data store was not found.
  class EventDataStoreNotFoundException < ServiceError
    json_error EventDataStoreNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::EventDataStoreStatus, EventDataStoreStatus,
    {Created, "CREATED", ""},
    {Enabled, "ENABLED", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
    {StartingIngestion, "STARTING_INGESTION", ""},
    {StoppingIngestion, "STOPPING_INGESTION", ""},
    {StoppedIngestion, "STOPPED_INGESTION", ""},
  )

  struct EventDataStoreTerminationProtectedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The event data store cannot be deleted because termination protection is
  # enabled for it.
  class EventDataStoreTerminationProtectedException < ServiceError
    json_error EventDataStoreTerminationProtectedExceptionPayload, message: message, message_key: "Message"
  end

  # Use event selectors to further specify the management and data event
  # settings for your trail. By default, trails created without specific
  # event selectors will be configured to log all read and write management
  # events, and no data events. When an event occurs in your account,
  # CloudTrail evaluates the event selector for all trails. For each trail,
  # if the event matches any event selector, the trail processes and logs
  # the event. If the event doesn't match any event selector, the trail
  # doesn't log the event.
  #
  # You can configure up to five event selectors for a trail.
  #
  # You cannot apply both event selectors and advanced event selectors to a
  # trail.
  class EventSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify if you want your trail to log read-only events, write-only
    # events, or all. For example, the EC2 `GetConsoleOutput` is a read-only
    # API operation and `RunInstances` is a write-only API operation.
    #
    # By default, the value is `All`.
    member read_write_type : (AWS::CloudTrail::ReadWriteType | ::String), "ReadWriteType", converter: AWS::CloudTrail::Converters::ReadWriteType

    # Specify if you want your event selector to include management events
    # for your trail.
    #
    # For more information, see [Management
    # Events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-management-events-with-cloudtrail.html)
    # in the *CloudTrail User Guide*.
    #
    # By default, the value is `true`.
    #
    # The first copy of management events is free. You are charged for
    # additional copies of management events that you are logging on any
    # subsequent trail in the same Region. For more information about
    # CloudTrail pricing, see [CloudTrail
    # Pricing](http://aws.amazon.com/cloudtrail/pricing/).
    member include_management_events : ::Bool, "IncludeManagementEvents"

    # CloudTrail supports data event logging for Amazon S3 objects in
    # standard S3 buckets, Lambda functions, and Amazon DynamoDB tables with
    # basic event selectors. You can specify up to 250 resources for an
    # individual event selector, but the total number of data resources
    # cannot exceed 250 across all event selectors in a trail. This limit
    # does not apply if you configure resource logging for all data events.
    #
    # For more information, see [Data
    # Events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-data-events-with-cloudtrail.html)
    # and [Limits in
    # CloudTrail](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/WhatIsCloudTrail-Limits.html)
    # in the *CloudTrail User Guide*.
    #
    # **Note:**
    #
    # To log data events for all other resource types including objects
    # stored in [directory
    # buckets](https://docs.aws.amazon.com/AmazonS3/latest/userguide/directory-buckets-overview.html),
    # you must use
    # [AdvancedEventSelectors](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_AdvancedEventSelector.html).
    # You must also use `AdvancedEventSelectors` if you want to filter on
    # the `eventName` field.
    member data_resources : ::Array(AWS::CloudTrail::DataResource), "DataResources"

    # An optional list of service event sources from which you do not want
    # management events to be logged on your trail. In this release, the
    # list can be empty (disables the filter), or it can filter out Key
    # Management Service or Amazon RDS Data API events by containing
    # `kms.amazonaws.com` or `rdsdata.amazonaws.com`. By default,
    # `ExcludeManagementEventSources` is empty, and KMS and Amazon RDS Data
    # API events are logged to your trail. You can exclude management event
    # sources only in Regions that support the event source.
    member exclude_management_event_sources : ::Array(::String), "ExcludeManagementEventSources"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::FederationStatus, FederationStatus,
    {Enabling, "ENABLING", ""},
    {Enabled, "ENABLED", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
  )

  class GenerateQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or ID suffix of the ARN) of the event data store that you
    # want to query. You can only specify one event data store.
    member event_data_stores : ::Array(::String), "EventDataStores", required: true

    # **Required.**
    # The prompt that you want to use to generate the query. The prompt must
    # be in English. For example prompts, see [Example
    # prompts](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/lake-query-generator.html#lake-query-generator-examples)
    # in the *CloudTrail* user guide.
    member prompt : ::String, "Prompt", required: true

    define_shape_methods
  end

  class GenerateQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SQL query statement generated from the prompt.
    member query_statement : ::String, "QueryStatement"

    # An alias that identifies the prompt. When you run the `StartQuery`
    # operation, you can pass in either the `QueryAlias` or `QueryStatement`
    # parameter.
    member query_alias : ::String, "QueryAlias"

    # The account ID of the event data store owner.
    member event_data_store_owner_account_id : ::String, "EventDataStoreOwnerAccountId"

    define_shape_methods
  end

  struct GenerateResponseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when a valid query could not be generated for
  # the provided prompt.
  class GenerateResponseException < ServiceError
    json_error GenerateResponseExceptionPayload, message: message, message_key: "Message"
  end

  class GetChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or `UUID` of a channel.
    member channel : ::String, "Channel", required: true

    define_shape_methods
  end

  class GetChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of an channel returned by a `GetChannel` request.
    member channel_arn : ::String, "ChannelArn"

    # The name of the CloudTrail channel. For service-linked channels, the
    # name is `aws-service-channel/service-name/custom-suffix` where
    # `service-name` represents the name of the Amazon Web Services service
    # that created the channel and `custom-suffix` represents the suffix
    # generated by the Amazon Web Services service.
    member name : ::String, "Name"

    # The source for the CloudTrail channel.
    member source : ::String, "Source"

    # Provides information about the advanced event selectors configured for
    # the channel, and whether the channel applies to all Regions or a
    # single Region.
    member source_config : AWS::CloudTrail::SourceConfig, "SourceConfig"

    # The destinations for the channel. For channels created for
    # integrations, the destinations are the event data stores that log
    # events arriving through the channel. For service-linked channels, the
    # destination is the Amazon Web Services service that created the
    # service-linked channel to receive events.
    member destinations : ::Array(AWS::CloudTrail::Destination), "Destinations"

    # A table showing information about the most recent successful and
    # failed attempts to ingest events.
    member ingestion_status : AWS::CloudTrail::IngestionStatus, "IngestionStatus"

    define_shape_methods
  end

  class GetDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN for the dashboard.
    member dashboard_id : ::String, "DashboardId", required: true

    define_shape_methods
  end

  class GetDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the dashboard.
    member dashboard_arn : ::String, "DashboardArn"

    # The type of dashboard.
    member type_ : (AWS::CloudTrail::DashboardType | ::String), "Type", converter: AWS::CloudTrail::Converters::DashboardType

    # The status of the dashboard.
    member status : (AWS::CloudTrail::DashboardStatus | ::String), "Status", converter: AWS::CloudTrail::Converters::DashboardStatus

    # An array of widgets for the dashboard.
    member widgets : ::Array(AWS::CloudTrail::Widget), "Widgets"

    # The refresh schedule for the dashboard, if configured.
    member refresh_schedule : AWS::CloudTrail::RefreshSchedule, "RefreshSchedule"

    # The timestamp that shows when the dashboard was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that shows when the dashboard was last updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the last dashboard refresh.
    member last_refresh_id : ::String, "LastRefreshId"

    # Provides information about failures for the last scheduled refresh.
    member last_refresh_failure_reason : ::String, "LastRefreshFailureReason"

    # Indicates whether termination protection is enabled for the dashboard.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    define_shape_methods
  end

  class GetEventConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the trail for which you want to retrieve event
    # configuration settings.
    member trail_name : ::String, "TrailName"

    # The Amazon Resource Name (ARN) or ID suffix of the ARN of the event
    # data store for which you want to retrieve event configuration
    # settings.
    member event_data_store : ::String, "EventDataStore"

    define_shape_methods
  end

  class GetEventConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the trail for which the event
    # configuration settings are returned.
    member trail_arn : ::String, "TrailARN"

    # The Amazon Resource Name (ARN) or ID suffix of the ARN of the event
    # data store for which the event configuration settings are returned.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The maximum allowed size for events stored in the specified event data
    # store.
    member max_event_size : (AWS::CloudTrail::MaxEventSize | ::String), "MaxEventSize", converter: AWS::CloudTrail::Converters::MaxEventSize

    # The list of context key selectors that are configured for the event
    # data store.
    member context_key_selectors : ::Array(AWS::CloudTrail::ContextKeySelector), "ContextKeySelectors"

    # The list of aggregation configurations that are configured for the
    # trail.
    member aggregation_configurations : ::Array(AWS::CloudTrail::AggregationConfiguration), "AggregationConfigurations"

    define_shape_methods
  end

  class GetEventDataStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or ID suffix of the ARN) of the event data store about which
    # you want information.
    member event_data_store : ::String, "EventDataStore", required: true

    define_shape_methods
  end

  class GetEventDataStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event data store Amazon Resource Number (ARN).
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The name of the event data store.
    member name : ::String, "Name"

    # The status of an event data store.
    member status : (AWS::CloudTrail::EventDataStoreStatus | ::String), "Status", converter: AWS::CloudTrail::Converters::EventDataStoreStatus

    # The advanced event selectors used to select events for the data store.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    # Indicates whether the event data store includes events from all
    # Regions, or only from the Region in which it was created.
    member multi_region_enabled : ::Bool, "MultiRegionEnabled"

    # Indicates whether an event data store is collecting logged events for
    # an organization in Organizations.
    member organization_enabled : ::Bool, "OrganizationEnabled"

    # The retention period of the event data store, in days.
    member retention_period : ::Int32, "RetentionPeriod"

    # Indicates that termination protection is enabled.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    # The timestamp of the event data store's creation.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Shows the time that an event data store was updated, if applicable.
    # `UpdatedTimestamp` is always either the same or newer than the time
    # shown in `CreatedTimestamp`.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the KMS key ID that encrypts the events delivered by
    # CloudTrail. The value is a fully specified ARN to a KMS key in the
    # following format.
    #
    # `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # The billing mode for the event data store.
    member billing_mode : (AWS::CloudTrail::BillingMode | ::String), "BillingMode", converter: AWS::CloudTrail::Converters::BillingMode

    # Indicates the [Lake query
    # federation](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-federation.html)
    # status. The status is `ENABLED` if Lake query federation is enabled,
    # or `DISABLED` if Lake query federation is disabled. You cannot delete
    # an event data store if the `FederationStatus` is `ENABLED`.
    member federation_status : (AWS::CloudTrail::FederationStatus | ::String), "FederationStatus", converter: AWS::CloudTrail::Converters::FederationStatus

    # If Lake query federation is enabled, provides the ARN of the
    # federation role used to access the resources for the federated event
    # data store.
    member federation_role_arn : ::String, "FederationRoleArn"

    # The partition keys for the event data store. To improve query
    # performance and efficiency, CloudTrail Lake organizes event data into
    # partitions based on values derived from partition keys.
    member partition_keys : ::Array(AWS::CloudTrail::PartitionKey), "PartitionKeys"

    define_shape_methods
  end

  class GetEventSelectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the trail or trail ARN. If you specify a trail
    # name, the string must meet the following requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), periods (.),
    #   underscores (_), or dashes (-)
    # - Start with a letter or number, and end with a letter or number
    # - Be between 3 and 128 characters
    # - Have no adjacent periods, underscores or dashes. Names like
    #   `my-_namespace` and `my--namespace` are not valid.
    # - Not be in IP address format (for example, 192.168.5.4)
    #
    # If you specify a trail ARN, it must be in the format:
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member trail_name : ::String, "TrailName", required: true

    define_shape_methods
  end

  class GetEventSelectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specified trail ARN that has the event selectors.
    member trail_arn : ::String, "TrailARN"

    # The event selectors that are configured for the trail.
    member event_selectors : ::Array(AWS::CloudTrail::EventSelector), "EventSelectors"

    # The advanced event selectors that are configured for the trail.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    define_shape_methods
  end

  class GetImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID for the import.
    member import_id : ::String, "ImportId", required: true

    define_shape_methods
  end

  class GetImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the import.
    member import_id : ::String, "ImportId"

    # The ARN of the destination event data store.
    member destinations : ::Array(::String), "Destinations"

    # The source S3 bucket.
    member import_source : AWS::CloudTrail::ImportSource, "ImportSource"

    # Used with `EndEventTime` to bound a `StartImport` request, and limit
    # imported trail events to only those events logged within a specified
    # time period.
    member start_event_time : ::Time, "StartEventTime", converter: AWS::JSON::EpochSecondsConverter

    # Used with `StartEventTime` to bound a `StartImport` request, and limit
    # imported trail events to only those events logged within a specified
    # time period.
    member end_event_time : ::Time, "EndEventTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the import.
    member import_status : (AWS::CloudTrail::ImportStatus | ::String), "ImportStatus", converter: AWS::CloudTrail::Converters::ImportStatus

    # The timestamp of the import's creation.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the import was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Provides statistics for the import. CloudTrail does not update import
    # statistics in real-time. Returned values for parameters such as
    # `EventsCompleted` may be lower than the actual value, because
    # CloudTrail updates statistics incrementally over the course of the
    # import.
    member import_statistics : AWS::CloudTrail::ImportStatistics, "ImportStatistics"

    define_shape_methods
  end

  class GetInsightSelectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the name of the trail or trail ARN. If you specify a trail
    # name, the string must meet the following requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), periods (.),
    #   underscores (_), or dashes (-)
    # - Start with a letter or number, and end with a letter or number
    # - Be between 3 and 128 characters
    # - Have no adjacent periods, underscores or dashes. Names like
    #   `my-_namespace` and `my--namespace` are not valid.
    # - Not be in IP address format (for example, 192.168.5.4)
    #
    # If you specify a trail ARN, it must be in the format:
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    #
    # You cannot use this parameter with the `EventDataStore` parameter.
    member trail_name : ::String, "TrailName"

    # Specifies the ARN (or ID suffix of the ARN) of the event data store
    # for which you want to get Insights selectors.
    #
    # You cannot use this parameter with the `TrailName` parameter.
    member event_data_store : ::String, "EventDataStore"

    define_shape_methods
  end

  class GetInsightSelectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a trail for which you want to get
    # Insights selectors.
    member trail_arn : ::String, "TrailARN"

    # Contains the Insights types that are enabled on a trail or event data
    # store. It also specifies the event categories on which a particular
    # Insight type is enabled. `ApiCallRateInsight` and
    # `ApiErrorRateInsight` are valid Insight types.The EventCategory field
    # can specify `Management` or `Data` events or both. For event data
    # store, you can log Insights for management events only.
    member insight_selectors : ::Array(AWS::CloudTrail::InsightSelector), "InsightSelectors"

    # The ARN of the source event data store that enabled Insights events.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The ARN of the destination event data store that logs Insights events.
    member insights_destination : ::String, "InsightsDestination"

    define_shape_methods
  end

  class GetQueryResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** EventDataStore is no longer required by
    # GetQueryResultsRequest
    #
    # The ARN (or ID suffix of the ARN) of the event data store against
    # which the query was run.
    member event_data_store : ::String, "EventDataStore"

    # **Required.**
    # The ID of the query for which you want to get results.
    member query_id : ::String, "QueryId", required: true

    # A token you can use to get the next page of query results.
    member next_token : ::String, "NextToken"

    # The maximum number of query results to display on a single page.
    member max_query_results : ::Int32, "MaxQueryResults"

    # The account ID of the event data store owner.
    member event_data_store_owner_account_id : ::String, "EventDataStoreOwnerAccountId"

    define_shape_methods
  end

  class GetQueryResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the query. Values include `QUEUED`, `RUNNING`,
    # `FINISHED`, `FAILED`, `TIMED_OUT`, or `CANCELLED`.
    member query_status : (AWS::CloudTrail::QueryStatus | ::String), "QueryStatus", converter: AWS::CloudTrail::Converters::QueryStatus

    # Shows the count of query results.
    member query_statistics : AWS::CloudTrail::QueryStatistics, "QueryStatistics"

    # Contains the individual event results of the query.
    member query_result_rows : ::Array(::Array(::Hash(::String, ::String))), "QueryResultRows"

    # A token you can use to get the next page of query results.
    member next_token : ::String, "NextToken"

    # The error message returned if a query failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudTrail event data store,
    # dashboard, or channel attached to the resource-based policy.
    #
    # Example event data store ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
    #
    # Example dashboard ARN format:
    # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
    #
    # Example channel ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the CloudTrail event data store,
    # dashboard, or channel attached to resource-based policy.
    #
    # Example event data store ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
    #
    # Example dashboard ARN format:
    # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
    #
    # Example channel ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
    member resource_arn : ::String, "ResourceArn"

    # A JSON-formatted string that contains the resource-based policy
    # attached to the CloudTrail event data store, dashboard, or channel.
    member resource_policy : ::String, "ResourcePolicy"

    # The default resource-based policy that is automatically generated for
    # the delegated administrator of an Organizations organization. This
    # policy will be evaluated in tandem with any policy you submit for the
    # resource. For more information about this policy, see [Default
    # resource policy for delegated
    # administrators](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-organizations.html#cloudtrail-lake-organizations-eds-rbp).
    member delegated_admin_resource_policy : ::String, "DelegatedAdminResourcePolicy"

    define_shape_methods
  end

  class GetTrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or the Amazon Resource Name (ARN) of the trail for which you
    # want to retrieve settings information.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class GetTrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member trail : AWS::CloudTrail::Trail, "Trail"

    define_shape_methods
  end

  # The name of a trail about which you want the current status.
  class GetTrailStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name or the CloudTrail ARN of the trail for which you
    # are requesting status. To get the status of a shadow trail (a
    # replication of the trail in another Region), you must specify its ARN.
    #
    # The following is the format of a trail ARN:
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    #
    # **Note:**
    #
    # If the trail is an organization trail and you are a member account in
    # the organization in Organizations, you must provide the full ARN of
    # that trail, and not just the name.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class GetTrailStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the CloudTrail trail is currently logging Amazon Web Services
    # API calls.
    member is_logging : ::Bool, "IsLogging"

    # Displays any Amazon S3 error that CloudTrail encountered when
    # attempting to deliver log files to the designated bucket. For more
    # information, see [Error
    # Responses](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html)
    # in the Amazon S3 API Reference.
    #
    # **Note:**
    #
    # This error occurs only when there is a problem with the destination S3
    # bucket, and does not occur for requests that time out. To resolve the
    # issue, fix the [bucket
    # policy](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/create-s3-bucket-policy-for-cloudtrail.html)
    # so that CloudTrail can write to the bucket; or create a new bucket and
    # call `UpdateTrail` to specify the new bucket.
    member latest_delivery_error : ::String, "LatestDeliveryError"

    # Displays any Amazon SNS error that CloudTrail encountered when
    # attempting to send a notification. For more information about Amazon
    # SNS errors, see the [Amazon SNS Developer
    # Guide](https://docs.aws.amazon.com/sns/latest/dg/welcome.html).
    member latest_notification_error : ::String, "LatestNotificationError"

    # Specifies the date and time that CloudTrail last delivered log files
    # to an account's Amazon S3 bucket.
    member latest_delivery_time : ::Time, "LatestDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the date and time of the most recent Amazon SNS notification
    # that CloudTrail has written a new log file to an account's Amazon S3
    # bucket.
    member latest_notification_time : ::Time, "LatestNotificationTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the most recent date and time when CloudTrail started
    # recording API calls for an Amazon Web Services account.
    member start_logging_time : ::Time, "StartLoggingTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the most recent date and time when CloudTrail stopped
    # recording API calls for an Amazon Web Services account.
    member stop_logging_time : ::Time, "StopLoggingTime", converter: AWS::JSON::EpochSecondsConverter

    # Displays any CloudWatch Logs error that CloudTrail encountered when
    # attempting to deliver logs to CloudWatch Logs.
    member latest_cloud_watch_logs_delivery_error : ::String, "LatestCloudWatchLogsDeliveryError"

    # Displays the most recent date and time when CloudTrail delivered logs
    # to CloudWatch Logs.
    member latest_cloud_watch_logs_delivery_time : ::Time, "LatestCloudWatchLogsDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the date and time that CloudTrail last delivered a digest
    # file to an account's Amazon S3 bucket.
    member latest_digest_delivery_time : ::Time, "LatestDigestDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    # Displays any Amazon S3 error that CloudTrail encountered when
    # attempting to deliver a digest file to the designated bucket. For more
    # information, see [Error
    # Responses](https://docs.aws.amazon.com/AmazonS3/latest/API/ErrorResponses.html)
    # in the Amazon S3 API Reference.
    #
    # **Note:**
    #
    # This error occurs only when there is a problem with the destination S3
    # bucket, and does not occur for requests that time out. To resolve the
    # issue, fix the [bucket
    # policy](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/create-s3-bucket-policy-for-cloudtrail.html)
    # so that CloudTrail can write to the bucket; or create a new bucket and
    # call `UpdateTrail` to specify the new bucket.
    member latest_digest_delivery_error : ::String, "LatestDigestDeliveryError"

    # This field is no longer in use.
    member latest_delivery_attempt_time : ::String, "LatestDeliveryAttemptTime"

    # This field is no longer in use.
    member latest_notification_attempt_time : ::String, "LatestNotificationAttemptTime"

    # This field is no longer in use.
    member latest_notification_attempt_succeeded : ::String, "LatestNotificationAttemptSucceeded"

    # This field is no longer in use.
    member latest_delivery_attempt_succeeded : ::String, "LatestDeliveryAttemptSucceeded"

    # This field is no longer in use.
    member time_logging_started : ::String, "TimeLoggingStarted"

    # This field is no longer in use.
    member time_logging_stopped : ::String, "TimeLoggingStopped"

    define_shape_methods
  end

  # Provides information about an import failure.
  class ImportFailureListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The location of the failure in the S3 bucket.
    member location : ::String, "Location"

    # The status of the import.
    member status : (AWS::CloudTrail::ImportFailureStatus | ::String), "Status", converter: AWS::CloudTrail::Converters::ImportFailureStatus

    # The type of import error.
    member error_type : ::String, "ErrorType"

    # Provides the reason the import failed.
    member error_message : ::String, "ErrorMessage"

    # When the import was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::ImportFailureStatus, ImportFailureStatus,
    {Failed, "FAILED", ""},
    {Retry, "RETRY", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  struct ImportNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified import was not found.
  class ImportNotFoundException < ServiceError
    json_error ImportNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The import source.
  class ImportSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source S3 bucket.
    member s3 : AWS::CloudTrail::S3ImportSource, "S3", required: true

    define_shape_methods
  end

  # Provides statistics for the specified `ImportID`. CloudTrail does not
  # update import statistics in real-time. Returned values for parameters
  # such as `EventsCompleted` may be lower than the actual value, because
  # CloudTrail updates statistics incrementally over the course of the
  # import.
  class ImportStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of S3 prefixes found for the import.
    member prefixes_found : ::Int64, "PrefixesFound"

    # The number of S3 prefixes that completed import.
    member prefixes_completed : ::Int64, "PrefixesCompleted"

    # The number of log files that completed import.
    member files_completed : ::Int64, "FilesCompleted"

    # The number of trail events imported into the event data store.
    member events_completed : ::Int64, "EventsCompleted"

    # The number of failed entries.
    member failed_entries : ::Int64, "FailedEntries"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::ImportStatus, ImportStatus,
    {Initializing, "INITIALIZING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Stopped, "STOPPED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Contains information about an import that was returned by a lookup
  # request.
  class ImportsListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the import.
    member import_id : ::String, "ImportId"

    # The status of the import.
    member import_status : (AWS::CloudTrail::ImportStatus | ::String), "ImportStatus", converter: AWS::CloudTrail::Converters::ImportStatus

    # The ARN of the destination event data store.
    member destinations : ::Array(::String), "Destinations"

    # The timestamp of the import's creation.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the import's last update.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InactiveEventDataStoreExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The event data store is inactive.
  class InactiveEventDataStoreException < ServiceError
    json_error InactiveEventDataStoreExceptionPayload, message: message, message_key: "Message"
  end

  struct InactiveQueryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified query cannot be canceled because it is in the `FINISHED`,
  # `FAILED`, `TIMED_OUT`, or `CANCELLED` state.
  class InactiveQueryException < ServiceError
    json_error InactiveQueryExceptionPayload, message: message, message_key: "Message"
  end

  # A table showing information about the most recent successful and failed
  # attempts to ingest events.
  class IngestionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time stamp of the most recent successful ingestion of events for
    # the channel.
    member latest_ingestion_success_time : ::Time, "LatestIngestionSuccessTime", converter: AWS::JSON::EpochSecondsConverter

    # The event ID of the most recent successful ingestion of events.
    member latest_ingestion_success_event_id : ::String, "LatestIngestionSuccessEventID"

    # The error code for the most recent failure to ingest events.
    member latest_ingestion_error_code : ::String, "LatestIngestionErrorCode"

    # The time stamp of the most recent attempt to ingest events on the
    # channel.
    member latest_ingestion_attempt_time : ::Time, "LatestIngestionAttemptTime", converter: AWS::JSON::EpochSecondsConverter

    # The event ID of the most recent attempt to ingest events.
    member latest_ingestion_attempt_event_id : ::String, "LatestIngestionAttemptEventID"

    define_shape_methods
  end

  struct InsightNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # If you run `GetInsightSelectors` on a trail or event data store that
  # does not have Insights events enabled, the operation throws the
  # exception `InsightNotEnabledException`.
  class InsightNotEnabledException < ServiceError
    json_error InsightNotEnabledExceptionPayload, message: message, message_key: "Message"
  end

  # A JSON string that contains a list of Insights types that are logged on
  # a trail or event data store.
  class InsightSelector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of Insights events to log on a trail or event data store.
    # `ApiCallRateInsight` and `ApiErrorRateInsight` are valid Insight
    # types.
    #
    # The `ApiCallRateInsight` Insights type analyzes write-only management
    # API calls or read and write data API calls that are aggregated per
    # minute against a baseline API call volume.
    #
    # The `ApiErrorRateInsight` Insights type analyzes management and data
    # API calls that result in error codes. The error is shown if the API
    # call is unsuccessful.
    member insight_type : (AWS::CloudTrail::InsightType | ::String), "InsightType", converter: AWS::CloudTrail::Converters::InsightType

    # Select the event category on which Insights should be enabled.
    #
    # - If EventCategories is not provided, the specified Insights types are
    #   enabled on management API calls by default.
    # - If EventCategories is provided, the given event categories will
    #   overwrite the existing ones. For example, if a trail already has
    #   Insights enabled on management events, and then a
    #   PutInsightSelectors request is made with only data events specified
    #   in EventCategories, Insights on management events will be disabled.
    member event_categories : ::Array((AWS::CloudTrail::SourceEventCategory | ::String)), "EventCategories", converter: ::JSON::ArrayConverter(AWS::CloudTrail::Converters::SourceEventCategory)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::InsightType, InsightType,
    {ApiCallRateInsight, "ApiCallRateInsight", ""},
    {ApiErrorRateInsight, "ApiErrorRateInsight", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::InsightsMetricDataType, InsightsMetricDataType,
    {FillWithZeros, "FillWithZeros", ""},
    {NonZeroData, "NonZeroData", ""},
  )

  struct InsufficientDependencyServiceAccessPermissionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the IAM identity that is used to create
  # the organization resource lacks one or more required permissions for
  # creating an organization resource in a required service.
  class InsufficientDependencyServiceAccessPermissionException < ServiceError
    json_error InsufficientDependencyServiceAccessPermissionExceptionPayload, message: message, message_key: "Message"
  end

  struct InsufficientEncryptionPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # For the `CreateTrail` `PutInsightSelectors`, `UpdateTrail`,
  # `StartQuery`, and `StartImport` operations, this exception is thrown
  # when the policy on the S3 bucket or KMS key does not have sufficient
  # permissions for the operation.
  #
  # For all other operations, this exception is thrown when the policy for
  # the KMS key does not have sufficient permissions for the operation.
  class InsufficientEncryptionPolicyException < ServiceError
    json_error InsufficientEncryptionPolicyExceptionPayload, message: message, message_key: "Message"
  end

  struct InsufficientIAMAccessPermissionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The task can't be completed because you are signed in with an account
  # that lacks permissions to view or create a service-linked role. Sign in
  # with an account that has the required permissions and then try again.
  class InsufficientIAMAccessPermissionException < ServiceError
    json_error InsufficientIAMAccessPermissionExceptionPayload, message: message, message_key: "Message"
  end

  struct InsufficientS3BucketPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the policy on the S3 bucket is not
  # sufficient.
  class InsufficientS3BucketPolicyException < ServiceError
    json_error InsufficientS3BucketPolicyExceptionPayload, message: message, message_key: "Message"
  end

  struct InsufficientSnsTopicPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the policy on the Amazon SNS topic is not
  # sufficient.
  class InsufficientSnsTopicPolicyException < ServiceError
    json_error InsufficientSnsTopicPolicyExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidCloudWatchLogsLogGroupArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided CloudWatch Logs log group is
  # not valid.
  class InvalidCloudWatchLogsLogGroupArnException < ServiceError
    json_error InvalidCloudWatchLogsLogGroupArnExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidCloudWatchLogsRoleArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided role is not valid.
  class InvalidCloudWatchLogsRoleArnException < ServiceError
    json_error InvalidCloudWatchLogsRoleArnExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidDateRangeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # A date range for the query was specified that is not valid. Be sure that
  # the start time is chronologically before the end time. For more
  # information about writing a query, see [Create or edit a
  # query](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-create-edit-query.html)
  # in the *CloudTrail User Guide*.
  class InvalidDateRangeException < ServiceError
    json_error InvalidDateRangeExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidEventCategoryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs if an event category that is not valid is specified as a value of
  # `EventCategory`.
  class InvalidEventCategoryException < ServiceError
    json_error InvalidEventCategoryExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidEventDataStoreCategoryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when event categories of specified event data
  # stores are not valid.
  class InvalidEventDataStoreCategoryException < ServiceError
    json_error InvalidEventDataStoreCategoryExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidEventDataStoreStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The event data store is not in a status that supports the operation.
  class InvalidEventDataStoreStatusException < ServiceError
    json_error InvalidEventDataStoreStatusExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidEventSelectorsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the `PutEventSelectors` operation is
  # called with a number of event selectors, advanced event selectors, or
  # data resources that is not valid. The combination of event selectors or
  # advanced event selectors and data resources is not valid. A trail can
  # have up to 5 event selectors. If a trail uses advanced event selectors,
  # a maximum of 500 total values for all conditions in all advanced event
  # selectors is allowed. A trail is limited to 250 data resources. These
  # data resources can be distributed across event selectors, but the
  # overall total cannot exceed 250.
  #
  # You can:
  #
  # - Specify a valid number of event selectors (1 to 5) for a trail.
  # - Specify a valid number of data resources (1 to 250) for an event
  #   selector. The limit of number of resources on an individual event
  #   selector is configurable up to 250. However, this upper limit is
  #   allowed only if the total number of data resources does not exceed 250
  #   across all event selectors for a trail.
  # - Specify up to 500 values for all conditions in all advanced event
  #   selectors for a trail.
  # - Specify a valid value for a parameter. For example, specifying the
  #   `ReadWriteType` parameter with a value of `read-only` is not valid.
  class InvalidEventSelectorsException < ServiceError
    json_error InvalidEventSelectorsExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidHomeRegionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when an operation is called on a trail from a
  # Region other than the Region in which the trail was created.
  class InvalidHomeRegionException < ServiceError
    json_error InvalidHomeRegionExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidImportSourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided source S3 bucket is not valid
  # for import.
  class InvalidImportSourceException < ServiceError
    json_error InvalidImportSourceExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidInsightSelectorsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # For `PutInsightSelectors`, this exception is thrown when the formatting
  # or syntax of the `InsightSelectors` JSON statement is not valid, or the
  # specified `InsightType` in the `InsightSelectors` statement is not
  # valid. Valid values for `InsightType` are `ApiCallRateInsight` and
  # `ApiErrorRateInsight`. To enable Insights on an event data store, the
  # destination event data store specified by the `InsightsDestination`
  # parameter must log Insights events and the source event data store
  # specified by the `EventDataStore` parameter must log management events.
  #
  # For `UpdateEventDataStore`, this exception is thrown if Insights are
  # enabled on the event data store and the updated advanced event selectors
  # are not compatible with the configured `InsightSelectors`. If the
  # `InsightSelectors` includes an `InsightType` of `ApiCallRateInsight`,
  # the source event data store must log `write` management events. If the
  # `InsightSelectors` includes an `InsightType` of `ApiErrorRateInsight`,
  # the source event data store must log management events.
  class InvalidInsightSelectorsException < ServiceError
    json_error InvalidInsightSelectorsExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidKmsKeyIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the KMS key ARN is not valid.
  class InvalidKmsKeyIdException < ServiceError
    json_error InvalidKmsKeyIdExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidLookupAttributesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs when a lookup attribute is specified that is not valid.
  class InvalidLookupAttributesException < ServiceError
    json_error InvalidLookupAttributesExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidMaxResultsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown if the limit specified is not valid.
  class InvalidMaxResultsException < ServiceError
    json_error InvalidMaxResultsExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # A token that is not valid, or a token that was previously used in a
  # request with different parameters. This exception is thrown if the token
  # is not valid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterCombinationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the combination of parameters provided is
  # not valid.
  class InvalidParameterCombinationException < ServiceError
    json_error InvalidParameterCombinationExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request includes a parameter that is not valid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidQueryStatementExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The query that was submitted has validation errors, or uses incorrect
  # syntax or unsupported keywords. For more information about writing a
  # query, see [Create or edit a
  # query](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-create-edit-query.html)
  # in the *CloudTrail User Guide*.
  class InvalidQueryStatementException < ServiceError
    json_error InvalidQueryStatementExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidQueryStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The query status is not valid for the operation.
  class InvalidQueryStatusException < ServiceError
    json_error InvalidQueryStatusExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidS3BucketNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided S3 bucket name is not valid.
  class InvalidS3BucketNameException < ServiceError
    json_error InvalidS3BucketNameExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidS3PrefixExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided S3 prefix is not valid.
  class InvalidS3PrefixException < ServiceError
    json_error InvalidS3PrefixExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidSnsTopicNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided SNS topic name is not valid.
  class InvalidSnsTopicNameException < ServiceError
    json_error InvalidSnsTopicNameExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidSourceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified value of `Source` is not
  # valid.
  class InvalidSourceException < ServiceError
    json_error InvalidSourceExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidTagParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified tag key or values are not
  # valid. It can also occur if there are duplicate tags or too many tags on
  # the resource.
  class InvalidTagParameterException < ServiceError
    json_error InvalidTagParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidTimeRangeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Occurs if the timestamp values are not valid. Either the start time
  # occurs after the end time, or the time range is outside the range of
  # possible values.
  class InvalidTimeRangeException < ServiceError
    json_error InvalidTimeRangeExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Reserved for future use.
  class InvalidTokenException < ServiceError
    json_error InvalidTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidTrailNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided trail name is not valid.
  # Trail names must meet the following requirements:
  #
  # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), periods (.),
  #   underscores (_), or dashes (-)
  # - Start with a letter or number, and end with a letter or number
  # - Be between 3 and 128 characters
  # - Have no adjacent periods, underscores or dashes. Names like
  #   `my-_namespace` and `my--namespace` are not valid.
  # - Not be in IP address format (for example, 192.168.5.4)
  class InvalidTrailNameException < ServiceError
    json_error InvalidTrailNameExceptionPayload, message: message, message_key: "Message"
  end

  struct KmsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when there is an issue with the specified KMS
  # key and the trail or event data store can't be updated.
  class KmsException < ServiceError
    json_error KmsExceptionPayload, message: message, message_key: "Message"
  end

  struct KmsKeyDisabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # **Deprecated.**
  #
  # This exception is no longer in use.
  class KmsKeyDisabledException < ServiceError
    json_error KmsKeyDisabledExceptionPayload, message: message, message_key: "Message"
  end

  struct KmsKeyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the KMS key does not exist, when the S3
  # bucket and the KMS key are not in the same Region, or when the KMS key
  # associated with the Amazon SNS topic either does not exist or is not in
  # the same Region.
  class KmsKeyNotFoundException < ServiceError
    json_error KmsKeyNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class ListChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of CloudTrail channels to display on a single page.
    member max_results : ::Int32, "MaxResults"

    # The token to use to get the next page of results after a previous API
    # call. This token must be passed in with the same parameters that were
    # specified in the original call. For example, if the original call
    # specified an AttributeKey of 'Username' with a value of 'root', the
    # call with NextToken should include those same parameters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of channels in the account.
    member channels : ::Array(AWS::CloudTrail::Channel), "Channels"

    # The token to use to get the next page of results after a previous API
    # call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDashboardsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify a name prefix to filter on.
    member name_prefix : ::String, "NamePrefix"

    # Specify a dashboard type to filter on: `CUSTOM` or `MANAGED`.
    member type_ : (AWS::CloudTrail::DashboardType | ::String), "Type", converter: AWS::CloudTrail::Converters::DashboardType

    # A token you can use to get the next page of dashboard results.
    member next_token : ::String, "NextToken"

    # The maximum number of dashboards to display on a single page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDashboardsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about dashboards in the account, in the current
    # Region that match the applied filters.
    member dashboards : ::Array(AWS::CloudTrail::DashboardDetail), "Dashboards"

    # A token you can use to get the next page of dashboard results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventDataStoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token you can use to get the next page of event data store results.
    member next_token : ::String, "NextToken"

    # The maximum number of event data stores to display on a single page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEventDataStoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about event data stores in the account, in the
    # current Region.
    member event_data_stores : ::Array(AWS::CloudTrail::EventDataStore), "EventDataStores"

    # A token you can use to get the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListImportFailuresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the import.
    member import_id : ::String, "ImportId", required: true

    # The maximum number of failures to display on a single page.
    member max_results : ::Int32, "MaxResults"

    # A token you can use to get the next page of import failures.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListImportFailuresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the import failures.
    member failures : ::Array(AWS::CloudTrail::ImportFailureListItem), "Failures"

    # A token you can use to get the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListImportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of imports to display on a single page.
    member max_results : ::Int32, "MaxResults"

    # The ARN of the destination event data store.
    member destination : ::String, "Destination"

    # The status of the import.
    member import_status : (AWS::CloudTrail::ImportStatus | ::String), "ImportStatus", converter: AWS::CloudTrail::Converters::ImportStatus

    # A token you can use to get the next page of import results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListImportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of returned imports.
    member imports : ::Array(AWS::CloudTrail::ImportsListItem), "Imports"

    # A token you can use to get the next page of import results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::ListInsightsDataDimensionKey, ListInsightsDataDimensionKey,
    {EventId, "EventId", ""},
    {EventName, "EventName", ""},
    {EventSource, "EventSource", ""},
  )

  class ListInsightsDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name(ARN) of the trail for which you want to
    # retrieve Insights events.
    member insight_source : ::String, "InsightSource", required: true

    # **Required.**
    # Specifies the category of events returned. To fetch Insights events,
    # specify `InsightsEvents` as the value of `DataType`
    member data_type : (AWS::CloudTrail::ListInsightsDataType | ::String), "DataType", converter: AWS::CloudTrail::Converters::ListInsightsDataType, required: true

    # Contains a map of dimensions. Currently the map can contain only one
    # item.
    member dimensions : ::Hash((AWS::CloudTrail::ListInsightsDataDimensionKey | ::String), ::String), "Dimensions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::CloudTrail::ListInsightsDataDimensionKey, AWS::JSON::IdentityConverter(::String))

    # Specifies that only events that occur after or at the specified time
    # are returned. If the specified start time is after the specified end
    # time, an error is returned.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies that only events that occur before or at the specified time
    # are returned. If the specified end time is before the specified start
    # time, an error is returned.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The number of events to return. Possible values are 1 through 50. The
    # default is 50.
    member max_results : ::Int32, "MaxResults"

    # The token to use to get the next page of results after a previous API
    # call. This token must be passed in with the same parameters that were
    # specified in the original call. For example, if the original call
    # specified a EventName as a dimension with `PutObject` as a value, the
    # call with NextToken should include those same parameters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInsightsDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of events returned based on the InsightSource, DataType or
    # Dimensions specified. The events list is sorted by time. The most
    # recent event is listed first.
    member events : ::Array(AWS::CloudTrail::Event), "Events"

    # The token to use to get the next page of results after a previous API
    # call. If the token does not appear, there are no more results to
    # return. The token must be passed in with the same parameters as the
    # previous call. For example, if the original call specified a EventName
    # as a dimension with `PutObject` as a value, the call with NextToken
    # should include those same parameters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::ListInsightsDataType, ListInsightsDataType,
    {InsightsEvents, "InsightsEvents", ""},
  )

  class ListInsightsMetricDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name(ARN) or name of the trail for which you want
    # to retrieve Insights metrics data. This parameter should only be
    # provided to fetch Insights metrics data generated on trails logging
    # data events. This parameter is not required for Insights metric data
    # generated on trails logging management events.
    member trail_name : ::String, "TrailName"

    # **Required.**
    # The Amazon Web Services service to which the request was made, such as
    # `iam.amazonaws.com` or `s3.amazonaws.com`.
    member event_source : ::String, "EventSource", required: true

    # **Required.**
    # The name of the event, typically the Amazon Web Services API on which
    # unusual levels of activity were recorded.
    member event_name : ::String, "EventName", required: true

    # **Required.**
    # The type of CloudTrail Insights event, which is either
    # `ApiCallRateInsight` or `ApiErrorRateInsight`. The
    # `ApiCallRateInsight` Insights type analyzes write-only management API
    # calls that are aggregated per minute against a baseline API call
    # volume. The `ApiErrorRateInsight` Insights type analyzes management
    # API calls that result in error codes.
    member insight_type : (AWS::CloudTrail::InsightType | ::String), "InsightType", converter: AWS::CloudTrail::Converters::InsightType, required: true

    # Conditionally required if the `InsightType` parameter is set to
    # `ApiErrorRateInsight`.
    #
    # If returning metrics for the `ApiErrorRateInsight` Insights type, this
    # is the error to retrieve data for. For example, `AccessDenied`.
    member error_code : ::String, "ErrorCode"

    # Specifies, in UTC, the start time for time-series data. The value
    # specified is inclusive; results include data points with the specified
    # time stamp.
    #
    # The default is 90 days before the time of request.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies, in UTC, the end time for time-series data. The value
    # specified is exclusive; results include data points up to the
    # specified time stamp.
    #
    # The default is the time of request.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Granularity of data to retrieve, in seconds. Valid values are `60`,
    # `300`, and `3600`. If you specify any other value, you will get an
    # error. The default is 3600 seconds.
    member period : ::Int32, "Period"

    # Type of data points to return. Valid values are `NonZeroData` and
    # `FillWithZeros`. The default is `NonZeroData`.
    member data_type : (AWS::CloudTrail::InsightsMetricDataType | ::String), "DataType", converter: AWS::CloudTrail::Converters::InsightsMetricDataType

    # The maximum number of data points to return. Valid values are integers
    # from 1 to 21600. The default value is 21600.
    member max_results : ::Int32, "MaxResults"

    # Returned if all datapoints can't be returned in a single call. For
    # example, due to reaching `MaxResults`.
    #
    # Add this parameter to the request to continue retrieving results
    # starting from the last evaluated point.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInsightsMetricDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the ARN of the trail. This is only returned when Insights is
    # enabled on a trail logging data events.
    member trail_arn : ::String, "TrailARN"

    # The Amazon Web Services service to which the request was made, such as
    # `iam.amazonaws.com` or `s3.amazonaws.com`.
    member event_source : ::String, "EventSource"

    # The name of the event, typically the Amazon Web Services API on which
    # unusual levels of activity were recorded.
    member event_name : ::String, "EventName"

    # The type of CloudTrail Insights event, which is either
    # `ApiCallRateInsight` or `ApiErrorRateInsight`. The
    # `ApiCallRateInsight` Insights type analyzes write-only management API
    # calls that are aggregated per minute against a baseline API call
    # volume. The `ApiErrorRateInsight` Insights type analyzes management
    # API calls that result in error codes.
    member insight_type : (AWS::CloudTrail::InsightType | ::String), "InsightType", converter: AWS::CloudTrail::Converters::InsightType

    # Only returned if `InsightType` parameter was set to
    # `ApiErrorRateInsight`.
    #
    # If returning metrics for the `ApiErrorRateInsight` Insights type, this
    # is the error to retrieve data for. For example, `AccessDenied`.
    member error_code : ::String, "ErrorCode"

    # List of timestamps at intervals corresponding to the specified time
    # period.
    member timestamps : ::Array(::Time), "Timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    # List of values representing the API call rate or error rate at each
    # timestamp. The number of values is equal to the number of timestamps.
    member values : ::Array(::Float64), "Values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # Only returned if the full results could not be returned in a single
    # query. You can set the `NextToken` parameter in the next request to
    # this value to continue retrieval.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Requests the public keys for a specified time range.
  class ListPublicKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Optionally specifies, in UTC, the start of the time range to look up
    # public keys for CloudTrail digest files. If not specified, the current
    # time is used, and the current public key is returned.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Optionally specifies, in UTC, the end of the time range to look up
    # public keys for CloudTrail digest files. If not specified, the current
    # time is used.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Reserved for future use.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class ListPublicKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains an array of PublicKey objects.
    #
    # **Note:**
    #
    # The returned public keys may have validity time ranges that overlap.
    member public_key_list : ::Array(AWS::CloudTrail::PublicKey), "PublicKeyList"

    # Reserved for future use.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or the ID suffix of the ARN) of an event data store on which
    # queries were run.
    member event_data_store : ::String, "EventDataStore", required: true

    # A token you can use to get the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of queries to show on a page.
    member max_results : ::Int32, "MaxResults"

    # Use with `EndTime` to bound a `ListQueries` request, and limit its
    # results to only those queries run within a specified time period.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Use with `StartTime` to bound a `ListQueries` request, and limit its
    # results to only those queries run within a specified time period.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of queries that you want to return in results. Valid values
    # for `QueryStatus` include `QUEUED`, `RUNNING`, `FINISHED`, `FAILED`,
    # `TIMED_OUT`, or `CANCELLED`.
    member query_status : (AWS::CloudTrail::QueryStatus | ::String), "QueryStatus", converter: AWS::CloudTrail::Converters::QueryStatus

    define_shape_methods
  end

  class ListQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists matching query results, and shows query ID, status, and creation
    # time of each query.
    member queries : ::Array(AWS::CloudTrail::Query), "Queries"

    # A token you can use to get the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Specifies a list of tags to return.
  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies a list of trail, event data store, dashboard, or channel
    # ARNs whose tags will be listed. The list has a limit of 20 ARNs.
    #
    # Example trail ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    #
    # Example event data store ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
    #
    # Example dashboard ARN format:
    # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
    #
    # Example channel ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
    member resource_id_list : ::Array(::String), "ResourceIdList", required: true

    # Reserved for future use.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of resource tags.
    member resource_tag_list : ::Array(AWS::CloudTrail::ResourceTag), "ResourceTagList"

    # Reserved for future use.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTrailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to use to get the next page of results after a previous API
    # call. This token must be passed in with the same parameters that were
    # specified in the original call. For example, if the original call
    # specified an AttributeKey of 'Username' with a value of 'root', the
    # call with NextToken should include those same parameters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTrailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the name, ARN, and home Region of trails in the current
    # account.
    member trails : ::Array(AWS::CloudTrail::TrailInfo), "Trails"

    # The token to use to get the next page of results after a previous API
    # call. If the token does not appear, there are no more results to
    # return. The token must be passed in with the same parameters as the
    # previous call. For example, if the original call specified an
    # AttributeKey of 'Username' with a value of 'root', the call with
    # NextToken should include those same parameters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Specifies an attribute and value that filter the events returned.
  class LookupAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies an attribute on which to filter the events returned.
    member attribute_key : (AWS::CloudTrail::LookupAttributeKey | ::String), "AttributeKey", converter: AWS::CloudTrail::Converters::LookupAttributeKey, required: true

    # **Required.**
    # Specifies a value for the specified `AttributeKey`.
    #
    # The maximum length for the `AttributeValue` is 2000 characters. The
    # following characters ('`_`', '', '`,`', '`\\n`') count as two
    # characters towards the 2000 character limit.
    member attribute_value : ::String, "AttributeValue", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::LookupAttributeKey, LookupAttributeKey,
    {EventId, "EventId", ""},
    {EventName, "EventName", ""},
    {ReadOnly, "ReadOnly", ""},
    {Username, "Username", ""},
    {ResourceType, "ResourceType", ""},
    {ResourceName, "ResourceName", ""},
    {EventSource, "EventSource", ""},
    {AccessKeyId, "AccessKeyId", ""},
  )

  # Contains a request for LookupEvents.
  class LookupEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains a list of lookup attributes. Currently the list can contain
    # only one item.
    member lookup_attributes : ::Array(AWS::CloudTrail::LookupAttribute), "LookupAttributes"

    # Specifies that only events that occur after or at the specified time
    # are returned. If the specified start time is after the specified end
    # time, an error is returned.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies that only events that occur before or at the specified time
    # are returned. If the specified end time is before the specified start
    # time, an error is returned.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the event category. If you do not specify an event category,
    # events of the category are not returned in the response. For example,
    # if you do not specify `insight` as the value of `EventCategory`, no
    # Insights events are returned.
    member event_category : (AWS::CloudTrail::EventCategory | ::String), "EventCategory", converter: AWS::CloudTrail::Converters::EventCategory

    # The number of events to return. Possible values are 1 through 50. The
    # default is 50.
    member max_results : ::Int32, "MaxResults"

    # The token to use to get the next page of results after a previous API
    # call. This token must be passed in with the same parameters that were
    # specified in the original call. For example, if the original call
    # specified an AttributeKey of 'Username' with a value of 'root', the
    # call with NextToken should include those same parameters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains a response to a LookupEvents action.
  class LookupEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of events returned based on the lookup attributes specified and
    # the CloudTrail event. The events list is sorted by time. The most
    # recent event is listed first.
    member events : ::Array(AWS::CloudTrail::Event), "Events"

    # The token to use to get the next page of results after a previous API
    # call. If the token does not appear, there are no more results to
    # return. The token must be passed in with the same parameters as the
    # previous call. For example, if the original call specified an
    # AttributeKey of 'Username' with a value of 'root', the call with
    # NextToken should include those same parameters.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct MaxConcurrentQueriesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You are already running the maximum number of concurrent queries. The
  # maximum number of concurrent queries is 10. Wait a minute for some
  # queries to finish, and then run the query again.
  class MaxConcurrentQueriesException < ServiceError
    json_error MaxConcurrentQueriesExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::MaxEventSize, MaxEventSize,
    {Standard, "Standard", ""},
    {Large, "Large", ""},
  )

  struct MaximumNumberOfTrailsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the maximum number of trails is reached.
  class MaximumNumberOfTrailsExceededException < ServiceError
    json_error MaximumNumberOfTrailsExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct NoManagementAccountSLRExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the management account does not have a
  # service-linked role.
  class NoManagementAccountSLRExistsException < ServiceError
    json_error NoManagementAccountSLRExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct NotOrganizationManagementAccountExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the account making the request is not the
  # organization's management account.
  class NotOrganizationManagementAccountException < ServiceError
    json_error NotOrganizationManagementAccountExceptionPayload, message: message, message_key: "Message"
  end

  struct NotOrganizationMasterAccountExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the Amazon Web Services account making the
  # request to create or update an organization trail or event data store is
  # not the management account for an organization in Organizations. For
  # more information, see [Prepare For Creating a Trail For Your
  # Organization](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/creating-an-organizational-trail-prepare.html)
  # or [Organization event data
  # stores](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-organizations.html).
  class NotOrganizationMasterAccountException < ServiceError
    json_error NotOrganizationMasterAccountExceptionPayload, message: message, message_key: "Message"
  end

  struct OperationNotPermittedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the requested operation is not permitted.
  class OperationNotPermittedException < ServiceError
    json_error OperationNotPermittedExceptionPayload, message: message, message_key: "Message"
  end

  struct OrganizationNotInAllFeaturesModeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when Organizations is not configured to support
  # all features. All features must be enabled in Organizations to support
  # creating an organization trail or event data store.
  class OrganizationNotInAllFeaturesModeException < ServiceError
    json_error OrganizationNotInAllFeaturesModeExceptionPayload, message: message, message_key: "Message"
  end

  struct OrganizationsNotInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the request is made from an Amazon Web
  # Services account that is not a member of an organization. To make this
  # request, sign in using the credentials of an account that belongs to an
  # organization.
  class OrganizationsNotInUseException < ServiceError
    json_error OrganizationsNotInUseExceptionPayload, message: message, message_key: "Message"
  end

  # Contains information about a partition key for an event data store.
  class PartitionKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the partition key.
    member name : ::String, "Name", required: true

    # **Required.**
    # The data type of the partition key. For example, `bigint` or `string`.
    member type_ : ::String, "Type", required: true

    define_shape_methods
  end

  # Contains information about a returned public key.
  class PublicKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DER encoded public key value in PKCS#1 format.
    member value : ::Bytes, "Value", converter: AWS::JSON::Base64Converter

    # The starting time of validity of the public key.
    member validity_start_time : ::Time, "ValidityStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The ending time of validity of the public key.
    member validity_end_time : ::Time, "ValidityEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The fingerprint of the public key.
    member fingerprint : ::String, "Fingerprint"

    define_shape_methods
  end

  class PutEventConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the trail for which you want to update event configuration
    # settings.
    member trail_name : ::String, "TrailName"

    # The Amazon Resource Name (ARN) or ID suffix of the ARN of the event
    # data store for which event configuration settings are updated.
    member event_data_store : ::String, "EventDataStore"

    # The maximum allowed size for events to be stored in the specified
    # event data store. If you are using context key selectors, MaxEventSize
    # must be set to Large.
    member max_event_size : (AWS::CloudTrail::MaxEventSize | ::String), "MaxEventSize", converter: AWS::CloudTrail::Converters::MaxEventSize

    # A list of context key selectors that will be included to provide
    # enriched event data.
    member context_key_selectors : ::Array(AWS::CloudTrail::ContextKeySelector), "ContextKeySelectors"

    # The list of aggregation configurations that you want to configure for
    # the trail.
    member aggregation_configurations : ::Array(AWS::CloudTrail::AggregationConfiguration), "AggregationConfigurations"

    define_shape_methods
  end

  class PutEventConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the trail that has aggregation
    # enabled.
    member trail_arn : ::String, "TrailARN"

    # The Amazon Resource Name (ARN) or ID suffix of the ARN of the event
    # data store for which the event configuration settings were updated.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The maximum allowed size for events stored in the specified event data
    # store.
    member max_event_size : (AWS::CloudTrail::MaxEventSize | ::String), "MaxEventSize", converter: AWS::CloudTrail::Converters::MaxEventSize

    # The list of context key selectors that are configured for the event
    # data store.
    member context_key_selectors : ::Array(AWS::CloudTrail::ContextKeySelector), "ContextKeySelectors"

    # A list of aggregation configurations that are configured for the
    # trail.
    member aggregation_configurations : ::Array(AWS::CloudTrail::AggregationConfiguration), "AggregationConfigurations"

    define_shape_methods
  end

  class PutEventSelectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the trail or trail ARN. If you specify a trail
    # name, the string must meet the following requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), periods (.),
    #   underscores (_), or dashes (-)
    # - Start with a letter or number, and end with a letter or number
    # - Be between 3 and 128 characters
    # - Have no adjacent periods, underscores or dashes. Names like
    #   `my-_namespace` and `my--namespace` are not valid.
    # - Not be in IP address format (for example, 192.168.5.4)
    #
    # If you specify a trail ARN, it must be in the following format.
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member trail_name : ::String, "TrailName", required: true

    # Specifies the settings for your event selectors. You can use event
    # selectors to log management events and data events for the following
    # resource types:
    #
    # - `AWS::DynamoDB::Table`
    # - `AWS::Lambda::Function`
    # - `AWS::S3::Object`
    #
    # You can't use event selectors to log network activity events.
    #
    # You can configure up to five event selectors for a trail. You can use
    # either `EventSelectors` or `AdvancedEventSelectors` in a
    # `PutEventSelectors` request, but not both. If you apply
    # `EventSelectors` to a trail, any existing `AdvancedEventSelectors` are
    # overwritten.
    member event_selectors : ::Array(AWS::CloudTrail::EventSelector), "EventSelectors"

    # Specifies the settings for advanced event selectors. You can use
    # advanced event selectors to log management events, data events for all
    # resource types, and network activity events.
    #
    # You can add advanced event selectors, and conditions for your advanced
    # event selectors, up to a maximum of 500 values for all conditions and
    # selectors on a trail. You can use either `AdvancedEventSelectors` or
    # `EventSelectors`, but not both. If you apply `AdvancedEventSelectors`
    # to a trail, any existing `EventSelectors` are overwritten. For more
    # information about advanced event selectors, see [Logging data
    # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-data-events-with-cloudtrail.html)
    # and [Logging network activity
    # events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/logging-network-events-with-cloudtrail.html)
    # in the *CloudTrail User Guide*.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    define_shape_methods
  end

  class PutEventSelectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the ARN of the trail that was updated with event selectors.
    # The following is the format of a trail ARN.
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member trail_arn : ::String, "TrailARN"

    # Specifies the event selectors configured for your trail.
    member event_selectors : ::Array(AWS::CloudTrail::EventSelector), "EventSelectors"

    # Specifies the advanced event selectors configured for your trail.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    define_shape_methods
  end

  class PutInsightSelectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudTrail trail for which you want to change or add
    # Insights selectors.
    #
    # You cannot use this parameter with the `EventDataStore` and
    # `InsightsDestination` parameters.
    member trail_name : ::String, "TrailName"

    # **Required.**
    # Contains the Insights types you want to log on a specific category of
    # events on a trail or event data store. `ApiCallRateInsight` and
    # `ApiErrorRateInsight` are valid Insight types.The EventCategory field
    # can specify `Management` or `Data` events or both. For event data
    # store, you can log Insights for management events only.
    #
    # The `ApiCallRateInsight` Insights type analyzes write-only management
    # 	 API calls or read and write data API calls that are aggregated per
    # minute against a baseline API call volume.
    #
    # The `ApiErrorRateInsight` Insights type analyzes management and data
    # API calls that result in error codes. The error is shown if the API
    # call is 	 unsuccessful.
    member insight_selectors : ::Array(AWS::CloudTrail::InsightSelector), "InsightSelectors", required: true

    # The ARN (or ID suffix of the ARN) of the source event data store for
    # which you want to change or add Insights selectors. To enable Insights
    # on an event data store, you must provide both the `EventDataStore` and
    # `InsightsDestination` parameters.
    #
    # You cannot use this parameter with the `TrailName` parameter.
    member event_data_store : ::String, "EventDataStore"

    # The ARN (or ID suffix of the ARN) of the destination event data store
    # that logs Insights events. To enable Insights on an event data store,
    # you must provide both the `EventDataStore` and `InsightsDestination`
    # parameters.
    #
    # You cannot use this parameter with the `TrailName` parameter.
    member insights_destination : ::String, "InsightsDestination"

    define_shape_methods
  end

  class PutInsightSelectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a trail for which you want to change
    # or add Insights selectors.
    member trail_arn : ::String, "TrailARN"

    # Contains the Insights types you want to log on a specific category of
    # events in a trail or event data store. `ApiCallRateInsight` and
    # `ApiErrorRateInsight` are valid Insight types.The EventCategory field
    # can specify `Management` or `Data` events or both. For event data
    # store, you can only log Insights for management events only.
    member insight_selectors : ::Array(AWS::CloudTrail::InsightSelector), "InsightSelectors"

    # The Amazon Resource Name (ARN) of the source event data store for
    # which you want to change or add Insights selectors.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The ARN of the destination event data store that logs Insights events.
    member insights_destination : ::String, "InsightsDestination"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the CloudTrail event data store,
    # dashboard, or channel attached to the resource-based policy.
    #
    # Example event data store ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
    #
    # Example dashboard ARN format:
    # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
    #
    # Example channel ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A JSON-formatted string for an Amazon Web Services resource-based
    # policy.
    #
    # For example resource-based policies, see [CloudTrail resource-based
    # policy
    # examples](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/security_iam_resource-based-policy-examples.html)
    # in the *CloudTrail User Guide*.
    member resource_policy : ::String, "ResourcePolicy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the CloudTrail event data store,
    # dashboard, or channel attached to the resource-based policy.
    #
    # Example event data store ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
    #
    # Example dashboard ARN format:
    # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
    #
    # Example channel ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
    member resource_arn : ::String, "ResourceArn"

    # The JSON-formatted string of the Amazon Web Services resource-based
    # policy attached to the CloudTrail event data store, dashboard, or
    # channel.
    member resource_policy : ::String, "ResourcePolicy"

    # The default resource-based policy that is automatically generated for
    # the delegated administrator of an Organizations organization. This
    # policy will be evaluated in tandem with any policy you submit for the
    # resource. For more information about this policy, see [Default
    # resource policy for delegated
    # administrators](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-organizations.html#cloudtrail-lake-organizations-eds-rbp).
    member delegated_admin_resource_policy : ::String, "DelegatedAdminResourcePolicy"

    define_shape_methods
  end

  # A SQL string of criteria about events that you want to collect in an
  # event data store.
  class Query
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a query.
    member query_id : ::String, "QueryId"

    # The status of the query. This can be `QUEUED`, `RUNNING`, `FINISHED`,
    # `FAILED`, `TIMED_OUT`, or `CANCELLED`.
    member query_status : (AWS::CloudTrail::QueryStatus | ::String), "QueryStatus", converter: AWS::CloudTrail::Converters::QueryStatus

    # The creation time of a query.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct QueryIdNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The query ID does not exist or does not map to a query.
  class QueryIdNotFoundException < ServiceError
    json_error QueryIdNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Metadata about a query, such as the number of results.
  class QueryStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of results returned.
    member results_count : ::Int32, "ResultsCount"

    # The total number of results returned by a query.
    member total_results_count : ::Int32, "TotalResultsCount"

    # The total bytes that the query scanned in the event data store. This
    # value matches the number of bytes for which your account is billed for
    # the query, unless the query is still running.
    member bytes_scanned : ::Int64, "BytesScanned"

    define_shape_methods
  end

  # Gets metadata about a query, including the number of events that were
  # matched, the total number of events scanned, the query run time in
  # milliseconds, and the query's creation time.
  class QueryStatisticsForDescribeQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of events that matched a query.
    member events_matched : ::Int64, "EventsMatched"

    # The number of events that the query scanned in the event data store.
    member events_scanned : ::Int64, "EventsScanned"

    # The total bytes that the query scanned in the event data store. This
    # value matches the number of bytes for which your account is billed for
    # the query, unless the query is still running.
    member bytes_scanned : ::Int64, "BytesScanned"

    # The query's run time, in milliseconds.
    member execution_time_in_millis : ::Int32, "ExecutionTimeInMillis"

    # The creation time of the query.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::QueryStatus, QueryStatus,
    {Queued, "QUEUED", ""},
    {Running, "RUNNING", ""},
    {Finished, "FINISHED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::ReadWriteType, ReadWriteType,
    {ReadOnly, "ReadOnly", ""},
    {WriteOnly, "WriteOnly", ""},
    {All, "All", ""},
  )

  # The schedule for a dashboard refresh.
  class RefreshSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The frequency at which you want the dashboard refreshed.
    member frequency : AWS::CloudTrail::RefreshScheduleFrequency, "Frequency"

    # Specifies whether the refresh schedule is enabled. Set the value to
    # `ENABLED` to enable the refresh schedule, or to `DISABLED` to turn off
    # the refresh schedule.
    member status : (AWS::CloudTrail::RefreshScheduleStatus | ::String), "Status", converter: AWS::CloudTrail::Converters::RefreshScheduleStatus

    # The time of day in UTC to run the schedule; for hourly only refer to
    # minutes; default is 00:00.
    member time_of_day : ::String, "TimeOfDay"

    define_shape_methods
  end

  # Specifies the frequency for a dashboard refresh schedule.
  #
  # For a custom dashboard, you can schedule a refresh for every 1, 6, 12,
  # or 24 hours, or every day.
  class RefreshScheduleFrequency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unit to use for the refresh.
    #
    # For custom dashboards, the unit can be `HOURS` or `DAYS`.
    #
    # For the Highlights dashboard, the `Unit` must be `HOURS`.
    member unit : (AWS::CloudTrail::RefreshScheduleFrequencyUnit | ::String), "Unit", converter: AWS::CloudTrail::Converters::RefreshScheduleFrequencyUnit

    # The value for the refresh schedule.
    #
    # For custom dashboards, the following values are valid when the unit is
    # `HOURS`: `1`, `6`, `12`, `24`
    #
    # For custom dashboards, the only valid value when the unit is `DAYS` is
    # `1`.
    #
    # For the Highlights dashboard, the `Value` must be `6`.
    member value : ::Int32, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::RefreshScheduleFrequencyUnit, RefreshScheduleFrequencyUnit,
    {Hours, "HOURS", ""},
    {Days, "DAYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::RefreshScheduleStatus, RefreshScheduleStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies an organization member account ID as a CloudTrail delegated
  # administrator.
  class RegisterOrganizationDelegatedAdminRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An organization member account ID that you want to designate as a
    # delegated administrator.
    member member_account_id : ::String, "MemberAccountId", required: true

    define_shape_methods
  end

  # Returns the following response if successful. Otherwise, returns an
  # error.
  class RegisterOrganizationDelegatedAdminResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the tags to remove from a trail, event data store, dashboard,
  # or channel.
  class RemoveTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ARN of the trail, event data store, dashboard, or
    # channel from which tags should be removed.
    #
    # Example trail ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    #
    # Example event data store ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
    #
    # Example dashboard ARN format:
    # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
    #
    # Example channel ARN format:
    # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # Specifies a list of tags to be removed.
    member tags_list : ::Array(AWS::CloudTrail::Tag), "TagsList", required: true

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class RemoveTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about a widget on a CloudTrail Lake dashboard.
  class RequestWidget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The query statement for the widget. For custom dashboard widgets, you
    # can query across multiple event data stores as long as all event data
    # stores exist in your account.
    #
    # **Note:**
    #
    # When a query uses `?` with `eventTime`, `?` must be surrounded by
    # single quotes as follows: `'?'`.
    member query_statement : ::String, "QueryStatement", required: true

    # **Required.**
    # The view properties for the widget. For more information about view
    # properties, see [View properties for
    # widgets](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/lake-widget-properties.html)
    # in the *CloudTrail User Guide*.
    member view_properties : ::Hash(::String, ::String), "ViewProperties", required: true

    # The optional query parameters. The following query parameters are
    # valid: `$StartTime$`, `$EndTime$`, and `$Period$`.
    member query_parameters : ::Array(::String), "QueryParameters"

    define_shape_methods
  end

  # Specifies the type and name of a resource referenced by an event.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of a resource referenced by the event returned. When the
    # resource type cannot be determined, null is returned. Some examples of
    # resource types are: **Instance** for EC2, **Trail** for CloudTrail,
    # **DBInstance** for Amazon RDS, and **AccessKey** for IAM. To learn
    # more about how to look up and filter events by the resource types
    # supported for a service, see [Filtering CloudTrail
    # Events](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/view-cloudtrail-events-console.html#filtering-cloudtrail-events).
    member resource_type : ::String, "ResourceType"

    # The name of the resource referenced by the event returned. These are
    # user-created names whose values will depend on the environment. For
    # example, the resource name might be "auto-scaling-test-group" for an
    # Auto Scaling Group or "i-1234567" for an EC2 Instance.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  struct ResourceARNNotValidExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the provided resource does not exist, or
  # the ARN format of the resource is not valid.
  #
  # The following is the format of an event data store ARN:
  # `arn:aws:cloudtrail:us-east-2:123456789012:eventdatastore/EXAMPLE-f852-4e8f-8bd1-bcf6cEXAMPLE`
  #
  # The following is the format of a dashboard ARN:
  # `arn:aws:cloudtrail:us-east-1:123456789012:dashboard/exampleDash`
  #
  # The following is the format of a channel ARN:
  # `arn:aws:cloudtrail:us-east-2:123456789012:channel/01234567890`
  class ResourceARNNotValidException < ServiceError
    json_error ResourceARNNotValidExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified resource is not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourcePolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified resource policy is not
  # found.
  class ResourcePolicyNotFoundException < ServiceError
    json_error ResourcePolicyNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourcePolicyNotValidExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the resouce-based policy has syntax
  # errors, or contains a principal that is not valid.
  class ResourcePolicyNotValidException < ServiceError
    json_error ResourcePolicyNotValidExceptionPayload, message: message, message_key: "Message"
  end

  # A resource tag.
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the ARN of the resource.
    member resource_id : ::String, "ResourceId"

    # A list of tags.
    member tags_list : ::Array(AWS::CloudTrail::Tag), "TagsList"

    define_shape_methods
  end

  struct ResourceTypeNotSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified resource type is not
  # supported by CloudTrail.
  class ResourceTypeNotSupportedException < ServiceError
    json_error ResourceTypeNotSupportedExceptionPayload, message: message, message_key: "Message"
  end

  class RestoreEventDataStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or the ID suffix of the ARN) of the event data store that you
    # want to restore.
    member event_data_store : ::String, "EventDataStore", required: true

    define_shape_methods
  end

  class RestoreEventDataStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event data store ARN.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The name of the event data store.
    member name : ::String, "Name"

    # The status of the event data store.
    member status : (AWS::CloudTrail::EventDataStoreStatus | ::String), "Status", converter: AWS::CloudTrail::Converters::EventDataStoreStatus

    # The advanced event selectors that were used to select events.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    # Indicates whether the event data store is collecting events from all
    # Regions, or only from the Region in which the event data store was
    # created.
    member multi_region_enabled : ::Bool, "MultiRegionEnabled"

    # Indicates whether an event data store is collecting logged events for
    # an organization in Organizations.
    member organization_enabled : ::Bool, "OrganizationEnabled"

    # The retention period, in days.
    member retention_period : ::Int32, "RetentionPeriod"

    # Indicates that termination protection is enabled and the event data
    # store cannot be automatically deleted.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    # The timestamp of an event data store's creation.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that shows when an event data store was updated, if
    # applicable. `UpdatedTimestamp` is always either the same or newer than
    # the time shown in `CreatedTimestamp`.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the KMS key ID that encrypts the events delivered by
    # CloudTrail. The value is a fully specified ARN to a KMS key in the
    # following format.
    #
    # `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # The billing mode for the event data store.
    member billing_mode : (AWS::CloudTrail::BillingMode | ::String), "BillingMode", converter: AWS::CloudTrail::Converters::BillingMode

    define_shape_methods
  end

  struct S3BucketDoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified S3 bucket does not exist.
  class S3BucketDoesNotExistException < ServiceError
    json_error S3BucketDoesNotExistExceptionPayload, message: message, message_key: "Message"
  end

  # The settings for the source S3 bucket.
  class S3ImportSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URI for the source S3 bucket.
    member s3_location_uri : ::String, "S3LocationUri", required: true

    # **Required.**
    # The Region associated with the source S3 bucket.
    member s3_bucket_region : ::String, "S3BucketRegion", required: true

    # **Required.**
    # The IAM ARN role used to access the source S3 bucket.
    member s3_bucket_access_role_arn : ::String, "S3BucketAccessRoleArn", required: true

    define_shape_methods
  end

  class SearchSampleQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The natural language phrase to use for the semantic search. The phrase
    # must be in English. The length constraint is in characters, not words.
    member search_phrase : ::String, "SearchPhrase", required: true

    # The maximum number of results to return on a single page. The default
    # value is 10.
    member max_results : ::Int32, "MaxResults"

    # A token you can use to get the next page of results. The length
    # constraint is in characters, not words.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class SearchSampleQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects containing the search results ordered from most
    # relevant to least relevant.
    member search_results : ::Array(AWS::CloudTrail::SearchSampleQueriesSearchResult), "SearchResults"

    # A token you can use to get the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A search result returned by the `SearchSampleQueries` operation.
  class SearchSampleQueriesSearchResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a sample query.
    member name : ::String, "Name"

    # A longer description of a sample query.
    member description : ::String, "Description"

    # The SQL code of the sample query.
    member sql : ::String, "SQL"

    # A value between 0 and 1 indicating the similarity between the search
    # phrase and result.
    member relevance : ::Float32, "Relevance", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the quota is exceeded. For information
  # about CloudTrail quotas, see [Service
  # quotas](https://docs.aws.amazon.com/general/latest/gr/ct.html#limits_cloudtrail)
  # in the *Amazon Web Services General Reference*.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Contains configuration information about the channel.
  class SourceConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the channel applies to a single Region or to all
    # Regions.
    member apply_to_all_regions : ::Bool, "ApplyToAllRegions"

    # The advanced event selectors that are configured for the channel.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::SourceEventCategory, SourceEventCategory,
    {Management, "Management", ""},
    {Data, "Data", ""},
  )

  class StartDashboardRefreshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the dashboard.
    member dashboard_id : ::String, "DashboardId", required: true

    # The query parameter values for the dashboard
    #
    # For custom dashboards, the following query parameters are valid:
    # `$StartTime$`, `$EndTime$`, and `$Period$`.
    #
    # For managed dashboards, the following query parameters are valid:
    # `$StartTime$`, `$EndTime$`, `$Period$`, and `$EventDataStoreId$`. The
    # `$EventDataStoreId$` query parameter is required.
    member query_parameter_values : ::Hash(::String, ::String), "QueryParameterValues"

    define_shape_methods
  end

  class StartDashboardRefreshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The refresh ID for the dashboard.
    member refresh_id : ::String, "RefreshId"

    define_shape_methods
  end

  class StartEventDataStoreIngestionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or ID suffix of the ARN) of the event data store for which
    # you want to start ingestion.
    member event_data_store : ::String, "EventDataStore", required: true

    define_shape_methods
  end

  class StartEventDataStoreIngestionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the destination event data store. Use this parameter for a
    # new import.
    member destinations : ::Array(::String), "Destinations"

    # The source S3 bucket for the import. Use this parameter for a new
    # import.
    member import_source : AWS::CloudTrail::ImportSource, "ImportSource"

    # Use with `EndEventTime` to bound a `StartImport` request, and limit
    # imported trail events to only those events logged within a specified
    # time period. When you specify a time range, CloudTrail checks the
    # prefix and log file names to verify the names contain a date between
    # the specified `StartEventTime` and `EndEventTime` before attempting to
    # import events.
    member start_event_time : ::Time, "StartEventTime", converter: AWS::JSON::EpochSecondsConverter

    # Use with `StartEventTime` to bound a `StartImport` request, and limit
    # imported trail events to only those events logged within a specified
    # time period. When you specify a time range, CloudTrail checks the
    # prefix and log file names to verify the names contain a date between
    # the specified `StartEventTime` and `EndEventTime` before attempting to
    # import events.
    member end_event_time : ::Time, "EndEventTime", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the import. Use this parameter when you are retrying an
    # import.
    member import_id : ::String, "ImportId"

    define_shape_methods
  end

  class StartImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the import.
    member import_id : ::String, "ImportId"

    # The ARN of the destination event data store.
    member destinations : ::Array(::String), "Destinations"

    # The source S3 bucket for the import.
    member import_source : AWS::CloudTrail::ImportSource, "ImportSource"

    # Used with `EndEventTime` to bound a `StartImport` request, and limit
    # imported trail events to only those events logged within a specified
    # time period.
    member start_event_time : ::Time, "StartEventTime", converter: AWS::JSON::EpochSecondsConverter

    # Used with `StartEventTime` to bound a `StartImport` request, and limit
    # imported trail events to only those events logged within a specified
    # time period.
    member end_event_time : ::Time, "EndEventTime", converter: AWS::JSON::EpochSecondsConverter

    # Shows the status of the import after a `StartImport` request. An
    # import finishes with a status of `COMPLETED` if there were no
    # failures, or `FAILED` if there were failures.
    member import_status : (AWS::CloudTrail::ImportStatus | ::String), "ImportStatus", converter: AWS::CloudTrail::Converters::ImportStatus

    # The timestamp for the import's creation.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the import's last update, if applicable.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The request to CloudTrail to start logging Amazon Web Services API calls
  # for an account.
  class StartLoggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name or the CloudTrail ARN of the trail for which
    # CloudTrail logs Amazon Web Services API calls. The following is the
    # format of a trail ARN.
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class StartLoggingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SQL code of your query.
    member query_statement : ::String, "QueryStatement"

    # The URI for the S3 bucket where CloudTrail delivers the query results.
    member delivery_s3_uri : ::String, "DeliveryS3Uri"

    # The alias that identifies a query template.
    member query_alias : ::String, "QueryAlias"

    # The query parameters for the specified `QueryAlias`.
    member query_parameters : ::Array(::String), "QueryParameters"

    # The account ID of the event data store owner.
    member event_data_store_owner_account_id : ::String, "EventDataStoreOwnerAccountId"

    define_shape_methods
  end

  class StartQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the started query.
    member query_id : ::String, "QueryId"

    # The account ID of the event data store owner.
    member event_data_store_owner_account_id : ::String, "EventDataStoreOwnerAccountId"

    define_shape_methods
  end

  class StopEventDataStoreIngestionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or ID suffix of the ARN) of the event data store for which
    # you want to stop ingestion.
    member event_data_store : ::String, "EventDataStore", required: true

    define_shape_methods
  end

  class StopEventDataStoreIngestionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StopImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the import.
    member import_id : ::String, "ImportId", required: true

    define_shape_methods
  end

  class StopImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the import.
    member import_id : ::String, "ImportId"

    # The source S3 bucket for the import.
    member import_source : AWS::CloudTrail::ImportSource, "ImportSource"

    # The ARN of the destination event data store.
    member destinations : ::Array(::String), "Destinations"

    # The status of the import.
    member import_status : (AWS::CloudTrail::ImportStatus | ::String), "ImportStatus", converter: AWS::CloudTrail::Converters::ImportStatus

    # The timestamp of the import's creation.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the import's last update.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Used with `EndEventTime` to bound a `StartImport` request, and limit
    # imported trail events to only those events logged within a specified
    # time period.
    member start_event_time : ::Time, "StartEventTime", converter: AWS::JSON::EpochSecondsConverter

    # Used with `StartEventTime` to bound a `StartImport` request, and limit
    # imported trail events to only those events logged within a specified
    # time period.
    member end_event_time : ::Time, "EndEventTime", converter: AWS::JSON::EpochSecondsConverter

    # Returns information on the stopped import.
    member import_statistics : AWS::CloudTrail::ImportStatistics, "ImportStatistics"

    define_shape_methods
  end

  # Passes the request to CloudTrail to stop logging Amazon Web Services API
  # calls for the specified account.
  class StopLoggingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name or the CloudTrail ARN of the trail for which
    # CloudTrail will stop logging Amazon Web Services API calls. The
    # following is the format of a trail ARN.
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class StopLoggingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A custom key-value pair associated with a resource such as a CloudTrail
  # trail, event data store, dashboard, or channel.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key in a key-value pair. The key must be must be no longer than
    # 128 Unicode characters. The key must be unique for the resource to
    # which it applies.
    member key : ::String, "Key", required: true

    # The value in a key-value pair of a tag. The value must be no longer
    # than 256 Unicode characters.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct TagsLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of tags per trail, event data store, dashboard, or channel
  # has exceeded the permitted amount. Currently, the limit is 50.
  class TagsLimitExceededException < ServiceError
    json_error TagsLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies the type of the aggregation templates in the aggregation
  # configuration. Valid values include API_ACTIVITY, RESOURCE_ACCESS and
  # USER_ACTIONS.
  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::Template, Template,
    {ApiActivity, "API_ACTIVITY", ""},
    {ResourceAccess, "RESOURCE_ACCESS", ""},
    {UserActions, "USER_ACTIONS", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the request rate exceeds the limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # The settings for a trail.
  class Trail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the trail set by calling CreateTrail. The maximum length is
    # 128 characters.
    member name : ::String, "Name"

    # Name of the Amazon S3 bucket into which CloudTrail delivers your trail
    # files. See [Amazon S3 Bucket naming
    # rules](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html).
    member s3_bucket_name : ::String, "S3BucketName"

    # Specifies the Amazon S3 key prefix that comes after the name of the
    # bucket you have designated for log file delivery. For more
    # information, see [Finding Your CloudTrail Log
    # Files](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/get-and-view-cloudtrail-log-files.html#cloudtrail-find-log-files).
    # The maximum length is 200 characters.
    member s3_key_prefix : ::String, "S3KeyPrefix"

    # **Deprecated.**
    #
    # This field is no longer in use. Use `SnsTopicARN`.
    member sns_topic_name : ::String, "SnsTopicName"

    # Specifies the ARN of the Amazon SNS topic that CloudTrail uses to send
    # notifications when log files are delivered. The following is the
    # format of a topic ARN.
    #
    # `arn:aws:sns:us-east-2:123456789012:MyTopic`
    member sns_topic_arn : ::String, "SnsTopicARN"

    # Set to **True** to include Amazon Web Services API calls from Amazon
    # Web Services global services such as IAM. Otherwise, **False**.
    # Setting this value to `true` only delivers global service events to
    # the trail if the trail is multi-Region or if the trail's home Region
    # is the partition leader Region (for example, us-east-1).
    member include_global_service_events : ::Bool, "IncludeGlobalServiceEvents"

    # Specifies whether the trail exists only in one Region or exists in all
    # Regions.
    member is_multi_region_trail : ::Bool, "IsMultiRegionTrail"

    # The Region in which the trail was created.
    member home_region : ::String, "HomeRegion"

    # Specifies the ARN of the trail. The following is the format of a trail
    # ARN.
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member trail_arn : ::String, "TrailARN"

    # Specifies whether log file validation is enabled.
    member log_file_validation_enabled : ::Bool, "LogFileValidationEnabled"

    # Specifies an Amazon Resource Name (ARN), a unique identifier that
    # represents the log group to which CloudTrail logs will be delivered.
    member cloud_watch_logs_log_group_arn : ::String, "CloudWatchLogsLogGroupArn"

    # Specifies the role for the CloudWatch Logs endpoint to assume to write
    # to a user's log group.
    member cloud_watch_logs_role_arn : ::String, "CloudWatchLogsRoleArn"

    # Specifies the KMS key ID that encrypts the logs and digest files
    # delivered by CloudTrail. The value is a fully specified ARN to a KMS
    # key in the following format.
    #
    # `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies if the trail has custom event selectors.
    member has_custom_event_selectors : ::Bool, "HasCustomEventSelectors"

    # Specifies whether a trail has insight types specified in an
    # `InsightSelector` list.
    member has_insight_selectors : ::Bool, "HasInsightSelectors"

    # Specifies whether the trail is an organization trail.
    member is_organization_trail : ::Bool, "IsOrganizationTrail"

    # Specifies whether recursive logging is enabled for the trail. If you
    # set `RecursiveLogging` to `false`, CloudTrail suppresses events
    # generated by CloudTrail when it delivers log files to your trail's
    # destinations, including Amazon S3 and CloudWatch Logs. The default
    # value is `true`.
    member recursive_logging : ::Bool, "RecursiveLogging"

    define_shape_methods
  end

  struct TrailAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the specified trail already exists.
  class TrailAlreadyExistsException < ServiceError
    json_error TrailAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a CloudTrail trail, including the trail's name, home
  # Region, and Amazon Resource Name (ARN).
  class TrailInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of a trail.
    member trail_arn : ::String, "TrailARN"

    # The name of a trail.
    member name : ::String, "Name"

    # The Amazon Web Services Region in which a trail was created.
    member home_region : ::String, "HomeRegion"

    define_shape_methods
  end

  struct TrailNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the trail with the given name is not
  # found.
  class TrailNotFoundException < ServiceError
    json_error TrailNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct TrailNotProvidedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is no longer in use.
  class TrailNotProvidedException < ServiceError
    json_error TrailNotProvidedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::CloudTrail::Type, Type,
    {TagContext, "TagContext", ""},
    {RequestContext, "RequestContext", ""},
  )

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Brief description of the exception returned by the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This exception is thrown when the requested operation is not supported.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN or ID (the ARN suffix) of the channel that you want to update.
    member channel : ::String, "Channel", required: true

    # The ARNs of event data stores that you want to log events arriving
    # through the channel.
    member destinations : ::Array(AWS::CloudTrail::Destination), "Destinations"

    # Changes the name of the channel.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the channel that was updated.
    member channel_arn : ::String, "ChannelArn"

    # The name of the channel that was updated.
    member name : ::String, "Name"

    # The event source of the channel that was updated.
    member source : ::String, "Source"

    # The event data stores that log events arriving through the channel.
    member destinations : ::Array(AWS::CloudTrail::Destination), "Destinations"

    define_shape_methods
  end

  class UpdateDashboardRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or ARN of the dashboard.
    member dashboard_id : ::String, "DashboardId", required: true

    # An array of widgets for the dashboard. A custom dashboard can have a
    # maximum of 10 widgets.
    #
    # To add new widgets, pass in an array that includes the existing
    # widgets along with any new widgets. Run the `GetDashboard` operation
    # to get the list of widgets for the dashboard.
    #
    # To remove widgets, pass in an array that includes the existing widgets
    # minus the widgets you want removed.
    member widgets : ::Array(AWS::CloudTrail::RequestWidget), "Widgets"

    # The refresh schedule configuration for the dashboard.
    member refresh_schedule : AWS::CloudTrail::RefreshSchedule, "RefreshSchedule"

    # Specifies whether termination protection is enabled for the dashboard.
    # If termination protection is enabled, you cannot delete the dashboard
    # until termination protection is disabled.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    define_shape_methods
  end

  class UpdateDashboardResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the dashboard.
    member dashboard_arn : ::String, "DashboardArn"

    # The name for the dashboard.
    member name : ::String, "Name"

    # The type of dashboard.
    member type_ : (AWS::CloudTrail::DashboardType | ::String), "Type", converter: AWS::CloudTrail::Converters::DashboardType

    # An array of widgets for the dashboard.
    member widgets : ::Array(AWS::CloudTrail::Widget), "Widgets"

    # The refresh schedule for the dashboard, if configured.
    member refresh_schedule : AWS::CloudTrail::RefreshSchedule, "RefreshSchedule"

    # Indicates whether termination protection is enabled for the dashboard.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    # The timestamp that shows when the dashboard was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that shows when the dashboard was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateEventDataStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN (or the ID suffix of the ARN) of the event data store that you
    # want to update.
    member event_data_store : ::String, "EventDataStore", required: true

    # The event data store name.
    member name : ::String, "Name"

    # The advanced event selectors used to select events for the event data
    # store. You can configure up to five advanced event selectors for each
    # event data store.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    # Specifies whether an event data store collects events from all
    # Regions, or only from the Region in which it was created.
    member multi_region_enabled : ::Bool, "MultiRegionEnabled"

    # Specifies whether an event data store collects events logged for an
    # organization in Organizations.
    #
    # **Note:**
    #
    # Only the management account for the organization can convert an
    # organization event data store to a non-organization event data store,
    # or convert a non-organization event data store to an organization
    # event data store.
    member organization_enabled : ::Bool, "OrganizationEnabled"

    # The retention period of the event data store, in days. If
    # `BillingMode` is set to `EXTENDABLE_RETENTION_PRICING`, you can set a
    # retention period of up to 3653 days, the equivalent of 10 years. If
    # `BillingMode` is set to `FIXED_RETENTION_PRICING`, you can set a
    # retention period of up to 2557 days, the equivalent of seven years.
    #
    # CloudTrail Lake determines whether to retain an event by checking if
    # the `eventTime` of the event is within the specified retention period.
    # For example, if you set a retention period of 90 days, CloudTrail will
    # remove events when the `eventTime` is older than 90 days.
    #
    # **Note:**
    #
    # If you decrease the retention period of an event data store,
    # CloudTrail will remove any events with an `eventTime` older than the
    # new retention period. For example, if the previous retention period
    # was 365 days and you decrease it to 100 days, CloudTrail will remove
    # events with an `eventTime` older than 100 days.
    member retention_period : ::Int32, "RetentionPeriod"

    # Indicates that termination protection is enabled and the event data
    # store cannot be automatically deleted.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    # Specifies the KMS key ID to use to encrypt the events delivered by
    # CloudTrail. The value can be an alias name prefixed by `alias/`, a
    # fully specified ARN to an alias, a fully specified ARN to a key, or a
    # globally unique identifier.
    #
    # **Important:**
    #
    # Disabling or deleting the KMS key, or removing CloudTrail permissions
    # on the key, prevents CloudTrail from logging events to the event data
    # store, and prevents users from querying the data in the event data
    # store that was encrypted with the key. After you associate an event
    # data store with a KMS key, the KMS key cannot be removed or changed.
    # Before you disable or delete a KMS key that you are using with an
    # event data store, delete or back up your event data store.
    #
    # CloudTrail also supports KMS multi-Region keys. For more information
    # about multi-Region keys, see [Using multi-Region
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html)
    # in the *Key Management Service Developer Guide*.
    #
    # Examples:
    #
    # - `alias/MyAliasName`
    # - `arn:aws:kms:us-east-2:123456789012:alias/MyAliasName`
    # - `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    # - `12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # **Note:**
    #
    # You can't change the billing mode from `EXTENDABLE_RETENTION_PRICING`
    # to `FIXED_RETENTION_PRICING`. If `BillingMode` is set to
    # `EXTENDABLE_RETENTION_PRICING` and you want to use
    # `FIXED_RETENTION_PRICING` instead, you'll need to stop ingestion on
    # the event data store and create a new event data store that uses
    # `FIXED_RETENTION_PRICING`.
    #
    # The billing mode for the event data store determines the cost for
    # ingesting events and the default and maximum retention period for the
    # event data store.
    #
    # The following are the possible values:
    #
    # - `EXTENDABLE_RETENTION_PRICING` - This billing mode is generally
    #   recommended if you want a flexible retention period of up to 3653
    #   days (about 10 years). The default retention period for this billing
    #   mode is 366 days.
    # - `FIXED_RETENTION_PRICING` - This billing mode is recommended if you
    #   expect to ingest more than 25 TB of event data per month and need a
    #   retention period of up to 2557 days (about 7 years). The default
    #   retention period for this billing mode is 2557 days.
    #
    # For more information about CloudTrail pricing, see [CloudTrail
    # Pricing](http://aws.amazon.com/cloudtrail/pricing/) and [Managing
    # CloudTrail Lake
    # costs](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-lake-manage-costs.html).
    member billing_mode : (AWS::CloudTrail::BillingMode | ::String), "BillingMode", converter: AWS::CloudTrail::Converters::BillingMode

    define_shape_methods
  end

  class UpdateEventDataStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the event data store.
    member event_data_store_arn : ::String, "EventDataStoreArn"

    # The name of the event data store.
    member name : ::String, "Name"

    # The status of an event data store.
    member status : (AWS::CloudTrail::EventDataStoreStatus | ::String), "Status", converter: AWS::CloudTrail::Converters::EventDataStoreStatus

    # The advanced event selectors that are applied to the event data store.
    member advanced_event_selectors : ::Array(AWS::CloudTrail::AdvancedEventSelector), "AdvancedEventSelectors"

    # Indicates whether the event data store includes events from all
    # Regions, or only from the Region in which it was created.
    member multi_region_enabled : ::Bool, "MultiRegionEnabled"

    # Indicates whether an event data store is collecting logged events for
    # an organization in Organizations.
    member organization_enabled : ::Bool, "OrganizationEnabled"

    # The retention period, in days.
    member retention_period : ::Int32, "RetentionPeriod"

    # Indicates whether termination protection is enabled for the event data
    # store.
    member termination_protection_enabled : ::Bool, "TerminationProtectionEnabled"

    # The timestamp that shows when an event data store was first created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp that shows when the event data store was last updated.
    # `UpdatedTimestamp` is always either the same or newer than the time
    # shown in `CreatedTimestamp`.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the KMS key ID that encrypts the events delivered by
    # CloudTrail. The value is a fully specified ARN to a KMS key in the
    # following format.
    #
    # `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # The billing mode for the event data store.
    member billing_mode : (AWS::CloudTrail::BillingMode | ::String), "BillingMode", converter: AWS::CloudTrail::Converters::BillingMode

    # Indicates the [Lake query
    # federation](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/query-federation.html)
    # status. The status is `ENABLED` if Lake query federation is enabled,
    # or `DISABLED` if Lake query federation is disabled. You cannot delete
    # an event data store if the `FederationStatus` is `ENABLED`.
    member federation_status : (AWS::CloudTrail::FederationStatus | ::String), "FederationStatus", converter: AWS::CloudTrail::Converters::FederationStatus

    # If Lake query federation is enabled, provides the ARN of the
    # federation role used to access the resources for the federated event
    # data store.
    member federation_role_arn : ::String, "FederationRoleArn"

    define_shape_methods
  end

  # Specifies settings to update for the trail.
  class UpdateTrailRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the trail or trail ARN. If `Name` is a trail
    # name, the string must meet the following requirements:
    #
    # - Contain only ASCII letters (a-z, A-Z), numbers (0-9), periods (.),
    #   underscores (_), or dashes (-)
    # - Start with a letter or number, and end with a letter or number
    # - Be between 3 and 128 characters
    # - Have no adjacent periods, underscores or dashes. Names like
    #   `my-_namespace` and `my--namespace` are not valid.
    # - Not be in IP address format (for example, 192.168.5.4)
    #
    # If `Name` is a trail ARN, it must be in the following format.
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member name : ::String, "Name", required: true

    # Specifies the name of the Amazon S3 bucket designated for publishing
    # log files. See [Amazon S3 Bucket naming
    # rules](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html).
    member s3_bucket_name : ::String, "S3BucketName"

    # Specifies the Amazon S3 key prefix that comes after the name of the
    # bucket you have designated for log file delivery. For more
    # information, see [Finding Your CloudTrail Log
    # Files](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/get-and-view-cloudtrail-log-files.html#cloudtrail-find-log-files).
    # The maximum length is 200 characters.
    member s3_key_prefix : ::String, "S3KeyPrefix"

    # Specifies the name or ARN of the Amazon SNS topic defined for
    # notification of log file delivery. The maximum length is 256
    # characters.
    member sns_topic_name : ::String, "SnsTopicName"

    # Specifies whether the trail is publishing events from global services
    # such as IAM to the log files. Setting this value to `true` only
    # delivers global service events to the trail if the trail is
    # multi-Region or if the trail's home Region is the partition leader
    # Region (for example, us-east-1).
    member include_global_service_events : ::Bool, "IncludeGlobalServiceEvents"

    # Specifies whether the trail applies only to the current Region or to
    # all Regions. The default is false. If the trail exists only in the
    # current Region and this value is set to true, shadow trails
    # (replications of the trail) will be created in the other Regions. If
    # the trail exists in all Regions and this value is set to false, the
    # trail will remain in the Region where it was created, and its shadow
    # trails in other Regions will be deleted. As a best practice, consider
    # using trails that log events in all Regions.
    member is_multi_region_trail : ::Bool, "IsMultiRegionTrail"

    # Specifies whether log file validation is enabled. The default is
    # false.
    #
    # **Note:**
    #
    # When you disable log file integrity validation, the chain of digest
    # files is broken after one hour. CloudTrail does not create digest
    # files for log files that were delivered during a period in which log
    # file integrity validation was disabled. For example, if you enable log
    # file integrity validation at noon on January 1, disable it at noon on
    # January 2, and re-enable it at noon on January 10, digest files will
    # not be created for the log files delivered from noon on January 2 to
    # noon on January 10. The same applies whenever you stop CloudTrail
    # logging or delete a trail.
    member enable_log_file_validation : ::Bool, "EnableLogFileValidation"

    # Specifies a log group name using an Amazon Resource Name (ARN), a
    # unique identifier that represents the log group to which CloudTrail
    # logs are delivered. You must use a log group that exists in your
    # account.
    #
    # Not required unless you specify `CloudWatchLogsRoleArn`.
    member cloud_watch_logs_log_group_arn : ::String, "CloudWatchLogsLogGroupArn"

    # Specifies the role for the CloudWatch Logs endpoint to assume to write
    # to a user's log group. You must use a role that exists in your
    # account.
    member cloud_watch_logs_role_arn : ::String, "CloudWatchLogsRoleArn"

    # Specifies the KMS key ID to use to encrypt the logs and digest files
    # delivered by CloudTrail. The value can be an alias name prefixed by
    # "alias/", a fully specified ARN to an alias, a fully specified ARN to
    # a key, or a globally unique identifier.
    #
    # CloudTrail also supports KMS multi-Region keys. For more information
    # about multi-Region keys, see [Using multi-Region
    # keys](https://docs.aws.amazon.com/kms/latest/developerguide/multi-region-keys-overview.html)
    # in the *Key Management Service Developer Guide*.
    #
    # Examples:
    #
    # - alias/MyAliasName
    # - arn:aws:kms:us-east-2:123456789012:alias/MyAliasName
    # - arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012
    # - 12345678-1234-1234-1234-123456789012
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies whether the trail is applied to all accounts in an
    # organization in Organizations, or only for the current Amazon Web
    # Services account. The default is false, and cannot be true unless the
    # call is made on behalf of an Amazon Web Services account that is the
    # management account for an organization in Organizations. If the trail
    # is not an organization trail and this is set to `true`, the trail will
    # be created in all Amazon Web Services accounts that belong to the
    # organization. If the trail is an organization trail and this is set to
    # `false`, the trail will remain in the current Amazon Web Services
    # account but be deleted from all member accounts in the organization.
    #
    # **Note:**
    #
    # Only the management account for the organization can convert an
    # organization trail to a non-organization trail, or convert a
    # non-organization trail to an organization trail.
    member is_organization_trail : ::Bool, "IsOrganizationTrail"

    # Specifies whether recursive logging is enabled for the trail. If you
    # set `RecursiveLogging` to `false`, CloudTrail suppresses events
    # generated by CloudTrail when it delivers log files to your trail's
    # destinations, including Amazon S3 and CloudWatch Logs. The default
    # value is `true`.
    member recursive_logging : ::Bool, "RecursiveLogging"

    define_shape_methods
  end

  # Returns the objects or data listed below if successful. Otherwise,
  # returns an error.
  class UpdateTrailResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the name of the trail.
    member name : ::String, "Name"

    # Specifies the name of the Amazon S3 bucket designated for publishing
    # log files.
    member s3_bucket_name : ::String, "S3BucketName"

    # Specifies the Amazon S3 key prefix that comes after the name of the
    # bucket you have designated for log file delivery. For more
    # information, see [Finding Your IAM Log
    # Files](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/get-and-view-cloudtrail-log-files.html#cloudtrail-find-log-files).
    member s3_key_prefix : ::String, "S3KeyPrefix"

    # **Deprecated.**
    #
    # This field is no longer in use. Use `SnsTopicARN`.
    member sns_topic_name : ::String, "SnsTopicName"

    # Specifies the ARN of the Amazon SNS topic that CloudTrail uses to send
    # notifications when log files are delivered. The following is the
    # format of a topic ARN.
    #
    # `arn:aws:sns:us-east-2:123456789012:MyTopic`
    member sns_topic_arn : ::String, "SnsTopicARN"

    # Specifies whether the trail is publishing events from global services
    # such as IAM to the log files. Setting this value to `true` only
    # delivers global service events to the trail if the trail is
    # multi-Region or if the trail's home Region is the partition leader
    # Region (for example, us-east-1).
    member include_global_service_events : ::Bool, "IncludeGlobalServiceEvents"

    # Specifies whether the trail exists in one Region or in all Regions.
    member is_multi_region_trail : ::Bool, "IsMultiRegionTrail"

    # Specifies the ARN of the trail that was updated. The following is the
    # format of a trail ARN.
    #
    # `arn:aws:cloudtrail:us-east-2:123456789012:trail/MyTrail`
    member trail_arn : ::String, "TrailARN"

    # Specifies whether log file integrity validation is enabled.
    member log_file_validation_enabled : ::Bool, "LogFileValidationEnabled"

    # Specifies the Amazon Resource Name (ARN) of the log group to which
    # CloudTrail logs are delivered.
    member cloud_watch_logs_log_group_arn : ::String, "CloudWatchLogsLogGroupArn"

    # Specifies the role for the CloudWatch Logs endpoint to assume to write
    # to a user's log group.
    member cloud_watch_logs_role_arn : ::String, "CloudWatchLogsRoleArn"

    # Specifies the KMS key ID that encrypts the logs and digest files
    # delivered by CloudTrail. The value is a fully specified ARN to a KMS
    # key in the following format.
    #
    # `arn:aws:kms:us-east-2:123456789012:key/12345678-1234-1234-1234-123456789012`
    member kms_key_id : ::String, "KmsKeyId"

    # Specifies whether the trail is an organization trail.
    member is_organization_trail : ::Bool, "IsOrganizationTrail"

    # Specifies whether recursive logging is enabled for the trail.
    member recursive_logging : ::Bool, "RecursiveLogging"

    define_shape_methods
  end

  # A widget on a CloudTrail Lake dashboard.
  class Widget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query alias used to identify the query for the widget.
    member query_alias : ::String, "QueryAlias"

    # The SQL query statement for the widget.
    member query_statement : ::String, "QueryStatement"

    # The query parameters for the widget.
    member query_parameters : ::Array(::String), "QueryParameters"

    # The view properties for the widget. For more information about view
    # properties, see [View properties for
    # widgets](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/lake-widget-properties.html)
    # in the *CloudTrail User Guide*..
    member view_properties : ::Hash(::String, ::String), "ViewProperties"

    define_shape_methods
  end
end
