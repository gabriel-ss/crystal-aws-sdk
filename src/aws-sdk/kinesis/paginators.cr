module AWS::Kinesis::Paginators
  class ListChannels
    include ::Iterator(::AWS::Kinesis::ListChannelsResponse)

    @input : ::AWS::Kinesis::ListChannelsRequest

    def initialize(@client : ::AWS::Kinesis::Client, input : ::AWS::Kinesis::ListChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels(@input)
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
    include ::Iterator(::AWS::Kinesis::ListQueuesResponse)

    @input : ::AWS::Kinesis::ListQueuesRequest

    def initialize(@client : ::AWS::Kinesis::Client, input : ::AWS::Kinesis::ListQueuesRequest)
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

  class ListStreamConsumers
    include ::Iterator(::AWS::Kinesis::ListStreamConsumersResponse)

    @input : ::AWS::Kinesis::ListStreamConsumersRequest

    def initialize(@client : ::AWS::Kinesis::Client, input : ::AWS::Kinesis::ListStreamConsumersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stream_consumers(@input)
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

  class ListStreams
    include ::Iterator(::AWS::Kinesis::ListStreamsResponse)

    @input : ::AWS::Kinesis::ListStreamsRequest

    def initialize(@client : ::AWS::Kinesis::Client, input : ::AWS::Kinesis::ListStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_streams(@input)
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

class AWS::Kinesis::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kinesis::ListQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kinesis::ListStreamConsumersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kinesis::ListStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
