module AWS::SupplyChain::Paginators
  class ListDataIntegrationEvents
    include ::Iterator(::AWS::SupplyChain::ListDataIntegrationEventsResponse)

    @input : ::AWS::SupplyChain::ListDataIntegrationEventsRequest

    def initialize(@client : ::AWS::SupplyChain::Client, input : ::AWS::SupplyChain::ListDataIntegrationEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_integration_events(@input)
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

  class ListDataIntegrationFlowExecutions
    include ::Iterator(::AWS::SupplyChain::ListDataIntegrationFlowExecutionsResponse)

    @input : ::AWS::SupplyChain::ListDataIntegrationFlowExecutionsRequest

    def initialize(@client : ::AWS::SupplyChain::Client, input : ::AWS::SupplyChain::ListDataIntegrationFlowExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_integration_flow_executions(@input)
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

  class ListDataIntegrationFlows
    include ::Iterator(::AWS::SupplyChain::ListDataIntegrationFlowsResponse)

    @input : ::AWS::SupplyChain::ListDataIntegrationFlowsRequest

    def initialize(@client : ::AWS::SupplyChain::Client, input : ::AWS::SupplyChain::ListDataIntegrationFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_integration_flows(@input)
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

  class ListDataLakeDatasets
    include ::Iterator(::AWS::SupplyChain::ListDataLakeDatasetsResponse)

    @input : ::AWS::SupplyChain::ListDataLakeDatasetsRequest

    def initialize(@client : ::AWS::SupplyChain::Client, input : ::AWS::SupplyChain::ListDataLakeDatasetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_lake_datasets(@input)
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

  class ListDataLakeNamespaces
    include ::Iterator(::AWS::SupplyChain::ListDataLakeNamespacesResponse)

    @input : ::AWS::SupplyChain::ListDataLakeNamespacesRequest

    def initialize(@client : ::AWS::SupplyChain::Client, input : ::AWS::SupplyChain::ListDataLakeNamespacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_lake_namespaces(@input)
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

  class ListInstances
    include ::Iterator(::AWS::SupplyChain::ListInstancesResponse)

    @input : ::AWS::SupplyChain::ListInstancesRequest

    def initialize(@client : ::AWS::SupplyChain::Client, input : ::AWS::SupplyChain::ListInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_instances(@input)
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

class AWS::SupplyChain::ListDataIntegrationEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SupplyChain::ListDataIntegrationFlowExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SupplyChain::ListDataIntegrationFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SupplyChain::ListDataLakeDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SupplyChain::ListDataLakeNamespacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SupplyChain::ListInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
