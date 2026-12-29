require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CodeStarNotifications
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("codestar-notifications", config, sdk_id: "codestar notifications")
    end

    # Creates a notification rule for a resource. The rule specifies the
    # events you want notifications about and the targets (such as Amazon Q
    # Developer in chat applications topics or Amazon Q Developer in chat
    # applications clients configured for Slack) where you want to receive
    # them.
    rest_operation create_notification_rule, "CreateNotificationRule", ::AWS::CodeStarNotifications::CreateNotificationRuleRequest, ::AWS::CodeStarNotifications::CreateNotificationRuleResponse, "POST", "/createNotificationRule",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentModificationException, ConfigurationException, LimitExceededException, ResourceAlreadyExistsException, ValidationException],
      idempotency_token: true

    # Deletes a notification rule for a resource.
    rest_operation delete_notification_rule, "DeleteNotificationRule", ::AWS::CodeStarNotifications::DeleteNotificationRuleRequest, ::AWS::CodeStarNotifications::DeleteNotificationRuleResponse, "POST", "/deleteNotificationRule",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, LimitExceededException, ValidationException]

    # Deletes a specified target for notifications.
    rest_operation delete_target, "DeleteTarget", ::AWS::CodeStarNotifications::DeleteTargetRequest, ::AWS::CodeStarNotifications::DeleteTargetResponse, "POST", "/deleteTarget",
      body: input.to_json, content_type: "application/json",
      errors: [ValidationException]

    # Returns information about a specified notification rule.
    rest_operation describe_notification_rule, "DescribeNotificationRule", ::AWS::CodeStarNotifications::DescribeNotificationRuleRequest, ::AWS::CodeStarNotifications::DescribeNotificationRuleResponse, "POST", "/describeNotificationRule",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns information about the event types available for configuring
    # notifications.
    rest_operation list_event_types, "ListEventTypes", ::AWS::CodeStarNotifications::ListEventTypesRequest, ::AWS::CodeStarNotifications::ListEventTypesResponse, "POST", "/listEventTypes",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, ValidationException]

    # Returns a list of the notification rules for an Amazon Web Services
    # account.
    rest_operation list_notification_rules, "ListNotificationRules", ::AWS::CodeStarNotifications::ListNotificationRulesRequest, ::AWS::CodeStarNotifications::ListNotificationRulesResponse, "POST", "/listNotificationRules",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, ValidationException]

    # Returns a list of the tags associated with a notification rule.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::CodeStarNotifications::ListTagsForResourceRequest, ::AWS::CodeStarNotifications::ListTagsForResourceResponse, "POST", "/listTagsForResource",
      body: input.to_json, content_type: "application/json",
      errors: [ResourceNotFoundException, ValidationException]

    # Returns a list of the notification rule targets for an Amazon Web
    # Services account.
    rest_operation list_targets, "ListTargets", ::AWS::CodeStarNotifications::ListTargetsRequest, ::AWS::CodeStarNotifications::ListTargetsResponse, "POST", "/listTargets",
      body: input.to_json, content_type: "application/json",
      errors: [InvalidNextTokenException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Creates an association between a notification rule and an Amazon Q
    # Developer in chat applications topic or Amazon Q Developer in chat
    # applications client so that the associated target can receive
    # notifications when the events described in the rule are triggered.
    rest_operation subscribe, "Subscribe", ::AWS::CodeStarNotifications::SubscribeRequest, ::AWS::CodeStarNotifications::SubscribeResponse, "POST", "/subscribe",
      body: input.to_json, content_type: "application/json",
      errors: [ConfigurationException, ResourceNotFoundException, ValidationException]

    # Associates a set of provided tags with a notification rule.
    rest_operation tag_resource, "TagResource", ::AWS::CodeStarNotifications::TagResourceRequest, ::AWS::CodeStarNotifications::TagResourceResponse, "POST", "/tagResource",
      body: input.to_json, content_type: "application/json",
      errors: [ConcurrentModificationException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Removes an association between a notification rule and an Amazon Q
    # Developer in chat applications topic so that subscribers to that topic
    # stop receiving notifications when the events described in the rule are
    # triggered.
    rest_operation unsubscribe, "Unsubscribe", ::AWS::CodeStarNotifications::UnsubscribeRequest, ::AWS::CodeStarNotifications::UnsubscribeResponse, "POST", "/unsubscribe",
      body: input.to_json, content_type: "application/json",
      errors: [ValidationException]

    # Removes the association between one or more provided tags and a
    # notification rule.
    rest_operation untag_resource, "UntagResource", ::AWS::CodeStarNotifications::UntagResourceRequest, ::AWS::CodeStarNotifications::UntagResourceResponse, "POST", "/untagResource/{Arn}", path_shape: "UntagResourceRequest",
      errors: [ConcurrentModificationException, LimitExceededException, ResourceNotFoundException, ValidationException]

    # Updates a notification rule for a resource. You can change the events
    # that trigger the notification rule, the status of the rule, and the
    # targets that receive the notifications.
    #
    # **Note:**
    #
    # To add or remove tags for a notification rule, you must use
    # TagResource and UntagResource.
    rest_operation update_notification_rule, "UpdateNotificationRule", ::AWS::CodeStarNotifications::UpdateNotificationRuleRequest, ::AWS::CodeStarNotifications::UpdateNotificationRuleResponse, "POST", "/updateNotificationRule",
      body: input.to_json, content_type: "application/json",
      errors: [ConfigurationException, ResourceNotFoundException, ValidationException]

    def list_event_types_pages(input : ListEventTypesRequest) : ::Iterator(ListEventTypesResponse)
      Paginators::ListEventTypes.new(self, input)
    end

    define_kwargs_overload(:list_event_types_pages, ListEventTypesRequest, ::Iterator(ListEventTypesResponse))

    def list_event_types_each_item(input : ListEventTypesRequest) : ::Iterator(EventTypeSummary)
      list_event_types_pages(input).flat_map do |page|
        page.event_types || ::Array(EventTypeSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_event_types_each_item, ListEventTypesRequest, ::Iterator(EventTypeSummary))

    def list_notification_rules_pages(input : ListNotificationRulesRequest) : ::Iterator(ListNotificationRulesResponse)
      Paginators::ListNotificationRules.new(self, input)
    end

    define_kwargs_overload(:list_notification_rules_pages, ListNotificationRulesRequest, ::Iterator(ListNotificationRulesResponse))

    def list_notification_rules_each_item(input : ListNotificationRulesRequest) : ::Iterator(NotificationRuleSummary)
      list_notification_rules_pages(input).flat_map do |page|
        page.notification_rules || ::Array(NotificationRuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notification_rules_each_item, ListNotificationRulesRequest, ::Iterator(NotificationRuleSummary))

    def list_targets_pages(input : ListTargetsRequest) : ::Iterator(ListTargetsResponse)
      Paginators::ListTargets.new(self, input)
    end

    define_kwargs_overload(:list_targets_pages, ListTargetsRequest, ::Iterator(ListTargetsResponse))

    def list_targets_each_item(input : ListTargetsRequest) : ::Iterator(TargetSummary)
      list_targets_pages(input).flat_map do |page|
        page.targets || ::Array(TargetSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_targets_each_item, ListTargetsRequest, ::Iterator(TargetSummary))
    OPERATIONS = {
      {name: :create_notification_rule, input: CreateNotificationRuleRequest, output: CreateNotificationRuleResponse, kind: :request},
      {name: :delete_notification_rule, input: DeleteNotificationRuleRequest, output: DeleteNotificationRuleResponse, kind: :request},
      {name: :delete_target, input: DeleteTargetRequest, output: DeleteTargetResponse, kind: :request},
      {name: :describe_notification_rule, input: DescribeNotificationRuleRequest, output: DescribeNotificationRuleResponse, kind: :request},
      {name: :list_event_types, input: ListEventTypesRequest, output: ListEventTypesResponse, kind: :request},
      {name: :list_notification_rules, input: ListNotificationRulesRequest, output: ListNotificationRulesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_targets, input: ListTargetsRequest, output: ListTargetsResponse, kind: :request},
      {name: :subscribe, input: SubscribeRequest, output: SubscribeResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :unsubscribe, input: UnsubscribeRequest, output: UnsubscribeResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_notification_rule, input: UpdateNotificationRuleRequest, output: UpdateNotificationRuleResponse, kind: :request},
    }
  end
end
