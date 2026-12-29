module AWS::MWAAServerless::Paginators
  class ListTaskInstances
    include ::Iterator(::AWS::MWAAServerless::ListTaskInstancesResponse)

    @input : ::AWS::MWAAServerless::ListTaskInstancesRequest

    def initialize(@client : ::AWS::MWAAServerless::Client, input : ::AWS::MWAAServerless::ListTaskInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_task_instances(@input)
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

  class ListWorkflows
    include ::Iterator(::AWS::MWAAServerless::ListWorkflowsResponse)

    @input : ::AWS::MWAAServerless::ListWorkflowsRequest

    def initialize(@client : ::AWS::MWAAServerless::Client, input : ::AWS::MWAAServerless::ListWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflows(@input)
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

  class ListWorkflowRuns
    include ::Iterator(::AWS::MWAAServerless::ListWorkflowRunsResponse)

    @input : ::AWS::MWAAServerless::ListWorkflowRunsRequest

    def initialize(@client : ::AWS::MWAAServerless::Client, input : ::AWS::MWAAServerless::ListWorkflowRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_runs(@input)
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

  class ListWorkflowVersions
    include ::Iterator(::AWS::MWAAServerless::ListWorkflowVersionsResponse)

    @input : ::AWS::MWAAServerless::ListWorkflowVersionsRequest

    def initialize(@client : ::AWS::MWAAServerless::Client, input : ::AWS::MWAAServerless::ListWorkflowVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_versions(@input)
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

class AWS::MWAAServerless::ListTaskInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MWAAServerless::ListWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MWAAServerless::ListWorkflowRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MWAAServerless::ListWorkflowVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
