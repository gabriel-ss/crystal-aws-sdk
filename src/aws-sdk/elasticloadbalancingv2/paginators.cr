module AWS::ElasticLoadBalancingV2::Paginators
  class DescribeAccountLimits
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeAccountLimitsResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeAccountLimitsRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeAccountLimitsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_account_limits(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeListenerCertificates
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeListenerCertificatesResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeListenerCertificatesRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeListenerCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_listener_certificates(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeListeners
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeListenersResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeListenersRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeListenersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_listeners(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeLoadBalancers
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeLoadBalancersResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeLoadBalancersRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeLoadBalancersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_load_balancers(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeRules
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeRulesResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeRulesRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_rules(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeTargetGroups
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeTargetGroupsResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeTargetGroupsRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeTargetGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_target_groups(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeTrustStoreAssociations
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeTrustStoreAssociationsResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeTrustStoreAssociationsRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeTrustStoreAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_trust_store_associations(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeTrustStoreRevocations
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeTrustStoreRevocationsResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeTrustStoreRevocationsRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeTrustStoreRevocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_trust_store_revocations(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeTrustStores
    include ::Iterator(::AWS::ElasticLoadBalancingV2::DescribeTrustStoresResponse)

    @input : ::AWS::ElasticLoadBalancingV2::DescribeTrustStoresRequest

    def initialize(@client : ::AWS::ElasticLoadBalancingV2::Client, input : ::AWS::ElasticLoadBalancingV2::DescribeTrustStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_trust_stores(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::ElasticLoadBalancingV2::DescribeAccountLimitsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElasticLoadBalancingV2::DescribeListenerCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElasticLoadBalancingV2::DescribeListenersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElasticLoadBalancingV2::DescribeLoadBalancersRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElasticLoadBalancingV2::DescribeRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElasticLoadBalancingV2::DescribeTargetGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElasticLoadBalancingV2::DescribeTrustStoreAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElasticLoadBalancingV2::DescribeTrustStoreRevocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::ElasticLoadBalancingV2::DescribeTrustStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
