module AWS::Inspector2::Paginators
  class GetCisScanResultDetails
    include ::Iterator(::AWS::Inspector2::GetCisScanResultDetailsResponse)

    @input : ::AWS::Inspector2::GetCisScanResultDetailsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::GetCisScanResultDetailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_cis_scan_result_details(@input)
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

  class GetClustersForImage
    include ::Iterator(::AWS::Inspector2::GetClustersForImageResponse)

    @input : ::AWS::Inspector2::GetClustersForImageRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::GetClustersForImageRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_clusters_for_image(@input)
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

  class ListAccountPermissions
    include ::Iterator(::AWS::Inspector2::ListAccountPermissionsResponse)

    @input : ::AWS::Inspector2::ListAccountPermissionsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListAccountPermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_account_permissions(@input)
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

  class ListCisScanConfigurations
    include ::Iterator(::AWS::Inspector2::ListCisScanConfigurationsResponse)

    @input : ::AWS::Inspector2::ListCisScanConfigurationsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListCisScanConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cis_scan_configurations(@input)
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

  class ListCisScanResultsAggregatedByChecks
    include ::Iterator(::AWS::Inspector2::ListCisScanResultsAggregatedByChecksResponse)

    @input : ::AWS::Inspector2::ListCisScanResultsAggregatedByChecksRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListCisScanResultsAggregatedByChecksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cis_scan_results_aggregated_by_checks(@input)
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

  class ListCisScanResultsAggregatedByTargetResource
    include ::Iterator(::AWS::Inspector2::ListCisScanResultsAggregatedByTargetResourceResponse)

    @input : ::AWS::Inspector2::ListCisScanResultsAggregatedByTargetResourceRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListCisScanResultsAggregatedByTargetResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cis_scan_results_aggregated_by_target_resource(@input)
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

  class ListCisScans
    include ::Iterator(::AWS::Inspector2::ListCisScansResponse)

    @input : ::AWS::Inspector2::ListCisScansRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListCisScansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cis_scans(@input)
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

  class ListConnectors
    include ::Iterator(::AWS::Inspector2::ListConnectorsResponse)

    @input : ::AWS::Inspector2::ListConnectorsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connectors(@input)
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

  class ListConnectorScanConfigurations
    include ::Iterator(::AWS::Inspector2::ListConnectorScanConfigurationsResponse)

    @input : ::AWS::Inspector2::ListConnectorScanConfigurationsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListConnectorScanConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connector_scan_configurations(@input)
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
    include ::Iterator(::AWS::Inspector2::ListCoverageResponse)

    @input : ::AWS::Inspector2::ListCoverageRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListCoverageRequest)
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

  class ListCoverageStatistics
    include ::Iterator(::AWS::Inspector2::ListCoverageStatisticsResponse)

    @input : ::AWS::Inspector2::ListCoverageStatisticsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListCoverageStatisticsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_coverage_statistics(@input)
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

  class ListDelegatedAdminAccounts
    include ::Iterator(::AWS::Inspector2::ListDelegatedAdminAccountsResponse)

    @input : ::AWS::Inspector2::ListDelegatedAdminAccountsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListDelegatedAdminAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_delegated_admin_accounts(@input)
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
    include ::Iterator(::AWS::Inspector2::ListFiltersResponse)

    @input : ::AWS::Inspector2::ListFiltersRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListFiltersRequest)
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

  class ListFindingAggregations
    include ::Iterator(::AWS::Inspector2::ListFindingAggregationsResponse)

    @input : ::AWS::Inspector2::ListFindingAggregationsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListFindingAggregationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_finding_aggregations(@input)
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
    include ::Iterator(::AWS::Inspector2::ListFindingsResponse)

    @input : ::AWS::Inspector2::ListFindingsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListFindingsRequest)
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

  class ListMembers
    include ::Iterator(::AWS::Inspector2::ListMembersResponse)

    @input : ::AWS::Inspector2::ListMembersRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListMembersRequest)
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

  class ListOnDemandScans
    include ::Iterator(::AWS::Inspector2::ListOnDemandScansResponse)

    @input : ::AWS::Inspector2::ListOnDemandScansRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListOnDemandScansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_on_demand_scans(@input)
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

  class ListUsageTotals
    include ::Iterator(::AWS::Inspector2::ListUsageTotalsResponse)

    @input : ::AWS::Inspector2::ListUsageTotalsRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::ListUsageTotalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_usage_totals(@input)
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

  class SearchVulnerabilities
    include ::Iterator(::AWS::Inspector2::SearchVulnerabilitiesResponse)

    @input : ::AWS::Inspector2::SearchVulnerabilitiesRequest

    def initialize(@client : ::AWS::Inspector2::Client, input : ::AWS::Inspector2::SearchVulnerabilitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_vulnerabilities(@input)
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

class AWS::Inspector2::GetCisScanResultDetailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::GetClustersForImageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListAccountPermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListCisScanConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListCisScanResultsAggregatedByChecksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListCisScanResultsAggregatedByTargetResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListCisScansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListConnectorScanConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListCoverageRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListCoverageStatisticsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListDelegatedAdminAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListFindingAggregationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListOnDemandScansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::ListUsageTotalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector2::SearchVulnerabilitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
