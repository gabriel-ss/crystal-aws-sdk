module AWS::Macie2::Paginators
  class DescribeBuckets
    include ::Iterator(::AWS::Macie2::DescribeBucketsResponse)

    @input : ::AWS::Macie2::DescribeBucketsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::DescribeBucketsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_buckets(@input)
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
    include ::Iterator(::AWS::Macie2::GetUsageStatisticsResponse)

    @input : ::AWS::Macie2::GetUsageStatisticsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::GetUsageStatisticsRequest)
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

  class ListAllowLists
    include ::Iterator(::AWS::Macie2::ListAllowListsResponse)

    @input : ::AWS::Macie2::ListAllowListsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListAllowListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_allow_lists(@input)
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

  class ListAutomatedDiscoveryAccounts
    include ::Iterator(::AWS::Macie2::ListAutomatedDiscoveryAccountsResponse)

    @input : ::AWS::Macie2::ListAutomatedDiscoveryAccountsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListAutomatedDiscoveryAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_automated_discovery_accounts(@input)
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

  class ListClassificationJobs
    include ::Iterator(::AWS::Macie2::ListClassificationJobsResponse)

    @input : ::AWS::Macie2::ListClassificationJobsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListClassificationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_classification_jobs(@input)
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

  class ListClassificationScopes
    include ::Iterator(::AWS::Macie2::ListClassificationScopesResponse)

    @input : ::AWS::Macie2::ListClassificationScopesRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListClassificationScopesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_classification_scopes(@input)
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

  class ListCustomDataIdentifiers
    include ::Iterator(::AWS::Macie2::ListCustomDataIdentifiersResponse)

    @input : ::AWS::Macie2::ListCustomDataIdentifiersRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListCustomDataIdentifiersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_data_identifiers(@input)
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
    include ::Iterator(::AWS::Macie2::ListFindingsResponse)

    @input : ::AWS::Macie2::ListFindingsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListFindingsRequest)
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

  class ListFindingsFilters
    include ::Iterator(::AWS::Macie2::ListFindingsFiltersResponse)

    @input : ::AWS::Macie2::ListFindingsFiltersRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListFindingsFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_findings_filters(@input)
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
    include ::Iterator(::AWS::Macie2::ListInvitationsResponse)

    @input : ::AWS::Macie2::ListInvitationsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListInvitationsRequest)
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

  class ListManagedDataIdentifiers
    include ::Iterator(::AWS::Macie2::ListManagedDataIdentifiersResponse)

    @input : ::AWS::Macie2::ListManagedDataIdentifiersRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListManagedDataIdentifiersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_data_identifiers(@input)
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
    include ::Iterator(::AWS::Macie2::ListMembersResponse)

    @input : ::AWS::Macie2::ListMembersRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListMembersRequest)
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
    include ::Iterator(::AWS::Macie2::ListOrganizationAdminAccountsResponse)

    @input : ::AWS::Macie2::ListOrganizationAdminAccountsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListOrganizationAdminAccountsRequest)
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

  class ListResourceProfileArtifacts
    include ::Iterator(::AWS::Macie2::ListResourceProfileArtifactsResponse)

    @input : ::AWS::Macie2::ListResourceProfileArtifactsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListResourceProfileArtifactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_profile_artifacts(@input)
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

  class ListResourceProfileDetections
    include ::Iterator(::AWS::Macie2::ListResourceProfileDetectionsResponse)

    @input : ::AWS::Macie2::ListResourceProfileDetectionsRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListResourceProfileDetectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_profile_detections(@input)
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

  class ListSensitivityInspectionTemplates
    include ::Iterator(::AWS::Macie2::ListSensitivityInspectionTemplatesResponse)

    @input : ::AWS::Macie2::ListSensitivityInspectionTemplatesRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::ListSensitivityInspectionTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sensitivity_inspection_templates(@input)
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

  class SearchResources
    include ::Iterator(::AWS::Macie2::SearchResourcesResponse)

    @input : ::AWS::Macie2::SearchResourcesRequest

    def initialize(@client : ::AWS::Macie2::Client, input : ::AWS::Macie2::SearchResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_resources(@input)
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

class AWS::Macie2::DescribeBucketsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::GetUsageStatisticsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListAllowListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListAutomatedDiscoveryAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListClassificationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListClassificationScopesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListCustomDataIdentifiersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListFindingsFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListManagedDataIdentifiersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListOrganizationAdminAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListResourceProfileArtifactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListResourceProfileDetectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::ListSensitivityInspectionTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Macie2::SearchResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
