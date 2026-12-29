module AWS::BedrockAgentRuntime::Paginators
  class ListFlowExecutionEvents
    include ::Iterator(::AWS::BedrockAgentRuntime::ListFlowExecutionEventsResponse)

    @input : ::AWS::BedrockAgentRuntime::ListFlowExecutionEventsRequest

    def initialize(@client : ::AWS::BedrockAgentRuntime::Client, input : ::AWS::BedrockAgentRuntime::ListFlowExecutionEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_execution_events(@input)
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

  class ListFlowExecutions
    include ::Iterator(::AWS::BedrockAgentRuntime::ListFlowExecutionsResponse)

    @input : ::AWS::BedrockAgentRuntime::ListFlowExecutionsRequest

    def initialize(@client : ::AWS::BedrockAgentRuntime::Client, input : ::AWS::BedrockAgentRuntime::ListFlowExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_executions(@input)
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

  class GetAgentMemory
    include ::Iterator(::AWS::BedrockAgentRuntime::GetAgentMemoryResponse)

    @input : ::AWS::BedrockAgentRuntime::GetAgentMemoryRequest

    def initialize(@client : ::AWS::BedrockAgentRuntime::Client, input : ::AWS::BedrockAgentRuntime::GetAgentMemoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_agent_memory(@input)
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

  class Rerank
    include ::Iterator(::AWS::BedrockAgentRuntime::RerankResponse)

    @input : ::AWS::BedrockAgentRuntime::RerankRequest

    def initialize(@client : ::AWS::BedrockAgentRuntime::Client, input : ::AWS::BedrockAgentRuntime::RerankRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.rerank(@input)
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

  class Retrieve
    include ::Iterator(::AWS::BedrockAgentRuntime::RetrieveResponse)

    @input : ::AWS::BedrockAgentRuntime::RetrieveRequest

    def initialize(@client : ::AWS::BedrockAgentRuntime::Client, input : ::AWS::BedrockAgentRuntime::RetrieveRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.retrieve(@input)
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
    include ::Iterator(::AWS::BedrockAgentRuntime::ListSessionsResponse)

    @input : ::AWS::BedrockAgentRuntime::ListSessionsRequest

    def initialize(@client : ::AWS::BedrockAgentRuntime::Client, input : ::AWS::BedrockAgentRuntime::ListSessionsRequest)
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

  class ListInvocations
    include ::Iterator(::AWS::BedrockAgentRuntime::ListInvocationsResponse)

    @input : ::AWS::BedrockAgentRuntime::ListInvocationsRequest

    def initialize(@client : ::AWS::BedrockAgentRuntime::Client, input : ::AWS::BedrockAgentRuntime::ListInvocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_invocations(@input)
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

  class ListInvocationSteps
    include ::Iterator(::AWS::BedrockAgentRuntime::ListInvocationStepsResponse)

    @input : ::AWS::BedrockAgentRuntime::ListInvocationStepsRequest

    def initialize(@client : ::AWS::BedrockAgentRuntime::Client, input : ::AWS::BedrockAgentRuntime::ListInvocationStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_invocation_steps(@input)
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

class AWS::BedrockAgentRuntime::ListFlowExecutionEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentRuntime::ListFlowExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentRuntime::GetAgentMemoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentRuntime::RerankRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentRuntime::RetrieveRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentRuntime::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentRuntime::ListInvocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentRuntime::ListInvocationStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
