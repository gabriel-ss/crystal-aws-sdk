module AWS::Synthetics::Paginators
  class DescribeCanaries
    include ::Iterator(::AWS::Synthetics::DescribeCanariesResponse)

    @input : ::AWS::Synthetics::DescribeCanariesRequest

    def initialize(@client : ::AWS::Synthetics::Client, input : ::AWS::Synthetics::DescribeCanariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_canaries(@input)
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

  class DescribeCanariesLastRun
    include ::Iterator(::AWS::Synthetics::DescribeCanariesLastRunResponse)

    @input : ::AWS::Synthetics::DescribeCanariesLastRunRequest

    def initialize(@client : ::AWS::Synthetics::Client, input : ::AWS::Synthetics::DescribeCanariesLastRunRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_canaries_last_run(@input)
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

  class DescribeRuntimeVersions
    include ::Iterator(::AWS::Synthetics::DescribeRuntimeVersionsResponse)

    @input : ::AWS::Synthetics::DescribeRuntimeVersionsRequest

    def initialize(@client : ::AWS::Synthetics::Client, input : ::AWS::Synthetics::DescribeRuntimeVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_runtime_versions(@input)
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

  class GetCanaryRuns
    include ::Iterator(::AWS::Synthetics::GetCanaryRunsResponse)

    @input : ::AWS::Synthetics::GetCanaryRunsRequest

    def initialize(@client : ::AWS::Synthetics::Client, input : ::AWS::Synthetics::GetCanaryRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_canary_runs(@input)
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

  class ListAssociatedGroups
    include ::Iterator(::AWS::Synthetics::ListAssociatedGroupsResponse)

    @input : ::AWS::Synthetics::ListAssociatedGroupsRequest

    def initialize(@client : ::AWS::Synthetics::Client, input : ::AWS::Synthetics::ListAssociatedGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_groups(@input)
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

  class ListGroupResources
    include ::Iterator(::AWS::Synthetics::ListGroupResourcesResponse)

    @input : ::AWS::Synthetics::ListGroupResourcesRequest

    def initialize(@client : ::AWS::Synthetics::Client, input : ::AWS::Synthetics::ListGroupResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_group_resources(@input)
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

  class ListGroups
    include ::Iterator(::AWS::Synthetics::ListGroupsResponse)

    @input : ::AWS::Synthetics::ListGroupsRequest

    def initialize(@client : ::AWS::Synthetics::Client, input : ::AWS::Synthetics::ListGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups(@input)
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

class AWS::Synthetics::DescribeCanariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Synthetics::DescribeCanariesLastRunRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Synthetics::DescribeRuntimeVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Synthetics::GetCanaryRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Synthetics::ListAssociatedGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Synthetics::ListGroupResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Synthetics::ListGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
