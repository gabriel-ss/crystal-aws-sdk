module AWS::CodeBuild::Paginators
  class DescribeCodeCoverages
    include ::Iterator(::AWS::CodeBuild::DescribeCodeCoveragesResponse)

    @input : ::AWS::CodeBuild::DescribeCodeCoveragesRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::DescribeCodeCoveragesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_code_coverages(@input)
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

  class DescribeTestCases
    include ::Iterator(::AWS::CodeBuild::DescribeTestCasesResponse)

    @input : ::AWS::CodeBuild::DescribeTestCasesRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::DescribeTestCasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_test_cases(@input)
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

  class ListBuildBatches
    include ::Iterator(::AWS::CodeBuild::ListBuildBatchesResponse)

    @input : ::AWS::CodeBuild::ListBuildBatchesRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListBuildBatchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_build_batches(@input)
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

  class ListBuildBatchesForProject
    include ::Iterator(::AWS::CodeBuild::ListBuildBatchesForProjectResponse)

    @input : ::AWS::CodeBuild::ListBuildBatchesForProjectRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListBuildBatchesForProjectRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_build_batches_for_project(@input)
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

  class ListBuilds
    include ::Iterator(::AWS::CodeBuild::ListBuildsResponse)

    @input : ::AWS::CodeBuild::ListBuildsRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListBuildsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_builds(@input)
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

  class ListBuildsForProject
    include ::Iterator(::AWS::CodeBuild::ListBuildsForProjectResponse)

    @input : ::AWS::CodeBuild::ListBuildsForProjectRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListBuildsForProjectRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_builds_for_project(@input)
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

  class ListCommandExecutionsForSandbox
    include ::Iterator(::AWS::CodeBuild::ListCommandExecutionsForSandboxResponse)

    @input : ::AWS::CodeBuild::ListCommandExecutionsForSandboxRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListCommandExecutionsForSandboxRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_command_executions_for_sandbox(@input)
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

  class ListFleets
    include ::Iterator(::AWS::CodeBuild::ListFleetsResponse)

    @input : ::AWS::CodeBuild::ListFleetsRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListFleetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_fleets(@input)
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
    include ::Iterator(::AWS::CodeBuild::ListProjectsResponse)

    @input : ::AWS::CodeBuild::ListProjectsRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListProjectsRequest)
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

  class ListReportGroups
    include ::Iterator(::AWS::CodeBuild::ListReportGroupsResponse)

    @input : ::AWS::CodeBuild::ListReportGroupsRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListReportGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_report_groups(@input)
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

  class ListReports
    include ::Iterator(::AWS::CodeBuild::ListReportsResponse)

    @input : ::AWS::CodeBuild::ListReportsRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reports(@input)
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

  class ListReportsForReportGroup
    include ::Iterator(::AWS::CodeBuild::ListReportsForReportGroupResponse)

    @input : ::AWS::CodeBuild::ListReportsForReportGroupRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListReportsForReportGroupRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reports_for_report_group(@input)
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

  class ListSandboxes
    include ::Iterator(::AWS::CodeBuild::ListSandboxesResponse)

    @input : ::AWS::CodeBuild::ListSandboxesRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListSandboxesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sandboxes(@input)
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

  class ListSandboxesForProject
    include ::Iterator(::AWS::CodeBuild::ListSandboxesForProjectResponse)

    @input : ::AWS::CodeBuild::ListSandboxesForProjectRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListSandboxesForProjectRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sandboxes_for_project(@input)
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

  class ListSharedProjects
    include ::Iterator(::AWS::CodeBuild::ListSharedProjectsResponse)

    @input : ::AWS::CodeBuild::ListSharedProjectsRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListSharedProjectsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_shared_projects(@input)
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

  class ListSharedReportGroups
    include ::Iterator(::AWS::CodeBuild::ListSharedReportGroupsResponse)

    @input : ::AWS::CodeBuild::ListSharedReportGroupsRequest

    def initialize(@client : ::AWS::CodeBuild::Client, input : ::AWS::CodeBuild::ListSharedReportGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_shared_report_groups(@input)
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

class AWS::CodeBuild::DescribeCodeCoveragesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::DescribeTestCasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListBuildBatchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListBuildBatchesForProjectRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListBuildsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListBuildsForProjectRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListCommandExecutionsForSandboxRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListFleetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListReportGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListReportsForReportGroupRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListSandboxesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListSandboxesForProjectRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListSharedProjectsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodeBuild::ListSharedReportGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
