module AWS::Route53RecoveryControlConfig::Paginators
  class ListAssociatedRoute53HealthChecks
    include ::Iterator(::AWS::Route53RecoveryControlConfig::ListAssociatedRoute53HealthChecksResponse)

    @input : ::AWS::Route53RecoveryControlConfig::ListAssociatedRoute53HealthChecksRequest

    def initialize(@client : ::AWS::Route53RecoveryControlConfig::Client, input : ::AWS::Route53RecoveryControlConfig::ListAssociatedRoute53HealthChecksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_associated_route53_health_checks(@input)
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

  class ListClusters
    include ::Iterator(::AWS::Route53RecoveryControlConfig::ListClustersResponse)

    @input : ::AWS::Route53RecoveryControlConfig::ListClustersRequest

    def initialize(@client : ::AWS::Route53RecoveryControlConfig::Client, input : ::AWS::Route53RecoveryControlConfig::ListClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_clusters(@input)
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

  class ListControlPanels
    include ::Iterator(::AWS::Route53RecoveryControlConfig::ListControlPanelsResponse)

    @input : ::AWS::Route53RecoveryControlConfig::ListControlPanelsRequest

    def initialize(@client : ::AWS::Route53RecoveryControlConfig::Client, input : ::AWS::Route53RecoveryControlConfig::ListControlPanelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_control_panels(@input)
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

  class ListRoutingControls
    include ::Iterator(::AWS::Route53RecoveryControlConfig::ListRoutingControlsResponse)

    @input : ::AWS::Route53RecoveryControlConfig::ListRoutingControlsRequest

    def initialize(@client : ::AWS::Route53RecoveryControlConfig::Client, input : ::AWS::Route53RecoveryControlConfig::ListRoutingControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_routing_controls(@input)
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

  class ListSafetyRules
    include ::Iterator(::AWS::Route53RecoveryControlConfig::ListSafetyRulesResponse)

    @input : ::AWS::Route53RecoveryControlConfig::ListSafetyRulesRequest

    def initialize(@client : ::AWS::Route53RecoveryControlConfig::Client, input : ::AWS::Route53RecoveryControlConfig::ListSafetyRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_safety_rules(@input)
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

class AWS::Route53RecoveryControlConfig::ListAssociatedRoute53HealthChecksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryControlConfig::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryControlConfig::ListControlPanelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryControlConfig::ListRoutingControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryControlConfig::ListSafetyRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
