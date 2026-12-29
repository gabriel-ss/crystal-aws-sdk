module AWS::DataSync::Paginators
  class ListAgents
    include ::Iterator(::AWS::DataSync::ListAgentsResponse)

    @input : ::AWS::DataSync::ListAgentsRequest

    def initialize(@client : ::AWS::DataSync::Client, input : ::AWS::DataSync::ListAgentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agents(@input)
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

  class ListLocations
    include ::Iterator(::AWS::DataSync::ListLocationsResponse)

    @input : ::AWS::DataSync::ListLocationsRequest

    def initialize(@client : ::AWS::DataSync::Client, input : ::AWS::DataSync::ListLocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_locations(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::DataSync::ListTagsForResourceResponse)

    @input : ::AWS::DataSync::ListTagsForResourceRequest

    def initialize(@client : ::AWS::DataSync::Client, input : ::AWS::DataSync::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class ListTaskExecutions
    include ::Iterator(::AWS::DataSync::ListTaskExecutionsResponse)

    @input : ::AWS::DataSync::ListTaskExecutionsRequest

    def initialize(@client : ::AWS::DataSync::Client, input : ::AWS::DataSync::ListTaskExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_task_executions(@input)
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

  class ListTasks
    include ::Iterator(::AWS::DataSync::ListTasksResponse)

    @input : ::AWS::DataSync::ListTasksRequest

    def initialize(@client : ::AWS::DataSync::Client, input : ::AWS::DataSync::ListTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tasks(@input)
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

class AWS::DataSync::ListAgentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataSync::ListLocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataSync::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataSync::ListTaskExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataSync::ListTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
