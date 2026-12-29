module AWS::ApplicationInsights::Paginators
  class ListApplications
    include ::Iterator(::AWS::ApplicationInsights::ListApplicationsResponse)

    @input : ::AWS::ApplicationInsights::ListApplicationsRequest

    def initialize(@client : ::AWS::ApplicationInsights::Client, input : ::AWS::ApplicationInsights::ListApplicationsRequest)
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

  class ListComponents
    include ::Iterator(::AWS::ApplicationInsights::ListComponentsResponse)

    @input : ::AWS::ApplicationInsights::ListComponentsRequest

    def initialize(@client : ::AWS::ApplicationInsights::Client, input : ::AWS::ApplicationInsights::ListComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_components(@input)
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

  class ListConfigurationHistory
    include ::Iterator(::AWS::ApplicationInsights::ListConfigurationHistoryResponse)

    @input : ::AWS::ApplicationInsights::ListConfigurationHistoryRequest

    def initialize(@client : ::AWS::ApplicationInsights::Client, input : ::AWS::ApplicationInsights::ListConfigurationHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_history(@input)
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

  class ListLogPatterns
    include ::Iterator(::AWS::ApplicationInsights::ListLogPatternsResponse)

    @input : ::AWS::ApplicationInsights::ListLogPatternsRequest

    def initialize(@client : ::AWS::ApplicationInsights::Client, input : ::AWS::ApplicationInsights::ListLogPatternsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_log_patterns(@input)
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

  class ListLogPatternSets
    include ::Iterator(::AWS::ApplicationInsights::ListLogPatternSetsResponse)

    @input : ::AWS::ApplicationInsights::ListLogPatternSetsRequest

    def initialize(@client : ::AWS::ApplicationInsights::Client, input : ::AWS::ApplicationInsights::ListLogPatternSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_log_pattern_sets(@input)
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

  class ListProblems
    include ::Iterator(::AWS::ApplicationInsights::ListProblemsResponse)

    @input : ::AWS::ApplicationInsights::ListProblemsRequest

    def initialize(@client : ::AWS::ApplicationInsights::Client, input : ::AWS::ApplicationInsights::ListProblemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_problems(@input)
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

  class ListWorkloads
    include ::Iterator(::AWS::ApplicationInsights::ListWorkloadsResponse)

    @input : ::AWS::ApplicationInsights::ListWorkloadsRequest

    def initialize(@client : ::AWS::ApplicationInsights::Client, input : ::AWS::ApplicationInsights::ListWorkloadsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workloads(@input)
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

class AWS::ApplicationInsights::ListApplicationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationInsights::ListComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationInsights::ListConfigurationHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationInsights::ListLogPatternsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationInsights::ListLogPatternSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationInsights::ListProblemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationInsights::ListWorkloadsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
