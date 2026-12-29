module AWS::CodeGuruProfiler::Paginators
  class GetFindingsReportAccountSummary
    include ::Iterator(::AWS::CodeGuruProfiler::GetFindingsReportAccountSummaryResponse)

    @input : ::AWS::CodeGuruProfiler::GetFindingsReportAccountSummaryRequest

    def initialize(@client : ::AWS::CodeGuruProfiler::Client, input : ::AWS::CodeGuruProfiler::GetFindingsReportAccountSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_findings_report_account_summary(@input)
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

  class ListProfilingGroups
    include ::Iterator(::AWS::CodeGuruProfiler::ListProfilingGroupsResponse)

    @input : ::AWS::CodeGuruProfiler::ListProfilingGroupsRequest

    def initialize(@client : ::AWS::CodeGuruProfiler::Client, input : ::AWS::CodeGuruProfiler::ListProfilingGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profiling_groups(@input)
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

  class ListFindingsReports
    include ::Iterator(::AWS::CodeGuruProfiler::ListFindingsReportsResponse)

    @input : ::AWS::CodeGuruProfiler::ListFindingsReportsRequest

    def initialize(@client : ::AWS::CodeGuruProfiler::Client, input : ::AWS::CodeGuruProfiler::ListFindingsReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_findings_reports(@input)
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

  class ListProfileTimes
    include ::Iterator(::AWS::CodeGuruProfiler::ListProfileTimesResponse)

    @input : ::AWS::CodeGuruProfiler::ListProfileTimesRequest

    def initialize(@client : ::AWS::CodeGuruProfiler::Client, input : ::AWS::CodeGuruProfiler::ListProfileTimesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profile_times(@input)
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

class AWS::CodeGuruProfiler::GetFindingsReportAccountSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeGuruProfiler::ListProfilingGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeGuruProfiler::ListFindingsReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeGuruProfiler::ListProfileTimesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
