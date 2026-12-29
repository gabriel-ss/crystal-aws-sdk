module AWS::Braket::Paginators
  class SearchDevices
    include ::Iterator(::AWS::Braket::SearchDevicesResponse)

    @input : ::AWS::Braket::SearchDevicesRequest

    def initialize(@client : ::AWS::Braket::Client, input : ::AWS::Braket::SearchDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_devices(@input)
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

  class SearchJobs
    include ::Iterator(::AWS::Braket::SearchJobsResponse)

    @input : ::AWS::Braket::SearchJobsRequest

    def initialize(@client : ::AWS::Braket::Client, input : ::AWS::Braket::SearchJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_jobs(@input)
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

  class SearchQuantumTasks
    include ::Iterator(::AWS::Braket::SearchQuantumTasksResponse)

    @input : ::AWS::Braket::SearchQuantumTasksRequest

    def initialize(@client : ::AWS::Braket::Client, input : ::AWS::Braket::SearchQuantumTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_quantum_tasks(@input)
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

  class SearchSpendingLimits
    include ::Iterator(::AWS::Braket::SearchSpendingLimitsResponse)

    @input : ::AWS::Braket::SearchSpendingLimitsRequest

    def initialize(@client : ::AWS::Braket::Client, input : ::AWS::Braket::SearchSpendingLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_spending_limits(@input)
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

class AWS::Braket::SearchDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Braket::SearchJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Braket::SearchQuantumTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Braket::SearchSpendingLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
