module AWS::Budgets::Paginators
  class DescribeBudgetActionHistories
    include ::Iterator(::AWS::Budgets::DescribeBudgetActionHistoriesResponse)

    @input : ::AWS::Budgets::DescribeBudgetActionHistoriesRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeBudgetActionHistoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_budget_action_histories(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeBudgetActionsForAccount
    include ::Iterator(::AWS::Budgets::DescribeBudgetActionsForAccountResponse)

    @input : ::AWS::Budgets::DescribeBudgetActionsForAccountRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeBudgetActionsForAccountRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_budget_actions_for_account(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeBudgetActionsForBudget
    include ::Iterator(::AWS::Budgets::DescribeBudgetActionsForBudgetResponse)

    @input : ::AWS::Budgets::DescribeBudgetActionsForBudgetRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeBudgetActionsForBudgetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_budget_actions_for_budget(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeBudgetNotificationsForAccount
    include ::Iterator(::AWS::Budgets::DescribeBudgetNotificationsForAccountResponse)

    @input : ::AWS::Budgets::DescribeBudgetNotificationsForAccountRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeBudgetNotificationsForAccountRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_budget_notifications_for_account(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeBudgetPerformanceHistory
    include ::Iterator(::AWS::Budgets::DescribeBudgetPerformanceHistoryResponse)

    @input : ::AWS::Budgets::DescribeBudgetPerformanceHistoryRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeBudgetPerformanceHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_budget_performance_history(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeBudgets
    include ::Iterator(::AWS::Budgets::DescribeBudgetsResponse)

    @input : ::AWS::Budgets::DescribeBudgetsRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeBudgetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_budgets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeBudgetSpend
    include ::Iterator(::AWS::Budgets::DescribeBudgetSpendResponse)

    @input : ::AWS::Budgets::DescribeBudgetSpendRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeBudgetSpendRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_budget_spend(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeBudgetSpendForPrincipal
    include ::Iterator(::AWS::Budgets::DescribeBudgetSpendForPrincipalResponse)

    @input : ::AWS::Budgets::DescribeBudgetSpendForPrincipalRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeBudgetSpendForPrincipalRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_budget_spend_for_principal(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeNotificationsForBudget
    include ::Iterator(::AWS::Budgets::DescribeNotificationsForBudgetResponse)

    @input : ::AWS::Budgets::DescribeNotificationsForBudgetRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeNotificationsForBudgetRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_notifications_for_budget(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class DescribeSubscribersForNotification
    include ::Iterator(::AWS::Budgets::DescribeSubscribersForNotificationResponse)

    @input : ::AWS::Budgets::DescribeSubscribersForNotificationRequest

    def initialize(@client : ::AWS::Budgets::Client, input : ::AWS::Budgets::DescribeSubscribersForNotificationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_subscribers_for_notification(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end
end

class AWS::Budgets::DescribeBudgetActionHistoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeBudgetActionsForAccountRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeBudgetActionsForBudgetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeBudgetNotificationsForAccountRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeBudgetPerformanceHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeBudgetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeBudgetSpendRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeBudgetSpendForPrincipalRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeNotificationsForBudgetRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Budgets::DescribeSubscribersForNotificationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
