module AWS::CodeGuruSecurity::Paginators
  class GetFindings
    include ::Iterator(::AWS::CodeGuruSecurity::GetFindingsResponse)

    @input : ::AWS::CodeGuruSecurity::GetFindingsRequest

    def initialize(@client : ::AWS::CodeGuruSecurity::Client, input : ::AWS::CodeGuruSecurity::GetFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_findings(@input)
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

  class ListFindingsMetrics
    include ::Iterator(::AWS::CodeGuruSecurity::ListFindingsMetricsResponse)

    @input : ::AWS::CodeGuruSecurity::ListFindingsMetricsRequest

    def initialize(@client : ::AWS::CodeGuruSecurity::Client, input : ::AWS::CodeGuruSecurity::ListFindingsMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_findings_metrics(@input)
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

  class ListScans
    include ::Iterator(::AWS::CodeGuruSecurity::ListScansResponse)

    @input : ::AWS::CodeGuruSecurity::ListScansRequest

    def initialize(@client : ::AWS::CodeGuruSecurity::Client, input : ::AWS::CodeGuruSecurity::ListScansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scans(@input)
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

class AWS::CodeGuruSecurity::GetFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeGuruSecurity::ListFindingsMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeGuruSecurity::ListScansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
