module AWS::EMRServerless::Paginators
  class ListApplications
    include ::Iterator(::AWS::EMRServerless::ListApplicationsResponse)

    @input : ::AWS::EMRServerless::ListApplicationsRequest

    def initialize(@client : ::AWS::EMRServerless::Client, input : ::AWS::EMRServerless::ListApplicationsRequest)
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

  class ListJobRuns
    include ::Iterator(::AWS::EMRServerless::ListJobRunsResponse)

    @input : ::AWS::EMRServerless::ListJobRunsRequest

    def initialize(@client : ::AWS::EMRServerless::Client, input : ::AWS::EMRServerless::ListJobRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_runs(@input)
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

  class ListJobRunAttempts
    include ::Iterator(::AWS::EMRServerless::ListJobRunAttemptsResponse)

    @input : ::AWS::EMRServerless::ListJobRunAttemptsRequest

    def initialize(@client : ::AWS::EMRServerless::Client, input : ::AWS::EMRServerless::ListJobRunAttemptsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_run_attempts(@input)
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
    include ::Iterator(::AWS::EMRServerless::ListSessionsResponse)

    @input : ::AWS::EMRServerless::ListSessionsRequest

    def initialize(@client : ::AWS::EMRServerless::Client, input : ::AWS::EMRServerless::ListSessionsRequest)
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
end

class AWS::EMRServerless::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMRServerless::ListJobRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMRServerless::ListJobRunAttemptsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EMRServerless::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
