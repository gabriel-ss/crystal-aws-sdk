module AWS::MigrationHubStrategy::Paginators
  class GetServerDetails
    include ::Iterator(::AWS::MigrationHubStrategy::GetServerDetailsResponse)

    @input : ::AWS::MigrationHubStrategy::GetServerDetailsRequest

    def initialize(@client : ::AWS::MigrationHubStrategy::Client, input : ::AWS::MigrationHubStrategy::GetServerDetailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_server_details(@input)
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

  class ListAnalyzableServers
    include ::Iterator(::AWS::MigrationHubStrategy::ListAnalyzableServersResponse)

    @input : ::AWS::MigrationHubStrategy::ListAnalyzableServersRequest

    def initialize(@client : ::AWS::MigrationHubStrategy::Client, input : ::AWS::MigrationHubStrategy::ListAnalyzableServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analyzable_servers(@input)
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

  class ListApplicationComponents
    include ::Iterator(::AWS::MigrationHubStrategy::ListApplicationComponentsResponse)

    @input : ::AWS::MigrationHubStrategy::ListApplicationComponentsRequest

    def initialize(@client : ::AWS::MigrationHubStrategy::Client, input : ::AWS::MigrationHubStrategy::ListApplicationComponentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_application_components(@input)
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

  class ListCollectors
    include ::Iterator(::AWS::MigrationHubStrategy::ListCollectorsResponse)

    @input : ::AWS::MigrationHubStrategy::ListCollectorsRequest

    def initialize(@client : ::AWS::MigrationHubStrategy::Client, input : ::AWS::MigrationHubStrategy::ListCollectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collectors(@input)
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

  class ListImportFileTask
    include ::Iterator(::AWS::MigrationHubStrategy::ListImportFileTaskResponse)

    @input : ::AWS::MigrationHubStrategy::ListImportFileTaskRequest

    def initialize(@client : ::AWS::MigrationHubStrategy::Client, input : ::AWS::MigrationHubStrategy::ListImportFileTaskRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_import_file_task(@input)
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

  class ListServers
    include ::Iterator(::AWS::MigrationHubStrategy::ListServersResponse)

    @input : ::AWS::MigrationHubStrategy::ListServersRequest

    def initialize(@client : ::AWS::MigrationHubStrategy::Client, input : ::AWS::MigrationHubStrategy::ListServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_servers(@input)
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

class AWS::MigrationHubStrategy::GetServerDetailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubStrategy::ListAnalyzableServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubStrategy::ListApplicationComponentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubStrategy::ListCollectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubStrategy::ListImportFileTaskRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubStrategy::ListServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
