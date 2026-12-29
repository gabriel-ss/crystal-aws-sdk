require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Budgets
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSBudgetServiceGateway", "budgets", "1.1", config, sdk_id: "Budgets")
    end

    # Creates a budget and, if included, notifications and subscribers.
    #
    # **Important:**
    #
    # Only one of `BudgetLimit` or `PlannedBudgetLimits` can be present in
    # the syntax at one time. Use the syntax that matches your use case. The
    # Request Syntax section shows the `BudgetLimit` syntax. For
    # `PlannedBudgetLimits`, see the
    # [Examples](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_budgets_CreateBudget.html#API_CreateBudget_Examples)
    # section.
    #
    # Similarly, only one set of filter and metric selections can be present
    # in the syntax at one time. Either `FilterExpression` and `Metrics` or
    # `CostFilters` and `CostTypes`, not both or a different combination. We
    # recommend using `FilterExpression` and `Metrics` as they provide more
    # flexible and powerful filtering capabilities. The Request Syntax
    # section shows the `FilterExpression`/`Metrics` syntax.
    json_operation create_budget, "CreateBudget", ::AWS::Budgets::CreateBudgetRequest, ::AWS::Budgets::CreateBudgetResponse,
      errors: [AccessDeniedException, BillingViewHealthStatusException, CreationLimitExceededException, DuplicateRecordException, InternalErrorException, InvalidParameterException, NotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Creates a budget action.
    json_operation create_budget_action, "CreateBudgetAction", ::AWS::Budgets::CreateBudgetActionRequest, ::AWS::Budgets::CreateBudgetActionResponse,
      errors: [AccessDeniedException, CreationLimitExceededException, DuplicateRecordException, InternalErrorException, InvalidParameterException, NotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Creates a notification. You must create the budget before you create
    # the associated notification.
    json_operation create_notification, "CreateNotification", ::AWS::Budgets::CreateNotificationRequest, ::AWS::Budgets::CreateNotificationResponse,
      errors: [AccessDeniedException, CreationLimitExceededException, DuplicateRecordException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Creates a subscriber. You must create the associated budget and
    # notification before you create the subscriber.
    json_operation create_subscriber, "CreateSubscriber", ::AWS::Budgets::CreateSubscriberRequest, ::AWS::Budgets::CreateSubscriberResponse,
      errors: [AccessDeniedException, CreationLimitExceededException, DuplicateRecordException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Deletes a budget. You can delete your budget at any time.
    #
    # **Important:**
    #
    # Deleting a budget also deletes the notifications and subscribers that
    # are associated with that budget.
    json_operation delete_budget, "DeleteBudget", ::AWS::Budgets::DeleteBudgetRequest, ::AWS::Budgets::DeleteBudgetResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Deletes a budget action.
    json_operation delete_budget_action, "DeleteBudgetAction", ::AWS::Budgets::DeleteBudgetActionRequest, ::AWS::Budgets::DeleteBudgetActionResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ResourceLockedException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Deletes a notification.
    #
    # **Important:**
    #
    # Deleting a notification also deletes the subscribers that are
    # associated with the notification.
    json_operation delete_notification, "DeleteNotification", ::AWS::Budgets::DeleteNotificationRequest, ::AWS::Budgets::DeleteNotificationResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Deletes a subscriber.
    #
    # **Important:**
    #
    # Deleting the last subscriber to a notification also deletes the
    # notification.
    json_operation delete_subscriber, "DeleteSubscriber", ::AWS::Budgets::DeleteSubscriberRequest, ::AWS::Budgets::DeleteSubscriberResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Describes a budget.
    #
    # **Important:**
    #
    # The Request Syntax section shows the `BudgetLimit` syntax. For
    # `PlannedBudgetLimits`, see the
    # [Examples](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_budgets_DescribeBudget.html#API_DescribeBudget_Examples)
    # section.
    json_operation describe_budget, "DescribeBudget", ::AWS::Budgets::DescribeBudgetRequest, ::AWS::Budgets::DescribeBudgetResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes a budget action detail.
    json_operation describe_budget_action, "DescribeBudgetAction", ::AWS::Budgets::DescribeBudgetActionRequest, ::AWS::Budgets::DescribeBudgetActionResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes a budget action history detail.
    json_operation describe_budget_action_histories, "DescribeBudgetActionHistories", ::AWS::Budgets::DescribeBudgetActionHistoriesRequest, ::AWS::Budgets::DescribeBudgetActionHistoriesResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes all of the budget actions for an account.
    json_operation describe_budget_actions_for_account, "DescribeBudgetActionsForAccount", ::AWS::Budgets::DescribeBudgetActionsForAccountRequest, ::AWS::Budgets::DescribeBudgetActionsForAccountResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes all of the budget actions for a budget.
    json_operation describe_budget_actions_for_budget, "DescribeBudgetActionsForBudget", ::AWS::Budgets::DescribeBudgetActionsForBudgetRequest, ::AWS::Budgets::DescribeBudgetActionsForBudgetResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists the budget names and notifications that are associated with an
    # account.
    json_operation describe_budget_notifications_for_account, "DescribeBudgetNotificationsForAccount", ::AWS::Budgets::DescribeBudgetNotificationsForAccountRequest, ::AWS::Budgets::DescribeBudgetNotificationsForAccountResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Describes the history for `DAILY`, `MONTHLY`, and `QUARTERLY` budgets.
    # Budget history isn't available for `ANNUAL` budgets.
    json_operation describe_budget_performance_history, "DescribeBudgetPerformanceHistory", ::AWS::Budgets::DescribeBudgetPerformanceHistoryRequest, ::AWS::Budgets::DescribeBudgetPerformanceHistoryResponse,
      errors: [AccessDeniedException, BillingViewHealthStatusException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists the budgets that are associated with an account.
    #
    # **Important:**
    #
    # The Request Syntax section shows the `BudgetLimit` syntax. For
    # `PlannedBudgetLimits`, see the
    # [Examples](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_budgets_DescribeBudgets.html#API_DescribeBudgets_Examples)
    # section.
    json_operation describe_budgets, "DescribeBudgets", ::AWS::Budgets::DescribeBudgetsRequest, ::AWS::Budgets::DescribeBudgetsResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes the spend of a budget for the budget's current period. Use
    # this operation with a budget that uses the `PublicOnDemandCost` or
    # `EstimatedContractedCost` metric.
    #
    # By default, the response has one row for each budget limit. If the
    # budget has `BudgetLimitDimensions`, set `GroupBy` to the budget's
    # `SpendAttributions` key to get one row for each principal instead. Use
    # `FilterExpression` to return only some principals. Rows are sorted by
    # spend, from highest to lowest.
    #
    # Results are paginated. Use the `NextToken` parameter to retrieve
    # additional results.
    json_operation describe_budget_spend, "DescribeBudgetSpend", ::AWS::Budgets::DescribeBudgetSpendRequest, ::AWS::Budgets::DescribeBudgetSpendResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Describes one principal's spend in each user-based budget in the
    # account, for each budget's current period. A user-based budget uses
    # the `PublicOnDemandCost` or `EstimatedContractedCost` metric.
    #
    # Results are paginated. Use the `NextToken` parameter to retrieve
    # additional results.
    json_operation describe_budget_spend_for_principal, "DescribeBudgetSpendForPrincipal", ::AWS::Budgets::DescribeBudgetSpendForPrincipalRequest, ::AWS::Budgets::DescribeBudgetSpendForPrincipalResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Lists the notifications that are associated with a budget.
    json_operation describe_notifications_for_budget, "DescribeNotificationsForBudget", ::AWS::Budgets::DescribeNotificationsForBudgetRequest, ::AWS::Budgets::DescribeNotificationsForBudgetResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Lists the subscribers that are associated with a notification.
    json_operation describe_subscribers_for_notification, "DescribeSubscribersForNotification", ::AWS::Budgets::DescribeSubscribersForNotificationRequest, ::AWS::Budgets::DescribeSubscribersForNotificationResponse,
      errors: [AccessDeniedException, ExpiredNextTokenException, InternalErrorException, InvalidNextTokenException, InvalidParameterException, NotFoundException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Executes a budget action.
    json_operation execute_budget_action, "ExecuteBudgetAction", ::AWS::Budgets::ExecuteBudgetActionRequest, ::AWS::Budgets::ExecuteBudgetActionResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ResourceLockedException, ThrottlingException]

    # Lists tags associated with a budget or budget action resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Budgets::ListTagsForResourceRequest, ::AWS::Budgets::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Creates tags for a budget or budget action resource.
    json_operation tag_resource, "TagResource", ::AWS::Budgets::TagResourceRequest, ::AWS::Budgets::TagResourceResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Deletes tags associated with a budget or budget action resource.
    json_operation untag_resource, "UntagResource", ::AWS::Budgets::UntagResourceRequest, ::AWS::Budgets::UntagResourceResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Updates a budget. You can change every part of a budget except for the
    # `budgetName` and the `calculatedSpend`. When you modify a budget, the
    # `calculatedSpend` drops to zero until Amazon Web Services has new
    # usage data to use for forecasting.
    #
    # **Important:**
    #
    # Only one of `BudgetLimit` or `PlannedBudgetLimits` can be present in
    # the syntax at one time. Use the syntax that matches your case. The
    # Request Syntax section shows the `BudgetLimit` syntax. For
    # `PlannedBudgetLimits`, see the
    # [Examples](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_budgets_UpdateBudget.html#API_UpdateBudget_Examples)
    # section.
    #
    # Similarly, only one set of filter and metric selections can be present
    # in the syntax at one time. Either `FilterExpression` and `Metrics` or
    # `CostFilters` and `CostTypes`, not both or a different combination. We
    # recommend using `FilterExpression` and `Metrics` as they provide more
    # flexible and powerful filtering capabilities. The Request Syntax
    # section shows the `FilterExpression`/`Metrics` syntax.
    json_operation update_budget, "UpdateBudget", ::AWS::Budgets::UpdateBudgetRequest, ::AWS::Budgets::UpdateBudgetResponse,
      errors: [AccessDeniedException, BillingViewHealthStatusException, InternalErrorException, InvalidParameterException, NotFoundException, ServiceQuotaExceededException, ThrottlingException]

    # Updates a budget action.
    json_operation update_budget_action, "UpdateBudgetAction", ::AWS::Budgets::UpdateBudgetActionRequest, ::AWS::Budgets::UpdateBudgetActionResponse,
      errors: [AccessDeniedException, InternalErrorException, InvalidParameterException, NotFoundException, ResourceLockedException, ThrottlingException],
      traits: {response_contains_sensitive: true}

    # Updates a notification.
    json_operation update_notification, "UpdateNotification", ::AWS::Budgets::UpdateNotificationRequest, ::AWS::Budgets::UpdateNotificationResponse,
      errors: [AccessDeniedException, DuplicateRecordException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    # Updates a subscriber.
    json_operation update_subscriber, "UpdateSubscriber", ::AWS::Budgets::UpdateSubscriberRequest, ::AWS::Budgets::UpdateSubscriberResponse,
      errors: [AccessDeniedException, DuplicateRecordException, InternalErrorException, InvalidParameterException, NotFoundException, ThrottlingException]

    def describe_budget_action_histories_pages(input : DescribeBudgetActionHistoriesRequest) : ::Iterator(DescribeBudgetActionHistoriesResponse)
      Paginators::DescribeBudgetActionHistories.new(self, input)
    end

    define_kwargs_overload(:describe_budget_action_histories_pages, DescribeBudgetActionHistoriesRequest, ::Iterator(DescribeBudgetActionHistoriesResponse))

    def describe_budget_action_histories_each_item(input : DescribeBudgetActionHistoriesRequest) : ::Iterator(ActionHistory)
      describe_budget_action_histories_pages(input).flat_map do |page|
        page.action_histories || ::Array(ActionHistory?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_budget_action_histories_each_item, DescribeBudgetActionHistoriesRequest, ::Iterator(ActionHistory))

    def describe_budget_actions_for_account_pages(input : DescribeBudgetActionsForAccountRequest) : ::Iterator(DescribeBudgetActionsForAccountResponse)
      Paginators::DescribeBudgetActionsForAccount.new(self, input)
    end

    define_kwargs_overload(:describe_budget_actions_for_account_pages, DescribeBudgetActionsForAccountRequest, ::Iterator(DescribeBudgetActionsForAccountResponse))

    def describe_budget_actions_for_account_each_item(input : DescribeBudgetActionsForAccountRequest) : ::Iterator(Action)
      describe_budget_actions_for_account_pages(input).flat_map do |page|
        page.actions || ::Array(Action?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_budget_actions_for_account_each_item, DescribeBudgetActionsForAccountRequest, ::Iterator(Action))

    def describe_budget_actions_for_budget_pages(input : DescribeBudgetActionsForBudgetRequest) : ::Iterator(DescribeBudgetActionsForBudgetResponse)
      Paginators::DescribeBudgetActionsForBudget.new(self, input)
    end

    define_kwargs_overload(:describe_budget_actions_for_budget_pages, DescribeBudgetActionsForBudgetRequest, ::Iterator(DescribeBudgetActionsForBudgetResponse))

    def describe_budget_actions_for_budget_each_item(input : DescribeBudgetActionsForBudgetRequest) : ::Iterator(Action)
      describe_budget_actions_for_budget_pages(input).flat_map do |page|
        page.actions || ::Array(Action?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_budget_actions_for_budget_each_item, DescribeBudgetActionsForBudgetRequest, ::Iterator(Action))

    def describe_budget_notifications_for_account_pages(input : DescribeBudgetNotificationsForAccountRequest) : ::Iterator(DescribeBudgetNotificationsForAccountResponse)
      Paginators::DescribeBudgetNotificationsForAccount.new(self, input)
    end

    define_kwargs_overload(:describe_budget_notifications_for_account_pages, DescribeBudgetNotificationsForAccountRequest, ::Iterator(DescribeBudgetNotificationsForAccountResponse))

    def describe_budget_notifications_for_account_each_item(input : DescribeBudgetNotificationsForAccountRequest) : ::Iterator(BudgetNotificationsForAccount)
      describe_budget_notifications_for_account_pages(input).flat_map do |page|
        page.budget_notifications_for_account || ::Array(BudgetNotificationsForAccount?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_budget_notifications_for_account_each_item, DescribeBudgetNotificationsForAccountRequest, ::Iterator(BudgetNotificationsForAccount))

    def describe_budget_performance_history_pages(input : DescribeBudgetPerformanceHistoryRequest) : ::Iterator(DescribeBudgetPerformanceHistoryResponse)
      Paginators::DescribeBudgetPerformanceHistory.new(self, input)
    end

    define_kwargs_overload(:describe_budget_performance_history_pages, DescribeBudgetPerformanceHistoryRequest, ::Iterator(DescribeBudgetPerformanceHistoryResponse))

    def describe_budgets_pages(input : DescribeBudgetsRequest) : ::Iterator(DescribeBudgetsResponse)
      Paginators::DescribeBudgets.new(self, input)
    end

    define_kwargs_overload(:describe_budgets_pages, DescribeBudgetsRequest, ::Iterator(DescribeBudgetsResponse))

    def describe_budgets_each_item(input : DescribeBudgetsRequest) : ::Iterator(Budget)
      describe_budgets_pages(input).flat_map do |page|
        page.budgets || ::Array(Budget?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_budgets_each_item, DescribeBudgetsRequest, ::Iterator(Budget))

    def describe_budget_spend_pages(input : DescribeBudgetSpendRequest) : ::Iterator(DescribeBudgetSpendResponse)
      Paginators::DescribeBudgetSpend.new(self, input)
    end

    define_kwargs_overload(:describe_budget_spend_pages, DescribeBudgetSpendRequest, ::Iterator(DescribeBudgetSpendResponse))

    def describe_budget_spend_each_item(input : DescribeBudgetSpendRequest) : ::Iterator(SpendGroup)
      describe_budget_spend_pages(input).flat_map do |page|
        page.spend_by_group || ::Array(SpendGroup?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_budget_spend_each_item, DescribeBudgetSpendRequest, ::Iterator(SpendGroup))

    def describe_budget_spend_for_principal_pages(input : DescribeBudgetSpendForPrincipalRequest) : ::Iterator(DescribeBudgetSpendForPrincipalResponse)
      Paginators::DescribeBudgetSpendForPrincipal.new(self, input)
    end

    define_kwargs_overload(:describe_budget_spend_for_principal_pages, DescribeBudgetSpendForPrincipalRequest, ::Iterator(DescribeBudgetSpendForPrincipalResponse))

    def describe_budget_spend_for_principal_each_item(input : DescribeBudgetSpendForPrincipalRequest) : ::Iterator(PerBudgetSpendItem)
      describe_budget_spend_for_principal_pages(input).flat_map do |page|
        page.spend_by_budget || ::Array(PerBudgetSpendItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_budget_spend_for_principal_each_item, DescribeBudgetSpendForPrincipalRequest, ::Iterator(PerBudgetSpendItem))

    def describe_notifications_for_budget_pages(input : DescribeNotificationsForBudgetRequest) : ::Iterator(DescribeNotificationsForBudgetResponse)
      Paginators::DescribeNotificationsForBudget.new(self, input)
    end

    define_kwargs_overload(:describe_notifications_for_budget_pages, DescribeNotificationsForBudgetRequest, ::Iterator(DescribeNotificationsForBudgetResponse))

    def describe_notifications_for_budget_each_item(input : DescribeNotificationsForBudgetRequest) : ::Iterator(Notification)
      describe_notifications_for_budget_pages(input).flat_map do |page|
        page.notifications || ::Array(Notification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_notifications_for_budget_each_item, DescribeNotificationsForBudgetRequest, ::Iterator(Notification))

    def describe_subscribers_for_notification_pages(input : DescribeSubscribersForNotificationRequest) : ::Iterator(DescribeSubscribersForNotificationResponse)
      Paginators::DescribeSubscribersForNotification.new(self, input)
    end

    define_kwargs_overload(:describe_subscribers_for_notification_pages, DescribeSubscribersForNotificationRequest, ::Iterator(DescribeSubscribersForNotificationResponse))

    def describe_subscribers_for_notification_each_item(input : DescribeSubscribersForNotificationRequest) : ::Iterator(Subscriber)
      describe_subscribers_for_notification_pages(input).flat_map do |page|
        page.subscribers || ::Array(Subscriber?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_subscribers_for_notification_each_item, DescribeSubscribersForNotificationRequest, ::Iterator(Subscriber))
    OPERATIONS = {
      {name: :create_budget, input: CreateBudgetRequest, output: CreateBudgetResponse, kind: :request},
      {name: :create_budget_action, input: CreateBudgetActionRequest, output: CreateBudgetActionResponse, kind: :request},
      {name: :create_notification, input: CreateNotificationRequest, output: CreateNotificationResponse, kind: :request},
      {name: :create_subscriber, input: CreateSubscriberRequest, output: CreateSubscriberResponse, kind: :request},
      {name: :delete_budget, input: DeleteBudgetRequest, output: DeleteBudgetResponse, kind: :request},
      {name: :delete_budget_action, input: DeleteBudgetActionRequest, output: DeleteBudgetActionResponse, kind: :request},
      {name: :delete_notification, input: DeleteNotificationRequest, output: DeleteNotificationResponse, kind: :request},
      {name: :delete_subscriber, input: DeleteSubscriberRequest, output: DeleteSubscriberResponse, kind: :request},
      {name: :describe_budget, input: DescribeBudgetRequest, output: DescribeBudgetResponse, kind: :request},
      {name: :describe_budget_action, input: DescribeBudgetActionRequest, output: DescribeBudgetActionResponse, kind: :request},
      {name: :describe_budget_action_histories, input: DescribeBudgetActionHistoriesRequest, output: DescribeBudgetActionHistoriesResponse, kind: :request},
      {name: :describe_budget_actions_for_account, input: DescribeBudgetActionsForAccountRequest, output: DescribeBudgetActionsForAccountResponse, kind: :request},
      {name: :describe_budget_actions_for_budget, input: DescribeBudgetActionsForBudgetRequest, output: DescribeBudgetActionsForBudgetResponse, kind: :request},
      {name: :describe_budget_notifications_for_account, input: DescribeBudgetNotificationsForAccountRequest, output: DescribeBudgetNotificationsForAccountResponse, kind: :request},
      {name: :describe_budget_performance_history, input: DescribeBudgetPerformanceHistoryRequest, output: DescribeBudgetPerformanceHistoryResponse, kind: :request},
      {name: :describe_budgets, input: DescribeBudgetsRequest, output: DescribeBudgetsResponse, kind: :request},
      {name: :describe_budget_spend, input: DescribeBudgetSpendRequest, output: DescribeBudgetSpendResponse, kind: :request},
      {name: :describe_budget_spend_for_principal, input: DescribeBudgetSpendForPrincipalRequest, output: DescribeBudgetSpendForPrincipalResponse, kind: :request},
      {name: :describe_notifications_for_budget, input: DescribeNotificationsForBudgetRequest, output: DescribeNotificationsForBudgetResponse, kind: :request},
      {name: :describe_subscribers_for_notification, input: DescribeSubscribersForNotificationRequest, output: DescribeSubscribersForNotificationResponse, kind: :request},
      {name: :execute_budget_action, input: ExecuteBudgetActionRequest, output: ExecuteBudgetActionResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_budget, input: UpdateBudgetRequest, output: UpdateBudgetResponse, kind: :request},
      {name: :update_budget_action, input: UpdateBudgetActionRequest, output: UpdateBudgetActionResponse, kind: :request},
      {name: :update_notification, input: UpdateNotificationRequest, output: UpdateNotificationResponse, kind: :request},
      {name: :update_subscriber, input: UpdateSubscriberRequest, output: UpdateSubscriberResponse, kind: :request},
    }
  end
end
