module AWS::CodeCatalyst::Paginators
  class ListAccessTokens
    include ::Iterator(::AWS::CodeCatalyst::ListAccessTokensResponse)

    @input : ::AWS::CodeCatalyst::ListAccessTokensRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListAccessTokensRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_tokens(@input)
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

  class ListSpaces
    include ::Iterator(::AWS::CodeCatalyst::ListSpacesResponse)

    @input : ::AWS::CodeCatalyst::ListSpacesRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListSpacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_spaces(@input)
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

  class ListDevEnvironments
    include ::Iterator(::AWS::CodeCatalyst::ListDevEnvironmentsResponse)

    @input : ::AWS::CodeCatalyst::ListDevEnvironmentsRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListDevEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dev_environments(@input)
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

  class ListEventLogs
    include ::Iterator(::AWS::CodeCatalyst::ListEventLogsResponse)

    @input : ::AWS::CodeCatalyst::ListEventLogsRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListEventLogsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_logs(@input)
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

  class ListProjects
    include ::Iterator(::AWS::CodeCatalyst::ListProjectsResponse)

    @input : ::AWS::CodeCatalyst::ListProjectsRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_projects(@input)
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

  class ListDevEnvironmentSessions
    include ::Iterator(::AWS::CodeCatalyst::ListDevEnvironmentSessionsResponse)

    @input : ::AWS::CodeCatalyst::ListDevEnvironmentSessionsRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListDevEnvironmentSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dev_environment_sessions(@input)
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

  class ListSourceRepositories
    include ::Iterator(::AWS::CodeCatalyst::ListSourceRepositoriesResponse)

    @input : ::AWS::CodeCatalyst::ListSourceRepositoriesRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListSourceRepositoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_repositories(@input)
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

  class ListSourceRepositoryBranches
    include ::Iterator(::AWS::CodeCatalyst::ListSourceRepositoryBranchesResponse)

    @input : ::AWS::CodeCatalyst::ListSourceRepositoryBranchesRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListSourceRepositoryBranchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_source_repository_branches(@input)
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

  class ListWorkflows
    include ::Iterator(::AWS::CodeCatalyst::ListWorkflowsResponse)

    @input : ::AWS::CodeCatalyst::ListWorkflowsRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflows(@input)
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

  class ListWorkflowRuns
    include ::Iterator(::AWS::CodeCatalyst::ListWorkflowRunsResponse)

    @input : ::AWS::CodeCatalyst::ListWorkflowRunsRequest

    def initialize(@client : ::AWS::CodeCatalyst::Client, input : ::AWS::CodeCatalyst::ListWorkflowRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_runs(@input)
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

class AWS::CodeCatalyst::ListAccessTokensRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListSpacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListDevEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListEventLogsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListDevEnvironmentSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListSourceRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListSourceRepositoryBranchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeCatalyst::ListWorkflowRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
