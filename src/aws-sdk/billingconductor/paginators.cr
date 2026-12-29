module AWS::BillingConductor::Paginators
  class GetBillingGroupCostReport
    include ::Iterator(::AWS::BillingConductor::GetBillingGroupCostReportResponse)

    @input : ::AWS::BillingConductor::GetBillingGroupCostReportRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::GetBillingGroupCostReportRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_billing_group_cost_report(@input)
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

  class ListAccountAssociations
    include ::Iterator(::AWS::BillingConductor::ListAccountAssociationsResponse)

    @input : ::AWS::BillingConductor::ListAccountAssociationsRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListAccountAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_associations(@input)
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

  class ListBillingGroupCostReports
    include ::Iterator(::AWS::BillingConductor::ListBillingGroupCostReportsResponse)

    @input : ::AWS::BillingConductor::ListBillingGroupCostReportsRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListBillingGroupCostReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_billing_group_cost_reports(@input)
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

  class ListBillingGroups
    include ::Iterator(::AWS::BillingConductor::ListBillingGroupsResponse)

    @input : ::AWS::BillingConductor::ListBillingGroupsRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListBillingGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_billing_groups(@input)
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

  class ListCustomLineItems
    include ::Iterator(::AWS::BillingConductor::ListCustomLineItemsResponse)

    @input : ::AWS::BillingConductor::ListCustomLineItemsRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListCustomLineItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_line_items(@input)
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

  class ListCustomLineItemVersions
    include ::Iterator(::AWS::BillingConductor::ListCustomLineItemVersionsResponse)

    @input : ::AWS::BillingConductor::ListCustomLineItemVersionsRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListCustomLineItemVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_line_item_versions(@input)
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

  class ListResourcesAssociatedToCustomLineItem
    include ::Iterator(::AWS::BillingConductor::ListResourcesAssociatedToCustomLineItemResponse)

    @input : ::AWS::BillingConductor::ListResourcesAssociatedToCustomLineItemRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListResourcesAssociatedToCustomLineItemRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resources_associated_to_custom_line_item(@input)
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

  class ListPricingPlans
    include ::Iterator(::AWS::BillingConductor::ListPricingPlansResponse)

    @input : ::AWS::BillingConductor::ListPricingPlansRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListPricingPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pricing_plans(@input)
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

  class ListPricingPlansAssociatedWithPricingRule
    include ::Iterator(::AWS::BillingConductor::ListPricingPlansAssociatedWithPricingRuleResponse)

    @input : ::AWS::BillingConductor::ListPricingPlansAssociatedWithPricingRuleRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListPricingPlansAssociatedWithPricingRuleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pricing_plans_associated_with_pricing_rule(@input)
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

  class ListPricingRules
    include ::Iterator(::AWS::BillingConductor::ListPricingRulesResponse)

    @input : ::AWS::BillingConductor::ListPricingRulesRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListPricingRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pricing_rules(@input)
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

  class ListPricingRulesAssociatedToPricingPlan
    include ::Iterator(::AWS::BillingConductor::ListPricingRulesAssociatedToPricingPlanResponse)

    @input : ::AWS::BillingConductor::ListPricingRulesAssociatedToPricingPlanRequest

    def initialize(@client : ::AWS::BillingConductor::Client, input : ::AWS::BillingConductor::ListPricingRulesAssociatedToPricingPlanRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pricing_rules_associated_to_pricing_plan(@input)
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

class AWS::BillingConductor::GetBillingGroupCostReportRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListAccountAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListBillingGroupCostReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListBillingGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListCustomLineItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListCustomLineItemVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListResourcesAssociatedToCustomLineItemRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListPricingPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListPricingPlansAssociatedWithPricingRuleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListPricingRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BillingConductor::ListPricingRulesAssociatedToPricingPlanRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
