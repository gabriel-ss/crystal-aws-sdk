module AWS::ComputeOptimizerAutomation::Paginators
  class ListAccounts
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListAccountsResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListAccountsRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accounts(@input)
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

  class ListAutomationEvents
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListAutomationEventsResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListAutomationEventsRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListAutomationEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automation_events(@input)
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

  class ListAutomationEventSteps
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListAutomationEventStepsResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListAutomationEventStepsRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListAutomationEventStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automation_event_steps(@input)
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

  class ListAutomationEventSummaries
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListAutomationEventSummariesResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListAutomationEventSummariesRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListAutomationEventSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automation_event_summaries(@input)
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

  class ListAutomationRulePreview
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automation_rule_preview(@input)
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

  class ListAutomationRulePreviewSummaries
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewSummariesResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewSummariesRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automation_rule_preview_summaries(@input)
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

  class ListAutomationRules
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListAutomationRulesResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListAutomationRulesRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListAutomationRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automation_rules(@input)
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

  class ListOrganizationalUnits
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListOrganizationalUnitsResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListOrganizationalUnitsRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListOrganizationalUnitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organizational_units(@input)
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

  class ListOrganizationEnrollmentConfigurations
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListOrganizationEnrollmentConfigurationsResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListOrganizationEnrollmentConfigurationsRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListOrganizationEnrollmentConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organization_enrollment_configurations(@input)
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

  class ListRecommendedActions
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListRecommendedActionsResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListRecommendedActionsRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListRecommendedActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommended_actions(@input)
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

  class ListRecommendedActionSummaries
    include ::Iterator(::AWS::ComputeOptimizerAutomation::ListRecommendedActionSummariesResponse)

    @input : ::AWS::ComputeOptimizerAutomation::ListRecommendedActionSummariesRequest

    def initialize(@client : ::AWS::ComputeOptimizerAutomation::Client, input : ::AWS::ComputeOptimizerAutomation::ListRecommendedActionSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommended_action_summaries(@input)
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

class AWS::ComputeOptimizerAutomation::ListAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListAutomationEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListAutomationEventStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListAutomationEventSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListAutomationRulePreviewSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListAutomationRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListOrganizationalUnitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListOrganizationEnrollmentConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListRecommendedActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ComputeOptimizerAutomation::ListRecommendedActionSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
