module AWS::Batch::Paginators
  class DescribeComputeEnvironments
    include ::Iterator(::AWS::Batch::DescribeComputeEnvironmentsResponse)

    @input : ::AWS::Batch::DescribeComputeEnvironmentsRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::DescribeComputeEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_compute_environments(@input)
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

  class DescribeJobDefinitions
    include ::Iterator(::AWS::Batch::DescribeJobDefinitionsResponse)

    @input : ::AWS::Batch::DescribeJobDefinitionsRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::DescribeJobDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_job_definitions(@input)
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

  class DescribeJobQueues
    include ::Iterator(::AWS::Batch::DescribeJobQueuesResponse)

    @input : ::AWS::Batch::DescribeJobQueuesRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::DescribeJobQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_job_queues(@input)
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

  class DescribeServiceEnvironments
    include ::Iterator(::AWS::Batch::DescribeServiceEnvironmentsResponse)

    @input : ::AWS::Batch::DescribeServiceEnvironmentsRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::DescribeServiceEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_service_environments(@input)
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

  class ListConsumableResources
    include ::Iterator(::AWS::Batch::ListConsumableResourcesResponse)

    @input : ::AWS::Batch::ListConsumableResourcesRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::ListConsumableResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_consumable_resources(@input)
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

  class ListJobs
    include ::Iterator(::AWS::Batch::ListJobsResponse)

    @input : ::AWS::Batch::ListJobsRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::ListJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_jobs(@input)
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

  class ListJobsByConsumableResource
    include ::Iterator(::AWS::Batch::ListJobsByConsumableResourceResponse)

    @input : ::AWS::Batch::ListJobsByConsumableResourceRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::ListJobsByConsumableResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_jobs_by_consumable_resource(@input)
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

  class ListQuotaShares
    include ::Iterator(::AWS::Batch::ListQuotaSharesResponse)

    @input : ::AWS::Batch::ListQuotaSharesRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::ListQuotaSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_quota_shares(@input)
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

  class ListSchedulingPolicies
    include ::Iterator(::AWS::Batch::ListSchedulingPoliciesResponse)

    @input : ::AWS::Batch::ListSchedulingPoliciesRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::ListSchedulingPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scheduling_policies(@input)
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

  class ListServiceJobs
    include ::Iterator(::AWS::Batch::ListServiceJobsResponse)

    @input : ::AWS::Batch::ListServiceJobsRequest

    def initialize(@client : ::AWS::Batch::Client, input : ::AWS::Batch::ListServiceJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_jobs(@input)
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

class AWS::Batch::DescribeComputeEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::DescribeJobDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::DescribeJobQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::DescribeServiceEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::ListConsumableResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::ListJobsByConsumableResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::ListQuotaSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::ListSchedulingPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Batch::ListServiceJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
