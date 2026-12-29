module AWS::Billing::Paginators
  class GetCreditAllocationHistory
    include ::Iterator(::AWS::Billing::GetCreditAllocationHistoryResponse)

    @input : ::AWS::Billing::GetCreditAllocationHistoryRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::GetCreditAllocationHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_credit_allocation_history(@input)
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

  class ListBillingViews
    include ::Iterator(::AWS::Billing::ListBillingViewsResponse)

    @input : ::AWS::Billing::ListBillingViewsRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListBillingViewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_billing_views(@input)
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

  class ListBillingViewSegments
    include ::Iterator(::AWS::Billing::ListBillingViewSegmentsResponse)

    @input : ::AWS::Billing::ListBillingViewSegmentsRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListBillingViewSegmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_billing_view_segments(@input)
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

  class ListBusinessSupportAccountCharges
    include ::Iterator(::AWS::Billing::ListBusinessSupportAccountChargesResponse)

    @input : ::AWS::Billing::ListBusinessSupportAccountChargesRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListBusinessSupportAccountChargesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_support_account_charges(@input)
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

  class ListBusinessSupportSubscriptionHistory
    include ::Iterator(::AWS::Billing::ListBusinessSupportSubscriptionHistoryResponse)

    @input : ::AWS::Billing::ListBusinessSupportSubscriptionHistoryRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListBusinessSupportSubscriptionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_business_support_subscription_history(@input)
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

  class ListContracts
    include ::Iterator(::AWS::Billing::ListContractsResponse)

    @input : ::AWS::Billing::ListContractsRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListContractsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contracts(@input)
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

  class ListContractualInvestmentAttestations
    include ::Iterator(::AWS::Billing::ListContractualInvestmentAttestationsResponse)

    @input : ::AWS::Billing::ListContractualInvestmentAttestationsRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListContractualInvestmentAttestationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contractual_investment_attestations(@input)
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

  class ListContractualInvestments
    include ::Iterator(::AWS::Billing::ListContractualInvestmentsResponse)

    @input : ::AWS::Billing::ListContractualInvestmentsRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListContractualInvestmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contractual_investments(@input)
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

  class ListContractualInvestmentSummaries
    include ::Iterator(::AWS::Billing::ListContractualInvestmentSummariesResponse)

    @input : ::AWS::Billing::ListContractualInvestmentSummariesRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListContractualInvestmentSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contractual_investment_summaries(@input)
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

  class ListEnterpriseSupportLinkedAccountCharges
    include ::Iterator(::AWS::Billing::ListEnterpriseSupportLinkedAccountChargesResponse)

    @input : ::AWS::Billing::ListEnterpriseSupportLinkedAccountChargesRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListEnterpriseSupportLinkedAccountChargesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_enterprise_support_linked_account_charges(@input)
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

  class ListSourceViewsForBillingView
    include ::Iterator(::AWS::Billing::ListSourceViewsForBillingViewResponse)

    @input : ::AWS::Billing::ListSourceViewsForBillingViewRequest

    def initialize(@client : ::AWS::Billing::Client, input : ::AWS::Billing::ListSourceViewsForBillingViewRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_views_for_billing_view(@input)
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

class AWS::Billing::GetCreditAllocationHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListBillingViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListBillingViewSegmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListBusinessSupportAccountChargesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListBusinessSupportSubscriptionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListContractsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListContractualInvestmentAttestationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListContractualInvestmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListContractualInvestmentSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListEnterpriseSupportLinkedAccountChargesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Billing::ListSourceViewsForBillingViewRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
