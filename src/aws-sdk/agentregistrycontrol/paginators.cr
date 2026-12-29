module AWS::AgentRegistryControl::Paginators
  class ListPublisherAssociations
    include ::Iterator(::AWS::AgentRegistryControl::ListPublisherAssociationsResponse)

    @input : ::AWS::AgentRegistryControl::ListPublisherAssociationsRequest

    def initialize(@client : ::AWS::AgentRegistryControl::Client, input : ::AWS::AgentRegistryControl::ListPublisherAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_publisher_associations(@input)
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

  class ListPublishers
    include ::Iterator(::AWS::AgentRegistryControl::ListPublishersResponse)

    @input : ::AWS::AgentRegistryControl::ListPublishersRequest

    def initialize(@client : ::AWS::AgentRegistryControl::Client, input : ::AWS::AgentRegistryControl::ListPublishersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_publishers(@input)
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

  class ListRegistryRecords
    include ::Iterator(::AWS::AgentRegistryControl::ListRegistryRecordsResponse)

    @input : ::AWS::AgentRegistryControl::ListRegistryRecordsRequest

    def initialize(@client : ::AWS::AgentRegistryControl::Client, input : ::AWS::AgentRegistryControl::ListRegistryRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registry_records(@input)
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

  class ListRegistries
    include ::Iterator(::AWS::AgentRegistryControl::ListRegistriesResponse)

    @input : ::AWS::AgentRegistryControl::ListRegistriesRequest

    def initialize(@client : ::AWS::AgentRegistryControl::Client, input : ::AWS::AgentRegistryControl::ListRegistriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_registries(@input)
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

class AWS::AgentRegistryControl::ListPublisherAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AgentRegistryControl::ListPublishersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AgentRegistryControl::ListRegistryRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AgentRegistryControl::ListRegistriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
