module AWS::APIPortal::Paginators
  class ListApiInventoryItems
    include ::Iterator(::AWS::APIPortal::ListApiInventoryItemsResponse)

    @input : ::AWS::APIPortal::ListApiInventoryItemsRequest

    def initialize(@client : ::AWS::APIPortal::Client, input : ::AWS::APIPortal::ListApiInventoryItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_api_inventory_items(@input)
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

  class ListDiscoveryStatuses
    include ::Iterator(::AWS::APIPortal::ListDiscoveryStatusesResponse)

    @input : ::AWS::APIPortal::ListDiscoveryStatusesRequest

    def initialize(@client : ::AWS::APIPortal::Client, input : ::AWS::APIPortal::ListDiscoveryStatusesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_discovery_statuses(@input)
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

  class ListManagedApis
    include ::Iterator(::AWS::APIPortal::ListManagedApisResponse)

    @input : ::AWS::APIPortal::ListManagedApisRequest

    def initialize(@client : ::AWS::APIPortal::Client, input : ::AWS::APIPortal::ListManagedApisRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_apis(@input)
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

  class ListManagedApiEvents
    include ::Iterator(::AWS::APIPortal::ListManagedApiEventsResponse)

    @input : ::AWS::APIPortal::ListManagedApiEventsRequest

    def initialize(@client : ::AWS::APIPortal::Client, input : ::AWS::APIPortal::ListManagedApiEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_api_events(@input)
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

  class ListPortals
    include ::Iterator(::AWS::APIPortal::ListPortalsResponse)

    @input : ::AWS::APIPortal::ListPortalsRequest

    def initialize(@client : ::AWS::APIPortal::Client, input : ::AWS::APIPortal::ListPortalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_portals(@input)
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

  class ListProducts
    include ::Iterator(::AWS::APIPortal::ListProductsResponse)

    @input : ::AWS::APIPortal::ListProductsRequest

    def initialize(@client : ::AWS::APIPortal::Client, input : ::AWS::APIPortal::ListProductsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_products(@input)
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

  class ListProductApiPages
    include ::Iterator(::AWS::APIPortal::ListProductApiPagesResponse)

    @input : ::AWS::APIPortal::ListProductApiPagesRequest

    def initialize(@client : ::AWS::APIPortal::Client, input : ::AWS::APIPortal::ListProductApiPagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_product_api_pages(@input)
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

  class ListProductPages
    include ::Iterator(::AWS::APIPortal::ListProductPagesResponse)

    @input : ::AWS::APIPortal::ListProductPagesRequest

    def initialize(@client : ::AWS::APIPortal::Client, input : ::AWS::APIPortal::ListProductPagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_product_pages(@input)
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

class AWS::APIPortal::ListApiInventoryItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::APIPortal::ListDiscoveryStatusesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::APIPortal::ListManagedApisRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::APIPortal::ListManagedApiEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::APIPortal::ListPortalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::APIPortal::ListProductsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::APIPortal::ListProductApiPagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::APIPortal::ListProductPagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
