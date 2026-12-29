module AWS::Route53GlobalResolver::Paginators
  class ListSharedDNSViews
    include ::Iterator(::AWS::Route53GlobalResolver::ListSharedDNSViewsResponse)

    @input : ::AWS::Route53GlobalResolver::ListSharedDNSViewsRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListSharedDNSViewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_shared_dns_views(@input)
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

  class ListAccessSources
    include ::Iterator(::AWS::Route53GlobalResolver::ListAccessSourcesResponse)

    @input : ::AWS::Route53GlobalResolver::ListAccessSourcesRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListAccessSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_sources(@input)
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

  class ListAccessTokens
    include ::Iterator(::AWS::Route53GlobalResolver::ListAccessTokensResponse)

    @input : ::AWS::Route53GlobalResolver::ListAccessTokensRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListAccessTokensRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_tokens(@input)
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

  class ListCoreNetworkEndpoints
    include ::Iterator(::AWS::Route53GlobalResolver::ListCoreNetworkEndpointsResponse)

    @input : ::AWS::Route53GlobalResolver::ListCoreNetworkEndpointsRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListCoreNetworkEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_core_network_endpoints(@input)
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

  class ListDNSViews
    include ::Iterator(::AWS::Route53GlobalResolver::ListDNSViewsResponse)

    @input : ::AWS::Route53GlobalResolver::ListDNSViewsRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListDNSViewsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dns_views(@input)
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

  class ListFirewallDomainLists
    include ::Iterator(::AWS::Route53GlobalResolver::ListFirewallDomainListsResponse)

    @input : ::AWS::Route53GlobalResolver::ListFirewallDomainListsRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListFirewallDomainListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_domain_lists(@input)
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

  class ListFirewallDomains
    include ::Iterator(::AWS::Route53GlobalResolver::ListFirewallDomainsResponse)

    @input : ::AWS::Route53GlobalResolver::ListFirewallDomainsRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListFirewallDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_domains(@input)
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

  class ListFirewallRules
    include ::Iterator(::AWS::Route53GlobalResolver::ListFirewallRulesResponse)

    @input : ::AWS::Route53GlobalResolver::ListFirewallRulesRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListFirewallRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_rules(@input)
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

  class ListGlobalResolvers
    include ::Iterator(::AWS::Route53GlobalResolver::ListGlobalResolversResponse)

    @input : ::AWS::Route53GlobalResolver::ListGlobalResolversRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListGlobalResolversRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_global_resolvers(@input)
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

  class ListHostedZoneAssociations
    include ::Iterator(::AWS::Route53GlobalResolver::ListHostedZoneAssociationsResponse)

    @input : ::AWS::Route53GlobalResolver::ListHostedZoneAssociationsRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListHostedZoneAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hosted_zone_associations(@input)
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

  class ListManagedFirewallDomainLists
    include ::Iterator(::AWS::Route53GlobalResolver::ListManagedFirewallDomainListsResponse)

    @input : ::AWS::Route53GlobalResolver::ListManagedFirewallDomainListsRequest

    def initialize(@client : ::AWS::Route53GlobalResolver::Client, input : ::AWS::Route53GlobalResolver::ListManagedFirewallDomainListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_firewall_domain_lists(@input)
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

class AWS::Route53GlobalResolver::ListSharedDNSViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListAccessSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListAccessTokensRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListCoreNetworkEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListDNSViewsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListFirewallDomainListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListFirewallDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListFirewallRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListGlobalResolversRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListHostedZoneAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53GlobalResolver::ListManagedFirewallDomainListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
