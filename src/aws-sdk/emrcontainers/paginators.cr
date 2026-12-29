module AWS::EMRContainers::Paginators
  class ListJobRuns
    include ::Iterator(::AWS::EMRContainers::ListJobRunsResponse)

    @input : ::AWS::EMRContainers::ListJobRunsRequest

    def initialize(@client : ::AWS::EMRContainers::Client, input : ::AWS::EMRContainers::ListJobRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_runs(@input)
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

  class ListJobTemplates
    include ::Iterator(::AWS::EMRContainers::ListJobTemplatesResponse)

    @input : ::AWS::EMRContainers::ListJobTemplatesRequest

    def initialize(@client : ::AWS::EMRContainers::Client, input : ::AWS::EMRContainers::ListJobTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_templates(@input)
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

  class ListManagedEndpoints
    include ::Iterator(::AWS::EMRContainers::ListManagedEndpointsResponse)

    @input : ::AWS::EMRContainers::ListManagedEndpointsRequest

    def initialize(@client : ::AWS::EMRContainers::Client, input : ::AWS::EMRContainers::ListManagedEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_endpoints(@input)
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

  class ListSecurityConfigurations
    include ::Iterator(::AWS::EMRContainers::ListSecurityConfigurationsResponse)

    @input : ::AWS::EMRContainers::ListSecurityConfigurationsRequest

    def initialize(@client : ::AWS::EMRContainers::Client, input : ::AWS::EMRContainers::ListSecurityConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_configurations(@input)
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

  class ListVirtualClusters
    include ::Iterator(::AWS::EMRContainers::ListVirtualClustersResponse)

    @input : ::AWS::EMRContainers::ListVirtualClustersRequest

    def initialize(@client : ::AWS::EMRContainers::Client, input : ::AWS::EMRContainers::ListVirtualClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_virtual_clusters(@input)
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

class AWS::EMRContainers::ListJobRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMRContainers::ListJobTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMRContainers::ListManagedEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMRContainers::ListSecurityConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMRContainers::ListVirtualClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
