module AWS::SWF::Paginators
  class GetWorkflowExecutionHistory
    include ::Iterator(::AWS::SWF::History)

    @input : ::AWS::SWF::GetWorkflowExecutionHistoryRequest

    def initialize(@client : ::AWS::SWF::Client, input : ::AWS::SWF::GetWorkflowExecutionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.get_workflow_execution_history(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class ListActivityTypes
    include ::Iterator(::AWS::SWF::ActivityTypeInfos)

    @input : ::AWS::SWF::ListActivityTypesRequest

    def initialize(@client : ::AWS::SWF::Client, input : ::AWS::SWF::ListActivityTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.list_activity_types(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class ListClosedWorkflowExecutions
    include ::Iterator(::AWS::SWF::WorkflowExecutionInfos)

    @input : ::AWS::SWF::ListClosedWorkflowExecutionsRequest

    def initialize(@client : ::AWS::SWF::Client, input : ::AWS::SWF::ListClosedWorkflowExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.list_closed_workflow_executions(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class ListDomains
    include ::Iterator(::AWS::SWF::DomainInfos)

    @input : ::AWS::SWF::ListDomainsRequest

    def initialize(@client : ::AWS::SWF::Client, input : ::AWS::SWF::ListDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.list_domains(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class ListOpenWorkflowExecutions
    include ::Iterator(::AWS::SWF::WorkflowExecutionInfos)

    @input : ::AWS::SWF::ListOpenWorkflowExecutionsRequest

    def initialize(@client : ::AWS::SWF::Client, input : ::AWS::SWF::ListOpenWorkflowExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.list_open_workflow_executions(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class ListWorkflowTypes
    include ::Iterator(::AWS::SWF::WorkflowTypeInfos)

    @input : ::AWS::SWF::ListWorkflowTypesRequest

    def initialize(@client : ::AWS::SWF::Client, input : ::AWS::SWF::ListWorkflowTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.list_workflow_types(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end

  class PollForDecisionTask
    include ::Iterator(::AWS::SWF::DecisionTask)

    @input : ::AWS::SWF::PollForDecisionTaskRequest

    def initialize(@client : ::AWS::SWF::Client, input : ::AWS::SWF::PollForDecisionTaskRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_page_token
      output = @client.poll_for_decision_task(@input)
      next_token = output.next_page_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_page_token = next_token
      end
      output
    end
  end
end

class AWS::SWF::GetWorkflowExecutionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::SWF::ListActivityTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::SWF::ListClosedWorkflowExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::SWF::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::SWF::ListOpenWorkflowExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::SWF::ListWorkflowTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end

class AWS::SWF::PollForDecisionTaskRequest
  # Paginator-only setter for the `inputToken` field.
  def next_page_token=(value : ::String?)
    @next_page_token = value
  end
end
