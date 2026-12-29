module AWS::MarketplaceDiscovery::Paginators
  class GetOfferTerms
    include ::Iterator(::AWS::MarketplaceDiscovery::GetOfferTermsResponse)

    @input : ::AWS::MarketplaceDiscovery::GetOfferTermsRequest

    def initialize(@client : ::AWS::MarketplaceDiscovery::Client, input : ::AWS::MarketplaceDiscovery::GetOfferTermsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_offer_terms(@input)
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

  class GetPrincipalOfferTerms
    include ::Iterator(::AWS::MarketplaceDiscovery::GetPrincipalOfferTermsResponse)

    @input : ::AWS::MarketplaceDiscovery::GetPrincipalOfferTermsRequest

    def initialize(@client : ::AWS::MarketplaceDiscovery::Client, input : ::AWS::MarketplaceDiscovery::GetPrincipalOfferTermsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_principal_offer_terms(@input)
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

  class ListFulfillmentOptions
    include ::Iterator(::AWS::MarketplaceDiscovery::ListFulfillmentOptionsResponse)

    @input : ::AWS::MarketplaceDiscovery::ListFulfillmentOptionsRequest

    def initialize(@client : ::AWS::MarketplaceDiscovery::Client, input : ::AWS::MarketplaceDiscovery::ListFulfillmentOptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fulfillment_options(@input)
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

  class ListListingAttributes
    include ::Iterator(::AWS::MarketplaceDiscovery::ListListingAttributesResponse)

    @input : ::AWS::MarketplaceDiscovery::ListListingAttributesRequest

    def initialize(@client : ::AWS::MarketplaceDiscovery::Client, input : ::AWS::MarketplaceDiscovery::ListListingAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_listing_attributes(@input)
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

  class ListPurchaseOptions
    include ::Iterator(::AWS::MarketplaceDiscovery::ListPurchaseOptionsResponse)

    @input : ::AWS::MarketplaceDiscovery::ListPurchaseOptionsRequest

    def initialize(@client : ::AWS::MarketplaceDiscovery::Client, input : ::AWS::MarketplaceDiscovery::ListPurchaseOptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_purchase_options(@input)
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

  class SearchFacets
    include ::Iterator(::AWS::MarketplaceDiscovery::SearchFacetsResponse)

    @input : ::AWS::MarketplaceDiscovery::SearchFacetsRequest

    def initialize(@client : ::AWS::MarketplaceDiscovery::Client, input : ::AWS::MarketplaceDiscovery::SearchFacetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_facets(@input)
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

  class SearchListings
    include ::Iterator(::AWS::MarketplaceDiscovery::SearchListingsResponse)

    @input : ::AWS::MarketplaceDiscovery::SearchListingsRequest

    def initialize(@client : ::AWS::MarketplaceDiscovery::Client, input : ::AWS::MarketplaceDiscovery::SearchListingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_listings(@input)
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

class AWS::MarketplaceDiscovery::GetOfferTermsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceDiscovery::GetPrincipalOfferTermsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceDiscovery::ListFulfillmentOptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceDiscovery::ListListingAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceDiscovery::ListPurchaseOptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceDiscovery::SearchFacetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MarketplaceDiscovery::SearchListingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
