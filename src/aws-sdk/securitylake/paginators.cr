module AWS::SecurityLake::Paginators
  class ListDataLakeExceptions
    include ::Iterator(::AWS::SecurityLake::ListDataLakeExceptionsResponse)

    @input : ::AWS::SecurityLake::ListDataLakeExceptionsRequest

    def initialize(@client : ::AWS::SecurityLake::Client, input : ::AWS::SecurityLake::ListDataLakeExceptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_lake_exceptions(@input)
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

  class GetDataLakeSources
    include ::Iterator(::AWS::SecurityLake::GetDataLakeSourcesResponse)

    @input : ::AWS::SecurityLake::GetDataLakeSourcesRequest

    def initialize(@client : ::AWS::SecurityLake::Client, input : ::AWS::SecurityLake::GetDataLakeSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_data_lake_sources(@input)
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

  class ListLogSources
    include ::Iterator(::AWS::SecurityLake::ListLogSourcesResponse)

    @input : ::AWS::SecurityLake::ListLogSourcesRequest

    def initialize(@client : ::AWS::SecurityLake::Client, input : ::AWS::SecurityLake::ListLogSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_log_sources(@input)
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

  class ListSubscribers
    include ::Iterator(::AWS::SecurityLake::ListSubscribersResponse)

    @input : ::AWS::SecurityLake::ListSubscribersRequest

    def initialize(@client : ::AWS::SecurityLake::Client, input : ::AWS::SecurityLake::ListSubscribersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscribers(@input)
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

class AWS::SecurityLake::ListDataLakeExceptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityLake::GetDataLakeSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityLake::ListLogSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityLake::ListSubscribersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
