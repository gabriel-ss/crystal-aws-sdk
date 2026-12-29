module AWS::NovaAct::Paginators
  class ListActs
    include ::Iterator(::AWS::NovaAct::ListActsResponse)

    @input : ::AWS::NovaAct::ListActsRequest

    def initialize(@client : ::AWS::NovaAct::Client, input : ::AWS::NovaAct::ListActsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_acts(@input)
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

  class ListSessions
    include ::Iterator(::AWS::NovaAct::ListSessionsResponse)

    @input : ::AWS::NovaAct::ListSessionsRequest

    def initialize(@client : ::AWS::NovaAct::Client, input : ::AWS::NovaAct::ListSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions(@input)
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

  class ListWorkflowDefinitions
    include ::Iterator(::AWS::NovaAct::ListWorkflowDefinitionsResponse)

    @input : ::AWS::NovaAct::ListWorkflowDefinitionsRequest

    def initialize(@client : ::AWS::NovaAct::Client, input : ::AWS::NovaAct::ListWorkflowDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_definitions(@input)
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
    include ::Iterator(::AWS::NovaAct::ListWorkflowRunsResponse)

    @input : ::AWS::NovaAct::ListWorkflowRunsRequest

    def initialize(@client : ::AWS::NovaAct::Client, input : ::AWS::NovaAct::ListWorkflowRunsRequest)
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
end

class AWS::NovaAct::ListActsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NovaAct::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NovaAct::ListWorkflowDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NovaAct::ListWorkflowRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
