module AWS::Repostspace::Paginators
  class ListChannels
    include ::Iterator(::AWS::Repostspace::ListChannelsResponse)

    @input : ::AWS::Repostspace::ListChannelsRequest

    def initialize(@client : ::AWS::Repostspace::Client, input : ::AWS::Repostspace::ListChannelsRequest)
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

  class ListSpaces
    include ::Iterator(::AWS::Repostspace::ListSpacesResponse)

    @input : ::AWS::Repostspace::ListSpacesRequest

    def initialize(@client : ::AWS::Repostspace::Client, input : ::AWS::Repostspace::ListSpacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_spaces(@input)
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

class AWS::Repostspace::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Repostspace::ListSpacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
