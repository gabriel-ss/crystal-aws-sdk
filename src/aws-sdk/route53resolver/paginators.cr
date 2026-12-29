module AWS::Route53Resolver::Paginators
  class ListFirewallConfigs
    include ::Iterator(::AWS::Route53Resolver::ListFirewallConfigsResponse)

    @input : ::AWS::Route53Resolver::ListFirewallConfigsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListFirewallConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_configs(@input)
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
    include ::Iterator(::AWS::Route53Resolver::ListFirewallDomainListsResponse)

    @input : ::AWS::Route53Resolver::ListFirewallDomainListsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListFirewallDomainListsRequest)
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
    include ::Iterator(::AWS::Route53Resolver::ListFirewallDomainsResponse)

    @input : ::AWS::Route53Resolver::ListFirewallDomainsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListFirewallDomainsRequest)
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

  class ListFirewallRuleDomains
    include ::Iterator(::AWS::Route53Resolver::ListFirewallRuleDomainsResponse)

    @input : ::AWS::Route53Resolver::ListFirewallRuleDomainsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListFirewallRuleDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_rule_domains(@input)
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

  class ListFirewallRuleGroupAssociations
    include ::Iterator(::AWS::Route53Resolver::ListFirewallRuleGroupAssociationsResponse)

    @input : ::AWS::Route53Resolver::ListFirewallRuleGroupAssociationsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListFirewallRuleGroupAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_rule_group_associations(@input)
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

  class ListFirewallRuleGroups
    include ::Iterator(::AWS::Route53Resolver::ListFirewallRuleGroupsResponse)

    @input : ::AWS::Route53Resolver::ListFirewallRuleGroupsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListFirewallRuleGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_rule_groups(@input)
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
    include ::Iterator(::AWS::Route53Resolver::ListFirewallRulesResponse)

    @input : ::AWS::Route53Resolver::ListFirewallRulesRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListFirewallRulesRequest)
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

  class ListFirewallRuleTypes
    include ::Iterator(::AWS::Route53Resolver::ListFirewallRuleTypesResponse)

    @input : ::AWS::Route53Resolver::ListFirewallRuleTypesRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListFirewallRuleTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_rule_types(@input)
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

  class ListOutpostResolvers
    include ::Iterator(::AWS::Route53Resolver::ListOutpostResolversResponse)

    @input : ::AWS::Route53Resolver::ListOutpostResolversRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListOutpostResolversRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_outpost_resolvers(@input)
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

  class ListResolverConfigs
    include ::Iterator(::AWS::Route53Resolver::ListResolverConfigsResponse)

    @input : ::AWS::Route53Resolver::ListResolverConfigsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListResolverConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolver_configs(@input)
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

  class ListResolverDnssecConfigs
    include ::Iterator(::AWS::Route53Resolver::ListResolverDnssecConfigsResponse)

    @input : ::AWS::Route53Resolver::ListResolverDnssecConfigsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListResolverDnssecConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolver_dnssec_configs(@input)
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

  class ListResolverEndpointIpAddresses
    include ::Iterator(::AWS::Route53Resolver::ListResolverEndpointIpAddressesResponse)

    @input : ::AWS::Route53Resolver::ListResolverEndpointIpAddressesRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListResolverEndpointIpAddressesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolver_endpoint_ip_addresses(@input)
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

  class ListResolverEndpoints
    include ::Iterator(::AWS::Route53Resolver::ListResolverEndpointsResponse)

    @input : ::AWS::Route53Resolver::ListResolverEndpointsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListResolverEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolver_endpoints(@input)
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

  class ListResolverQueryLogConfigAssociations
    include ::Iterator(::AWS::Route53Resolver::ListResolverQueryLogConfigAssociationsResponse)

    @input : ::AWS::Route53Resolver::ListResolverQueryLogConfigAssociationsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListResolverQueryLogConfigAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolver_query_log_config_associations(@input)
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

  class ListResolverQueryLogConfigs
    include ::Iterator(::AWS::Route53Resolver::ListResolverQueryLogConfigsResponse)

    @input : ::AWS::Route53Resolver::ListResolverQueryLogConfigsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListResolverQueryLogConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolver_query_log_configs(@input)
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

  class ListResolverRuleAssociations
    include ::Iterator(::AWS::Route53Resolver::ListResolverRuleAssociationsResponse)

    @input : ::AWS::Route53Resolver::ListResolverRuleAssociationsRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListResolverRuleAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolver_rule_associations(@input)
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

  class ListResolverRules
    include ::Iterator(::AWS::Route53Resolver::ListResolverRulesResponse)

    @input : ::AWS::Route53Resolver::ListResolverRulesRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListResolverRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resolver_rules(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::Route53Resolver::ListTagsForResourceResponse)

    @input : ::AWS::Route53Resolver::ListTagsForResourceRequest

    def initialize(@client : ::AWS::Route53Resolver::Client, input : ::AWS::Route53Resolver::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

class AWS::Route53Resolver::ListFirewallConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListFirewallDomainListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListFirewallDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListFirewallRuleDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListFirewallRuleGroupAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListFirewallRuleGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListFirewallRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListFirewallRuleTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListOutpostResolversRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListResolverConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListResolverDnssecConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListResolverEndpointIpAddressesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListResolverEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListResolverQueryLogConfigAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListResolverQueryLogConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListResolverRuleAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListResolverRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53Resolver::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
