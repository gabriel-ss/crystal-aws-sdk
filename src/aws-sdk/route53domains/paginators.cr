module AWS::Route53Domains::Paginators
  class ListDomains
    include ::Iterator(::AWS::Route53Domains::ListDomainsResponse)

    @input : ::AWS::Route53Domains::ListDomainsRequest

    def initialize(@client : ::AWS::Route53Domains::Client, input : ::AWS::Route53Domains::ListDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_domains(@input)
      next_token = output.next_page_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListOperations
    include ::Iterator(::AWS::Route53Domains::ListOperationsResponse)

    @input : ::AWS::Route53Domains::ListOperationsRequest

    def initialize(@client : ::AWS::Route53Domains::Client, input : ::AWS::Route53Domains::ListOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_operations(@input)
      next_token = output.next_page_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListPrices
    include ::Iterator(::AWS::Route53Domains::ListPricesResponse)

    @input : ::AWS::Route53Domains::ListPricesRequest

    def initialize(@client : ::AWS::Route53Domains::Client, input : ::AWS::Route53Domains::ListPricesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_prices(@input)
      next_token = output.next_page_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ViewBilling
    include ::Iterator(::AWS::Route53Domains::ViewBillingResponse)

    @input : ::AWS::Route53Domains::ViewBillingRequest

    def initialize(@client : ::AWS::Route53Domains::Client, input : ::AWS::Route53Domains::ViewBillingRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.view_billing(@input)
      next_token = output.next_page_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::Route53Domains::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Route53Domains::ListOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Route53Domains::ListPricesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Route53Domains::ViewBillingRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
