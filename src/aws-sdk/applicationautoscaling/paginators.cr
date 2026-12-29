module AWS::ApplicationAutoScaling::Paginators
  class DescribeScalableTargets
    include ::Iterator(::AWS::ApplicationAutoScaling::DescribeScalableTargetsResponse)

    @input : ::AWS::ApplicationAutoScaling::DescribeScalableTargetsRequest

    def initialize(@client : ::AWS::ApplicationAutoScaling::Client, input : ::AWS::ApplicationAutoScaling::DescribeScalableTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_scalable_targets(@input)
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
    include ::Iterator(::AWS::ApplicationAutoScaling::DescribeScalingActivitiesResponse)

    @input : ::AWS::ApplicationAutoScaling::DescribeScalingActivitiesRequest

    def initialize(@client : ::AWS::ApplicationAutoScaling::Client, input : ::AWS::ApplicationAutoScaling::DescribeScalingActivitiesRequest)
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

  class DescribeScalingPolicies
    include ::Iterator(::AWS::ApplicationAutoScaling::DescribeScalingPoliciesResponse)

    @input : ::AWS::ApplicationAutoScaling::DescribeScalingPoliciesRequest

    def initialize(@client : ::AWS::ApplicationAutoScaling::Client, input : ::AWS::ApplicationAutoScaling::DescribeScalingPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_scaling_policies(@input)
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
    include ::Iterator(::AWS::ApplicationAutoScaling::DescribeScheduledActionsResponse)

    @input : ::AWS::ApplicationAutoScaling::DescribeScheduledActionsRequest

    def initialize(@client : ::AWS::ApplicationAutoScaling::Client, input : ::AWS::ApplicationAutoScaling::DescribeScheduledActionsRequest)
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
end

class AWS::ApplicationAutoScaling::DescribeScalableTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationAutoScaling::DescribeScalingActivitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationAutoScaling::DescribeScalingPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ApplicationAutoScaling::DescribeScheduledActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
