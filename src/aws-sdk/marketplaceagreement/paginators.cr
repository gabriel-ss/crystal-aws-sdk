module AWS::MarketplaceAgreement::Paginators
  class GetAgreementEntitlements
    include ::Iterator(::AWS::MarketplaceAgreement::GetAgreementEntitlementsResponse)

    @input : ::AWS::MarketplaceAgreement::GetAgreementEntitlementsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::GetAgreementEntitlementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_agreement_entitlements(@input)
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

  class GetAgreementRequestApprovalPlans
    include ::Iterator(::AWS::MarketplaceAgreement::GetAgreementRequestApprovalPlansResponse)

    @input : ::AWS::MarketplaceAgreement::GetAgreementRequestApprovalPlansRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::GetAgreementRequestApprovalPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_agreement_request_approval_plans(@input)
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

  class GetAgreementRequestTerms
    include ::Iterator(::AWS::MarketplaceAgreement::GetAgreementRequestTermsResponse)

    @input : ::AWS::MarketplaceAgreement::GetAgreementRequestTermsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::GetAgreementRequestTermsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_agreement_request_terms(@input)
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

  class GetAgreementTerms
    include ::Iterator(::AWS::MarketplaceAgreement::GetAgreementTermsResponse)

    @input : ::AWS::MarketplaceAgreement::GetAgreementTermsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::GetAgreementTermsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_agreement_terms(@input)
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

  class ListAgreementApprovals
    include ::Iterator(::AWS::MarketplaceAgreement::ListAgreementApprovalsResponse)

    @input : ::AWS::MarketplaceAgreement::ListAgreementApprovalsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::ListAgreementApprovalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agreement_approvals(@input)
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

  class ListAgreementCancellationRequests
    include ::Iterator(::AWS::MarketplaceAgreement::ListAgreementCancellationRequestsResponse)

    @input : ::AWS::MarketplaceAgreement::ListAgreementCancellationRequestsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::ListAgreementCancellationRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agreement_cancellation_requests(@input)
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

  class ListAgreementCharges
    include ::Iterator(::AWS::MarketplaceAgreement::ListAgreementChargesResponse)

    @input : ::AWS::MarketplaceAgreement::ListAgreementChargesRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::ListAgreementChargesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agreement_charges(@input)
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

  class ListAgreementInvoiceLineItems
    include ::Iterator(::AWS::MarketplaceAgreement::ListAgreementInvoiceLineItemsResponse)

    @input : ::AWS::MarketplaceAgreement::ListAgreementInvoiceLineItemsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::ListAgreementInvoiceLineItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agreement_invoice_line_items(@input)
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

  class ListAgreementPaymentRequests
    include ::Iterator(::AWS::MarketplaceAgreement::ListAgreementPaymentRequestsResponse)

    @input : ::AWS::MarketplaceAgreement::ListAgreementPaymentRequestsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::ListAgreementPaymentRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agreement_payment_requests(@input)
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

  class ListAgreementRequests
    include ::Iterator(::AWS::MarketplaceAgreement::ListAgreementRequestsResponse)

    @input : ::AWS::MarketplaceAgreement::ListAgreementRequestsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::ListAgreementRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agreement_requests(@input)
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

  class ListBillingAdjustmentRequests
    include ::Iterator(::AWS::MarketplaceAgreement::ListBillingAdjustmentRequestsResponse)

    @input : ::AWS::MarketplaceAgreement::ListBillingAdjustmentRequestsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::ListBillingAdjustmentRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_billing_adjustment_requests(@input)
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

  class SearchAgreements
    include ::Iterator(::AWS::MarketplaceAgreement::SearchAgreementsResponse)

    @input : ::AWS::MarketplaceAgreement::SearchAgreementsRequest

    def initialize(@client : ::AWS::MarketplaceAgreement::Client, input : ::AWS::MarketplaceAgreement::SearchAgreementsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_agreements(@input)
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

class AWS::MarketplaceAgreement::GetAgreementEntitlementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::GetAgreementRequestApprovalPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::GetAgreementRequestTermsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::GetAgreementTermsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::ListAgreementApprovalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::ListAgreementCancellationRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::ListAgreementChargesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::ListAgreementInvoiceLineItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::ListAgreementPaymentRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::ListAgreementRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::ListBillingAdjustmentRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceAgreement::SearchAgreementsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
