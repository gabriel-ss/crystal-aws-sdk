module AWS::CodeConnections::Paginators
  class ListConnections
    include ::Iterator(::AWS::CodeConnections::ListConnectionsResponse)

    @input : ::AWS::CodeConnections::ListConnectionsRequest

    def initialize(@client : ::AWS::CodeConnections::Client, input : ::AWS::CodeConnections::ListConnectionsRequest)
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
    include ::Iterator(::AWS::CodeConnections::ListHostsResponse)

    @input : ::AWS::CodeConnections::ListHostsRequest

    def initialize(@client : ::AWS::CodeConnections::Client, input : ::AWS::CodeConnections::ListHostsRequest)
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
    include ::Iterator(::AWS::CodeConnections::ListRepositoryLinksResponse)

    @input : ::AWS::CodeConnections::ListRepositoryLinksRequest

    def initialize(@client : ::AWS::CodeConnections::Client, input : ::AWS::CodeConnections::ListRepositoryLinksRequest)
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
    include ::Iterator(::AWS::CodeConnections::ListSyncConfigurationsResponse)

    @input : ::AWS::CodeConnections::ListSyncConfigurationsRequest

    def initialize(@client : ::AWS::CodeConnections::Client, input : ::AWS::CodeConnections::ListSyncConfigurationsRequest)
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

class AWS::CodeConnections::ListConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeConnections::ListHostsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeConnections::ListRepositoryLinksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeConnections::ListSyncConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
