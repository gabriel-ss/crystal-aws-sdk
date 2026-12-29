module AWS::DevOpsAgent::Paginators
  class ListAssetFiles
    include ::Iterator(::AWS::DevOpsAgent::ListAssetFilesResponse)

    @input : ::AWS::DevOpsAgent::ListAssetFilesRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListAssetFilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_files(@input)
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

  class ListAssets
    include ::Iterator(::AWS::DevOpsAgent::ListAssetsResponse)

    @input : ::AWS::DevOpsAgent::ListAssetsRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assets(@input)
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

  class ListAssetTypes
    include ::Iterator(::AWS::DevOpsAgent::ListAssetTypesResponse)

    @input : ::AWS::DevOpsAgent::ListAssetTypesRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListAssetTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_types(@input)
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

  class ListAssetVersions
    include ::Iterator(::AWS::DevOpsAgent::ListAssetVersionsResponse)

    @input : ::AWS::DevOpsAgent::ListAssetVersionsRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListAssetVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_versions(@input)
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

  class ListBacklogTasks
    include ::Iterator(::AWS::DevOpsAgent::ListBacklogTasksResponse)

    @input : ::AWS::DevOpsAgent::ListBacklogTasksRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListBacklogTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_backlog_tasks(@input)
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

  class ListExecutions
    include ::Iterator(::AWS::DevOpsAgent::ListExecutionsResponse)

    @input : ::AWS::DevOpsAgent::ListExecutionsRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_executions(@input)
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

  class ListGoals
    include ::Iterator(::AWS::DevOpsAgent::ListGoalsResponse)

    @input : ::AWS::DevOpsAgent::ListGoalsRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListGoalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_goals(@input)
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

  class ListJournalRecords
    include ::Iterator(::AWS::DevOpsAgent::ListJournalRecordsResponse)

    @input : ::AWS::DevOpsAgent::ListJournalRecordsRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListJournalRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_journal_records(@input)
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

  class ListTriggers
    include ::Iterator(::AWS::DevOpsAgent::ListTriggersResponse)

    @input : ::AWS::DevOpsAgent::ListTriggersRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListTriggersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_triggers(@input)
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

  class ListAgentSpaces
    include ::Iterator(::AWS::DevOpsAgent::ListAgentSpacesResponse)

    @input : ::AWS::DevOpsAgent::ListAgentSpacesRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListAgentSpacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_spaces(@input)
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

  class ListAssociations
    include ::Iterator(::AWS::DevOpsAgent::ListAssociationsResponse)

    @input : ::AWS::DevOpsAgent::ListAssociationsRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associations(@input)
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

  class ListServices
    include ::Iterator(::AWS::DevOpsAgent::ListServicesResponse)

    @input : ::AWS::DevOpsAgent::ListServicesRequest

    def initialize(@client : ::AWS::DevOpsAgent::Client, input : ::AWS::DevOpsAgent::ListServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services(@input)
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

class AWS::DevOpsAgent::ListAssetFilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListAssetTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListAssetVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListBacklogTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListGoalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListJournalRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListTriggersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListAgentSpacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DevOpsAgent::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
