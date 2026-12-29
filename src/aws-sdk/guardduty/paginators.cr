module AWS::GuardDuty::Paginators
  class DescribeMalwareScans
    include ::Iterator(::AWS::GuardDuty::DescribeMalwareScansResponse)

    @input : ::AWS::GuardDuty::DescribeMalwareScansRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::DescribeMalwareScansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_malware_scans(@input)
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

  class DescribeOrganizationConfiguration
    include ::Iterator(::AWS::GuardDuty::DescribeOrganizationConfigurationResponse)

    @input : ::AWS::GuardDuty::DescribeOrganizationConfigurationRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::DescribeOrganizationConfigurationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_organization_configuration(@input)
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

  class GetUsageStatistics
    include ::Iterator(::AWS::GuardDuty::GetUsageStatisticsResponse)

    @input : ::AWS::GuardDuty::GetUsageStatisticsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::GetUsageStatisticsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_usage_statistics(@input)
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

  class ListCoverage
    include ::Iterator(::AWS::GuardDuty::ListCoverageResponse)

    @input : ::AWS::GuardDuty::ListCoverageRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListCoverageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_coverage(@input)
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

  class ListCustomDetectionRuleAssociations
    include ::Iterator(::AWS::GuardDuty::ListCustomDetectionRuleAssociationsResponse)

    @input : ::AWS::GuardDuty::ListCustomDetectionRuleAssociationsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListCustomDetectionRuleAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_detection_rule_associations(@input)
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

  class ListCustomDetectionRuleOrgConfigurations
    include ::Iterator(::AWS::GuardDuty::ListCustomDetectionRuleOrgConfigurationsResponse)

    @input : ::AWS::GuardDuty::ListCustomDetectionRuleOrgConfigurationsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListCustomDetectionRuleOrgConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_detection_rule_org_configurations(@input)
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

  class ListCustomDetectionRules
    include ::Iterator(::AWS::GuardDuty::ListCustomDetectionRulesResponse)

    @input : ::AWS::GuardDuty::ListCustomDetectionRulesRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListCustomDetectionRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_detection_rules(@input)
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

  class ListDetectors
    include ::Iterator(::AWS::GuardDuty::ListDetectorsResponse)

    @input : ::AWS::GuardDuty::ListDetectorsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListDetectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_detectors(@input)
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

  class ListFilters
    include ::Iterator(::AWS::GuardDuty::ListFiltersResponse)

    @input : ::AWS::GuardDuty::ListFiltersRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_filters(@input)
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

  class ListFindings
    include ::Iterator(::AWS::GuardDuty::ListFindingsResponse)

    @input : ::AWS::GuardDuty::ListFindingsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_findings(@input)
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

  class ListInvestigationRecords
    include ::Iterator(::AWS::GuardDuty::ListInvestigationRecordsResponse)

    @input : ::AWS::GuardDuty::ListInvestigationRecordsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListInvestigationRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_investigation_records(@input)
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

  class ListInvestigations
    include ::Iterator(::AWS::GuardDuty::ListInvestigationsResponse)

    @input : ::AWS::GuardDuty::ListInvestigationsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListInvestigationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_investigations(@input)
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
    include ::Iterator(::AWS::GuardDuty::ListInvitationsResponse)

    @input : ::AWS::GuardDuty::ListInvitationsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListInvitationsRequest)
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

  class ListIPSets
    include ::Iterator(::AWS::GuardDuty::ListIPSetsResponse)

    @input : ::AWS::GuardDuty::ListIPSetsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListIPSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ip_sets(@input)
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

  class ListMalwareScans
    include ::Iterator(::AWS::GuardDuty::ListMalwareScansResponse)

    @input : ::AWS::GuardDuty::ListMalwareScansRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListMalwareScansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_malware_scans(@input)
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
    include ::Iterator(::AWS::GuardDuty::ListMembersResponse)

    @input : ::AWS::GuardDuty::ListMembersRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListMembersRequest)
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
    include ::Iterator(::AWS::GuardDuty::ListOrganizationAdminAccountsResponse)

    @input : ::AWS::GuardDuty::ListOrganizationAdminAccountsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListOrganizationAdminAccountsRequest)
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

  class ListPublishingDestinations
    include ::Iterator(::AWS::GuardDuty::ListPublishingDestinationsResponse)

    @input : ::AWS::GuardDuty::ListPublishingDestinationsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListPublishingDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_publishing_destinations(@input)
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

  class ListThreatEntitySets
    include ::Iterator(::AWS::GuardDuty::ListThreatEntitySetsResponse)

    @input : ::AWS::GuardDuty::ListThreatEntitySetsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListThreatEntitySetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_threat_entity_sets(@input)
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

  class ListThreatIntelSets
    include ::Iterator(::AWS::GuardDuty::ListThreatIntelSetsResponse)

    @input : ::AWS::GuardDuty::ListThreatIntelSetsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListThreatIntelSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_threat_intel_sets(@input)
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

  class ListTrustedEntitySets
    include ::Iterator(::AWS::GuardDuty::ListTrustedEntitySetsResponse)

    @input : ::AWS::GuardDuty::ListTrustedEntitySetsRequest

    def initialize(@client : ::AWS::GuardDuty::Client, input : ::AWS::GuardDuty::ListTrustedEntitySetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trusted_entity_sets(@input)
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

class AWS::GuardDuty::DescribeMalwareScansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::DescribeOrganizationConfigurationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::GetUsageStatisticsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListCoverageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListCustomDetectionRuleAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListCustomDetectionRuleOrgConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListCustomDetectionRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListDetectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListInvestigationRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListInvestigationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListIPSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListMalwareScansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListOrganizationAdminAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListPublishingDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListThreatEntitySetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListThreatIntelSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::GuardDuty::ListTrustedEntitySetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
