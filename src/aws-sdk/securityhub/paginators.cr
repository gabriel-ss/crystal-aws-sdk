module AWS::SecurityHub::Paginators
  class DescribeActionTargets
    include ::Iterator(::AWS::SecurityHub::DescribeActionTargetsResponse)

    @input : ::AWS::SecurityHub::DescribeActionTargetsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::DescribeActionTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_action_targets(@input)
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

  class DescribeProducts
    include ::Iterator(::AWS::SecurityHub::DescribeProductsResponse)

    @input : ::AWS::SecurityHub::DescribeProductsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::DescribeProductsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_products(@input)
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

  class DescribeProductsV2
    include ::Iterator(::AWS::SecurityHub::DescribeProductsV2Response)

    @input : ::AWS::SecurityHub::DescribeProductsV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::DescribeProductsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_products_v2(@input)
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

  class DescribeStandards
    include ::Iterator(::AWS::SecurityHub::DescribeStandardsResponse)

    @input : ::AWS::SecurityHub::DescribeStandardsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::DescribeStandardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_standards(@input)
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

  class DescribeStandardsControls
    include ::Iterator(::AWS::SecurityHub::DescribeStandardsControlsResponse)

    @input : ::AWS::SecurityHub::DescribeStandardsControlsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::DescribeStandardsControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_standards_controls(@input)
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

  class GetEnabledStandards
    include ::Iterator(::AWS::SecurityHub::GetEnabledStandardsResponse)

    @input : ::AWS::SecurityHub::GetEnabledStandardsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetEnabledStandardsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_enabled_standards(@input)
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

  class GetFindingHistory
    include ::Iterator(::AWS::SecurityHub::GetFindingHistoryResponse)

    @input : ::AWS::SecurityHub::GetFindingHistoryRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetFindingHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_finding_history(@input)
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

  class GetFindings
    include ::Iterator(::AWS::SecurityHub::GetFindingsResponse)

    @input : ::AWS::SecurityHub::GetFindingsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_findings(@input)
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

  class GetFindingsTrendsV2
    include ::Iterator(::AWS::SecurityHub::GetFindingsTrendsV2Response)

    @input : ::AWS::SecurityHub::GetFindingsTrendsV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetFindingsTrendsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_findings_trends_v2(@input)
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

  class GetFindingsV2
    include ::Iterator(::AWS::SecurityHub::GetFindingsV2Response)

    @input : ::AWS::SecurityHub::GetFindingsV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetFindingsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_findings_v2(@input)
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

  class GetInsights
    include ::Iterator(::AWS::SecurityHub::GetInsightsResponse)

    @input : ::AWS::SecurityHub::GetInsightsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_insights(@input)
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

  class GetRecommendedPolicyV2
    include ::Iterator(::AWS::SecurityHub::GetRecommendedPolicyV2Response)

    @input : ::AWS::SecurityHub::GetRecommendedPolicyV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetRecommendedPolicyV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_recommended_policy_v2(@input)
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

  class GetRemediationsV2
    include ::Iterator(::AWS::SecurityHub::GetRemediationsV2Response)

    @input : ::AWS::SecurityHub::GetRemediationsV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetRemediationsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_remediations_v2(@input)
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

  class GetResourcesTrendsV2
    include ::Iterator(::AWS::SecurityHub::GetResourcesTrendsV2Response)

    @input : ::AWS::SecurityHub::GetResourcesTrendsV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetResourcesTrendsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resources_trends_v2(@input)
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

  class GetResourcesV2
    include ::Iterator(::AWS::SecurityHub::GetResourcesV2Response)

    @input : ::AWS::SecurityHub::GetResourcesV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetResourcesV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resources_v2(@input)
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

  class GetSoftwareResourcesV2
    include ::Iterator(::AWS::SecurityHub::GetSoftwareResourcesV2Response)

    @input : ::AWS::SecurityHub::GetSoftwareResourcesV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetSoftwareResourcesV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_software_resources_v2(@input)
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

  class GetSoftwareV2
    include ::Iterator(::AWS::SecurityHub::GetSoftwareV2Response)

    @input : ::AWS::SecurityHub::GetSoftwareV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::GetSoftwareV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_software_v2(@input)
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

  class ListAggregatorsV2
    include ::Iterator(::AWS::SecurityHub::ListAggregatorsV2Response)

    @input : ::AWS::SecurityHub::ListAggregatorsV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListAggregatorsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aggregators_v2(@input)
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

  class ListConfigurationPolicies
    include ::Iterator(::AWS::SecurityHub::ListConfigurationPoliciesResponse)

    @input : ::AWS::SecurityHub::ListConfigurationPoliciesRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListConfigurationPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_policies(@input)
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

  class ListConfigurationPolicyAssociations
    include ::Iterator(::AWS::SecurityHub::ListConfigurationPolicyAssociationsResponse)

    @input : ::AWS::SecurityHub::ListConfigurationPolicyAssociationsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListConfigurationPolicyAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_configuration_policy_associations(@input)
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

  class ListEnabledProductsForImport
    include ::Iterator(::AWS::SecurityHub::ListEnabledProductsForImportResponse)

    @input : ::AWS::SecurityHub::ListEnabledProductsForImportRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListEnabledProductsForImportRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_enabled_products_for_import(@input)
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

  class ListExportJobsV2
    include ::Iterator(::AWS::SecurityHub::ListExportJobsV2Response)

    @input : ::AWS::SecurityHub::ListExportJobsV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListExportJobsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_export_jobs_v2(@input)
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

  class ListExposuresByRemediationV2
    include ::Iterator(::AWS::SecurityHub::ListExposuresByRemediationV2Response)

    @input : ::AWS::SecurityHub::ListExposuresByRemediationV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListExposuresByRemediationV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_exposures_by_remediation_v2(@input)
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

  class ListFindingAggregators
    include ::Iterator(::AWS::SecurityHub::ListFindingAggregatorsResponse)

    @input : ::AWS::SecurityHub::ListFindingAggregatorsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListFindingAggregatorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_finding_aggregators(@input)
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

  class ListFreeTrialStatusesV2
    include ::Iterator(::AWS::SecurityHub::ListFreeTrialStatusesV2Response)

    @input : ::AWS::SecurityHub::ListFreeTrialStatusesV2Request

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListFreeTrialStatusesV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_free_trial_statuses_v2(@input)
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

  class ListInvitations
    include ::Iterator(::AWS::SecurityHub::ListInvitationsResponse)

    @input : ::AWS::SecurityHub::ListInvitationsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_invitations(@input)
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

  class ListMembers
    include ::Iterator(::AWS::SecurityHub::ListMembersResponse)

    @input : ::AWS::SecurityHub::ListMembersRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_members(@input)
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

  class ListOrganizationAdminAccounts
    include ::Iterator(::AWS::SecurityHub::ListOrganizationAdminAccountsResponse)

    @input : ::AWS::SecurityHub::ListOrganizationAdminAccountsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListOrganizationAdminAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_organization_admin_accounts(@input)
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

  class ListProviderDeployments
    include ::Iterator(::AWS::SecurityHub::ListProviderDeploymentsResponse)

    @input : ::AWS::SecurityHub::ListProviderDeploymentsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListProviderDeploymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_provider_deployments(@input)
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

  class ListProviderTenants
    include ::Iterator(::AWS::SecurityHub::ListProviderTenantsResponse)

    @input : ::AWS::SecurityHub::ListProviderTenantsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListProviderTenantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_provider_tenants(@input)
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

  class ListSecurityControlDefinitions
    include ::Iterator(::AWS::SecurityHub::ListSecurityControlDefinitionsResponse)

    @input : ::AWS::SecurityHub::ListSecurityControlDefinitionsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListSecurityControlDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_control_definitions(@input)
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

  class ListStandardsControlAssociations
    include ::Iterator(::AWS::SecurityHub::ListStandardsControlAssociationsResponse)

    @input : ::AWS::SecurityHub::ListStandardsControlAssociationsRequest

    def initialize(@client : ::AWS::SecurityHub::Client, input : ::AWS::SecurityHub::ListStandardsControlAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_standards_control_associations(@input)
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

class AWS::SecurityHub::DescribeActionTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::DescribeProductsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::DescribeProductsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::DescribeStandardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::DescribeStandardsControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetEnabledStandardsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetFindingHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetFindingsTrendsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetFindingsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetRecommendedPolicyV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetRemediationsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetResourcesTrendsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetResourcesV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetSoftwareResourcesV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::GetSoftwareV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListAggregatorsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListConfigurationPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListConfigurationPolicyAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListEnabledProductsForImportRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListExportJobsV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListExposuresByRemediationV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListFindingAggregatorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListFreeTrialStatusesV2Request
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListOrganizationAdminAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListProviderDeploymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListProviderTenantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListSecurityControlDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SecurityHub::ListStandardsControlAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
