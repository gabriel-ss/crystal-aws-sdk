require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::Health
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSHealth_20160804", "health", config, sdk_id: "Health")
    end

    # Configures which resource tag keys are tracked by Health for your
    # account. This operation replaces the existing configuration with the
    # specified tag keys. Only configured tag keys will appear in Health
    # event data.
    cbor_operation configure_tags, "ConfigureTags", ::AWS::Health::ConfigureTagsRequest, ::AWS::Health::ConfigureTagsResponse

    # Configures which tag keys are tracked by Health for all accounts in
    # your organization. This operation replaces the existing configuration
    # with the specified tag keys. Only configured tag keys will appear in
    # Health event data across the organization.
    cbor_operation configure_tags_for_organization, "ConfigureTagsForOrganization", ::AWS::Health::ConfigureTagsForOrganizationRequest, ::AWS::Health::ConfigureTagsForOrganizationResponse

    # Returns a list of accounts in the organization from Organizations that
    # are affected by the provided event. For more information about the
    # different types of Health events, see
    # [Event](https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html).
    #
    # Before you can call this operation, you must first enable Health to
    # work with Organizations. To do this, call the
    # [EnableHealthServiceAccessForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html)
    # operation from your organization's management account.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the next request to return more results.
    cbor_operation describe_affected_accounts_for_organization, "DescribeAffectedAccountsForOrganization", ::AWS::Health::DescribeAffectedAccountsForOrganizationRequest, ::AWS::Health::DescribeAffectedAccountsForOrganizationResponse,
      errors: [InvalidPaginationToken]

    # Returns a list of entities that have been affected by the specified
    # events, based on the specified filter criteria. Entities can refer to
    # individual customer resources, groups of customer resources, or any
    # other construct, depending on the Amazon Web Services service. Events
    # that have impact beyond that of the affected entities, or where the
    # extent of impact is unknown, include at least one entity indicating
    # this.
    #
    # At least one event ARN is required.
    #
    # **Note:**
    #
    # - This API operation uses pagination. Specify the `nextToken`
    #   parameter in the next request to return more results.
    # - This operation supports resource-level permissions. You can use this
    #   operation to allow or deny access to specific Health events. For
    #   more information, see [Resource- and action-based
    #   conditions](https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html#resource-action-based-conditions)
    #   in the *Health User Guide*.
    cbor_operation describe_affected_entities, "DescribeAffectedEntities", ::AWS::Health::DescribeAffectedEntitiesRequest, ::AWS::Health::DescribeAffectedEntitiesResponse,
      errors: [InvalidPaginationToken, UnsupportedLocale]

    # Returns a list of entities that have been affected by one or more
    # events for one or more accounts in your organization in Organizations,
    # based on the filter criteria. Entities can refer to individual
    # customer resources, groups of customer resources, or any other
    # construct, depending on the Amazon Web Services service.
    #
    # At least one event Amazon Resource Name (ARN) and account ID are
    # required.
    #
    # Before you can call this operation, you must first enable Health to
    # work with Organizations. To do this, call the
    # [EnableHealthServiceAccessForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html)
    # operation from your organization's management account.
    #
    # **Note:**
    #
    # - This API operation uses pagination. Specify the `nextToken`
    #   parameter in the next request to return more results.
    # - This operation doesn't support resource-level permissions. You can't
    #   use this operation to allow or deny access to specific Health
    #   events. For more information, see [Resource- and action-based
    #   conditions](https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html#resource-action-based-conditions)
    #   in the *Health User Guide*.
    cbor_operation describe_affected_entities_for_organization, "DescribeAffectedEntitiesForOrganization", ::AWS::Health::DescribeAffectedEntitiesForOrganizationRequest, ::AWS::Health::DescribeAffectedEntitiesForOrganizationResponse,
      errors: [InvalidPaginationToken, UnsupportedLocale]

    # Returns the number of entities that are affected by each of the
    # specified events.
    cbor_operation describe_entity_aggregates, "DescribeEntityAggregates", ::AWS::Health::DescribeEntityAggregatesRequest, ::AWS::Health::DescribeEntityAggregatesResponse

    # Returns a list of entity aggregates for your Organizations that are
    # affected by each of the specified events.
    cbor_operation describe_entity_aggregates_for_organization, "DescribeEntityAggregatesForOrganization", ::AWS::Health::DescribeEntityAggregatesForOrganizationRequest, ::AWS::Health::DescribeEntityAggregatesForOrganizationResponse

    # Returns the number of events of each event type (issue, scheduled
    # change, and account notification). If no filter is specified, the
    # counts of all events in each category are returned.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the next request to return more results.
    cbor_operation describe_event_aggregates, "DescribeEventAggregates", ::AWS::Health::DescribeEventAggregatesRequest, ::AWS::Health::DescribeEventAggregatesResponse,
      errors: [InvalidPaginationToken]

    # Returns detailed information about one or more specified events.
    # Information includes standard event data (Amazon Web Services Region,
    # service, and so on, as returned by
    # [DescribeEvents](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEvents.html)),
    # a detailed event description, and possible additional metadata that
    # depends upon the nature of the event. Affected entities are not
    # included. To retrieve the entities, use the
    # [DescribeAffectedEntities](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntities.html)
    # operation.
    #
    # If a specified event can't be retrieved, an error message is returned
    # for that event.
    #
    # **Note:**
    #
    # This operation supports resource-level permissions. You can use this
    # operation to allow or deny access to specific Health events. For more
    # information, see [Resource- and action-based
    # conditions](https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html#resource-action-based-conditions)
    # in the *Health User Guide*.
    cbor_operation describe_event_details, "DescribeEventDetails", ::AWS::Health::DescribeEventDetailsRequest, ::AWS::Health::DescribeEventDetailsResponse,
      errors: [UnsupportedLocale]

    # Returns detailed information about one or more specified events for
    # one or more Amazon Web Services accounts in your organization. This
    # information includes standard event data (such as the Amazon Web
    # Services Region and service), an event description, and (depending on
    # the event) possible metadata. This operation doesn't return affected
    # entities, such as the resources related to the event. To return
    # affected entities, use the
    # [DescribeAffectedEntitiesForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntitiesForOrganization.html)
    # operation.
    #
    # **Note:**
    #
    # Before you can call this operation, you must first enable Health to
    # work with Organizations. To do this, call the
    # [EnableHealthServiceAccessForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html)
    # operation from your organization's management account.
    #
    # When you call the `DescribeEventDetailsForOrganization` operation,
    # specify the `organizationEventDetailFilters` object in the request.
    # Depending on the Health event type, note the following differences:
    #
    # - To return event details for a public event, you must specify a null
    #   value for the `awsAccountId` parameter. If you specify an account ID
    #   for a public event, Health returns an error message because public
    #   events aren't specific to an account.
    # - To return event details for an event that is specific to an account
    #   in your organization, you must specify the `awsAccountId` parameter
    #   in the request. If you don't specify an account ID, Health returns
    #   an error message because the event is specific to an account in your
    #   organization.
    #
    # For more information, see
    # [Event](https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html).
    #
    # **Note:**
    #
    # This operation doesn't support resource-level permissions. You can't
    # use this operation to allow or deny access to specific Health events.
    # For more information, see [Resource- and action-based
    # conditions](https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html#resource-action-based-conditions)
    # in the *Health User Guide*.
    cbor_operation describe_event_details_for_organization, "DescribeEventDetailsForOrganization", ::AWS::Health::DescribeEventDetailsForOrganizationRequest, ::AWS::Health::DescribeEventDetailsForOrganizationResponse,
      errors: [UnsupportedLocale]

    # Returns information about events that meet the specified filter
    # criteria. Events are returned in a summary form and do not include the
    # detailed description, any additional metadata that depends on the
    # event type, or any affected resources. To retrieve that information,
    # use the
    # [DescribeEventDetails](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetails.html)
    # and
    # [DescribeAffectedEntities](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntities.html)
    # operations.
    #
    # If no filter criteria are specified, all events are returned. Results
    # are sorted by `lastModifiedTime`, starting with the most recent event.
    #
    # **Note:**
    #
    # - When you call the `DescribeEvents` operation and specify an entity
    #   for the `entityValues` parameter, Health might return public events
    #   that aren't specific to that resource. For example, if you call
    #   `DescribeEvents` and specify an ID for an Amazon Elastic Compute
    #   Cloud (Amazon EC2) instance, Health might return events that aren't
    #   specific to that resource or service. To get events that are
    #   specific to a service, use the `services` parameter in the `filter`
    #   object. For more information, see
    #   [Event](https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html).
    # - This API operation uses pagination. Specify the `nextToken`
    #   parameter in the next request to return more results.
    cbor_operation describe_events, "DescribeEvents", ::AWS::Health::DescribeEventsRequest, ::AWS::Health::DescribeEventsResponse,
      errors: [InvalidPaginationToken, UnsupportedLocale]

    # Returns information about events across your organization in
    # Organizations. You can use the`filters` parameter to specify the
    # events that you want to return. Events are returned in a summary form
    # and don't include the affected accounts, detailed description, any
    # additional metadata that depends on the event type, or any affected
    # resources. To retrieve that information, use the following operations:
    #
    # - [DescribeAffectedAccountsForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedAccountsForOrganization.html)
    # - [DescribeEventDetailsForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetailsForOrganization.html)
    # - [DescribeAffectedEntitiesForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntitiesForOrganization.html)
    #
    # If you don't specify a `filter`, the `DescribeEventsForOrganizations`
    # returns all events across your organization. Results are sorted by
    # `lastModifiedTime`, starting with the most recent event.
    #
    # For more information about the different types of Health events, see
    # [Event](https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html).
    #
    # Before you can call this operation, you must first enable Health to
    # work with Organizations. To do this, call the
    # [EnableHealthServiceAccessForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html)
    # operation from your organization's management account.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the next request to return more results.
    cbor_operation describe_events_for_organization, "DescribeEventsForOrganization", ::AWS::Health::DescribeEventsForOrganizationRequest, ::AWS::Health::DescribeEventsForOrganizationResponse,
      errors: [InvalidPaginationToken, UnsupportedLocale]

    # Returns the event types that meet the specified filter criteria. You
    # can use this API operation to find information about the Health event,
    # such as the category, Amazon Web Services service, and event code. The
    # metadata for each event appears in the
    # [EventType](https://docs.aws.amazon.com/health/latest/APIReference/API_EventType.html)
    # object.
    #
    # If you don't specify a filter criteria, the API operation returns all
    # event types, in no particular order.
    #
    # **Note:**
    #
    # This API operation uses pagination. Specify the `nextToken` parameter
    # in the next request to return more results.
    cbor_operation describe_event_types, "DescribeEventTypes", ::AWS::Health::DescribeEventTypesRequest, ::AWS::Health::DescribeEventTypesResponse,
      errors: [InvalidPaginationToken, UnsupportedLocale]

    # This operation provides status information on enabling or disabling
    # Health to work with your organization. To call this operation, you
    # must use the organization's management account.
    cbor_operation describe_health_service_status_for_organization, "DescribeHealthServiceStatusForOrganization", nil, ::AWS::Health::DescribeHealthServiceStatusForOrganizationResponse

    # Returns lifecycle information for Amazon Web Services services,
    # including end-of-life dates, version recommendations, and lifecycle
    # events.
    cbor_operation describe_service_lifecycle, "DescribeServiceLifecycle", ::AWS::Health::DescribeServiceLifecycleRequest, ::AWS::Health::DescribeServiceLifecycleResponse,
      errors: [InvalidPaginationToken]

    # Returns the list of resource tag keys configured for Health event
    # tracking in your account.
    cbor_operation describe_tag_keys, "DescribeTagKeys", nil, ::AWS::Health::DescribeTagKeysResponse

    # Returns the list of tag keys configured for Health event tracking
    # across your organization.
    cbor_operation describe_tag_keys_for_organization, "DescribeTagKeysForOrganization", nil, ::AWS::Health::DescribeTagKeysForOrganizationResponse

    # Returns the resource tags associated with Health events for your
    # account. Use this operation to retrieve the actual tag key-value pairs
    # attached to affected entities.
    cbor_operation describe_tags, "DescribeTags", ::AWS::Health::DescribeTagsRequest, ::AWS::Health::DescribeTagsResponse,
      errors: [InvalidPaginationToken]

    # Returns the tags associated with Health events across all accounts in
    # your organization.
    cbor_operation describe_tags_for_organization, "DescribeTagsForOrganization", ::AWS::Health::DescribeTagsForOrganizationRequest, ::AWS::Health::DescribeTagsForOrganizationResponse,
      errors: [InvalidPaginationToken]

    # Returns the current onboarding status of the Health tags feature for
    # your account.
    cbor_operation describe_tags_onboarding_status, "DescribeTagsOnboardingStatus", nil, ::AWS::Health::DescribeTagsOnboardingStatusResponse

    # Returns the current onboarding status of the Health tags feature for
    # your organization.
    cbor_operation describe_tags_onboarding_status_for_organization, "DescribeTagsOnboardingStatusForOrganization", nil, ::AWS::Health::DescribeTagsOnboardingStatusForOrganizationResponse

    # Disables Health from working with Organizations. To call this
    # operation, you must sign in to the organization's management account.
    # For more information, see [Aggregating Health
    # events](https://docs.aws.amazon.com/health/latest/ug/aggregate-events.html)
    # in the *Health User Guide*.
    #
    # This operation doesn't remove the service-linked role from the
    # management account in your organization. You must use the IAM console,
    # API, or Command Line Interface (CLI) to remove the service-linked
    # role. For more information, see [Deleting a Service-Linked
    # Role](https://docs.aws.amazon.com/IAM/latest/UserGuide/using-service-linked-roles.html#delete-service-linked-role)
    # in the *IAM User Guide*.
    #
    # **Note:**
    #
    # You can also disable the organizational feature by using the
    # Organizations
    # [DisableAWSServiceAccess](https://docs.aws.amazon.com/organizations/latest/APIReference/API_DisableAWSServiceAccess.html)
    # API operation. After you call this operation, Health stops aggregating
    # events for all other Amazon Web Services accounts in your
    # organization. If you call the Health API operations for organizational
    # view, Health returns an error. Health continues to aggregate health
    # events for your Amazon Web Services account.
    cbor_operation disable_health_service_access_for_organization, "DisableHealthServiceAccessForOrganization", nil, nil, return_type: Nil,
      errors: [ConcurrentModificationException]

    # Disables the Health tags feature for your account. After disabling,
    # Health events will no longer include resource tag information.
    # Previously configured tag keys are discarded.
    cbor_operation disable_tags, "DisableTags", nil, nil, return_type: Nil

    # Disables the Health tags feature for all accounts in your
    # organization.
    cbor_operation disable_tags_for_organization, "DisableTagsForOrganization", nil, nil, return_type: Nil

    # Enables Health to work with Organizations. You can use the
    # organizational view feature to aggregate events from all Amazon Web
    # Services accounts in your organization in a centralized location.
    #
    # This operation also creates a service-linked role for the management
    # account in the organization.
    #
    # **Note:**
    #
    # To call this operation, you must meet the following requirements:
    #
    # - You must have a Amazon Web Services Business Support+, Amazon Web
    #   Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan from [Amazon Web Services
    #   Support](http://aws.amazon.com/premiumsupport/) to use the Health
    #   API. If you call the Health API from an Amazon Web Services account
    #   that doesn't have a Amazon Web Services Business Support+, Amazon
    #   Web Services Enterprise Support, or Amazon Web Services Unified
    #   Operations plan, you receive a `SubscriptionRequiredException`
    #   error.
    # - You must have permission to call this operation from the
    #   organization's management account. For example IAM policies, see
    #   [Health identity-based policy
    #   examples](https://docs.aws.amazon.com/health/latest/ug/security_iam_id-based-policy-examples.html).
    #
    # If you don't have the required support plan, you can instead use the
    # Health console to enable the organizational view feature. For more
    # information, see [Aggregating Health
    # events](https://docs.aws.amazon.com/health/latest/ug/aggregate-events.html)
    # in the *Health User Guide*.
    cbor_operation enable_health_service_access_for_organization, "EnableHealthServiceAccessForOrganization", nil, nil, return_type: Nil,
      errors: [ConcurrentModificationException]

    # Enables the Health tags feature for your account. Once enabled, Health
    # events will include resource tag information for affected entities. If
    # the feature is already enabled, this operation has no effect.
    cbor_operation enable_tags, "EnableTags", nil, nil, return_type: Nil

    # Enables the Health tags feature for all accounts in your organization.
    # Once enabled, Health events will include resource tag information for
    # affected entities across your organization.
    cbor_operation enable_tags_for_organization, "EnableTagsForOrganization", nil, nil, return_type: Nil

    def describe_affected_accounts_for_organization_pages(input : DescribeAffectedAccountsForOrganizationRequest) : ::Iterator(DescribeAffectedAccountsForOrganizationResponse)
      Paginators::DescribeAffectedAccountsForOrganization.new(self, input)
    end

    define_kwargs_overload(:describe_affected_accounts_for_organization_pages, DescribeAffectedAccountsForOrganizationRequest, ::Iterator(DescribeAffectedAccountsForOrganizationResponse))

    def describe_affected_accounts_for_organization_each_item(input : DescribeAffectedAccountsForOrganizationRequest) : ::Iterator(::String)
      describe_affected_accounts_for_organization_pages(input).flat_map do |page|
        page.affected_accounts || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_affected_accounts_for_organization_each_item, DescribeAffectedAccountsForOrganizationRequest, ::Iterator(::String))

    def describe_affected_entities_pages(input : DescribeAffectedEntitiesRequest) : ::Iterator(DescribeAffectedEntitiesResponse)
      Paginators::DescribeAffectedEntities.new(self, input)
    end

    define_kwargs_overload(:describe_affected_entities_pages, DescribeAffectedEntitiesRequest, ::Iterator(DescribeAffectedEntitiesResponse))

    def describe_affected_entities_each_item(input : DescribeAffectedEntitiesRequest) : ::Iterator(AffectedEntity)
      describe_affected_entities_pages(input).flat_map do |page|
        page.entities || ::Array(AffectedEntity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_affected_entities_each_item, DescribeAffectedEntitiesRequest, ::Iterator(AffectedEntity))

    def describe_affected_entities_for_organization_pages(input : DescribeAffectedEntitiesForOrganizationRequest) : ::Iterator(DescribeAffectedEntitiesForOrganizationResponse)
      Paginators::DescribeAffectedEntitiesForOrganization.new(self, input)
    end

    define_kwargs_overload(:describe_affected_entities_for_organization_pages, DescribeAffectedEntitiesForOrganizationRequest, ::Iterator(DescribeAffectedEntitiesForOrganizationResponse))

    def describe_affected_entities_for_organization_each_item(input : DescribeAffectedEntitiesForOrganizationRequest) : ::Iterator(AffectedEntity)
      describe_affected_entities_for_organization_pages(input).flat_map do |page|
        page.entities || ::Array(AffectedEntity?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_affected_entities_for_organization_each_item, DescribeAffectedEntitiesForOrganizationRequest, ::Iterator(AffectedEntity))

    def describe_event_aggregates_pages(input : DescribeEventAggregatesRequest) : ::Iterator(DescribeEventAggregatesResponse)
      Paginators::DescribeEventAggregates.new(self, input)
    end

    define_kwargs_overload(:describe_event_aggregates_pages, DescribeEventAggregatesRequest, ::Iterator(DescribeEventAggregatesResponse))

    def describe_event_aggregates_each_item(input : DescribeEventAggregatesRequest) : ::Iterator(EventAggregate)
      describe_event_aggregates_pages(input).flat_map do |page|
        page.event_aggregates || ::Array(EventAggregate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_event_aggregates_each_item, DescribeEventAggregatesRequest, ::Iterator(EventAggregate))

    def describe_events_pages(input : DescribeEventsRequest) : ::Iterator(DescribeEventsResponse)
      Paginators::DescribeEvents.new(self, input)
    end

    define_kwargs_overload(:describe_events_pages, DescribeEventsRequest, ::Iterator(DescribeEventsResponse))

    def describe_events_each_item(input : DescribeEventsRequest) : ::Iterator(Event)
      describe_events_pages(input).flat_map do |page|
        page.events || ::Array(Event?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_each_item, DescribeEventsRequest, ::Iterator(Event))

    def describe_events_for_organization_pages(input : DescribeEventsForOrganizationRequest) : ::Iterator(DescribeEventsForOrganizationResponse)
      Paginators::DescribeEventsForOrganization.new(self, input)
    end

    define_kwargs_overload(:describe_events_for_organization_pages, DescribeEventsForOrganizationRequest, ::Iterator(DescribeEventsForOrganizationResponse))

    def describe_events_for_organization_each_item(input : DescribeEventsForOrganizationRequest) : ::Iterator(OrganizationEvent)
      describe_events_for_organization_pages(input).flat_map do |page|
        page.events || ::Array(OrganizationEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_for_organization_each_item, DescribeEventsForOrganizationRequest, ::Iterator(OrganizationEvent))

    def describe_event_types_pages(input : DescribeEventTypesRequest) : ::Iterator(DescribeEventTypesResponse)
      Paginators::DescribeEventTypes.new(self, input)
    end

    define_kwargs_overload(:describe_event_types_pages, DescribeEventTypesRequest, ::Iterator(DescribeEventTypesResponse))

    def describe_event_types_each_item(input : DescribeEventTypesRequest) : ::Iterator(EventType)
      describe_event_types_pages(input).flat_map do |page|
        page.event_types || ::Array(EventType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_event_types_each_item, DescribeEventTypesRequest, ::Iterator(EventType))

    def describe_service_lifecycle_pages(input : DescribeServiceLifecycleRequest) : ::Iterator(DescribeServiceLifecycleResponse)
      Paginators::DescribeServiceLifecycle.new(self, input)
    end

    define_kwargs_overload(:describe_service_lifecycle_pages, DescribeServiceLifecycleRequest, ::Iterator(DescribeServiceLifecycleResponse))

    def describe_service_lifecycle_each_item(input : DescribeServiceLifecycleRequest) : ::Iterator(ServiceLifecycle)
      describe_service_lifecycle_pages(input).flat_map do |page|
        page.service_lifecycles || ::Array(ServiceLifecycle?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_service_lifecycle_each_item, DescribeServiceLifecycleRequest, ::Iterator(ServiceLifecycle))

    def describe_tags_pages(input : DescribeTagsRequest) : ::Iterator(DescribeTagsResponse)
      Paginators::DescribeTags.new(self, input)
    end

    define_kwargs_overload(:describe_tags_pages, DescribeTagsRequest, ::Iterator(DescribeTagsResponse))

    def describe_tags_each_item(input : DescribeTagsRequest) : ::Iterator(AccountTag)
      describe_tags_pages(input).flat_map do |page|
        page.tags || ::Array(AccountTag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tags_each_item, DescribeTagsRequest, ::Iterator(AccountTag))

    def describe_tags_for_organization_pages(input : DescribeTagsForOrganizationRequest) : ::Iterator(DescribeTagsForOrganizationResponse)
      Paginators::DescribeTagsForOrganization.new(self, input)
    end

    define_kwargs_overload(:describe_tags_for_organization_pages, DescribeTagsForOrganizationRequest, ::Iterator(DescribeTagsForOrganizationResponse))

    def describe_tags_for_organization_each_item(input : DescribeTagsForOrganizationRequest) : ::Iterator(OrganizationTag)
      describe_tags_for_organization_pages(input).flat_map do |page|
        page.tags || ::Array(OrganizationTag?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_tags_for_organization_each_item, DescribeTagsForOrganizationRequest, ::Iterator(OrganizationTag))
    OPERATIONS = {
      {name: :configure_tags, input: ConfigureTagsRequest, output: ConfigureTagsResponse, kind: :request},
      {name: :configure_tags_for_organization, input: ConfigureTagsForOrganizationRequest, output: ConfigureTagsForOrganizationResponse, kind: :request},
      {name: :describe_affected_accounts_for_organization, input: DescribeAffectedAccountsForOrganizationRequest, output: DescribeAffectedAccountsForOrganizationResponse, kind: :request},
      {name: :describe_affected_entities, input: DescribeAffectedEntitiesRequest, output: DescribeAffectedEntitiesResponse, kind: :request},
      {name: :describe_affected_entities_for_organization, input: DescribeAffectedEntitiesForOrganizationRequest, output: DescribeAffectedEntitiesForOrganizationResponse, kind: :request},
      {name: :describe_entity_aggregates, input: DescribeEntityAggregatesRequest, output: DescribeEntityAggregatesResponse, kind: :request},
      {name: :describe_entity_aggregates_for_organization, input: DescribeEntityAggregatesForOrganizationRequest, output: DescribeEntityAggregatesForOrganizationResponse, kind: :request},
      {name: :describe_event_aggregates, input: DescribeEventAggregatesRequest, output: DescribeEventAggregatesResponse, kind: :request},
      {name: :describe_event_details, input: DescribeEventDetailsRequest, output: DescribeEventDetailsResponse, kind: :request},
      {name: :describe_event_details_for_organization, input: DescribeEventDetailsForOrganizationRequest, output: DescribeEventDetailsForOrganizationResponse, kind: :request},
      {name: :describe_events, input: DescribeEventsRequest, output: DescribeEventsResponse, kind: :request},
      {name: :describe_events_for_organization, input: DescribeEventsForOrganizationRequest, output: DescribeEventsForOrganizationResponse, kind: :request},
      {name: :describe_event_types, input: DescribeEventTypesRequest, output: DescribeEventTypesResponse, kind: :request},
      {name: :describe_health_service_status_for_organization, input: ::Nil, output: DescribeHealthServiceStatusForOrganizationResponse, kind: :unit_input},
      {name: :describe_service_lifecycle, input: DescribeServiceLifecycleRequest, output: DescribeServiceLifecycleResponse, kind: :request},
      {name: :describe_tag_keys, input: ::Nil, output: DescribeTagKeysResponse, kind: :unit_input},
      {name: :describe_tag_keys_for_organization, input: ::Nil, output: DescribeTagKeysForOrganizationResponse, kind: :unit_input},
      {name: :describe_tags, input: DescribeTagsRequest, output: DescribeTagsResponse, kind: :request},
      {name: :describe_tags_for_organization, input: DescribeTagsForOrganizationRequest, output: DescribeTagsForOrganizationResponse, kind: :request},
      {name: :describe_tags_onboarding_status, input: ::Nil, output: DescribeTagsOnboardingStatusResponse, kind: :unit_input},
      {name: :describe_tags_onboarding_status_for_organization, input: ::Nil, output: DescribeTagsOnboardingStatusForOrganizationResponse, kind: :unit_input},
      {name: :disable_health_service_access_for_organization, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :disable_tags, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :disable_tags_for_organization, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :enable_health_service_access_for_organization, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :enable_tags, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :enable_tags_for_organization, input: ::Nil, output: Nil, kind: :unit_input},
    }
  end
end
