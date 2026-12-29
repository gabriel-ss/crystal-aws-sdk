module AWS::SFN::Paginators
  class GetExecutionHistory
    include ::Iterator(::AWS::SFN::GetExecutionHistoryResponse)

    @input : ::AWS::SFN::GetExecutionHistoryRequest

    def initialize(@client : ::AWS::SFN::Client, input : ::AWS::SFN::GetExecutionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_execution_history(@input)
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

  class ListActivities
    include ::Iterator(::AWS::SFN::ListActivitiesResponse)

    @input : ::AWS::SFN::ListActivitiesRequest

    def initialize(@client : ::AWS::SFN::Client, input : ::AWS::SFN::ListActivitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_activities(@input)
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

  class ListExecutions
    include ::Iterator(::AWS::SFN::ListExecutionsResponse)

    @input : ::AWS::SFN::ListExecutionsRequest

    def initialize(@client : ::AWS::SFN::Client, input : ::AWS::SFN::ListExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_executions(@input)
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

  class ListMapRuns
    include ::Iterator(::AWS::SFN::ListMapRunsResponse)

    @input : ::AWS::SFN::ListMapRunsRequest

    def initialize(@client : ::AWS::SFN::Client, input : ::AWS::SFN::ListMapRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_map_runs(@input)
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

  class ListStateMachines
    include ::Iterator(::AWS::SFN::ListStateMachinesResponse)

    @input : ::AWS::SFN::ListStateMachinesRequest

    def initialize(@client : ::AWS::SFN::Client, input : ::AWS::SFN::ListStateMachinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_state_machines(@input)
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

class AWS::SFN::GetExecutionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SFN::ListActivitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SFN::ListExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SFN::ListMapRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SFN::ListStateMachinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
