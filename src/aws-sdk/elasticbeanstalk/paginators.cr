module AWS::ElasticBeanstalk::Paginators
  class DescribeEnvironmentManagedActionHistory
    include ::Iterator(::AWS::ElasticBeanstalk::DescribeEnvironmentManagedActionHistoryResponse)

    @input : ::AWS::ElasticBeanstalk::DescribeEnvironmentManagedActionHistoryRequest

    def initialize(@client : ::AWS::ElasticBeanstalk::Client, input : ::AWS::ElasticBeanstalk::DescribeEnvironmentManagedActionHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_environment_managed_action_history(@input)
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

  class DescribeEvents
    include ::Iterator(::AWS::ElasticBeanstalk::EventDescriptionsMessage)

    @input : ::AWS::ElasticBeanstalk::DescribeEventsMessage

    def initialize(@client : ::AWS::ElasticBeanstalk::Client, input : ::AWS::ElasticBeanstalk::DescribeEventsMessage)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_events(@input)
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

  class ListPlatformBranches
    include ::Iterator(::AWS::ElasticBeanstalk::ListPlatformBranchesResponse)

    @input : ::AWS::ElasticBeanstalk::ListPlatformBranchesRequest

    def initialize(@client : ::AWS::ElasticBeanstalk::Client, input : ::AWS::ElasticBeanstalk::ListPlatformBranchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_platform_branches(@input)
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

  class ListPlatformVersions
    include ::Iterator(::AWS::ElasticBeanstalk::ListPlatformVersionsResponse)

    @input : ::AWS::ElasticBeanstalk::ListPlatformVersionsRequest

    def initialize(@client : ::AWS::ElasticBeanstalk::Client, input : ::AWS::ElasticBeanstalk::ListPlatformVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_platform_versions(@input)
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

class AWS::ElasticBeanstalk::DescribeEnvironmentManagedActionHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticBeanstalk::DescribeEventsMessage
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticBeanstalk::ListPlatformBranchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElasticBeanstalk::ListPlatformVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
