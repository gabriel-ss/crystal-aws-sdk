module AWS::QApps::Paginators
  class ListLibraryItems
    include ::Iterator(::AWS::QApps::ListLibraryItemsResponse)

    @input : ::AWS::QApps::ListLibraryItemsRequest

    def initialize(@client : ::AWS::QApps::Client, input : ::AWS::QApps::ListLibraryItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_library_items(@input)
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

  class ListQApps
    include ::Iterator(::AWS::QApps::ListQAppsResponse)

    @input : ::AWS::QApps::ListQAppsRequest

    def initialize(@client : ::AWS::QApps::Client, input : ::AWS::QApps::ListQAppsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_q_apps(@input)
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

class AWS::QApps::ListLibraryItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QApps::ListQAppsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
