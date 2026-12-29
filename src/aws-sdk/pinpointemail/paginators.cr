module AWS::PinpointEmail::Paginators
  class GetDedicatedIps
    include ::Iterator(::AWS::PinpointEmail::GetDedicatedIpsResponse)

    @input : ::AWS::PinpointEmail::GetDedicatedIpsRequest

    def initialize(@client : ::AWS::PinpointEmail::Client, input : ::AWS::PinpointEmail::GetDedicatedIpsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_dedicated_ips(@input)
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

  class ListConfigurationSets
    include ::Iterator(::AWS::PinpointEmail::ListConfigurationSetsResponse)

    @input : ::AWS::PinpointEmail::ListConfigurationSetsRequest

    def initialize(@client : ::AWS::PinpointEmail::Client, input : ::AWS::PinpointEmail::ListConfigurationSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_sets(@input)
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

  class ListDedicatedIpPools
    include ::Iterator(::AWS::PinpointEmail::ListDedicatedIpPoolsResponse)

    @input : ::AWS::PinpointEmail::ListDedicatedIpPoolsRequest

    def initialize(@client : ::AWS::PinpointEmail::Client, input : ::AWS::PinpointEmail::ListDedicatedIpPoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dedicated_ip_pools(@input)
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

  class ListDeliverabilityTestReports
    include ::Iterator(::AWS::PinpointEmail::ListDeliverabilityTestReportsResponse)

    @input : ::AWS::PinpointEmail::ListDeliverabilityTestReportsRequest

    def initialize(@client : ::AWS::PinpointEmail::Client, input : ::AWS::PinpointEmail::ListDeliverabilityTestReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deliverability_test_reports(@input)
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

  class ListDomainDeliverabilityCampaigns
    include ::Iterator(::AWS::PinpointEmail::ListDomainDeliverabilityCampaignsResponse)

    @input : ::AWS::PinpointEmail::ListDomainDeliverabilityCampaignsRequest

    def initialize(@client : ::AWS::PinpointEmail::Client, input : ::AWS::PinpointEmail::ListDomainDeliverabilityCampaignsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_deliverability_campaigns(@input)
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

  class ListEmailIdentities
    include ::Iterator(::AWS::PinpointEmail::ListEmailIdentitiesResponse)

    @input : ::AWS::PinpointEmail::ListEmailIdentitiesRequest

    def initialize(@client : ::AWS::PinpointEmail::Client, input : ::AWS::PinpointEmail::ListEmailIdentitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_email_identities(@input)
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

class AWS::PinpointEmail::GetDedicatedIpsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointEmail::ListConfigurationSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointEmail::ListDedicatedIpPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointEmail::ListDeliverabilityTestReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointEmail::ListDomainDeliverabilityCampaignsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PinpointEmail::ListEmailIdentitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
