module AWS::BackupSearch::Paginators
  class ListSearchJobBackups
    include ::Iterator(::AWS::BackupSearch::ListSearchJobBackupsResponse)

    @input : ::AWS::BackupSearch::ListSearchJobBackupsRequest

    def initialize(@client : ::AWS::BackupSearch::Client, input : ::AWS::BackupSearch::ListSearchJobBackupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_search_job_backups(@input)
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

  class ListSearchJobResults
    include ::Iterator(::AWS::BackupSearch::ListSearchJobResultsResponse)

    @input : ::AWS::BackupSearch::ListSearchJobResultsRequest

    def initialize(@client : ::AWS::BackupSearch::Client, input : ::AWS::BackupSearch::ListSearchJobResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_search_job_results(@input)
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

  class ListSearchJobs
    include ::Iterator(::AWS::BackupSearch::ListSearchJobsResponse)

    @input : ::AWS::BackupSearch::ListSearchJobsRequest

    def initialize(@client : ::AWS::BackupSearch::Client, input : ::AWS::BackupSearch::ListSearchJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_search_jobs(@input)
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

  class ListSearchResultExportJobs
    include ::Iterator(::AWS::BackupSearch::ListSearchResultExportJobsResponse)

    @input : ::AWS::BackupSearch::ListSearchResultExportJobsRequest

    def initialize(@client : ::AWS::BackupSearch::Client, input : ::AWS::BackupSearch::ListSearchResultExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_search_result_export_jobs(@input)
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

class AWS::BackupSearch::ListSearchJobBackupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupSearch::ListSearchJobResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupSearch::ListSearchJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BackupSearch::ListSearchResultExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
