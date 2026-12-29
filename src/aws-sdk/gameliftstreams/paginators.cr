module AWS::GameLiftStreams::Paginators
  class ListStreamSessions
    include ::Iterator(::AWS::GameLiftStreams::ListStreamSessionsResponse)

    @input : ::AWS::GameLiftStreams::ListStreamSessionsRequest

    def initialize(@client : ::AWS::GameLiftStreams::Client, input : ::AWS::GameLiftStreams::ListStreamSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stream_sessions(@input)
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

  class ListStreamSessionsByAccount
    include ::Iterator(::AWS::GameLiftStreams::ListStreamSessionsByAccountResponse)

    @input : ::AWS::GameLiftStreams::ListStreamSessionsByAccountRequest

    def initialize(@client : ::AWS::GameLiftStreams::Client, input : ::AWS::GameLiftStreams::ListStreamSessionsByAccountRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stream_sessions_by_account(@input)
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

  class ListStreamUrls
    include ::Iterator(::AWS::GameLiftStreams::ListStreamUrlsResponse)

    @input : ::AWS::GameLiftStreams::ListStreamUrlsRequest

    def initialize(@client : ::AWS::GameLiftStreams::Client, input : ::AWS::GameLiftStreams::ListStreamUrlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stream_urls(@input)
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

  class ListApplications
    include ::Iterator(::AWS::GameLiftStreams::ListApplicationsResponse)

    @input : ::AWS::GameLiftStreams::ListApplicationsRequest

    def initialize(@client : ::AWS::GameLiftStreams::Client, input : ::AWS::GameLiftStreams::ListApplicationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_applications(@input)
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

  class ListStreamGroups
    include ::Iterator(::AWS::GameLiftStreams::ListStreamGroupsResponse)

    @input : ::AWS::GameLiftStreams::ListStreamGroupsRequest

    def initialize(@client : ::AWS::GameLiftStreams::Client, input : ::AWS::GameLiftStreams::ListStreamGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_stream_groups(@input)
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

class AWS::GameLiftStreams::ListStreamSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLiftStreams::ListStreamSessionsByAccountRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLiftStreams::ListStreamUrlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLiftStreams::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GameLiftStreams::ListStreamGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
