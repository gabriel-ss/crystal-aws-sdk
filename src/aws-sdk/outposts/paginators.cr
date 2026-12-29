module AWS::Outposts::Paginators
  class GetOutpostBillingInformation
    include ::Iterator(::AWS::Outposts::GetOutpostBillingInformationResponse)

    @input : ::AWS::Outposts::GetOutpostBillingInformationRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::GetOutpostBillingInformationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_outpost_billing_information(@input)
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

  class GetOutpostInstanceTypes
    include ::Iterator(::AWS::Outposts::GetOutpostInstanceTypesResponse)

    @input : ::AWS::Outposts::GetOutpostInstanceTypesRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::GetOutpostInstanceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_outpost_instance_types(@input)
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

  class GetOutpostSupportedInstanceTypes
    include ::Iterator(::AWS::Outposts::GetOutpostSupportedInstanceTypesResponse)

    @input : ::AWS::Outposts::GetOutpostSupportedInstanceTypesRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::GetOutpostSupportedInstanceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_outpost_supported_instance_types(@input)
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

  class ListAssetInstances
    include ::Iterator(::AWS::Outposts::ListAssetInstancesResponse)

    @input : ::AWS::Outposts::ListAssetInstancesRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListAssetInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_instances(@input)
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

  class ListAssets
    include ::Iterator(::AWS::Outposts::ListAssetsResponse)

    @input : ::AWS::Outposts::ListAssetsRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assets(@input)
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

  class ListBlockingInstancesForCapacityTask
    include ::Iterator(::AWS::Outposts::ListBlockingInstancesForCapacityTaskResponse)

    @input : ::AWS::Outposts::ListBlockingInstancesForCapacityTaskRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListBlockingInstancesForCapacityTaskRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_blocking_instances_for_capacity_task(@input)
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

  class ListCapacityTasks
    include ::Iterator(::AWS::Outposts::ListCapacityTasksResponse)

    @input : ::AWS::Outposts::ListCapacityTasksRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListCapacityTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_capacity_tasks(@input)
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

  class ListCatalogItems
    include ::Iterator(::AWS::Outposts::ListCatalogItemsResponse)

    @input : ::AWS::Outposts::ListCatalogItemsRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListCatalogItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_catalog_items(@input)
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

  class ListOrderableInstanceTypes
    include ::Iterator(::AWS::Outposts::ListOrderableInstanceTypesResponse)

    @input : ::AWS::Outposts::ListOrderableInstanceTypesRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListOrderableInstanceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_orderable_instance_types(@input)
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

  class ListOrders
    include ::Iterator(::AWS::Outposts::ListOrdersResponse)

    @input : ::AWS::Outposts::ListOrdersRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListOrdersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_orders(@input)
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

  class ListOutposts
    include ::Iterator(::AWS::Outposts::ListOutpostsResponse)

    @input : ::AWS::Outposts::ListOutpostsRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListOutpostsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_outposts(@input)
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

  class ListQuotes
    include ::Iterator(::AWS::Outposts::ListQuotesResponse)

    @input : ::AWS::Outposts::ListQuotesRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListQuotesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_quotes(@input)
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

  class ListSites
    include ::Iterator(::AWS::Outposts::ListSitesResponse)

    @input : ::AWS::Outposts::ListSitesRequest

    def initialize(@client : ::AWS::Outposts::Client, input : ::AWS::Outposts::ListSitesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sites(@input)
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

class AWS::Outposts::GetOutpostBillingInformationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::GetOutpostInstanceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::GetOutpostSupportedInstanceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListAssetInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListBlockingInstancesForCapacityTaskRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListCapacityTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListCatalogItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListOrderableInstanceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListOrdersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListOutpostsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListQuotesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Outposts::ListSitesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
