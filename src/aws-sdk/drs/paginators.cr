module AWS::Drs::Paginators
  class ListExtensibleSourceServers
    include ::Iterator(::AWS::Drs::ListExtensibleSourceServersResponse)

    @input : ::AWS::Drs::ListExtensibleSourceServersRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::ListExtensibleSourceServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_extensible_source_servers(@input)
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

  class ListLaunchActions
    include ::Iterator(::AWS::Drs::ListLaunchActionsResponse)

    @input : ::AWS::Drs::ListLaunchActionsRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::ListLaunchActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_launch_actions(@input)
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

  class ListRecoveryPlanExecutions
    include ::Iterator(::AWS::Drs::ListRecoveryPlanExecutionsResponse)

    @input : ::AWS::Drs::ListRecoveryPlanExecutionsRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::ListRecoveryPlanExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_plan_executions(@input)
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

  class ListRecoveryPlanExecutionSteps
    include ::Iterator(::AWS::Drs::ListRecoveryPlanExecutionStepsResponse)

    @input : ::AWS::Drs::ListRecoveryPlanExecutionStepsRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::ListRecoveryPlanExecutionStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_plan_execution_steps(@input)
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

  class ListRecoveryPlans
    include ::Iterator(::AWS::Drs::ListRecoveryPlansResponse)

    @input : ::AWS::Drs::ListRecoveryPlansRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::ListRecoveryPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_plans(@input)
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

  class ListRecoveryPlanSteps
    include ::Iterator(::AWS::Drs::ListRecoveryPlanStepsResponse)

    @input : ::AWS::Drs::ListRecoveryPlanStepsRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::ListRecoveryPlanStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_plan_steps(@input)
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

  class ListStagingAccounts
    include ::Iterator(::AWS::Drs::ListStagingAccountsResponse)

    @input : ::AWS::Drs::ListStagingAccountsRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::ListStagingAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_staging_accounts(@input)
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

  class DescribeJobs
    include ::Iterator(::AWS::Drs::DescribeJobsResponse)

    @input : ::AWS::Drs::DescribeJobsRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::DescribeJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_jobs(@input)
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

  class DescribeJobLogItems
    include ::Iterator(::AWS::Drs::DescribeJobLogItemsResponse)

    @input : ::AWS::Drs::DescribeJobLogItemsRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::DescribeJobLogItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_job_log_items(@input)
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

  class DescribeLaunchConfigurationTemplates
    include ::Iterator(::AWS::Drs::DescribeLaunchConfigurationTemplatesResponse)

    @input : ::AWS::Drs::DescribeLaunchConfigurationTemplatesRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::DescribeLaunchConfigurationTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_launch_configuration_templates(@input)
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

  class DescribeRecoveryInstances
    include ::Iterator(::AWS::Drs::DescribeRecoveryInstancesResponse)

    @input : ::AWS::Drs::DescribeRecoveryInstancesRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::DescribeRecoveryInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_recovery_instances(@input)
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

  class DescribeReplicationConfigurationTemplates
    include ::Iterator(::AWS::Drs::DescribeReplicationConfigurationTemplatesResponse)

    @input : ::AWS::Drs::DescribeReplicationConfigurationTemplatesRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::DescribeReplicationConfigurationTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_replication_configuration_templates(@input)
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

  class DescribeSourceNetworks
    include ::Iterator(::AWS::Drs::DescribeSourceNetworksResponse)

    @input : ::AWS::Drs::DescribeSourceNetworksRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::DescribeSourceNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_source_networks(@input)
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

  class DescribeSourceServers
    include ::Iterator(::AWS::Drs::DescribeSourceServersResponse)

    @input : ::AWS::Drs::DescribeSourceServersRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::DescribeSourceServersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_source_servers(@input)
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

  class DescribeRecoverySnapshots
    include ::Iterator(::AWS::Drs::DescribeRecoverySnapshotsResponse)

    @input : ::AWS::Drs::DescribeRecoverySnapshotsRequest

    def initialize(@client : ::AWS::Drs::Client, input : ::AWS::Drs::DescribeRecoverySnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_recovery_snapshots(@input)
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

class AWS::Drs::ListExtensibleSourceServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::ListLaunchActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::ListRecoveryPlanExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::ListRecoveryPlanExecutionStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::ListRecoveryPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::ListRecoveryPlanStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::ListStagingAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::DescribeJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::DescribeJobLogItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::DescribeLaunchConfigurationTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::DescribeRecoveryInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::DescribeReplicationConfigurationTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::DescribeSourceNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::DescribeSourceServersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Drs::DescribeRecoverySnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
