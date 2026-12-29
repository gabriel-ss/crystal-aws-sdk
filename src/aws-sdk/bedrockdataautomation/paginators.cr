module AWS::BedrockDataAutomation::Paginators
  class ListDataAutomationLibraryEntities
    include ::Iterator(::AWS::BedrockDataAutomation::ListDataAutomationLibraryEntitiesResponse)

    @input : ::AWS::BedrockDataAutomation::ListDataAutomationLibraryEntitiesRequest

    def initialize(@client : ::AWS::BedrockDataAutomation::Client, input : ::AWS::BedrockDataAutomation::ListDataAutomationLibraryEntitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_automation_library_entities(@input)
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

  class ListBlueprints
    include ::Iterator(::AWS::BedrockDataAutomation::ListBlueprintsResponse)

    @input : ::AWS::BedrockDataAutomation::ListBlueprintsRequest

    def initialize(@client : ::AWS::BedrockDataAutomation::Client, input : ::AWS::BedrockDataAutomation::ListBlueprintsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_blueprints(@input)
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

  class ListDataAutomationLibraryIngestionJobs
    include ::Iterator(::AWS::BedrockDataAutomation::ListDataAutomationLibraryIngestionJobsResponse)

    @input : ::AWS::BedrockDataAutomation::ListDataAutomationLibraryIngestionJobsRequest

    def initialize(@client : ::AWS::BedrockDataAutomation::Client, input : ::AWS::BedrockDataAutomation::ListDataAutomationLibraryIngestionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_automation_library_ingestion_jobs(@input)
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

  class ListDataAutomationLibraries
    include ::Iterator(::AWS::BedrockDataAutomation::ListDataAutomationLibrariesResponse)

    @input : ::AWS::BedrockDataAutomation::ListDataAutomationLibrariesRequest

    def initialize(@client : ::AWS::BedrockDataAutomation::Client, input : ::AWS::BedrockDataAutomation::ListDataAutomationLibrariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_automation_libraries(@input)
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

  class ListDataAutomationProjects
    include ::Iterator(::AWS::BedrockDataAutomation::ListDataAutomationProjectsResponse)

    @input : ::AWS::BedrockDataAutomation::ListDataAutomationProjectsRequest

    def initialize(@client : ::AWS::BedrockDataAutomation::Client, input : ::AWS::BedrockDataAutomation::ListDataAutomationProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_automation_projects(@input)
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

class AWS::BedrockDataAutomation::ListDataAutomationLibraryEntitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockDataAutomation::ListBlueprintsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockDataAutomation::ListDataAutomationLibraryIngestionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockDataAutomation::ListDataAutomationLibrariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockDataAutomation::ListDataAutomationProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
