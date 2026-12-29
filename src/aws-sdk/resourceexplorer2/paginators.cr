module AWS::ResourceExplorer2::Paginators
  class GetResourceExplorerSetup
    include ::Iterator(::AWS::ResourceExplorer2::GetResourceExplorerSetupResponse)

    @input : ::AWS::ResourceExplorer2::GetResourceExplorerSetupRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::GetResourceExplorerSetupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_explorer_setup(@input)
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

  class ListIndexesForMembers
    include ::Iterator(::AWS::ResourceExplorer2::ListIndexesForMembersResponse)

    @input : ::AWS::ResourceExplorer2::ListIndexesForMembersRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListIndexesForMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_indexes_for_members(@input)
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

  class ListManagedViews
    include ::Iterator(::AWS::ResourceExplorer2::ListManagedViewsResponse)

    @input : ::AWS::ResourceExplorer2::ListManagedViewsRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListManagedViewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_views(@input)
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

  class ListResources
    include ::Iterator(::AWS::ResourceExplorer2::ListResourcesResponse)

    @input : ::AWS::ResourceExplorer2::ListResourcesRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resources(@input)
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

  class ListServiceIndexes
    include ::Iterator(::AWS::ResourceExplorer2::ListServiceIndexesResponse)

    @input : ::AWS::ResourceExplorer2::ListServiceIndexesRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListServiceIndexesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_indexes(@input)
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

  class ListServiceViews
    include ::Iterator(::AWS::ResourceExplorer2::ListServiceViewsResponse)

    @input : ::AWS::ResourceExplorer2::ListServiceViewsRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListServiceViewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_views(@input)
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

  class ListStreamingAccessForServices
    include ::Iterator(::AWS::ResourceExplorer2::ListStreamingAccessForServicesResponse)

    @input : ::AWS::ResourceExplorer2::ListStreamingAccessForServicesRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListStreamingAccessForServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_streaming_access_for_services(@input)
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

  class ListSupportedResourceTypes
    include ::Iterator(::AWS::ResourceExplorer2::ListSupportedResourceTypesResponse)

    @input : ::AWS::ResourceExplorer2::ListSupportedResourceTypesRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListSupportedResourceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_supported_resource_types(@input)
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

  class Search
    include ::Iterator(::AWS::ResourceExplorer2::SearchResponse)

    @input : ::AWS::ResourceExplorer2::SearchRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::SearchRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search(@input)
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

  class ListIndexes
    include ::Iterator(::AWS::ResourceExplorer2::ListIndexesResponse)

    @input : ::AWS::ResourceExplorer2::ListIndexesRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListIndexesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_indexes(@input)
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

  class ListViews
    include ::Iterator(::AWS::ResourceExplorer2::ListViewsResponse)

    @input : ::AWS::ResourceExplorer2::ListViewsRequest

    def initialize(@client : ::AWS::ResourceExplorer2::Client, input : ::AWS::ResourceExplorer2::ListViewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_views(@input)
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

class AWS::ResourceExplorer2::GetResourceExplorerSetupRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListIndexesForMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListManagedViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListServiceIndexesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListServiceViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListStreamingAccessForServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListSupportedResourceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::SearchRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListIndexesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ResourceExplorer2::ListViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
