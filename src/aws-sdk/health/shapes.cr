require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Health
  # An entity representing an affected account, including its account ID and
  # associated tags.
  class AccountEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The 12-digit Amazon Web Services account numbers that contains the
    # affected entities.
    member account_id : ::String, "accountId"

    # A map of tag key-value pairs attached to the affected account.
    member account_tags : ::Hash(::String, ::String), "accountTags"

    define_shape_methods
  end

  # The number of entities in an account that are impacted by a specific
  # event aggregated by the entity status codes.
  class AccountEntityAggregate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The 12-digit Amazon Web Services account numbers that contains the
    # affected entities.
    member account_id : ::String, "accountId"

    # The number of entities that match the filter criteria for the
    # specified events.
    member count : ::Int32, "count", default: 0

    # The number of affected entities aggregated by the entity status codes.
    member statuses : ::Hash((AWS::Health::EntityStatusCode | ::String), ::Int32), "statuses", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Health::EntityStatusCode, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # A tag key-value pair associated with a resource in an account.
  class AccountTag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tag key.
    member key : ::String, "key"

    # The tag value.
    member value : ::String, "value"

    # The type of tag (resource tag or account tag).
    member type_ : (AWS::Health::AccountTagType | ::String), "type", converter: AWS::Health::Converters::AccountTagType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Health::AccountTagType, AccountTagType,
    {AccountResourceTag, "ACCOUNT_RESOURCE_TAG", ""},
  )

  # A filter for narrowing down affected accounts in an organization event.
  class AffectedAccountFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn"

    # A map of tag keys to lists of tag values. A tag matches when its key
    # is in the map and its value is one of the values listed for that key.
    # Matching is case sensitive, and the filter matches when at least one
    # key in the map matches.
    #
    # An account is returned when its own tags, or the tags of one of its
    # affected resources, match.
    member tags : ::Hash(::String, ::Array(::String)), "tags"

    define_shape_methods
  end

  # Information about an entity that is affected by a Health event.
  class AffectedEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the entity. Format:
    # `arn:aws:health:entity-region:aws-account:entity/entity-id`. Example:
    # `arn:aws:health:us-east-1:111222333444:entity/AVh5GGT7ul1arKr1sE1K`
    member entity_arn : ::String, "entityArn"

    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn"

    # The ID of the affected entity.
    member entity_value : ::String, "entityValue"

    # The URL of the affected entity.
    member entity_url : ::String, "entityUrl"

    # The 12-digit Amazon Web Services account number that contains the
    # affected entity.
    member aws_account_id : ::String, "awsAccountId"

    # The most recent time that the entity was updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent status of the entity affected by the event. The
    # possible values are `IMPAIRED`, `UNIMPAIRED`, `UNKNOWN`, `PENDING`,
    # and `RESOLVED`.
    member status_code : (AWS::Health::EntityStatusCode | ::String), "statusCode", converter: AWS::Health::Converters::EntityStatusCode

    # A map of resource tag key-value pairs attached to the affected entity.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # A map of account tag key-value pairs for the account that owns the
    # affected entity. This field is returned only by
    # DescribeAffectedEntitiesForOrganization and is not populated by
    # DescribeAffectedEntities.
    member account_tags : ::Hash(::String, ::String), "accountTags"

    # Additional metadata about the affected entity.
    member entity_metadata : ::Hash(::String, ::String), "entityMetadata"

    define_shape_methods
  end

  struct ConcurrentModificationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # [EnableHealthServiceAccessForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_EnableHealthServiceAccessForOrganization.html)
  # is already in progress. Wait for the action to complete before trying
  # again. To get the current status, use the
  # [DescribeHealthServiceStatusForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeHealthServiceStatusForOrganization.html)
  # operation.
  class ConcurrentModificationException < ServiceError
    cbor_error ConcurrentModificationExceptionPayload, message: message
  end

  class ConfigureTagsForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of tag keys to configure for Health event tracking across the
    # organization.
    member tag_keys : ::Array(AWS::Health::TagKeyForOrganization), "tagKeys", required: true

    define_shape_methods
  end

  class ConfigureTagsForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of tag keys that were successfully configured for the
    # organization, with the current status of each tag key.
    member configured_tag_keys : ::Array(AWS::Health::OrganizationTagKey), "configuredTagKeys"

    define_shape_methods
  end

  class ConfigureTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of resource tag keys to configure for Health event tracking.
    member tag_keys : ::Array(AWS::Health::ConfigureTagsTagKey), "tagKeys", required: true

    define_shape_methods
  end

  class ConfigureTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of resource tag keys that were successfully configured.
    member configured_tag_keys : ::Array(AWS::Health::ResourceTagKey), "configuredTagKeys"

    define_shape_methods
  end

  # A resource tag key to configure for Health event tracking.
  class ConfigureTagsTagKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag key name.
    member key : ::String, "key", required: true

    # Whether this tag key is enabled for EventBridge notifications.
    member enabled_for_event_bridge : ::Bool, "enabledForEventBridge", default: false

    define_shape_methods
  end

  # A range of dates and times that is used by the
  # [EventFilter](https://docs.aws.amazon.com/health/latest/APIReference/API_EventFilter.html)
  # and
  # [EntityFilter](https://docs.aws.amazon.com/health/latest/APIReference/API_EntityFilter.html)
  # objects. If `from` is set and `to` is set: match items where the
  # timestamp (`startTime`, `endTime`, or `lastUpdatedTime`) is between
  # `from` and `to` inclusive. If `from` is set and `to` is not set: match
  # items where the timestamp value is equal to or after `from`. If `from`
  # is not set and `to` is set: match items where the timestamp value is
  # equal to or before `to`.
  class DateTimeRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The starting date and time of a time range.
    member from : ::Time, "from", converter: AWS::JSON::EpochSecondsConverter

    # The ending date and time of a time range.
    member to : ::Time, "to", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeAffectedAccountsForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn", required: true

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 10 and
    # 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # Values to narrow the results returned.
    member filter : AWS::Health::AffectedAccountFilter, "filter"

    define_shape_methods
  end

  class DescribeAffectedAccountsForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A JSON set of elements of the affected accounts.
    member affected_accounts : ::Array(::String), "affectedAccounts"

    # The list of affected account entities, including account IDs and their
    # associated tags.
    member affected_account_entities : ::Array(AWS::Health::AccountEntity), "affectedAccountEntities"

    # This parameter specifies if the Health event is a public Amazon Web
    # Services service event or an account-specific event.
    #
    # - If the `eventScopeCode` value is `PUBLIC`, then the
    #   `affectedAccounts` value is always empty.
    # - If the `eventScopeCode` value is `ACCOUNT_SPECIFIC`, then the
    #   `affectedAccounts` value lists the affected Amazon Web Services
    #   accounts in your organization. For example, if an event affects a
    #   service such as Amazon Elastic Compute Cloud and you have Amazon Web
    #   Services accounts that use that service, those account IDs appear in
    #   the response.
    # - If the `eventScopeCode` value is `NONE`, then the `eventArn` that
    #   you specified in the request is invalid or doesn't exist.
    member event_scope_code : (AWS::Health::EventScopeCode | ::String), "eventScopeCode", converter: AWS::Health::Converters::EventScopeCode

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeAffectedEntitiesForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Deprecated.** This property is deprecated, use
    # organizationEntityAccountFilters instead.
    #
    # A JSON set of elements including the `awsAccountId` and the
    # `eventArn`.
    member organization_entity_filters : ::Array(AWS::Health::EventAccountFilter), "organizationEntityFilters"

    # The locale (language) to return information in. English (en) is the
    # default and the only supported value at this time.
    member locale : ::String, "locale"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 1 and 100,
    # inclusive.
    member max_results : ::Int32, "maxResults"

    # A JSON set of elements including the `awsAccountId`, `eventArn` and a
    # set of `statusCodes`.
    member organization_entity_account_filters : ::Array(AWS::Health::EntityAccountFilter), "organizationEntityAccountFilters"

    define_shape_methods
  end

  class DescribeAffectedEntitiesForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A JSON set of elements including the `awsAccountId` and its
    # `entityArn`, `entityValue` and its `entityArn`, `lastUpdatedTime`, and
    # `statusCode`.
    member entities : ::Array(AWS::Health::AffectedEntity), "entities"

    # A JSON set of elements of the failed response, including the
    # `awsAccountId`, `errorMessage`, `errorName`, and `eventArn`.
    member failed_set : ::Array(AWS::Health::OrganizationAffectedEntitiesErrorItem), "failedSet"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeAffectedEntitiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Values to narrow the results returned. At least one event ARN is
    # required.
    member filter : AWS::Health::EntityFilter, "filter", required: true

    # The locale (language) to return information in. English (en) is the
    # default and the only supported value at this time.
    member locale : ::String, "locale"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 1 and 100,
    # inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeAffectedEntitiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The entities that match the filter criteria.
    member entities : ::Array(AWS::Health::AffectedEntity), "entities"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeEntityAggregatesForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of event ARNs (unique identifiers). For example:
    # `"arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-CDE456",
    # "arn:aws:health:us-west-1::event/EBS/AWS_EBS_LOST_VOLUME/AWS_EBS_LOST_VOLUME_CHI789_JKL101"`
    member event_arns : ::Array(::String), "eventArns", required: true

    # A list of 12-digit Amazon Web Services account numbers that contains
    # the affected entities.
    member aws_account_ids : ::Array(::String), "awsAccountIds"

    # Values to narrow the results returned.
    member filter : AWS::Health::OrganizationEntityAggregateFilter, "filter"

    define_shape_methods
  end

  class DescribeEntityAggregatesForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of entity aggregates for each of the specified accounts that
    # are affected by each of the specified events.
    member organization_entity_aggregates : ::Array(AWS::Health::OrganizationEntityAggregate), "organizationEntityAggregates"

    define_shape_methods
  end

  class DescribeEntityAggregatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of event ARNs (unique identifiers). For example:
    # `"arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-CDE456",
    # "arn:aws:health:us-west-1::event/EBS/AWS_EBS_LOST_VOLUME/AWS_EBS_LOST_VOLUME_CHI789_JKL101"`
    member event_arns : ::Array(::String), "eventArns"

    # Values to narrow the results returned.
    member filter : AWS::Health::EntityAggregateFilter, "filter"

    define_shape_methods
  end

  class DescribeEntityAggregatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of entities that are affected by each of the specified
    # events.
    member entity_aggregates : ::Array(AWS::Health::EntityAggregate), "entityAggregates"

    define_shape_methods
  end

  class DescribeEventAggregatesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values to narrow the results returned.
    member filter : AWS::Health::EventFilter, "filter"

    # **Required.**
    # The only currently supported value is `eventTypeCategory`.
    member aggregate_field : (AWS::Health::EventAggregateField | ::String), "aggregateField", converter: AWS::Health::Converters::EventAggregateField, required: true

    # The maximum number of items to return in one batch, between 10 and
    # 100, inclusive.
    member max_results : ::Int32, "maxResults"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeEventAggregatesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of events in each category that meet the optional filter
    # criteria.
    member event_aggregates : ::Array(AWS::Health::EventAggregate), "eventAggregates"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeEventDetailsForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A set of JSON elements that includes the `awsAccountId` and the
    # `eventArn`.
    member organization_event_detail_filters : ::Array(AWS::Health::EventAccountFilter), "organizationEventDetailFilters", required: true

    # The locale (language) to return information in. English (en) is the
    # default and the only supported value at this time.
    member locale : ::String, "locale"

    define_shape_methods
  end

  class DescribeEventDetailsForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the events that could be retrieved.
    member successful_set : ::Array(AWS::Health::OrganizationEventDetails), "successfulSet"

    # Error messages for any events that could not be retrieved.
    member failed_set : ::Array(AWS::Health::OrganizationEventDetailsErrorItem), "failedSet"

    define_shape_methods
  end

  class DescribeEventDetailsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of event ARNs (unique identifiers). For example:
    # `"arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-CDE456",
    # "arn:aws:health:us-west-1::event/EBS/AWS_EBS_LOST_VOLUME/AWS_EBS_LOST_VOLUME_CHI789_JKL101"`
    member event_arns : ::Array(::String), "eventArns", required: true

    # The locale (language) to return information in. English (en) is the
    # default and the only supported value at this time.
    member locale : ::String, "locale"

    define_shape_methods
  end

  class DescribeEventDetailsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the events that could be retrieved.
    member successful_set : ::Array(AWS::Health::EventDetails), "successfulSet"

    # Error messages for any events that could not be retrieved.
    member failed_set : ::Array(AWS::Health::EventDetailsErrorItem), "failedSet"

    define_shape_methods
  end

  class DescribeEventTypesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values to narrow the results returned.
    member filter : AWS::Health::EventTypeFilter, "filter"

    # The locale (language) to return information in. English (en) is the
    # default and the only supported value at this time.
    member locale : ::String, "locale"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 10 and
    # 100, inclusive.
    #
    # **Note:**
    #
    # If you don't specify the `maxResults` parameter, this operation
    # returns a maximum of 30 items by default.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeEventTypesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of event types that match the filter criteria. Event types have
    # a category (`issue`, `accountNotification`, or `scheduledChange`), a
    # service (for example, `EC2`, `RDS`, `DATAPIPELINE`, `BILLING`), and a
    # code (in the format `AWS_SERVICE_DESCRIPTION`; for example,
    # `AWS_EC2_SYSTEM_MAINTENANCE_EVENT`).
    member event_types : ::Array(AWS::Health::EventType), "eventTypes"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeEventsForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values to narrow the results returned.
    member filter : AWS::Health::OrganizationEventFilter, "filter"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 1 and 100,
    # inclusive.
    member max_results : ::Int32, "maxResults"

    # The locale (language) to return information in. English (en) is the
    # default and the only supported value at this time.
    member locale : ::String, "locale"

    define_shape_methods
  end

  class DescribeEventsForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The events that match the specified filter criteria.
    member events : ::Array(AWS::Health::OrganizationEvent), "events"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeEventsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values to narrow the results returned.
    member filter : AWS::Health::EventFilter, "filter"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 1 and 100,
    # inclusive.
    member max_results : ::Int32, "maxResults"

    # The locale (language) to return information in. English (en) is the
    # default and the only supported value at this time.
    member locale : ::String, "locale"

    define_shape_methods
  end

  class DescribeEventsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The events that match the specified filter criteria.
    member events : ::Array(AWS::Health::Event), "events"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeHealthServiceStatusForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the status of enabling or disabling the Health
    # organizational view feature in your organization.
    #
    # Valid values are `ENABLED | DISABLED | PENDING`.
    member health_service_access_status_for_organization : ::String, "healthServiceAccessStatusForOrganization"

    define_shape_methods
  end

  class DescribeServiceLifecycleRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values to narrow the results returned.
    member filter : AWS::Health::ServiceLifecycleFilter, "filter"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 10 and
    # 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeServiceLifecycleResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of service lifecycle entries matching the filter criteria.
    member service_lifecycles : ::Array(AWS::Health::ServiceLifecycle), "serviceLifecycles"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeTagKeysForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of configured tag keys for the organization and their status.
    member keys : ::Array(AWS::Health::OrganizationTagKey), "keys"

    define_shape_methods
  end

  class DescribeTagKeysResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of configured resource tag keys and their status.
    member keys : ::Array(AWS::Health::ResourceTagKey), "keys"

    define_shape_methods
  end

  # A filter for narrowing down the tags returned by
  # DescribeTagsForOrganization.
  class DescribeTagsForOrganizationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The types of tags to include in the results.
    member tag_types : ::Array((AWS::Health::OrganizationTagType | ::String)), "tagTypes", converter: ::JSON::ArrayConverter(AWS::Health::Converters::OrganizationTagType)

    define_shape_methods
  end

  class DescribeTagsForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Values to narrow the results returned.
    member filter : AWS::Health::DescribeTagsForOrganizationFilter, "filter"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 10 and
    # 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeTagsForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of tags associated with Health events across the
    # organization.
    member tags : ::Array(AWS::Health::OrganizationTag), "tags"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeTagsOnboardingStatusForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current onboarding status of the tags feature for the
    # organization.
    member status : (AWS::Health::TagsOnboardingStatusForOrganization | ::String), "status", converter: AWS::Health::Converters::TagsOnboardingStatusForOrganization

    define_shape_methods
  end

  class DescribeTagsOnboardingStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current onboarding status of the tags feature for the account.
    member status : (AWS::Health::TagsOnboardingStatus | ::String), "status", converter: AWS::Health::Converters::TagsOnboardingStatus

    define_shape_methods
  end

  class DescribeTagsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return in one batch, between 10 and
    # 100, inclusive.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeTagsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of resource tags associated with Health events.
    member tags : ::Array(AWS::Health::AccountTag), "tags"

    # If the results of a search are large, only a portion of the results
    # are returned, and a `nextToken` pagination token is returned in the
    # response. To retrieve the next batch of results, reissue the search
    # request and include the returned token. When all results have been
    # returned, the response does not contain a pagination token value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A JSON set of elements including the `awsAccountId`, `eventArn` and a
  # set of `statusCodes`.
  class EntityAccountFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn", required: true

    # The 12-digit Amazon Web Services account numbers that contains the
    # affected entities.
    member aws_account_id : ::String, "awsAccountId"

    # A list of entity status codes.
    member status_codes : ::Array((AWS::Health::EntityStatusCode | ::String)), "statusCodes", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EntityStatusCode)

    # A map of tag keys to lists of tag values. A tag matches when its key
    # is in the map and its value is one of the values listed for that key.
    # Matching is case sensitive, and the filter matches when at least one
    # key in the map matches.
    #
    # An entity is returned when the tags of the resource, or of the account
    # it belongs to, match. When you specify several filters in
    # `organizationEntityAccountFilters`, the tags must be identical in
    # every filter.
    member tags : ::Hash(::String, ::Array(::String)), "tags"

    define_shape_methods
  end

  # The number of entities that are affected by one or more events. Returned
  # by the
  # [DescribeEntityAggregates](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEntityAggregates.html)
  # operation.
  class EntityAggregate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn"

    # The number of entities that match the criteria for the specified
    # events.
    member count : ::Int32, "count", default: 0

    # The number of affected entities aggregated by the entity status codes.
    member statuses : ::Hash((AWS::Health::EntityStatusCode | ::String), ::Int32), "statuses", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Health::EntityStatusCode, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # A filter for narrowing down the entity aggregates returned by
  # DescribeEntityAggregates.
  class EntityAggregateFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A map of tag keys to lists of tag values. A tag matches when its key
    # is in the map and its value is one of the values listed for that key.
    # Matching is case sensitive, and the filter matches when at least one
    # key in the map matches.
    #
    # Only entities whose tags match are included in the aggregates.
    member tags : ::Hash(::String, ::Array(::String)), "tags"

    define_shape_methods
  end

  # The values to use to filter results from the
  # [DescribeAffectedEntities](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntities.html)
  # operation.
  class EntityFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of event ARNs (unique identifiers). For example:
    # `"arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-CDE456",
    # "arn:aws:health:us-west-1::event/EBS/AWS_EBS_LOST_VOLUME/AWS_EBS_LOST_VOLUME_CHI789_JKL101"`
    member event_arns : ::Array(::String), "eventArns", required: true

    # A list of entity ARNs (unique identifiers).
    member entity_arns : ::Array(::String), "entityArns"

    # A list of IDs for affected entities.
    member entity_values : ::Array(::String), "entityValues"

    # A list of the most recent dates and times that the entity was updated.
    member last_updated_times : ::Array(AWS::Health::DateTimeRange), "lastUpdatedTimes"

    # A map of tag keys to lists of tag values. A tag matches when its key
    # is in the map and its value is one of the values listed for that key.
    # The filter matches when at least one key in the map matches.
    member tags : ::Hash(::String, ::Array(::String)), "tags"

    # A list of entity status codes (`IMPAIRED`, `UNIMPAIRED`, or
    # `UNKNOWN`).
    member status_codes : ::Array((AWS::Health::EntityStatusCode | ::String)), "statusCodes", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EntityStatusCode)

    define_shape_methods
  end

  # Summary information about an Health event.
  #
  # Health events can be public or account-specific:
  #
  # - *Public events* might be service events that are not specific to an
  #   Amazon Web Services account. For example, if there is an issue with an
  #   Amazon Web Services Region, Health provides information about the
  #   event, even if you don't use services or resources in that Region.
  # - *Account-specific* events are specific to either your Amazon Web
  #   Services account or an account in your organization. For example, if
  #   there's an issue with Amazon Elastic Compute Cloud in a Region that
  #   you use, Health provides information about the event and the affected
  #   resources in the account.
  #
  # You can determine if an event is public or account-specific by using the
  # `eventScopeCode` parameter. For more information, see
  # [eventScopeCode](https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html#AWSHealth-Type-Event-eventScopeCode).
  class Event
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member arn : ::String, "arn"

    # The Amazon Web Services service that is affected by the event. For
    # example, `EC2`, `RDS`.
    member service : ::String, "service"

    # The unique identifier for the event type. The format is
    # `AWS_SERVICE_DESCRIPTION`; for example,
    # `AWS_EC2_SYSTEM_MAINTENANCE_EVENT`.
    member event_type_code : ::String, "eventTypeCode"

    # A list of event type category codes. Possible values are `issue`,
    # `accountNotification`, or `scheduledChange`. Currently, the
    # `investigation` value isn't supported at this time.
    member event_type_category : (AWS::Health::EventTypeCategory | ::String), "eventTypeCategory", converter: AWS::Health::Converters::EventTypeCategory

    # The Amazon Web Services Region name of the event.
    member region : ::String, "region"

    # The Amazon Web Services Availability Zone of the event. For example,
    # us-east-1a.
    member availability_zone : ::String, "availabilityZone"

    # The date and time that the event began.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the event ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent date and time that the event was updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent status of the event. Possible values are `open`,
    # `closed`, and `upcoming`.
    member status_code : (AWS::Health::EventStatusCode | ::String), "statusCode", converter: AWS::Health::Converters::EventStatusCode

    # This parameter specifies if the Health event is a public Amazon Web
    # Services service event or an account-specific event.
    #
    # - If the `eventScopeCode` value is `PUBLIC`, then the
    #   `affectedAccounts` value is always empty.
    # - If the `eventScopeCode` value is `ACCOUNT_SPECIFIC`, then the
    #   `affectedAccounts` value lists the affected Amazon Web Services
    #   accounts in your organization. For example, if an event affects a
    #   service such as Amazon Elastic Compute Cloud and you have Amazon Web
    #   Services accounts that use that service, those account IDs appear in
    #   the response.
    # - If the `eventScopeCode` value is `NONE`, then the `eventArn` that
    #   you specified in the request is invalid or doesn't exist.
    member event_scope_code : (AWS::Health::EventScopeCode | ::String), "eventScopeCode", converter: AWS::Health::Converters::EventScopeCode

    # The actionability classification of the event. Possible values are
    # `ACTION_REQUIRED`, `ACTION_MAY_BE_REQUIRED` and `INFORMATIONAL`.
    # Events with `ACTION_REQUIRED` actionability require customer action to
    # resolve or mitigate the event. Events with `ACTION_MAY_BE_REQUIRED`
    # actionability indicates that the current status is unknown or
    # conditional and inspection is needed to determine if action is
    # required. Events with `INFORMATIONAL` actionability are provided for
    # awareness and do not require immediate action.
    member actionability : (AWS::Health::EventActionability | ::String), "actionability", converter: AWS::Health::Converters::EventActionability

    # A list of persona classifications that indicate the target audience
    # for the event. Possible values are `OPERATIONS`, `SECURITY`, and
    # `BILLING`. Events can be associated with multiple personas to indicate
    # relevance to different teams or roles within an organization.
    member personas : ::Array((AWS::Health::EventPersona | ::String)), "personas", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventPersona)

    define_shape_methods
  end

  # The values used to filter results from the
  # [DescribeEventDetailsForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetailsForOrganization.html)
  # and
  # [DescribeAffectedEntitiesForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntitiesForOrganization.html)
  # operations.
  class EventAccountFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn", required: true

    # The 12-digit Amazon Web Services account numbers that contains the
    # affected entities.
    member aws_account_id : ::String, "awsAccountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Health::EventActionability, EventActionability,
    {ActionRequired, "ACTION_REQUIRED", ""},
    {ActionMayBeRequired, "ACTION_MAY_BE_REQUIRED", ""},
    {Informational, "INFORMATIONAL", ""},
  )

  # The number of events of each issue type. Returned by the
  # [DescribeEventAggregates](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventAggregates.html)
  # operation.
  class EventAggregate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The issue type for the associated count.
    member aggregate_value : ::String, "aggregateValue"

    # The number of events of the associated issue type.
    member count : ::Int32, "count", default: 0

    define_shape_methods
  end

  # The detailed description of the event. Included in the information
  # returned by the
  # [DescribeEventDetails](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetails.html)
  # operation.
  class EventDescription
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The most recent description of the event.
    member latest_description : ::String, "latestDescription"

    define_shape_methods
  end

  # Detailed information about an event. A combination of an
  # [Event](https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html)
  # object, an
  # [EventDescription](https://docs.aws.amazon.com/health/latest/APIReference/API_EventDescription.html)
  # object, and additional metadata about the event. Returned by the
  # [DescribeEventDetails](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetails.html)
  # operation.
  class EventDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Summary information about the event.
    member event : AWS::Health::Event, "event"

    # The most recent description of the event.
    member event_description : AWS::Health::EventDescription, "eventDescription"

    # Additional metadata about the event.
    member event_metadata : ::Hash(::String, ::String), "eventMetadata"

    define_shape_methods
  end

  # Error information returned when a
  # [DescribeEventDetails](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetails.html)
  # operation can't find a specified event.
  class EventDetailsErrorItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn"

    # The name of the error.
    member error_name : ::String, "errorName"

    # A message that describes the error.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # The values to use to filter results from the
  # [DescribeEvents](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEvents.html)
  # and
  # [DescribeEventAggregates](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventAggregates.html)
  # operations.
  class EventFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of actionability values to filter events. Use this to filter
    # events based on whether they require action (`ACTION_REQUIRED`), may
    # require action (`ACTION_MAY_BE_REQUIRED`) or are informational
    # (`INFORMATIONAL`).
    member actionabilities : ::Array((AWS::Health::EventActionability | ::String)), "actionabilities", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventActionability)

    # A list of event ARNs (unique identifiers). For example:
    # `"arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-CDE456",
    # "arn:aws:health:us-west-1::event/EBS/AWS_EBS_LOST_VOLUME/AWS_EBS_LOST_VOLUME_CHI789_JKL101"`
    member event_arns : ::Array(::String), "eventArns"

    # A list of unique identifiers for event types. For example,
    # `"AWS_EC2_SYSTEM_MAINTENANCE_EVENT","AWS_RDS_MAINTENANCE_SCHEDULED".`
    member event_type_codes : ::Array(::String), "eventTypeCodes"

    # The Amazon Web Services services associated with the event. For
    # example, `EC2`, `RDS`.
    member services : ::Array(::String), "services"

    # A list of Amazon Web Services Regions.
    member regions : ::Array(::String), "regions"

    # A list of Amazon Web Services Availability Zones.
    member availability_zones : ::Array(::String), "availabilityZones"

    # A list of dates and times that the event began.
    member start_times : ::Array(AWS::Health::DateTimeRange), "startTimes"

    # A list of dates and times that the event ended.
    member end_times : ::Array(AWS::Health::DateTimeRange), "endTimes"

    # A list of dates and times that the event was last updated.
    member last_updated_times : ::Array(AWS::Health::DateTimeRange), "lastUpdatedTimes"

    # A list of entity ARNs (unique identifiers).
    member entity_arns : ::Array(::String), "entityArns"

    # A list of entity identifiers, such as EC2 instance IDs (`i-34ab692e`)
    # or EBS volumes (`vol-426ab23e`).
    member entity_values : ::Array(::String), "entityValues"

    # A list of event type category codes. Possible values are `issue`,
    # `accountNotification`, or `scheduledChange`. Currently, the
    # `investigation` value isn't supported at this time.
    member event_type_categories : ::Array((AWS::Health::EventTypeCategory | ::String)), "eventTypeCategories", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventTypeCategory)

    # A map of tag keys to lists of tag values. A tag matches when its key
    # is in the map and its value is one of the values listed for that key.
    # The filter matches when at least one key in the map matches.
    member tags : ::Hash(::String, ::Array(::String)), "tags"

    # A list of event status codes.
    member event_status_codes : ::Array((AWS::Health::EventStatusCode | ::String)), "eventStatusCodes", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventStatusCode)

    # A list of persona values to filter events. Use this to filter events
    # based on their target audience: `OPERATIONS`, `SECURITY`, or
    # `BILLING`.
    member personas : ::Array((AWS::Health::EventPersona | ::String)), "personas", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventPersona)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Health::EventPersona, EventPersona,
    {Operations, "OPERATIONS", ""},
    {Security, "SECURITY", ""},
    {Billing, "BILLING", ""},
  )

  # Contains the metadata about a type of event that is reported by Health.
  # The `EventType` shows the category, service, and the event type code of
  # the event. For example, an `issue` might be the category, `EC2` the
  # service, and `AWS_EC2_SYSTEM_MAINTENANCE_EVENT` the event type code.
  #
  # You can use the
  # [DescribeEventTypes](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventTypes.html)
  # API operation to return this information about an event.
  #
  # You can also use the Amazon CloudWatch Events console to create a rule
  # so that you can get notified or take action when Health delivers a
  # specific event to your Amazon Web Services account. For more
  # information, see [Monitor for Health events with Amazon CloudWatch
  # Events](https://docs.aws.amazon.com/health/latest/ug/cloudwatch-events-health.html)
  # in the *Health User Guide*.
  class EventType
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services service that is affected by the event. For
    # example, `EC2`, `RDS`.
    member service : ::String, "service"

    # The unique identifier for the event type. The format is
    # `AWS_SERVICE_DESCRIPTION`; for example,
    # `AWS_EC2_SYSTEM_MAINTENANCE_EVENT`.
    member code : ::String, "code"

    # A list of event type category codes. Possible values are `issue`,
    # `accountNotification`, or `scheduledChange`. Currently, the
    # `investigation` value isn't supported at this time.
    member category : (AWS::Health::EventTypeCategory | ::String), "category", converter: AWS::Health::Converters::EventTypeCategory

    # The actionability classification of the event. Possible values are
    # `ACTION_REQUIRED`, `ACTION_MAY_BE_REQUIRED` and `INFORMATIONAL`.
    # Events with `ACTION_REQUIRED` actionability require customer action to
    # resolve or mitigate the event. Events with `ACTION_MAY_BE_REQUIRED`
    # actionability indicates that the current status is unknown or
    # conditional and inspection is needed to determine if action is
    # required. Events with `INFORMATIONAL` actionability are provided for
    # awareness and do not require immediate action.
    member actionability : (AWS::Health::EventTypeActionability | ::String), "actionability", converter: AWS::Health::Converters::EventTypeActionability

    # A list of persona classifications that indicate the target audience
    # for the event. Possible values are `OPERATIONS`, `SECURITY`, and
    # `BILLING`. Events can be associated with multiple personas to indicate
    # relevance to different teams or roles within an organization.
    member personas : ::Array((AWS::Health::EventTypePersona | ::String)), "personas", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventTypePersona)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Health::EventTypeActionability, EventTypeActionability,
    {ActionRequired, "ACTION_REQUIRED", ""},
    {ActionMayBeRequired, "ACTION_MAY_BE_REQUIRED", ""},
    {Informational, "INFORMATIONAL", ""},
  )

  # The values to use to filter results from the
  # [DescribeEventTypes](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventTypes.html)
  # operation.
  class EventTypeFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of event type codes.
    member event_type_codes : ::Array(::String), "eventTypeCodes"

    # The Amazon Web Services services associated with the event. For
    # example, `EC2`, `RDS`.
    member services : ::Array(::String), "services"

    # A list of event type category codes. Possible values are `issue`,
    # `accountNotification`, or `scheduledChange`. Currently, the
    # `investigation` value isn't supported at this time.
    member event_type_categories : ::Array((AWS::Health::EventTypeCategory | ::String)), "eventTypeCategories", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventTypeCategory)

    # A list of actionability values to filter event types. Possible values
    # are `ACTION_REQUIRED`, `ACTION_MAY_BE_REQUIRED` and `INFORMATIONAL`.
    member actionabilities : ::Array((AWS::Health::EventTypeActionability | ::String)), "actionabilities", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventTypeActionability)

    # A list of persona classifications to filter event types. Possible
    # values are `OPERATIONS`, `SECURITY`, and `BILLING`.
    member personas : ::Array((AWS::Health::EventTypePersona | ::String)), "personas", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventTypePersona)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Health::EventTypePersona, EventTypePersona,
    {Operations, "OPERATIONS", ""},
    {Security, "SECURITY", ""},
    {Billing, "BILLING", ""},
  )

  struct InvalidPaginationTokenPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified pagination token (`nextToken`) is not valid.
  class InvalidPaginationToken < ServiceError
    cbor_error InvalidPaginationTokenPayload, message: message
  end

  # A lifecycle event for an Amazon Web Services service version, such as
  # end-of-support or end-of-life.
  class LifecycleEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of lifecycle event (for example, end-of-support,
    # end-of-life).
    member lifecycle_event_type : ::String, "lifecycleEventType"

    # The date of the lifecycle event.
    member date : ::Time, "date", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services Regions affected by this lifecycle event.
    member regions : ::Array(::String), "regions"

    # The potential impact risks associated with this lifecycle event.
    member impact_risks : ::Array(::String), "impactRisks"

    # A description of the lifecycle event.
    member description : ::String, "description"

    define_shape_methods
  end

  # Error information returned when a
  # [DescribeAffectedEntitiesForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeAffectedEntitiesForOrganization.html)
  # operation can't find or process a specific entity.
  class OrganizationAffectedEntitiesErrorItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The 12-digit Amazon Web Services account numbers that contains the
    # affected entities.
    member aws_account_id : ::String, "awsAccountId"

    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn"

    # The name of the error.
    member error_name : ::String, "errorName"

    # A message that describes the error. Follow the error message and retry
    # your request.
    #
    # For example, the `InvalidAccountInputError` error message appears if
    # you call the `DescribeAffectedEntitiesForOrganization` operation and
    # specify the `AccountSpecific` value for the `EventScopeCode`
    # parameter, but don't specify an Amazon Web Services account.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # The aggregate results of entities affected by the specified event in
  # your organization. The results are aggregated by the entity status codes
  # for the specified set of accountsIDs.
  class OrganizationEntityAggregate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of event ARNs (unique identifiers). For example:
    # `"arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-CDE456",
    # "arn:aws:health:us-west-1::event/EBS/AWS_EBS_LOST_VOLUME/AWS_EBS_LOST_VOLUME_CHI789_JKL101"`
    member event_arn : ::String, "eventArn"

    # The number of entities for the organization that match the filter
    # criteria for the specified events.
    member count : ::Int32, "count", default: 0

    # The number of affected entities aggregated by the entitiy status
    # codes.
    member statuses : ::Hash((AWS::Health::EntityStatusCode | ::String), ::Int32), "statuses", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Health::EntityStatusCode, AWS::JSON::IdentityConverter(::Int32))

    # A list of entity aggregates for each of the specified accounts in your
    # organization that are affected by a specific event. If there are no
    # `awsAccountIds` provided in the request, this field will be empty in
    # the response.
    member accounts : ::Array(AWS::Health::AccountEntityAggregate), "accounts"

    define_shape_methods
  end

  # A filter for narrowing down the entity aggregates returned by
  # DescribeEntityAggregatesForOrganization.
  class OrganizationEntityAggregateFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A map of tag keys to lists of tag values. A tag matches when its key
    # is in the map and its value is one of the values listed for that key.
    # Matching is case sensitive, and the filter matches when at least one
    # key in the map matches.
    #
    # Only entities whose tags match are included in the aggregates.
    member tags : ::Hash(::String, ::Array(::String)), "tags"

    define_shape_methods
  end

  # Summary information about an event, returned by the
  # [DescribeEventsForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventsForOrganization.html)
  # operation.
  class OrganizationEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member arn : ::String, "arn"

    # The Amazon Web Services service that is affected by the event, such as
    # EC2 and RDS.
    member service : ::String, "service"

    # The unique identifier for the event type. The format is
    # `AWS_SERVICE_DESCRIPTION`. For example,
    # `AWS_EC2_SYSTEM_MAINTENANCE_EVENT`.
    member event_type_code : ::String, "eventTypeCode"

    # A list of event type category codes. Possible values are `issue`,
    # `accountNotification`, or `scheduledChange`. Currently, the
    # `investigation` value isn't supported at this time.
    member event_type_category : (AWS::Health::EventTypeCategory | ::String), "eventTypeCategory", converter: AWS::Health::Converters::EventTypeCategory

    # This parameter specifies if the Health event is a public Amazon Web
    # Services service event or an account-specific event.
    #
    # - If the `eventScopeCode` value is `PUBLIC`, then the
    #   `affectedAccounts` value is always empty.
    # - If the `eventScopeCode` value is `ACCOUNT_SPECIFIC`, then the
    #   `affectedAccounts` value lists the affected Amazon Web Services
    #   accounts in your organization. For example, if an event affects a
    #   service such as Amazon Elastic Compute Cloud and you have Amazon Web
    #   Services accounts that use that service, those account IDs appear in
    #   the response.
    # - If the `eventScopeCode` value is `NONE`, then the `eventArn` that
    #   you specified in the request is invalid or doesn't exist.
    member event_scope_code : (AWS::Health::EventScopeCode | ::String), "eventScopeCode", converter: AWS::Health::Converters::EventScopeCode

    # The Amazon Web Services Region name of the event.
    member region : ::String, "region"

    # The date and time that the event began.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the event ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent date and time that the event was updated.
    member last_updated_time : ::Time, "lastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The most recent status of the event. Possible values are `open`,
    # `closed`, and `upcoming`.
    member status_code : (AWS::Health::EventStatusCode | ::String), "statusCode", converter: AWS::Health::Converters::EventStatusCode

    # The actionability classification of the event. Possible values are
    # `ACTION_REQUIRED`, `ACTION_MAY_BE_REQUIRED` and `INFORMATIONAL`.
    # Events with `ACTION_REQUIRED` actionability require customer action to
    # resolve or mitigate the event. Events with `ACTION_MAY_BE_REQUIRED`
    # actionability indicates that the current status is unknown or
    # conditional and inspection is needed to determine if action is
    # required. Events with `INFORMATIONAL` actionability are provided for
    # awareness and do not require immediate action.
    member actionability : (AWS::Health::EventActionability | ::String), "actionability", converter: AWS::Health::Converters::EventActionability

    # A list of persona classifications that indicate the target audience
    # for the event. Possible values are `OPERATIONS`, `SECURITY`, and
    # `BILLING`. Events can be associated with multiple personas to indicate
    # relevance to different teams or roles within an organization.
    member personas : ::Array((AWS::Health::EventPersona | ::String)), "personas", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventPersona)

    define_shape_methods
  end

  # Detailed information about an event. A combination of an
  # [Event](https://docs.aws.amazon.com/health/latest/APIReference/API_Event.html)
  # object, an
  # [EventDescription](https://docs.aws.amazon.com/health/latest/APIReference/API_EventDescription.html)
  # object, and additional metadata about the event. Returned by the
  # [DescribeEventDetailsForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetailsForOrganization.html)
  # operation.
  class OrganizationEventDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The 12-digit Amazon Web Services account numbers that contains the
    # affected entities.
    member aws_account_id : ::String, "awsAccountId"

    member event : AWS::Health::Event, "event"

    member event_description : AWS::Health::EventDescription, "eventDescription"

    # Additional metadata about the event.
    member event_metadata : ::Hash(::String, ::String), "eventMetadata"

    define_shape_methods
  end

  # Error information returned when a
  # [DescribeEventDetailsForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetailsForOrganization.html)
  # operation can't find a specified event.
  class OrganizationEventDetailsErrorItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Error information returned when a
    # [DescribeEventDetailsForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventDetailsForOrganization.html)
    # operation can't find a specified event.
    member aws_account_id : ::String, "awsAccountId"

    # The unique identifier for the event. The event ARN has the
    # `arn:aws:health:event-region::event/SERVICE/EVENT_TYPE_CODE/EVENT_TYPE_PLUS_ID`
    # format.
    #
    # For example, an event ARN might look like the following:
    #
    # `arn:aws:health:us-east-1::event/EC2/EC2_INSTANCE_RETIREMENT_SCHEDULED/EC2_INSTANCE_RETIREMENT_SCHEDULED_ABC123-DEF456`
    member event_arn : ::String, "eventArn"

    # The name of the error.
    member error_name : ::String, "errorName"

    # A message that describes the error.
    #
    # If you call the `DescribeEventDetailsForOrganization` operation and
    # receive one of the following errors, follow the recommendations in the
    # message:
    #
    # - We couldn't find a public event that matches your request. To find
    #   an event that is account specific, you must enter an Amazon Web
    #   Services account ID in the request.
    # - We couldn't find an account specific event for the specified Amazon
    #   Web Services account. To find an event that is public, you must
    #   enter a null value for the Amazon Web Services account ID in the
    #   request.
    # - Your Amazon Web Services account doesn't include the Amazon Web
    #   Services Support plan required to use the Health API. You must have
    #   either a Amazon Web Services Business Support+, Amazon Web Services
    #   Enterprise Support, or Amazon Web Services Unified Operations plan.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # The values to filter results from the
  # [DescribeEventsForOrganization](https://docs.aws.amazon.com/health/latest/APIReference/API_DescribeEventsForOrganization.html)
  # operation.
  class OrganizationEventFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of actionability values to filter events. Use this to filter
    # events based on whether they require action (`ACTION_REQUIRED`), may
    # require action (`ACTION_MAY_BE_REQUIRED`) or are informational
    # (`INFORMATIONAL`).
    member actionabilities : ::Array((AWS::Health::EventActionability | ::String)), "actionabilities", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventActionability)

    # A list of unique identifiers for event types. For example,
    # `"AWS_EC2_SYSTEM_MAINTENANCE_EVENT","AWS_RDS_MAINTENANCE_SCHEDULED".`
    member event_type_codes : ::Array(::String), "eventTypeCodes"

    # A list of 12-digit Amazon Web Services account numbers that contains
    # the affected entities.
    member aws_account_ids : ::Array(::String), "awsAccountIds"

    # The Amazon Web Services services associated with the event. For
    # example, `EC2`, `RDS`.
    member services : ::Array(::String), "services"

    # A list of Amazon Web Services Regions.
    member regions : ::Array(::String), "regions"

    member start_time : AWS::Health::DateTimeRange, "startTime"

    member end_time : AWS::Health::DateTimeRange, "endTime"

    member last_updated_time : AWS::Health::DateTimeRange, "lastUpdatedTime"

    # A list of entity ARNs (unique identifiers).
    member entity_arns : ::Array(::String), "entityArns"

    # A list of entity identifiers, such as EC2 instance IDs (i-34ab692e) or
    # EBS volumes (vol-426ab23e).
    member entity_values : ::Array(::String), "entityValues"

    # A list of event type category codes. Possible values are `issue`,
    # `accountNotification`, or `scheduledChange`. Currently, the
    # `investigation` value isn't supported at this time.
    member event_type_categories : ::Array((AWS::Health::EventTypeCategory | ::String)), "eventTypeCategories", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventTypeCategory)

    # A list of event status codes.
    member event_status_codes : ::Array((AWS::Health::EventStatusCode | ::String)), "eventStatusCodes", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventStatusCode)

    # A list of persona values to filter events. Use this to filter events
    # based on their target audience: `OPERATIONS`, `SECURITY`, or
    # `BILLING`.
    member personas : ::Array((AWS::Health::EventPersona | ::String)), "personas", converter: ::JSON::ArrayConverter(AWS::Health::Converters::EventPersona)

    # A map of tag keys to lists of tag values. A tag matches when its key
    # is in the map and its value is one of the values listed for that key.
    # Matching is case sensitive, and the filter matches when at least one
    # key in the map matches.
    #
    # An event is returned when one of its affected accounts, or one of the
    # entities of those accounts, has tags that match.
    member tags : ::Hash(::String, ::Array(::String)), "tags"

    define_shape_methods
  end

  # A tag key-value pair associated with a resource across an organization.
  class OrganizationTag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tag key.
    member key : ::String, "key"

    # The tag value.
    member value : ::String, "value"

    # The type of organization tag.
    member type_ : (AWS::Health::OrganizationTagType | ::String), "type", converter: AWS::Health::Converters::OrganizationTagType

    define_shape_methods
  end

  # A tag key configured for Health event tracking across an organization.
  class OrganizationTagKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tag key name.
    member key : ::String, "key"

    # Whether this tag key is enabled for EventBridge notifications.
    member enabled_for_event_bridge : ::Bool, "enabledForEventBridge", default: false

    # The current status of the tag key configuration.
    member status : (AWS::Health::TagKeyStatus | ::String), "status", converter: AWS::Health::Converters::TagKeyStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Health::OrganizationTagType, OrganizationTagType,
    {OrganizationResourceTag, "ORGANIZATION_RESOURCE_TAG", ""},
    {OrganizationAccountTag, "ORGANIZATION_ACCOUNT_TAG", ""},
  )

  # A resource tag key configured for Health event tracking.
  class ResourceTagKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tag key name.
    member key : ::String, "key"

    # Whether this tag key is enabled for EventBridge notifications.
    member enabled_for_event_bridge : ::Bool, "enabledForEventBridge", default: false

    # The current status of the tag key configuration.
    member status : (AWS::Health::TagKeyStatus | ::String), "status", converter: AWS::Health::Converters::TagKeyStatus

    define_shape_methods
  end

  # Contains lifecycle information for an Amazon Web Services service
  # version, including lifecycle events and version recommendations.
  class ServiceLifecycle
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Amazon Web Services service.
    member service : ::String, "service"

    # The version of the service.
    member version : ::String, "version"

    # A human-readable title for the lifecycle entry.
    member title : ::String, "title"

    # The recommended version to upgrade to.
    member recommended_version : ::String, "recommendedVersion"

    # The list of lifecycle events for this service version.
    member lifecycle_events : ::Array(AWS::Health::LifecycleEvent), "lifecycleEvents"

    define_shape_methods
  end

  # A filter for narrowing down service lifecycle results.
  class ServiceLifecycleFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services service name to filter by.
    member service : ::String, "service"

    define_shape_methods
  end

  # A tag key configured for an organization.
  class TagKeyForOrganization
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag key name.
    member key : ::String, "key", required: true

    # Whether this tag key is enabled for EventBridge notifications.
    member enabled_for_event_bridge : ::Bool, "enabledForEventBridge", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Health::TagKeyStatus, TagKeyStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Health::TagsOnboardingStatus, TagsOnboardingStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Health::TagsOnboardingStatusForOrganization, TagsOnboardingStatusForOrganization,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct UnsupportedLocalePayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified locale is not supported.
  class UnsupportedLocale < ServiceError
    cbor_error UnsupportedLocalePayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::Health::EntityStatusCode, EntityStatusCode,
    {Impaired, "IMPAIRED", ""},
    {Unimpaired, "UNIMPAIRED", ""},
    {Unknown, "UNKNOWN", ""},
    {Pending, "PENDING", ""},
    {Resolved, "RESOLVED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Health::EventAggregateField, EventAggregateField,
    {EventTypeCategory, "eventTypeCategory", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Health::EventScopeCode, EventScopeCode,
    {Public, "PUBLIC", ""},
    {AccountSpecific, "ACCOUNT_SPECIFIC", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Health::EventStatusCode, EventStatusCode,
    {Open, "open", ""},
    {Closed, "closed", ""},
    {Upcoming, "upcoming", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Health::EventTypeCategory, EventTypeCategory,
    {Issue, "issue", ""},
    {AccountNotification, "accountNotification", ""},
    {ScheduledChange, "scheduledChange", ""},
    {Investigation, "investigation", ""},
  )
end
