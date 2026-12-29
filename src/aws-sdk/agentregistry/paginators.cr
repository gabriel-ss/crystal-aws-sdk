module AWS::AgentRegistry::Paginators
  class ListDiscoverableRegistryRecords
    include ::Iterator(::AWS::AgentRegistry::ListDiscoverableRegistryRecordsResponse)

    @input : ::AWS::AgentRegistry::ListDiscoverableRegistryRecordsRequest

    def initialize(@client : ::AWS::AgentRegistry::Client, input : ::AWS::AgentRegistry::ListDiscoverableRegistryRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_discoverable_registry_records(@input)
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

  class SearchDiscoverableRegistryRecords
    include ::Iterator(::AWS::AgentRegistry::SearchDiscoverableRegistryRecordsResponse)

    @input : ::AWS::AgentRegistry::SearchDiscoverableRegistryRecordsRequest

    def initialize(@client : ::AWS::AgentRegistry::Client, input : ::AWS::AgentRegistry::SearchDiscoverableRegistryRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_discoverable_registry_records(@input)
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

class AWS::AgentRegistry::ListDiscoverableRegistryRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AgentRegistry::SearchDiscoverableRegistryRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
