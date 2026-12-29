module AWS::LaunchWizard::Paginators
  class ListDeployments
    include ::Iterator(::AWS::LaunchWizard::ListDeploymentsResponse)

    @input : ::AWS::LaunchWizard::ListDeploymentsRequest

    def initialize(@client : ::AWS::LaunchWizard::Client, input : ::AWS::LaunchWizard::ListDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployments(@input)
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

  class ListDeploymentEvents
    include ::Iterator(::AWS::LaunchWizard::ListDeploymentEventsResponse)

    @input : ::AWS::LaunchWizard::ListDeploymentEventsRequest

    def initialize(@client : ::AWS::LaunchWizard::Client, input : ::AWS::LaunchWizard::ListDeploymentEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployment_events(@input)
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

  class ListWorkloads
    include ::Iterator(::AWS::LaunchWizard::ListWorkloadsResponse)

    @input : ::AWS::LaunchWizard::ListWorkloadsRequest

    def initialize(@client : ::AWS::LaunchWizard::Client, input : ::AWS::LaunchWizard::ListWorkloadsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workloads(@input)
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

  class ListWorkloadDeploymentPatterns
    include ::Iterator(::AWS::LaunchWizard::ListWorkloadDeploymentPatternsResponse)

    @input : ::AWS::LaunchWizard::ListWorkloadDeploymentPatternsRequest

    def initialize(@client : ::AWS::LaunchWizard::Client, input : ::AWS::LaunchWizard::ListWorkloadDeploymentPatternsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workload_deployment_patterns(@input)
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

  class ListDeploymentPatternVersions
    include ::Iterator(::AWS::LaunchWizard::ListDeploymentPatternVersionsResponse)

    @input : ::AWS::LaunchWizard::ListDeploymentPatternVersionsRequest

    def initialize(@client : ::AWS::LaunchWizard::Client, input : ::AWS::LaunchWizard::ListDeploymentPatternVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployment_pattern_versions(@input)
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

class AWS::LaunchWizard::ListDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LaunchWizard::ListDeploymentEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LaunchWizard::ListWorkloadsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LaunchWizard::ListWorkloadDeploymentPatternsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LaunchWizard::ListDeploymentPatternVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
