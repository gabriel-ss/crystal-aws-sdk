module AWS::PartnerCentralRevenueMeasurement::Paginators
  class ListMarketplaceRevenueShares
    include ::Iterator(::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueSharesResponse)

    @input : ::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueSharesRequest

    def initialize(@client : ::AWS::PartnerCentralRevenueMeasurement::Client, input : ::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_marketplace_revenue_shares(@input)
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

  class ListMarketplaceRevenueShareAllocations
    include ::Iterator(::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueShareAllocationsResponse)

    @input : ::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueShareAllocationsRequest

    def initialize(@client : ::AWS::PartnerCentralRevenueMeasurement::Client, input : ::AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueShareAllocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_marketplace_revenue_share_allocations(@input)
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

  class ListRevenueAttributions
    include ::Iterator(::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionsResponse)

    @input : ::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionsRequest

    def initialize(@client : ::AWS::PartnerCentralRevenueMeasurement::Client, input : ::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_revenue_attributions(@input)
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

  class ListRevenueAttributionAllocations
    include ::Iterator(::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionAllocationsResponse)

    @input : ::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionAllocationsRequest

    def initialize(@client : ::AWS::PartnerCentralRevenueMeasurement::Client, input : ::AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionAllocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_revenue_attribution_allocations(@input)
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

class AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralRevenueMeasurement::ListMarketplaceRevenueShareAllocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralRevenueMeasurement::ListRevenueAttributionAllocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
