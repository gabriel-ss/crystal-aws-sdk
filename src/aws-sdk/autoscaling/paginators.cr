module AWS::AutoScaling::Paginators
  class DescribeAutoScalingGroups
    include ::Iterator(::AWS::AutoScaling::AutoScalingGroupsType)

    @input : ::AWS::AutoScaling::AutoScalingGroupNamesType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::AutoScalingGroupNamesType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_auto_scaling_groups(@input)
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

  class DescribeAutoScalingInstances
    include ::Iterator(::AWS::AutoScaling::AutoScalingInstancesType)

    @input : ::AWS::AutoScaling::DescribeAutoScalingInstancesType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeAutoScalingInstancesType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_auto_scaling_instances(@input)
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

  class DescribeInstanceRefreshes
    include ::Iterator(::AWS::AutoScaling::DescribeInstanceRefreshesAnswer)

    @input : ::AWS::AutoScaling::DescribeInstanceRefreshesType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeInstanceRefreshesType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_instance_refreshes(@input)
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

  class DescribeLaunchConfigurations
    include ::Iterator(::AWS::AutoScaling::LaunchConfigurationsType)

    @input : ::AWS::AutoScaling::LaunchConfigurationNamesType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::LaunchConfigurationNamesType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_launch_configurations(@input)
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

  class DescribeLoadBalancers
    include ::Iterator(::AWS::AutoScaling::DescribeLoadBalancersResponse)

    @input : ::AWS::AutoScaling::DescribeLoadBalancersRequest

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeLoadBalancersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_load_balancers(@input)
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

  class DescribeLoadBalancerTargetGroups
    include ::Iterator(::AWS::AutoScaling::DescribeLoadBalancerTargetGroupsResponse)

    @input : ::AWS::AutoScaling::DescribeLoadBalancerTargetGroupsRequest

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeLoadBalancerTargetGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_load_balancer_target_groups(@input)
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

  class DescribeNotificationConfigurations
    include ::Iterator(::AWS::AutoScaling::DescribeNotificationConfigurationsAnswer)

    @input : ::AWS::AutoScaling::DescribeNotificationConfigurationsType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeNotificationConfigurationsType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_notification_configurations(@input)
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

  class DescribePolicies
    include ::Iterator(::AWS::AutoScaling::PoliciesType)

    @input : ::AWS::AutoScaling::DescribePoliciesType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribePoliciesType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_policies(@input)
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

  class DescribeScalingActivities
    include ::Iterator(::AWS::AutoScaling::ActivitiesType)

    @input : ::AWS::AutoScaling::DescribeScalingActivitiesType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeScalingActivitiesType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_scaling_activities(@input)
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

  class DescribeScheduledActions
    include ::Iterator(::AWS::AutoScaling::ScheduledActionsType)

    @input : ::AWS::AutoScaling::DescribeScheduledActionsType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeScheduledActionsType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_scheduled_actions(@input)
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

  class DescribeTags
    include ::Iterator(::AWS::AutoScaling::TagsType)

    @input : ::AWS::AutoScaling::DescribeTagsType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeTagsType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_tags(@input)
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

  class DescribeTrafficSources
    include ::Iterator(::AWS::AutoScaling::DescribeTrafficSourcesResponse)

    @input : ::AWS::AutoScaling::DescribeTrafficSourcesRequest

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeTrafficSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_traffic_sources(@input)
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

  class DescribeWarmPool
    include ::Iterator(::AWS::AutoScaling::DescribeWarmPoolAnswer)

    @input : ::AWS::AutoScaling::DescribeWarmPoolType

    def initialize(@client : ::AWS::AutoScaling::Client, input : ::AWS::AutoScaling::DescribeWarmPoolType)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_warm_pool(@input)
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

class AWS::AutoScaling::AutoScalingGroupNamesType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeAutoScalingInstancesType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeInstanceRefreshesType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::LaunchConfigurationNamesType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeLoadBalancersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeLoadBalancerTargetGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeNotificationConfigurationsType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribePoliciesType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeScalingActivitiesType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeScheduledActionsType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeTagsType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeTrafficSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AutoScaling::DescribeWarmPoolType
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
