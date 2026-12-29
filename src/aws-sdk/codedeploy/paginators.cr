module AWS::CodeDeploy::Paginators
  class ListApplicationRevisions
    include ::Iterator(::AWS::CodeDeploy::ListApplicationRevisionsResponse)

    @input : ::AWS::CodeDeploy::ListApplicationRevisionsRequest

    def initialize(@client : ::AWS::CodeDeploy::Client, input : ::AWS::CodeDeploy::ListApplicationRevisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_revisions(@input)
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

  class ListApplications
    include ::Iterator(::AWS::CodeDeploy::ListApplicationsResponse)

    @input : ::AWS::CodeDeploy::ListApplicationsRequest

    def initialize(@client : ::AWS::CodeDeploy::Client, input : ::AWS::CodeDeploy::ListApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applications(@input)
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

  class ListDeploymentConfigs
    include ::Iterator(::AWS::CodeDeploy::ListDeploymentConfigsResponse)

    @input : ::AWS::CodeDeploy::ListDeploymentConfigsRequest

    def initialize(@client : ::AWS::CodeDeploy::Client, input : ::AWS::CodeDeploy::ListDeploymentConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployment_configs(@input)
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

  class ListDeploymentGroups
    include ::Iterator(::AWS::CodeDeploy::ListDeploymentGroupsResponse)

    @input : ::AWS::CodeDeploy::ListDeploymentGroupsRequest

    def initialize(@client : ::AWS::CodeDeploy::Client, input : ::AWS::CodeDeploy::ListDeploymentGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployment_groups(@input)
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

  class ListDeploymentInstances
    include ::Iterator(::AWS::CodeDeploy::ListDeploymentInstancesResponse)

    @input : ::AWS::CodeDeploy::ListDeploymentInstancesRequest

    def initialize(@client : ::AWS::CodeDeploy::Client, input : ::AWS::CodeDeploy::ListDeploymentInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deployment_instances(@input)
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

  class ListDeployments
    include ::Iterator(::AWS::CodeDeploy::ListDeploymentsResponse)

    @input : ::AWS::CodeDeploy::ListDeploymentsRequest

    def initialize(@client : ::AWS::CodeDeploy::Client, input : ::AWS::CodeDeploy::ListDeploymentsRequest)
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
end

class AWS::CodeDeploy::ListApplicationRevisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeDeploy::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeDeploy::ListDeploymentConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeDeploy::ListDeploymentGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeDeploy::ListDeploymentInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeDeploy::ListDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
