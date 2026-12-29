module AWS::Ivschat::Paginators
  class ListLoggingConfigurations
    include ::Iterator(::AWS::Ivschat::ListLoggingConfigurationsResponse)

    @input : ::AWS::Ivschat::ListLoggingConfigurationsRequest

    def initialize(@client : ::AWS::Ivschat::Client, input : ::AWS::Ivschat::ListLoggingConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_logging_configurations(@input)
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

  class ListRooms
    include ::Iterator(::AWS::Ivschat::ListRoomsResponse)

    @input : ::AWS::Ivschat::ListRoomsRequest

    def initialize(@client : ::AWS::Ivschat::Client, input : ::AWS::Ivschat::ListRoomsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rooms(@input)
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

class AWS::Ivschat::ListLoggingConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Ivschat::ListRoomsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
