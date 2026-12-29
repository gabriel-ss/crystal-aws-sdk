module AWS::AppRunner::Paginators
  class DescribeCustomDomains
    include ::Iterator(::AWS::AppRunner::DescribeCustomDomainsResponse)

    @input : ::AWS::AppRunner::DescribeCustomDomainsRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::DescribeCustomDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_custom_domains(@input)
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

  class ListAutoScalingConfigurations
    include ::Iterator(::AWS::AppRunner::ListAutoScalingConfigurationsResponse)

    @input : ::AWS::AppRunner::ListAutoScalingConfigurationsRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::ListAutoScalingConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_auto_scaling_configurations(@input)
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

  class ListConnections
    include ::Iterator(::AWS::AppRunner::ListConnectionsResponse)

    @input : ::AWS::AppRunner::ListConnectionsRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::ListConnectionsRequest)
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

  class ListObservabilityConfigurations
    include ::Iterator(::AWS::AppRunner::ListObservabilityConfigurationsResponse)

    @input : ::AWS::AppRunner::ListObservabilityConfigurationsRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::ListObservabilityConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_observability_configurations(@input)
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
    include ::Iterator(::AWS::AppRunner::ListOperationsResponse)

    @input : ::AWS::AppRunner::ListOperationsRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::ListOperationsRequest)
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
    include ::Iterator(::AWS::AppRunner::ListServicesResponse)

    @input : ::AWS::AppRunner::ListServicesRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::ListServicesRequest)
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

  class ListServicesForAutoScalingConfiguration
    include ::Iterator(::AWS::AppRunner::ListServicesForAutoScalingConfigurationResponse)

    @input : ::AWS::AppRunner::ListServicesForAutoScalingConfigurationRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::ListServicesForAutoScalingConfigurationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services_for_auto_scaling_configuration(@input)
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

  class ListVpcConnectors
    include ::Iterator(::AWS::AppRunner::ListVpcConnectorsResponse)

    @input : ::AWS::AppRunner::ListVpcConnectorsRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::ListVpcConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vpc_connectors(@input)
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

  class ListVpcIngressConnections
    include ::Iterator(::AWS::AppRunner::ListVpcIngressConnectionsResponse)

    @input : ::AWS::AppRunner::ListVpcIngressConnectionsRequest

    def initialize(@client : ::AWS::AppRunner::Client, input : ::AWS::AppRunner::ListVpcIngressConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vpc_ingress_connections(@input)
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

class AWS::AppRunner::DescribeCustomDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppRunner::ListAutoScalingConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppRunner::ListConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppRunner::ListObservabilityConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppRunner::ListOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppRunner::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppRunner::ListServicesForAutoScalingConfigurationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppRunner::ListVpcConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppRunner::ListVpcIngressConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
