module AWS::OpenSearchMemory::Paginators
  class ListSpaces
    include ::Iterator(::AWS::OpenSearchMemory::ListSpacesResponse)

    @input : ::AWS::OpenSearchMemory::ListSpacesRequest

    def initialize(@client : ::AWS::OpenSearchMemory::Client, input : ::AWS::OpenSearchMemory::ListSpacesRequest)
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

  class ListEvents
    include ::Iterator(::AWS::OpenSearchMemory::ListEventsResponse)

    @input : ::AWS::OpenSearchMemory::ListEventsRequest

    def initialize(@client : ::AWS::OpenSearchMemory::Client, input : ::AWS::OpenSearchMemory::ListEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_events(@input)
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

  class ListMemories
    include ::Iterator(::AWS::OpenSearchMemory::ListMemoriesResponse)

    @input : ::AWS::OpenSearchMemory::ListMemoriesRequest

    def initialize(@client : ::AWS::OpenSearchMemory::Client, input : ::AWS::OpenSearchMemory::ListMemoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_memories(@input)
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

  class SearchEvents
    include ::Iterator(::AWS::OpenSearchMemory::SearchEventsResponse)

    @input : ::AWS::OpenSearchMemory::SearchEventsRequest

    def initialize(@client : ::AWS::OpenSearchMemory::Client, input : ::AWS::OpenSearchMemory::SearchEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_events(@input)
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

  class SearchMemories
    include ::Iterator(::AWS::OpenSearchMemory::SearchMemoriesResponse)

    @input : ::AWS::OpenSearchMemory::SearchMemoriesRequest

    def initialize(@client : ::AWS::OpenSearchMemory::Client, input : ::AWS::OpenSearchMemory::SearchMemoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_memories(@input)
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

class AWS::OpenSearchMemory::ListSpacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchMemory::ListEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchMemory::ListMemoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchMemory::SearchEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchMemory::SearchMemoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
