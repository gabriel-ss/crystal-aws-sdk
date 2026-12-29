module AWS::NetworkFirewall::Paginators
  class GetAnalysisReportResults
    include ::Iterator(::AWS::NetworkFirewall::GetAnalysisReportResultsResponse)

    @input : ::AWS::NetworkFirewall::GetAnalysisReportResultsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::GetAnalysisReportResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_analysis_report_results(@input)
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

  class ListAnalysisReports
    include ::Iterator(::AWS::NetworkFirewall::ListAnalysisReportsResponse)

    @input : ::AWS::NetworkFirewall::ListAnalysisReportsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListAnalysisReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_analysis_reports(@input)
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

  class ListContainerAssociations
    include ::Iterator(::AWS::NetworkFirewall::ListContainerAssociationsResponse)

    @input : ::AWS::NetworkFirewall::ListContainerAssociationsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListContainerAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_container_associations(@input)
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

  class ListContextStores
    include ::Iterator(::AWS::NetworkFirewall::ListContextStoresResponse)

    @input : ::AWS::NetworkFirewall::ListContextStoresRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListContextStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_context_stores(@input)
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

  class ListFirewallPolicies
    include ::Iterator(::AWS::NetworkFirewall::ListFirewallPoliciesResponse)

    @input : ::AWS::NetworkFirewall::ListFirewallPoliciesRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListFirewallPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_policies(@input)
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

  class ListFirewallPoliciesV2
    include ::Iterator(::AWS::NetworkFirewall::ListFirewallPoliciesV2Response)

    @input : ::AWS::NetworkFirewall::ListFirewallPoliciesV2Request

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListFirewallPoliciesV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewall_policies_v2(@input)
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

  class ListFirewalls
    include ::Iterator(::AWS::NetworkFirewall::ListFirewallsResponse)

    @input : ::AWS::NetworkFirewall::ListFirewallsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListFirewallsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_firewalls(@input)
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

  class ListFlowOperationResults
    include ::Iterator(::AWS::NetworkFirewall::ListFlowOperationResultsResponse)

    @input : ::AWS::NetworkFirewall::ListFlowOperationResultsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListFlowOperationResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_operation_results(@input)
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

  class ListFlowOperations
    include ::Iterator(::AWS::NetworkFirewall::ListFlowOperationsResponse)

    @input : ::AWS::NetworkFirewall::ListFlowOperationsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListFlowOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_operations(@input)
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

  class ListResourcesInContextStore
    include ::Iterator(::AWS::NetworkFirewall::ListResourcesInContextStoreResponse)

    @input : ::AWS::NetworkFirewall::ListResourcesInContextStoreRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListResourcesInContextStoreRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resources_in_context_store(@input)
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

  class ListRuleGroups
    include ::Iterator(::AWS::NetworkFirewall::ListRuleGroupsResponse)

    @input : ::AWS::NetworkFirewall::ListRuleGroupsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListRuleGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rule_groups(@input)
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
    include ::Iterator(::AWS::NetworkFirewall::ListTagsForResourceResponse)

    @input : ::AWS::NetworkFirewall::ListTagsForResourceRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListTagsForResourceRequest)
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

  class ListTLSInspectionConfigurations
    include ::Iterator(::AWS::NetworkFirewall::ListTLSInspectionConfigurationsResponse)

    @input : ::AWS::NetworkFirewall::ListTLSInspectionConfigurationsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListTLSInspectionConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tls_inspection_configurations(@input)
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

  class ListVpcEndpointAssociations
    include ::Iterator(::AWS::NetworkFirewall::ListVpcEndpointAssociationsResponse)

    @input : ::AWS::NetworkFirewall::ListVpcEndpointAssociationsRequest

    def initialize(@client : ::AWS::NetworkFirewall::Client, input : ::AWS::NetworkFirewall::ListVpcEndpointAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vpc_endpoint_associations(@input)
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

class AWS::NetworkFirewall::GetAnalysisReportResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListAnalysisReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListContainerAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListContextStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListFirewallPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListFirewallPoliciesV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListFirewallsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListFlowOperationResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListFlowOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListResourcesInContextStoreRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListRuleGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListTLSInspectionConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::NetworkFirewall::ListVpcEndpointAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
