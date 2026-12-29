module AWS::ServiceDiscovery::Paginators
  class GetInstancesHealthStatus
    include ::Iterator(::AWS::ServiceDiscovery::GetInstancesHealthStatusResponse)

    @input : ::AWS::ServiceDiscovery::GetInstancesHealthStatusRequest

    def initialize(@client : ::AWS::ServiceDiscovery::Client, input : ::AWS::ServiceDiscovery::GetInstancesHealthStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_instances_health_status(@input)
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
    include ::Iterator(::AWS::ServiceDiscovery::ListInstancesResponse)

    @input : ::AWS::ServiceDiscovery::ListInstancesRequest

    def initialize(@client : ::AWS::ServiceDiscovery::Client, input : ::AWS::ServiceDiscovery::ListInstancesRequest)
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

  class ListNamespaces
    include ::Iterator(::AWS::ServiceDiscovery::ListNamespacesResponse)

    @input : ::AWS::ServiceDiscovery::ListNamespacesRequest

    def initialize(@client : ::AWS::ServiceDiscovery::Client, input : ::AWS::ServiceDiscovery::ListNamespacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_namespaces(@input)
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

  class ListOperations
    include ::Iterator(::AWS::ServiceDiscovery::ListOperationsResponse)

    @input : ::AWS::ServiceDiscovery::ListOperationsRequest

    def initialize(@client : ::AWS::ServiceDiscovery::Client, input : ::AWS::ServiceDiscovery::ListOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_operations(@input)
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

  class ListServices
    include ::Iterator(::AWS::ServiceDiscovery::ListServicesResponse)

    @input : ::AWS::ServiceDiscovery::ListServicesRequest

    def initialize(@client : ::AWS::ServiceDiscovery::Client, input : ::AWS::ServiceDiscovery::ListServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services(@input)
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

class AWS::ServiceDiscovery::GetInstancesHealthStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceDiscovery::ListInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceDiscovery::ListNamespacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceDiscovery::ListOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceDiscovery::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
