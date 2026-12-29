require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CodeStarNotifications
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # CodeStar Notifications can't create the notification rule because you do
  # not have sufficient permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct ConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # CodeStar Notifications can't complete the request because the resource
  # is being modified by another process. Wait a few minutes and try again.
  class ConcurrentModificationException < ServiceError
    json_error ConcurrentModificationExceptionPayload, message: message, message_key: "Message"
  end

  struct ConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Some or all of the configuration is incomplete, missing, or not valid.
  class ConfigurationException < ServiceError
    json_error ConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  class CreateNotificationRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the notification rule. Notification rule names must be
    # unique in your Amazon Web Services account.
    member name : ::String, "Name", required: true

    # **Required.**
    # A list of event types associated with this notification rule. For a
    # list of allowed events, see EventTypeSummary.
    member event_type_ids : ::Array(::String), "EventTypeIds", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to associate with the
    # notification rule. Supported resources include pipelines in
    # CodePipeline, repositories in CodeCommit, and build projects in
    # CodeBuild.
    member resource : ::String, "Resource", required: true

    # **Required.**
    # A list of Amazon Resource Names (ARNs) of Amazon Simple Notification
    # Service topics and Amazon Q Developer in chat applications clients to
    # associate with the notification rule.
    member targets : ::Array(AWS::CodeStarNotifications::Target), "Targets", required: true

    # **Required.**
    # The level of detail to include in the notifications for this resource.
    # `BASIC` will include only the contents of the event as it would appear
    # in Amazon CloudWatch. `FULL` will include any supplemental information
    # provided by CodeStar Notifications and/or the service for the resource
    # for which the notification is created.
    member detail_type : (AWS::CodeStarNotifications::DetailType | ::String), "DetailType", converter: AWS::CodeStarNotifications::Converters::DetailType, required: true

    # A unique, client-generated idempotency token that, when provided in a
    # request, ensures the request cannot be repeated with a changed
    # parameter. If a request with the same parameters is received and a
    # token is included, the request returns information about the initial
    # request that used that token.
    #
    # **Note:**
    #
    # The Amazon Web Services SDKs prepopulate client request tokens. If you
    # are using an Amazon Web Services SDK, an idempotency token is created
    # for you.
    member client_request_token : ::String, "ClientRequestToken"

    # A list of tags to apply to this notification rule. Key names cannot
    # start with "`aws`".
    member tags : ::Hash(::String, ::String), "Tags"

    # The status of the notification rule. The default value is `ENABLED`.
    # If the status is set to `DISABLED`, notifications aren't sent for the
    # notification rule.
    member status : (AWS::CodeStarNotifications::NotificationRuleStatus | ::String), "Status", converter: AWS::CodeStarNotifications::Converters::NotificationRuleStatus

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", event_type_ids="
      @event_type_ids.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", targets="
      io << "[REDACTED]"
      io << ", detail_type="
      @detail_type.inspect(io)
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  class CreateNotificationRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the notification rule.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeleteNotificationRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification rule you want to
    # delete.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DeleteNotificationRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted notification rule.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeleteTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Q Developer in chat
    # applications topic or Amazon Q Developer in chat applications client
    # to delete.
    member target_address : ::String, "TargetAddress", required: true

    # A Boolean value that can be used to delete all associations with this
    # Amazon Q Developer in chat applications topic. The default value is
    # FALSE. If set to TRUE, all associations between that target and every
    # notification rule in your Amazon Web Services account are deleted.
    member force_unsubscribe_all : ::Bool, "ForceUnsubscribeAll"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_address="
      io << "[REDACTED]"
      io << ", force_unsubscribe_all="
      @force_unsubscribe_all.inspect(io)
      io << ">"
    end
  end

  class DeleteTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeNotificationRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification rule.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class DescribeNotificationRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification rule.
    member arn : ::String, "Arn", required: true

    # The name of the notification rule.
    member name : ::String, "Name"

    # A list of the event types associated with the notification rule.
    member event_types : ::Array(AWS::CodeStarNotifications::EventTypeSummary), "EventTypes"

    # The Amazon Resource Name (ARN) of the resource associated with the
    # notification rule.
    member resource : ::String, "Resource"

    # A list of the Amazon Q Developer in chat applications topics and
    # Amazon Q Developer in chat applications clients associated with the
    # notification rule.
    member targets : ::Array(AWS::CodeStarNotifications::TargetSummary), "Targets"

    # The level of detail included in the notifications for this resource.
    # BASIC will include only the contents of the event as it would appear
    # in Amazon CloudWatch. FULL will include any supplemental information
    # provided by CodeStar Notifications and/or the service for the resource
    # for which the notification is created.
    member detail_type : (AWS::CodeStarNotifications::DetailType | ::String), "DetailType", converter: AWS::CodeStarNotifications::Converters::DetailType

    # The name or email alias of the person who created the notification
    # rule.
    member created_by : ::String, "CreatedBy"

    # The status of the notification rule. Valid statuses are on (sending
    # notifications) or off (not sending notifications).
    member status : (AWS::CodeStarNotifications::NotificationRuleStatus | ::String), "Status", converter: AWS::CodeStarNotifications::Converters::NotificationRuleStatus

    # The date and time the notification rule was created, in timestamp
    # format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the notification rule was most recently updated, in
    # timestamp format.
    member last_modified_timestamp : ::Time, "LastModifiedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The tags associated with the notification rule.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", event_types="
      @event_types.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", targets="
      io << "[REDACTED]"
      io << ", detail_type="
      @detail_type.inspect(io)
      io << ", created_by="
      @created_by.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", last_modified_timestamp="
      @last_modified_timestamp.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeStarNotifications::DetailType, DetailType,
    {Basic, "BASIC", ""},
    {Full, "FULL", ""},
  )

  # Returns information about an event that has triggered a notification
  # rule.
  class EventTypeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated ID of the event. For a complete list of event
    # types and IDs, see [Notification
    # concepts](https://docs.aws.amazon.com/codestar-notifications/latest/userguide/concepts.html#concepts-api)
    # in the *Developer Tools Console User Guide*.
    member event_type_id : ::String, "EventTypeId"

    # The name of the service for which the event applies.
    member service_name : ::String, "ServiceName"

    # The name of the event.
    member event_type_name : ::String, "EventTypeName"

    # The resource type of the event.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The value for the enumeration token used in the request to return the
  # next batch of the results is not valid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "Message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One of the CodeStar Notifications limits has been exceeded. Limits apply
  # to accounts, notification rules, notifications, resources, and targets.
  # For more information, see Limits.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a filter to apply to the list of returned event types.
  # You can filter by resource type or service name.
  class ListEventTypesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The system-generated name of the filter type you want to filter by.
    member name : (AWS::CodeStarNotifications::ListEventTypesFilterName | ::String), "Name", converter: AWS::CodeStarNotifications::Converters::ListEventTypesFilterName, required: true

    # **Required.**
    # The name of the resource type (for example, pipeline) or service name
    # (for example, CodePipeline) that you want to filter by.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeStarNotifications::ListEventTypesFilterName, ListEventTypesFilterName,
    {ResourceType, "RESOURCE_TYPE", ""},
    {ServiceName, "SERVICE_NAME", ""},
  )

  class ListEventTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filters to use to return information by service or resource type.
    member filters : ::Array(AWS::CodeStarNotifications::ListEventTypesFilter), "Filters"

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "NextToken"

    # A non-negative integer used to limit the number of returned results.
    # The default number is 50. The maximum number of results that can be
    # returned is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListEventTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about each event, including service name, resource type,
    # event ID, and event name.
    member event_types : ::Array(AWS::CodeStarNotifications::EventTypeSummary), "EventTypes"

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about a filter to apply to the list of returned notification
  # rules. You can filter by event type, owner, resource, or target.
  class ListNotificationRulesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute you want to use to filter the returned
    # notification rules.
    member name : (AWS::CodeStarNotifications::ListNotificationRulesFilterName | ::String), "Name", converter: AWS::CodeStarNotifications::Converters::ListNotificationRulesFilterName, required: true

    # **Required.**
    # The value of the attribute you want to use to filter the returned
    # notification rules. For example, if you specify filtering by
    # *RESOURCE* in Name, you might specify the ARN of a pipeline in
    # CodePipeline for the value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeStarNotifications::ListNotificationRulesFilterName, ListNotificationRulesFilterName,
    {EventTypeId, "EVENT_TYPE_ID", ""},
    {CreatedBy, "CREATED_BY", ""},
    {Resource, "RESOURCE", ""},
    {TargetAddress, "TARGET_ADDRESS", ""},
  )

  class ListNotificationRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filters to use to return information by service or resource type.
    # For valid values, see ListNotificationRulesFilter.
    #
    # **Note:**
    #
    # A filter with the same name can appear more than once when used with
    # OR statements. Filters with different names should be applied with AND
    # statements.
    member filters : ::Array(AWS::CodeStarNotifications::ListNotificationRulesFilter), "Filters"

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "NextToken"

    # A non-negative integer used to limit the number of returned results.
    # The maximum number of results that can be returned is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListNotificationRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An enumeration token that can be used in a request to return the next
    # batch of the results.
    member next_token : ::String, "NextToken"

    # The list of notification rules for the Amazon Web Services account, by
    # Amazon Resource Name (ARN) and ID.
    member notification_rules : ::Array(AWS::CodeStarNotifications::NotificationRuleSummary), "NotificationRules"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the notification rule.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the notification rule.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Information about a filter to apply to the list of returned targets. You
  # can filter by target type, address, or status. For example, to filter
  # results to notification rules that have active Amazon Q Developer in
  # chat applications topics as targets, you could specify a
  # ListTargetsFilter Name as `TargetType` and a Value of `SNS`, and a Name
  # of `TARGET_STATUS` and a Value of `ACTIVE`.
  class ListTargetsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the attribute you want to use to filter the returned
    # targets.
    member name : (AWS::CodeStarNotifications::ListTargetsFilterName | ::String), "Name", converter: AWS::CodeStarNotifications::Converters::ListTargetsFilterName, required: true

    # **Required.**
    # The value of the attribute you want to use to filter the returned
    # targets. For example, if you specify `SNS` for the Target type, you
    # could specify an Amazon Resource Name (ARN) for a topic as the value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeStarNotifications::ListTargetsFilterName, ListTargetsFilterName,
    {TargetType, "TARGET_TYPE", ""},
    {TargetAddress, "TARGET_ADDRESS", ""},
    {TargetStatus, "TARGET_STATUS", ""},
  )

  class ListTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filters to use to return information by service or resource type.
    # Valid filters include target type, target address, and target status.
    #
    # **Note:**
    #
    # A filter with the same name can appear more than once when used with
    # OR statements. Filters with different names should be applied with AND
    # statements.
    member filters : ::Array(AWS::CodeStarNotifications::ListTargetsFilter), "Filters"

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member next_token : ::String, "NextToken"

    # A non-negative integer used to limit the number of returned results.
    # The maximum number of results that can be returned is 100.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of notification rule targets.
    member targets : ::Array(AWS::CodeStarNotifications::TargetSummary), "Targets"

    # An enumeration token that can be used in a request to return the next
    # batch of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " targets="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeStarNotifications::NotificationRuleStatus, NotificationRuleStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about a specified notification rule.
  class NotificationRuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the notification rule.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the notification rule.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource with the same name or ID already exists. Notification rule
  # names must be unique in your Amazon Web Services account.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # CodeStar Notifications can't find a resource that matches the provided
  # ARN.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class SubscribeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification rule for which you
    # want to create the association.
    member arn : ::String, "Arn", required: true

    # **Required.**
    member target : AWS::CodeStarNotifications::Target, "Target", required: true

    # An enumeration token that, when provided in a request, returns the
    # next batch of the results.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", target="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ">"
    end
  end

  class SubscribeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the notification rule for which you
    # have created assocations.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification rule to tag.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The list of tags to associate with the resource. Tag key names cannot
    # start with "`aws`".
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # Information about the Amazon Q Developer in chat applications topics or
  # Amazon Q Developer in chat applications clients associated with a
  # notification rule.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The target type. Can be an Amazon Q Developer in chat applications
    # topic or Amazon Q Developer in chat applications client.
    #
    # - Amazon Q Developer in chat applications topics are specified as
    #   `SNS`.
    # - Amazon Q Developer in chat applications clients are specified as
    #   `AWSChatbotSlack`.
    # - Amazon Q Developer in chat applications clients for Microsoft Teams
    #   are specified as `AWSChatbotMicrosoftTeams`.
    member target_type : ::String, "TargetType"

    # The Amazon Resource Name (ARN) of the Amazon Q Developer in chat
    # applications topic or Amazon Q Developer in chat applications client.
    member target_address : ::String, "TargetAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_type="
      @target_type.inspect(io)
      io << ", target_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CodeStarNotifications::TargetStatus, TargetStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Unreachable, "UNREACHABLE", ""},
    {Inactive, "INACTIVE", ""},
    {Deactivated, "DEACTIVATED", ""},
  )

  # Information about the targets specified for a notification rule.
  class TargetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the Amazon Q Developer in chat
    # applications topic or Amazon Q Developer in chat applications client.
    member target_address : ::String, "TargetAddress"

    # The type of the target (for example, `SNS`).
    #
    # - Amazon Q Developer in chat applications topics are specified as
    #   `SNS`.
    # - Amazon Q Developer in chat applications clients for Slack are
    #   specified as `AWSChatbotSlack`.
    # - Amazon Q Developer in chat applications clients for Microsoft Teams
    #   are specified as `AWSChatbotMicrosoftTeams`.
    member target_type : ::String, "TargetType"

    # The status of the target.
    member target_status : (AWS::CodeStarNotifications::TargetStatus | ::String), "TargetStatus", converter: AWS::CodeStarNotifications::Converters::TargetStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_address="
      io << "[REDACTED]"
      io << ", target_type="
      @target_type.inspect(io)
      io << ", target_status="
      @target_status.inspect(io)
      io << ">"
    end
  end

  class UnsubscribeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification rule.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The ARN of the Amazon Q Developer in chat applications topic to
    # unsubscribe from the notification rule.
    member target_address : ::String, "TargetAddress", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", target_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UnsubscribeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the the notification rule from which
    # you have removed a subscription.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification rule from which to
    # remove the tags.
    member arn : ::String, "Arn", ignore_serialize: true, required: true, http: {location: :label, wire: "Arn"}

    # **Required.**
    # The key names of the tags to remove.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNotificationRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification rule.
    member arn : ::String, "Arn", required: true

    # The name of the notification rule.
    member name : ::String, "Name"

    # The status of the notification rule. Valid statuses include enabled
    # (sending notifications) or disabled (not sending notifications).
    member status : (AWS::CodeStarNotifications::NotificationRuleStatus | ::String), "Status", converter: AWS::CodeStarNotifications::Converters::NotificationRuleStatus

    # A list of event types associated with this notification rule. For a
    # complete list of event types and IDs, see [Notification
    # concepts](https://docs.aws.amazon.com/codestar-notifications/latest/userguide/concepts.html#concepts-api)
    # in the *Developer Tools Console User Guide*.
    member event_type_ids : ::Array(::String), "EventTypeIds"

    # The address and type of the targets to receive notifications from this
    # notification rule.
    member targets : ::Array(AWS::CodeStarNotifications::Target), "Targets"

    # The level of detail to include in the notifications for this resource.
    # BASIC will include only the contents of the event as it would appear
    # in Amazon CloudWatch. FULL will include any supplemental information
    # provided by CodeStar Notifications and/or the service for the resource
    # for which the notification is created.
    member detail_type : (AWS::CodeStarNotifications::DetailType | ::String), "DetailType", converter: AWS::CodeStarNotifications::Converters::DetailType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", event_type_ids="
      @event_type_ids.inspect(io)
      io << ", targets="
      io << "[REDACTED]"
      io << ", detail_type="
      @detail_type.inspect(io)
      io << ">"
    end
  end

  class UpdateNotificationRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more parameter values are not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
