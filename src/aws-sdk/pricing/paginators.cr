module AWS::Pricing::Paginators
  class DescribeServices
    include ::Iterator(::AWS::Pricing::DescribeServicesResponse)

    @input : ::AWS::Pricing::DescribeServicesRequest

    def initialize(@client : ::AWS::Pricing::Client, input : ::AWS::Pricing::DescribeServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_services(@input)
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

  class GetAttributeValues
    include ::Iterator(::AWS::Pricing::GetAttributeValuesResponse)

    @input : ::AWS::Pricing::GetAttributeValuesRequest

    def initialize(@client : ::AWS::Pricing::Client, input : ::AWS::Pricing::GetAttributeValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_attribute_values(@input)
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

  class GetProducts
    include ::Iterator(::AWS::Pricing::GetProductsResponse)

    @input : ::AWS::Pricing::GetProductsRequest

    def initialize(@client : ::AWS::Pricing::Client, input : ::AWS::Pricing::GetProductsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_products(@input)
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

  class ListPriceLists
    include ::Iterator(::AWS::Pricing::ListPriceListsResponse)

    @input : ::AWS::Pricing::ListPriceListsRequest

    def initialize(@client : ::AWS::Pricing::Client, input : ::AWS::Pricing::ListPriceListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_price_lists(@input)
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

class AWS::Pricing::DescribeServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Pricing::GetAttributeValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Pricing::GetProductsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Pricing::ListPriceListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
