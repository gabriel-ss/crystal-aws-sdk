module AWS::SESV2::Paginators
  class GetDedicatedIps
    include ::Iterator(::AWS::SESV2::GetDedicatedIpsResponse)

    @input : ::AWS::SESV2::GetDedicatedIpsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::GetDedicatedIpsRequest)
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
    include ::Iterator(::AWS::SESV2::ListConfigurationSetsResponse)

    @input : ::AWS::SESV2::ListConfigurationSetsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListConfigurationSetsRequest)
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

  class ListContactLists
    include ::Iterator(::AWS::SESV2::ListContactListsResponse)

    @input : ::AWS::SESV2::ListContactListsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListContactListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contact_lists(@input)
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

  class ListContacts
    include ::Iterator(::AWS::SESV2::ListContactsResponse)

    @input : ::AWS::SESV2::ListContactsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListContactsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contacts(@input)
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

  class ListCustomVerificationEmailTemplates
    include ::Iterator(::AWS::SESV2::ListCustomVerificationEmailTemplatesResponse)

    @input : ::AWS::SESV2::ListCustomVerificationEmailTemplatesRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListCustomVerificationEmailTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_verification_email_templates(@input)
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
    include ::Iterator(::AWS::SESV2::ListDedicatedIpPoolsResponse)

    @input : ::AWS::SESV2::ListDedicatedIpPoolsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListDedicatedIpPoolsRequest)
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
    include ::Iterator(::AWS::SESV2::ListDeliverabilityTestReportsResponse)

    @input : ::AWS::SESV2::ListDeliverabilityTestReportsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListDeliverabilityTestReportsRequest)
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
    include ::Iterator(::AWS::SESV2::ListDomainDeliverabilityCampaignsResponse)

    @input : ::AWS::SESV2::ListDomainDeliverabilityCampaignsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListDomainDeliverabilityCampaignsRequest)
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
    include ::Iterator(::AWS::SESV2::ListEmailIdentitiesResponse)

    @input : ::AWS::SESV2::ListEmailIdentitiesRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListEmailIdentitiesRequest)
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

  class ListEmailIdentityCertificates
    include ::Iterator(::AWS::SESV2::ListEmailIdentityCertificatesResponse)

    @input : ::AWS::SESV2::ListEmailIdentityCertificatesRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListEmailIdentityCertificatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_email_identity_certificates(@input)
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

  class ListEmailTemplates
    include ::Iterator(::AWS::SESV2::ListEmailTemplatesResponse)

    @input : ::AWS::SESV2::ListEmailTemplatesRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListEmailTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_email_templates(@input)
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

  class ListExportJobs
    include ::Iterator(::AWS::SESV2::ListExportJobsResponse)

    @input : ::AWS::SESV2::ListExportJobsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListExportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_export_jobs(@input)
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

  class ListImportJobs
    include ::Iterator(::AWS::SESV2::ListImportJobsResponse)

    @input : ::AWS::SESV2::ListImportJobsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_import_jobs(@input)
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

  class ListMultiRegionEndpoints
    include ::Iterator(::AWS::SESV2::ListMultiRegionEndpointsResponse)

    @input : ::AWS::SESV2::ListMultiRegionEndpointsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListMultiRegionEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_multi_region_endpoints(@input)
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

  class ListRecommendationEvents
    include ::Iterator(::AWS::SESV2::ListRecommendationEventsResponse)

    @input : ::AWS::SESV2::ListRecommendationEventsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListRecommendationEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendation_events(@input)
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

  class ListRecommendations
    include ::Iterator(::AWS::SESV2::ListRecommendationsResponse)

    @input : ::AWS::SESV2::ListRecommendationsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendations(@input)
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

  class ListReputationEntities
    include ::Iterator(::AWS::SESV2::ListReputationEntitiesResponse)

    @input : ::AWS::SESV2::ListReputationEntitiesRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListReputationEntitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reputation_entities(@input)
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

  class ListResourceTenants
    include ::Iterator(::AWS::SESV2::ListResourceTenantsResponse)

    @input : ::AWS::SESV2::ListResourceTenantsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListResourceTenantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_tenants(@input)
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

  class ListSuppressedDestinations
    include ::Iterator(::AWS::SESV2::ListSuppressedDestinationsResponse)

    @input : ::AWS::SESV2::ListSuppressedDestinationsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListSuppressedDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_suppressed_destinations(@input)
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

  class ListTenantResources
    include ::Iterator(::AWS::SESV2::ListTenantResourcesResponse)

    @input : ::AWS::SESV2::ListTenantResourcesRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListTenantResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tenant_resources(@input)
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

  class ListTenants
    include ::Iterator(::AWS::SESV2::ListTenantsResponse)

    @input : ::AWS::SESV2::ListTenantsRequest

    def initialize(@client : ::AWS::SESV2::Client, input : ::AWS::SESV2::ListTenantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tenants(@input)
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

class AWS::SESV2::GetDedicatedIpsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListConfigurationSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListContactListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListContactsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListCustomVerificationEmailTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListDedicatedIpPoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListDeliverabilityTestReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListDomainDeliverabilityCampaignsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListEmailIdentitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListEmailIdentityCertificatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListEmailTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListExportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListMultiRegionEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListRecommendationEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListReputationEntitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListResourceTenantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListSuppressedDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListTenantResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SESV2::ListTenantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
