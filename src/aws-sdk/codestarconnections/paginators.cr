module AWS::CodeStarconnections::Paginators
  class ListConnections
    include ::Iterator(::AWS::CodeStarconnections::ListConnectionsResponse)

    @input : ::AWS::CodeStarconnections::ListConnectionsRequest

    def initialize(@client : ::AWS::CodeStarconnections::Client, input : ::AWS::CodeStarconnections::ListConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connections(@input)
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

  class ListHosts
    include ::Iterator(::AWS::CodeStarconnections::ListHostsResponse)

    @input : ::AWS::CodeStarconnections::ListHostsRequest

    def initialize(@client : ::AWS::CodeStarconnections::Client, input : ::AWS::CodeStarconnections::ListHostsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hosts(@input)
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

  class ListRepositoryLinks
    include ::Iterator(::AWS::CodeStarconnections::ListRepositoryLinksResponse)

    @input : ::AWS::CodeStarconnections::ListRepositoryLinksRequest

    def initialize(@client : ::AWS::CodeStarconnections::Client, input : ::AWS::CodeStarconnections::ListRepositoryLinksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_repository_links(@input)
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

  class ListSyncConfigurations
    include ::Iterator(::AWS::CodeStarconnections::ListSyncConfigurationsResponse)

    @input : ::AWS::CodeStarconnections::ListSyncConfigurationsRequest

    def initialize(@client : ::AWS::CodeStarconnections::Client, input : ::AWS::CodeStarconnections::ListSyncConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sync_configurations(@input)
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

class AWS::CodeStarconnections::ListConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeStarconnections::ListHostsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeStarconnections::ListRepositoryLinksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeStarconnections::ListSyncConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
