module AWS::SQS::Paginators
  class ListDeadLetterSourceQueues
    include ::Iterator(::AWS::SQS::ListDeadLetterSourceQueuesResponse)

    @input : ::AWS::SQS::ListDeadLetterSourceQueuesRequest

    def initialize(@client : ::AWS::SQS::Client, input : ::AWS::SQS::ListDeadLetterSourceQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dead_letter_source_queues(@input)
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

  class ListQueues
    include ::Iterator(::AWS::SQS::ListQueuesResponse)

    @input : ::AWS::SQS::ListQueuesRequest

    def initialize(@client : ::AWS::SQS::Client, input : ::AWS::SQS::ListQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queues(@input)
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

class AWS::SQS::ListDeadLetterSourceQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SQS::ListQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
